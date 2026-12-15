"""Check imports, build, verify statement equivalences and audit the compiled proofs.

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
PROJECT = HERE.parent
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}
RIGIDITY = {'GenericJets', 'Homoclinics', 'LiStaffa', 'StableGraph',
            'WhitneyApproximation', 'WhitneyEmbedding'}
SELECTION = {'Bonahon'}
INPUTS = RIGIDITY | SELECTION
MAIN_INPUTS = INPUTS
INFRASTRUCTURE = {'Analysis', 'Dynamics', 'Geometry', 'MeasureTheory', 'Topology'}
MAIN = 'Grassmannian.Paper.Main'
EXTERNAL = 'Grassmannian.External.'

# Use the same dependencies for the source imports and the compiled proof terms.
T11, T12, T13, T14 = [f'Theorem_1_{n}' for n in range(1, 5)]
THEOREMS = {T11: 'Grassmannian.theorem11', T12: 'Grassmannian.corollary12',
            T13: 'Grassmannian.theorem13', T14: 'Grassmannian.theorem14'}
PREREQUISITES = {T11: {T13, T14}, T12: {T11}, T13: set(), T14: set()}
EXPECTED = {T11: MAIN_INPUTS, T12: MAIN_INPUTS, T13: RIGIDITY, T14: SELECTION}
PROOFS = {t: f'Grassmannian.Paper.{t}.Proof' for t in THEOREMS}
DEFINITIONS = {t: f'Grassmannian.Paper.Definitions.{t}' for t in THEOREMS}
ROOTS = list(THEOREMS.values())


def require(ok, message):
    if not ok:
        raise RuntimeError(message)


COMMENT_OR_STRING = re.compile(r'/-|--[^\n]*|"(?:\\.|[^"\\])*"')
BLOCK_DELIMITER = re.compile(r'/-|-/')
IMPORT = re.compile(r'\b((?:(?:public|private|meta)\s+)*)import\s+(?:all\s+)?'
                    r'(Grassmannian(?:\.\S+)?)(?=\s|$)')


def source_code(text):
    """Ignore strings and comments, including nested Lean block comments."""
    pieces, depth, pos = [], 0, 0
    while match := (BLOCK_DELIMITER if depth else COMMENT_OR_STRING).search(text, pos):
        if not depth:
            pieces.append(text[pos:match.start()])
        if match[0] == '/-':
            depth += 1
        elif match[0] == '-/':
            depth -= 1
        pos = match.end()
    require(not depth, 'Unterminated block comment')
    return ' '.join(pieces + [text[pos:]])


def section(module):
    if module == 'Grassmannian':
        return 'Library'
    parts = module.split('.')
    if parts[1] in INFRASTRUCTURE:
        return 'Infrastructure'
    if parts[1] == 'External':
        return 'External'
    if module == MAIN:
        return 'Main'
    require(len(parts) >= 4 and parts[1] == 'Paper' and
            parts[2] in {'Definitions', 'Preliminaries', 'Examples', *THEOREMS},
            f'Unknown module section: {module}')
    return parts[2]


def check_edge(module, dep):
    src, dst = section(module), section(dep)
    if src == 'Library' or dst == 'Infrastructure':
        return
    if src in {'Infrastructure', 'External'}:
        allowed = False
    elif src == 'Definitions':
        allowed = dst == 'Definitions'
    elif src == 'Preliminaries':
        allowed = dst in {'Definitions', 'Preliminaries'} or dep == EXTERNAL + 'LiStaffa'
    elif src == 'Examples':
        allowed = dst in {'Definitions', 'Preliminaries', 'Examples'}
    elif src == 'Main':
        allowed = dst in {'Definitions', 'Preliminaries'} or dep in PROOFS.values()
    else:
        allowed = (dst in {'Definitions', 'Preliminaries', 'External', src} or
                   (module == PROOFS[src] and dst in PREREQUISITES[src] and dep == PROOFS[dst]))
    require(allowed, f'Forbidden import: {module} -> {dep}')


def check_imports(imports, public):
    required = {'Grassmannian', MAIN, *PROOFS.values(), *DEFINITIONS.values()}
    require(required <= imports.keys(), f'Missing modules: {sorted(required - imports.keys())}')
    require(MAIN in public['Grassmannian'], f'Grassmannian must publicly import {MAIN}')
    missing = set(PROOFS.values()) - public[MAIN]
    require(not missing, f'{MAIN} must publicly import {sorted(missing)}')
    for module, deps in imports.items():
        section(module)
        for dep in sorted(deps):
            require(dep in imports, f'Missing import: {module} -> {dep}')
            check_edge(module, dep)

    # Retain the active path so the diagnostic reports the actual cycle.
    closures, active = {}, []

    def visit(module):
        if module not in closures:
            if module in active:
                cycle = active[active.index(module):] + [module]
                raise RuntimeError('Import cycle: ' + ' -> '.join(cycle))
            active.append(module)
            seen = {module}
            for dep in sorted(imports[module]):
                seen.update(visit(dep))
            active.pop()
            closures[module] = seen
        return closures[module]

    unused = imports.keys() - visit('Grassmannian')
    require(not unused, f'Not imported by Grassmannian: {sorted(unused)}')
    expected = {'Grassmannian': INPUTS, MAIN: MAIN_INPUTS}
    for t, proof in PROOFS.items():
        require(DEFINITIONS[t] in closures[proof], f'{proof} needs {DEFINITIONS[t]}')
        missing = {PROOFS[p] for p in PREREQUISITES[t]} - imports[proof]
        require(not missing, f'{proof} must directly import {sorted(missing)}')
        expected[proof] = EXPECTED[t]
    for module, seen in closures.items():
        # A helper exported separately by the library still belongs to its branch.
        allowed = expected.get(module, {T13: RIGIDITY, T14: SELECTION}.get(section(module), MAIN_INPUTS))
        if module == 'Grassmannian' or module.startswith(EXTERNAL):
            allowed = INPUTS
        actual = {m[len(EXTERNAL):] for m in seen if m.startswith(EXTERNAL)}
        missing = expected.get(module, set()) - actual
        require(not missing and actual <= allowed, f'{module} external imports: missing '
                f'{sorted(missing)}, unexpected {sorted(actual - allowed)}')


def sources():
    paths = sorted((PROJECT / 'Grassmannian').rglob('*.lean')) + [PROJECT / 'Grassmannian.lean']
    imports, public, lines = {}, {}, 0
    for path in paths:
        module = '.'.join(path.relative_to(PROJECT).with_suffix('').parts)
        text = path.read_text()
        lines += len(text.splitlines())
        code = source_code(text)
        edges = IMPORT.findall(code)
        imports[module] = {dep for _, dep in edges}
        public[module] = {dep for modifiers, dep in edges if 'public' in modifiers.split()}
        require(not re.search(r'\b(?:axiom|admit|native_decide|sorryAx)\b', code),
                f'Unexpected axiom or proof shortcut in {module}')
        count = len(re.findall(r'\bsorry\b', code))
        require(count == int(module.startswith(EXTERNAL)), f'{count} admissions in {module}')
    check_imports(imports, public)
    return len(paths), lines


def measure(path):
    # Each nonempty family of direct prerequisites is one hyperedge.
    names, modules, kinds, deps, groups, size = [], [], [], [], [], []
    targets, bodies = {}, {}
    with gzip.open(path, 'rt') as file:
        next(file)
        for line in file:
            idx, name, owner, kind, _, _, _, body, typ, val, struct = line.rstrip('\n').split('\t')
            require(int(idx) == len(names), 'Bad graph row')
            if name in ROOTS or name.startswith('Grassmannian.Surfaces.external'):
                targets[name] = {int(i) for i in typ.split(',') if i}
            if name in ROOTS:
                bodies[name] = {int(i) for i in val.split(',') if i}
            names.append(name)
            modules.append(owner)
            kinds.append(kind)
            cols = [s for s in (typ, val, struct) if s]
            deps.append({int(i) for s in cols for i in s.split(',')})
            groups.append(len(cols))
            size.append(int(body))
    ids = {n: i for i, n in enumerate(names)}
    for t, root in THEOREMS.items():
        target = 'Grassmannian.Target' + root[-2:]
        require(root in ids and kinds[ids[root]] == 'thm' and modules[ids[root]] == PROOFS[t],
                f'Expected theorem {root} in {PROOFS[t]}')
        require(target in ids and kinds[ids[target]] == 'def' and modules[ids[target]] == DEFINITIONS[t],
                f'Expected definition {target} in {DEFINITIONS[t]}')
        require(ids[target] in targets[root], f'Wrong statement for {root}')
        calls = {names[i] for i in bodies[root] if names[i] in ROOTS}
        expected = {THEOREMS[p] for p in PREREQUISITES[t]}
        require(calls == expected, f'{root} calls {sorted(calls)}, expected {sorted(expected)}')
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
                    depth=max((depth[i] for i in seen), default=0),
                    axioms=sorted(names[i] for i in seen & ax),
                    open=sorted(names[i] for i in seen & direct))

    def check(seen, expected):
        result = stats(seen)
        wanted = {'Grassmannian.Surfaces.external' + n for n in expected}
        require(set(result['open']) == wanted, f"Unexpected inputs {result['open']} vs {wanted}")
        require(set(result['axioms']) <= STANDARD | ({'sorryAx'} if wanted else set()),
                f"Unexpected axioms {result['axioms']}")
        for i in seen & direct:
            require(modules[i] == EXTERNAL + names[i].split('.external')[-1],
                    f'Admission outside its designated file: {names[i]}')
        return result

    result = {'library': check(closure(own), INPUTS)}
    for i in own & direct:
        require(kinds[i] == 'thm', f'Expected an admitted theorem: {names[i]}')
        check(closure(targets[names[i]]), set())
    for t, root in THEOREMS.items():
        check(closure(targets[root]), set())
        result[root] = check(closure([ids[root]]), EXPECTED[t])
    result['union'] = check(closure(ids[n] for n in ROOTS), MAIN_INPUTS)
    for suffix in ('Surfaces.Dynamics.symplecticReturn', 'smooth_dualMode', 'hasSum_dualMode',
                   'hasDerivAt_markedLength', 'Fundamental.three_times', 'Surfaces.indexCriterion',
                   'Surfaces.cumulative_fraction'):
        root = 'Grassmannian.' + suffix
        result[root] = check(closure([ids[root]]), set())
    for suffix in ('weakGap', 'scalar_of_negative', 'scalar_of_conjugate', 'Transport.oriented',
                   'disk_arc_unique', 'extendSmoothTests', 'extendTests', 'positivePart',
                   'clear', 'index_nonneg_of_wavefront', 'zeroGerm_of_crossings',
                   'homoclinic_zero_germ', 'arc_unique',
                   'propagate_rotation_tests', 'recoverPositivePart', 'propagate'):
        root = 'Grassmannian.Surfaces.' + suffix
        result[root] = check(closure([ids[root]]), set())
    # The local homoclinic argument uses a stable graph. Angular propagation
    # and positive-mode regularity above remain independent of that input.
    rigidity = 'Grassmannian.Surfaces.analyticRigidity'
    result[rigidity] = check(closure([ids[rigidity]]), {'StableGraph'})
    for suffix in ('supportInclusion', 'conjugate_fraction', 'conjugateMember'):
        root = 'Grassmannian.Surfaces.' + suffix
        result[root] = check(closure([ids[root]]), set())
    for suffix in ('weakGap', 'scalar_of_conjugate', 'supportInclusion', 'conjugateMember',
                   'disk_arc_unique', 'propagate'):
        name = 'Grassmannian.Surfaces.' + suffix
        require(ids[name] in closure([ids[THEOREMS[T13]]]), f'Unused by Theorem 1.3: {name}')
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
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument('--no-build', action='store_true', help='use the immediately preceding successful build')
    modes.add_argument('--sources-only', action='store_true', help='check source imports and admissions without Lean')
    args = parser.parse_args()
    if args.sources_only:
        files, lines = sources()
        print(files, 'files,', lines, 'lines. Source checks passed.')
        sys.exit(0)
    with TemporaryDirectory() as tmp:
        verify((args.out or Path(tmp)).resolve(), not args.no_build)
