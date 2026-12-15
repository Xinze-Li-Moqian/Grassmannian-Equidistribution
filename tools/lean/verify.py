"""Build, check statement equivalences and audit the compiled dependency closure.

Use --out DIR to retain the complete graph and the machine-readable summary.
Only the Python standard library and the project's pinned Lean tools are required.
"""
import argparse
import gzip
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
PROJECT = HERE.parents[1] / 'formalization'
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}
ROOTS = ['Grassmannian.' + n for n in ('theorem11', 'corollary12', 'theorem13', 'theorem14')]
RIGIDITY = {'GenericJets', 'Homoclinics', 'LiStaffa', 'SingularSupport', 'StableGraph',
            'UniqueContinuation', 'WhitneyApproximation', 'WhitneyEmbedding'}
SELECTION = {'Bonahon'}


def require(ok, message):
    if not ok:
        raise RuntimeError(message)


def sources():
    paths = list((PROJECT / 'Grassmannian').rglob('*.lean')) + [PROJECT / 'Grassmannian.lean']
    modules = {'.'.join(p.relative_to(PROJECT).with_suffix('').parts): p for p in paths}
    seen = set()
    todo = ['Grassmannian']
    while todo:
        m = todo.pop()
        if m in seen:
            continue
        seen.add(m)
        src = modules[m].read_text()
        for dep in re.findall(r'(?m)^(?:public |private |meta )*import (\S+)', src):
            if dep.startswith('Grassmannian'):
                todo.append(dep)
        require(not re.search(r'(?m)^(?:public |private )?axiom\s|\b(?:admit|native_decide)\b', src), m)
        count = len(re.findall(r'\bsorry\b', src))
        require(count == int(m.startswith('Grassmannian.External.')), f'{count} admissions in {m}')
    require(seen == modules.keys(), f'Not imported by Grassmannian: {modules.keys() - seen}')
    return len(paths), sum(len(p.read_text().splitlines()) for p in paths)


def measure(path):
    # Each nonempty family of direct prerequisites is one hyperedge.
    names, modules, kinds, deps, groups, size = [], [], [], [], [], []
    targets = {}
    with gzip.open(path, 'rt') as file:
        next(file)
        for line in file:
            idx, name, owner, kind, _, _, _, body, typ, val, struct = line.rstrip('\n').split('\t')
            require(int(idx) == len(names), 'Bad graph row')
            if name in ROOTS or name.startswith('Grassmannian.Surfaces.external'):
                targets[name] = {int(i) for i in typ.split(',') if i}
            if name in ROOTS:
                require(owner == 'Grassmannian.Theorems.Main' and kind == 'thm',
                        f'Expected a theorem in Main: {name}')
            names.append(name)
            modules.append(owner)
            kinds.append(kind)
            cols = [s for s in (typ, val, struct) if s]
            deps.append({int(i) for s in cols for i in s.split(',')})
            groups.append(len(cols))
            size.append(int(body))
    ids = {n: i for i, n in enumerate(names)}
    for root in ROOTS:
        require(ids['Grassmannian.Target' + root[-2:]] in targets[root],
                f'Wrong statement for {root}')
    own = {i for i, m in enumerate(modules) if m.split('.')[0] == 'Grassmannian'}
    ax = {i for i, k in enumerate(kinds) if k == 'axiom'}
    require(not (own & ax), 'New axiom declarations in the project')
    direct = {i for i, d in enumerate(deps) if ids.get('sorryAx') in d}

    # Tarjan order lets us compute longest paths in the contracted DAG as we go.
    sys.setrecursionlimit(30000)
    disc, low, stack, active, depth = {}, {}, [], set(), {}

    def visit(i):
        low[i] = disc[i] = len(disc)
        stack.append(i)
        active.add(i)
        for j in deps[i]:
            if j not in disc:
                visit(j)
                low[i] = min(low[i], low[j])
            elif j in active:
                low[i] = min(low[i], disc[j])
        if low[i] == disc[i]:
            comp = []
            while True:
                j = stack.pop()
                active.remove(j)
                comp.append(j)
                if i == j:
                    break
            h = 1 + max((depth[k] for j in comp for k in deps[j] if k in depth), default=0)
            for j in comp:
                depth[j] = h

    for i in own:
        if i not in disc:
            visit(i)

    def closure(roots):
        pending, seen = list(roots), set()
        while pending:
            i = pending.pop()
            if i not in seen:
                seen.add(i)
                pending.extend(deps[i])
        return seen

    def stats(seen):
        project = seen & own
        return dict(reachable=len(seen), project=len(project),
                    hyperedges=sum(groups[i] for i in project),
                    proofObjects=sum(size[i] for i in project if kinds[i] == 'thm'),
                    depth=max(depth[i] for i in seen),
                    axioms=sorted(names[i] for i in seen & ax),
                    open=sorted(names[i] for i in seen & direct))

    def check(seen, expected):
        result = stats(seen)
        wanted = {'Grassmannian.Surfaces.external' + n for n in expected}
        require(set(result['open']) == wanted, f"Unexpected inputs {result['open']} vs {wanted}")
        require(set(result['axioms']) <= STANDARD | ({'sorryAx'} if wanted else set()),
                f"Unexpected axioms {result['axioms']}")
        for i in seen & direct:
            require(modules[i] == 'Grassmannian.External.' + names[i].split('.external')[-1],
                    f'Admission outside its designated file: {names[i]}')
        return result

    both = RIGIDITY | SELECTION
    result = {'library': check(closure(own), both)}
    for i in own & direct:
        require(kinds[i] == 'thm', f'Expected an admitted theorem: {names[i]}')
        check(closure(targets[names[i]]), set())
    for root, expected in zip(ROOTS, [both, both, RIGIDITY, SELECTION]):
        check(closure(targets[root]), set())
        result[root] = check(closure([ids[root]]), expected)
    result['union'] = check(closure(ids[n] for n in ROOTS), both)
    for suffix in ('Surfaces.Dynamics.symplecticReturn', 'smooth_dualMode', 'hasSum_dualMode',
                   'hasDerivAt_markedLength', 'Fundamental.three_times', 'Surfaces.indexCriterion',
                   'Surfaces.cumulative_fraction', 'Surfaces.torusCounterexample'):
        root = 'Grassmannian.' + suffix
        result[root] = check(closure([ids[root]]), set())
    for suffix in ('supportInclusion', 'conjugate_fraction', 'conjugateMember'):
        root = 'Grassmannian.Surfaces.' + suffix
        result[root] = check(closure([ids[root]]), {'SingularSupport'})
    return result


def verify(out, build):
    files, lines = sources()
    out.mkdir(parents=True, exist_ok=True)
    if build:
        subprocess.run(['lake', 'build'], cwd=PROJECT, check=True)
    for check in ('Statements', 'Graph'):
        process = subprocess.run(['lake', 'env', 'lean', str(HERE / (check + '.lean'))],
                                 cwd=PROJECT, env=dict(os.environ, GE_GRAPH=str(out / 'deps.tsv')),
                                 stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        print(process.stdout)
        (out / (check + '.log')).write_text(process.stdout)
        process.check_returncode()
        if check == 'Statements':
            checks = re.findall(r"'Grassmannian\.Surfaces\.replayEq(1[1-4])' depends on axioms: \[([^\]]*)\]",
                                process.stdout)
            require(sorted(n for n, _ in checks) == ['11', '12', '13', '14'],
                    'Missing statement equivalence')
            for n, axioms in checks:
                require(set(axioms.split(', ')) <= STANDARD, f'Unexpected axioms in replayEq{n}')
    graph = out / 'deps.tsv.gz'
    with (out / 'deps.tsv').open('rb') as raw, gzip.open(graph, 'wb') as zipped:
        shutil.copyfileobj(raw, zipped)
    (out / 'deps.tsv').unlink()
    result = dict(files=files, lines=lines, **measure(graph))
    (out / 'summary.json').write_text(json.dumps(result, indent=2) + '\n')
    print(files, 'files,', lines, 'lines')
    for root in ROOTS + ['union']:
        print(root, result[root]['project'], 'declarations,', len(result[root]['open']), 'inputs')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, help='directory for a fresh graph, logs and summary')
    parser.add_argument('--no-build', action='store_true', help='use the immediately preceding successful build')
    args = parser.parse_args()
    with TemporaryDirectory() as tmp:
        verify((args.out or Path(tmp)).resolve(), not args.no_build)
