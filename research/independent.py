"""Second count from Graph.lean exports, independent of the repository Python verifier.

After building each checkout run
  python3 research/independent.py research/baseline --project PATH/TO/formalization
  python3 research/independent.py research/optimized --project PATH/TO/formalization
Compare the two JSON reports via
  python3 research/independent.py --compare research/baseline research/optimized

Without --project the graph check runs alone and writes only to stdout.
"""
import argparse
from collections import deque
import gzip
from hashlib import sha256
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

ROOTS = ['Grassmannian.' + n for n in
         ('theorem11', 'corollary12', 'theorem13', 'theorem14')]
TARGETS = ['Grassmannian.Target' + n[-2:] for n in ROOTS]
INPUTS = ['Grassmannian.Surfaces.external' + n for n in (
    'Bonahon', 'GenericJets', 'Homoclinics', 'LiStaffa', 'SingularSupport',
    'StableGraph', 'UniqueContinuation', 'WhitneyApproximation', 'WhitneyEmbedding')]
BASE_AXIOMS = {'propext', 'Quot.sound', 'Classical.choice'}


def require(test, diagnostic):
    if not test:
        raise ValueError(diagnostic)


def depths(edges):
    """Kosaraju with an explicit stack, then DP in sink-first order."""
    pred = [[] for _ in edges]
    for i, row in enumerate(edges):
        for j in row:
            require(0 <= j < len(edges), f'invalid index {j}')
            pred[j].append(i)
    seen = bytearray(len(edges))
    finished = []
    for start in range(len(edges)):
        stack = [start]
        while stack:
            x = stack.pop()
            if x < 0:
                finished.append(~x)
            elif not seen[x]:
                seen[x] = 1
                stack.append(~x)
                stack.extend(pred[x])
    heights = [0] * len(edges)
    for start in reversed(finished):
        if heights[start]:
            continue
        stack = [start]
        component = []
        height = 1
        while stack:
            x = stack.pop()
            if heights[x] == -1:
                continue
            if heights[x]:
                height = max(height, heights[x] + 1)
            else:
                heights[x] = -1
                component.append(x)
                stack.extend(edges[x])
        for i in component:
            heights[i] = height
    return heights


def audit(folder):
    names, modules, kinds, objects, hyperedges, edges = [], [], [], [], [], []
    special = {}
    with gzip.open(folder / 'deps.tsv.gz', 'rt') as stream:
        next(stream)
        for i, line in enumerate(stream):
            idx, name, module, kind, _, _, tn, bn, typ, val, struct = line.rstrip('\n').split('\t')
            require(int(idx) == i, 'nonconsecutive IDs')
            names.append(name)
            modules.append(module)
            kinds.append(kind)
            objects.append(int(bn))
            hyperedges.append(sum(map(bool, (typ, val, struct))))
            parts = [set(map(int, s.split(','))) if s else set() for s in (typ, val, struct)]
            edges.append(tuple(set.union(*parts)))
            if name in ROOTS + INPUTS:
                special[name] = parts
    ids = {name: i for i, name in enumerate(names)}
    heights = depths(edges)
    project = {i for i, m in enumerate(modules) if m.partition('.')[0] == 'Grassmannian'}
    axioms = {i for i, k in enumerate(kinds) if k == 'axiom'}
    direct = {i for i, deps in enumerate(edges) if ids['sorryAx'] in deps}
    require(not project.intersection(axioms), 'local axiom')
    require({names[i] for i in direct} == set(INPUTS), 'changed direct admissions')
    for i in direct:
        require(kinds[i] == 'thm' and modules[i] == 'Grassmannian.External.' +
                names[i].split('.external')[1] and ids['sorryAx'] in special[names[i]][1],
                'unexpected admission site ' + names[i])
    for name, target in zip(ROOTS, TARGETS):
        require(kinds[ids[name]] == 'thm' and kinds[ids[target]] == 'def'
                and ids[target] in special[name][0], 'target mismatch ' + name)

    def reach(seed):
        reached = set(seed)
        queue = deque(reached)
        while queue:
            for i in edges[queue.popleft()]:
                if i not in reached:
                    reached.add(i)
                    queue.append(i)
        return reached

    types = reach(set.union(*(p[0] for p in special.values())))
    require(not types.intersection(direct) and {names[i] for i in types & axioms}
            <= BASE_AXIOMS, 'admission in the statements')
    closure = {n: reach([ids[n]]) for n in ROOTS}
    closure['union'] = set.union(*closure.values())
    closure['shared'] = set.intersection(*closure.values())
    closure['library'] = reach(project)
    # A few generated aliases listed by project modules have upstream owners.
    extras = sorted(names[i] for i in set(range(len(names))) - closure['library'])
    summary = json.loads((folder / 'summary.json').read_text())
    result = {'nonlocalRowsOutsideLibrary': extras}
    for key, nodes in closure.items():
        local = nodes.intersection(project)
        thms = {i for i in local if kinds[i] == 'thm'}
        opened = sorted(names[i] for i in direct.intersection(nodes))
        expected = {ROOTS[2]: INPUTS[1:], ROOTS[3]: INPUTS[:1], 'shared': []}.get(key, INPUTS)
        require(set(opened) <= set(expected), 'unexpected inputs for ' + key)
        if key == 'library':
            require(opened == expected, 'changed library inputs')
        ax = sorted(names[i] for i in nodes.intersection(axioms))
        # The same sorryAx constant can occur in all four closures via disjoint admissions.
        allowed = BASE_AXIOMS | ({'sorryAx'} if opened or key == 'shared' else set())
        require(set(ax) <= allowed, 'axioms for ' + key)
        row = dict(reachable=len(nodes), project=len(local),
                   depth=max(heights[i] for i in nodes),
                   proofObjects=sum(objects[i] for i in thms),
                   hyperedges=sum(hyperedges[i] for i in local), open=opened, axioms=ax)
        if key != 'shared':
            require(row == summary[key], 'counter disagreement for ' + key)
        result[key] = dict(row, theorems=len(thms), definitions=sum(kinds[i]=='def' for i in local))
    return result


def signatures(project):
    """Read actual compiled types and target bodies. Do not infer equality from graph links."""
    names = ROOTS + TARGETS + INPUTS
    script = """import Lean
import Grassmannian
open Lean
set_option maxHeartbeats 0
-- Preserve binder information and let dependencies. Ignore non-kernel metadata.
partial def saveNode (e : Expr) : StateT (ExprStructMap Nat) IO Nat := do
  if let some i := (← get)[ExprStructEq.mk e]? then return i
  let row ← match e with
    | .app f x => pure s!"app {← saveNode f} {← saveNode x}"
    | .lam n t b bi => pure s!"lam {repr n} {repr bi} {← saveNode t} {← saveNode b}"
    | .forallE n t b bi => pure s!"all {repr n} {repr bi} {← saveNode t} {← saveNode b}"
    | .letE n t v b d => pure s!"let {repr n} {d} {← saveNode t} {← saveNode v} {← saveNode b}"
    | .proj n i b => pure s!"proj {repr n} {i} {← saveNode b}"
    | .mdata _ b => pure s!"meta {← saveNode b}"
    | _ => pure s!"leaf {repr e}"
  let i := (← get).size
  modify (·.insert e i)
  IO.println s!"{i} {row}"
  return i
run_cmd do
  let env ← getEnv
  for n in [NAMES] do
    let some ci := env.find? n | throwError "missing {n}"
    IO.println s!"SIGNATURE {n} {repr ci.levelParams}"
    let (root, _) ← (saveNode ci.type).run {}
    IO.println s!"type {root}"
    if let .defnInfo d := ci then
      let (body, _) ← (saveNode d.value).run {}
      IO.println s!"value {body}"
""".replace('NAMES', ', '.join(chr(96) + n for n in names))
    with TemporaryDirectory() as tmp:
        path = Path(tmp) / 'Check.lean'
        path.write_text(script)
        proc = subprocess.run(['lake', 'env', 'lean', str(path)], cwd=project, stdout=subprocess.PIPE)
        require(proc.returncode == 0, proc.stdout[-3000:].decode(errors='replace'))
        out = proc.stdout
    chunks = out.split(b'SIGNATURE ')[1:]
    require(len(chunks) == len(names), 'incomplete Lean output')
    return {n: sha256(chunk).hexdigest() for n, chunk in zip(names, chunks)}


def main():
    global INPUTS
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('folders', nargs='+', type=Path)
    p.add_argument('--project', type=Path)
    p.add_argument('--compare', action='store_true')
    args = p.parse_args()
    if args.compare:
        a, b = [json.loads((path / 'independent.json').read_text()) for path in args.folders]
        for key, inputs in zip(ROOTS, [INPUTS, INPUTS, INPUTS[1:], INPUTS[:1]]):
            require(a[key]['open'] == inputs, 'incorrect baseline for ' + key)
            require(set(b[key]['open']) <= set(inputs), 'new root input for ' + key)
        require(a['signatures'] == b['signatures'], 'compiled signatures or target bodies changed')
        require(a['fixedSources'] == b['fixedSources'], 'statement, input or toolchain change')
        print('Matching compiled types, target bodies, source definitions, inputs and pins.')
        return
    # The manuscript route retires both archived auxiliary admissions.
    # Keep historical builds reproducible with their original nine-entry audit.
    folder, = args.folders
    legacy_file = 'Grassmannian/External/SingularSupport.lean'
    if args.project:
        legacy = (args.project/legacy_file).exists()
    else:
        legacy = legacy_file in json.loads((folder/'sources.json').read_text())
    if not legacy:
        INPUTS = [n for n in INPUTS if not n.endswith(('SingularSupport', 'UniqueContinuation'))]
    result = audit(folder)
    if args.project:
        project = args.project.resolve()
        files = [*project.glob('Grassmannian/**/*.lean'), project / 'Grassmannian.lean']
        result.update(files=len(files), lines=sum(len(f.read_bytes().splitlines()) for f in files),
                      bytes=sum(f.stat().st_size for f in files), signatures=signatures(project))
        fixed = [*project.glob('Grassmannian/Paper/Definitions/*.lean'),
                 *project.glob('Grassmannian/External/*.lean'), project / 'lake-manifest.json',
                 project / 'lean-toolchain', project / 'lakefile.toml', project / 'tools/Statements.lean']
        result['fixedSources'] = {str(f.relative_to(project)): sha256(f.read_bytes()).hexdigest()
                                  for f in sorted(fixed)}
        (folder / 'independent.json').write_text(json.dumps(result, indent=2) + '\n')
    print(json.dumps(result, indent=2))


if __name__ == '__main__':
    main()
