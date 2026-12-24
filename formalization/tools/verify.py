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


def input_decl(name):
    return f'Grassmannian.Surfaces.external{name}'


HERE = Path(__file__).resolve().parent
PROJECT = HERE.parent
STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}
INFRASTRUCTURE = {'Analysis', 'Dynamics', 'Geometry', 'MeasureTheory', 'Topology'}
PAPER = 'Grassmannian.Paper.'
MAIN = PAPER + 'Main'
EXTERNAL = 'Grassmannian.External.'
INPUTS = {
    input_decl(name): EXTERNAL + name
    for name in ('SingularSupport', 'VolumeSpectrum')
}
MAIN_INPUTS = {input_decl('VolumeSpectrum')}
THEOREMS = {
    '11': ('Grassmannian.theorem11', PAPER + 'Closing.Equidistribution'),
    '12': ('Grassmannian.corollary12', PAPER + 'Closing.Closing'),
}
DEFINITIONS = {n: PAPER + f'Definitions.Theorem_1_{n[-1]}' for n in THEOREMS}
CHECKPOINT = {
    'Grassmannian.MinMaxWidthModel.width_compare': set(),
    'Grassmannian.MinMaxWidthModel.continuous_width': set(),
    'Grassmannian.MinMaxWidthModel.width_conformal_compare': set(),
    'Grassmannian.MinMaxWidthModel.width_conformal_log_lipschitz': set(),
    'Grassmannian.Surfaces.surfaceVolumeSpectrum_of_minMaxModel': set(),
    'Grassmannian.CriticalSelection.exists_prescribed_nonnegative_derivative': set(),
    'Grassmannian.Surfaces.Alternative.simultaneous_square_perturbation': set(),
    'Grassmannian.Surfaces.Alternative.dense_conformal_testAbove_of_critical': set(),
    'Grassmannian.Surfaces.Alternative.liouville_of_conjugate_of_supported': {'SingularSupport'},
    'Grassmannian.Surfaces.euler_neg_of_conformalInterior': set(),
    'Grassmannian.Surfaces.intersectionFundamentalDomain': set(),
    'Grassmannian.Surfaces.actualCrossingIntersection': set(),
    'Grassmannian.Surfaces.Measures.closedCurrentDensity': set(),
    'Grassmannian.Surfaces.orientationCoverCurveDensity': set(),
    'Grassmannian.Surfaces.CurrentDiskModel.liftCurrent': set(),
    'Grassmannian.Surfaces.liouville_mem_orbitHull_of_conformalInterior': set(),
    'Grassmannian.exists_common_closable_rays': set(),
    'Grassmannian.unrestricted_closing_of_equidistribution': set(),
}
SECTIONS = {
    'External': set(),
    'Definitions': {'Definitions'},
    'Preliminaries': {'Definitions', 'Preliminaries'},
    'Selection': {'Definitions', 'Preliminaries', 'Selection', 'External'},
    'Conjugate': {'Definitions', 'Preliminaries', 'Selection', 'Conjugate', 'External'},
    'NoConjugate': {'Definitions', 'Preliminaries', 'NoConjugate'},
    'Closing': {'Definitions', 'Preliminaries', 'Selection', 'Conjugate', 'NoConjugate', 'Closing'},
    'Examples': {'Definitions', 'Preliminaries', 'Examples'},
    'Main': {'Definitions', 'Preliminaries', 'Selection', 'Conjugate', 'NoConjugate', 'Closing'},
}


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
            parts[2] in SECTIONS,
            f'Unknown module section: {module}')
    return parts[2]


def check_edge(module, dep):
    src, dst = section(module), section(dep)
    if src == 'Library' or dst == 'Infrastructure':
        return
    require(dst in SECTIONS.get(src, set()), f'Forbidden import: {module} -> {dep}')
    if dst == 'External':
        allowed = {'Selection': {'VolumeSpectrum'}, 'Conjugate': {'SingularSupport'}}
        require(dep.removeprefix(EXTERNAL) in allowed.get(src, set()),
                f'Forbidden external input: {module} -> {dep}')


def check_imports(imports, public, checkpoint):
    required = {'Grassmannian', MAIN, *DEFINITIONS.values(), *INPUTS.values()}
    proofs = {proof for _, proof in THEOREMS.values()}
    if not checkpoint:
        required.update(proofs)
    require(required <= imports.keys(), f'Missing modules: {sorted(required - imports.keys())}')
    require(MAIN in public['Grassmannian'], f'Grassmannian must publicly import {MAIN}')
    expected_public = set(DEFINITIONS.values()) | (set() if checkpoint else proofs)
    require(expected_public <= public[MAIN], f'{MAIN} must publicly import {sorted(expected_public)}')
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
    for n, (_, proof) in THEOREMS.items():
        if proof in closures:
            require(DEFINITIONS[n] in closures[proof], f'{proof} needs {DEFINITIONS[n]}')


def sources(checkpoint):
    inputs = INPUTS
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
        expected = list(inputs.values()).count(module)
        require(count == expected, f'{count} admissions in {module}, expected {expected}')
    check_imports(imports, public, checkpoint)
    return len(paths), lines


def measure(path, checkpoint):
    inputs = INPUTS
    statement_names = inputs.keys() | {root for root, _ in THEOREMS.values()}
    # Each nonempty family of direct prerequisites is one hyperedge.
    names, modules, kinds, deps, groups, size = [], [], [], [], [], []
    types = {}
    with gzip.open(path, 'rt') as file:
        next(file)
        for line in file:
            idx, name, owner, kind, _, _, _, body, typ, val, struct = line.rstrip('\n').split('\t')
            require(int(idx) == len(names), 'Bad graph row')
            if name in statement_names:
                types[name] = {int(i) for i in typ.split(',') if i}
            names.append(name)
            modules.append(owner)
            kinds.append(kind)
            cols = [s for s in (typ, val, struct) if s]
            deps.append({int(i) for s in cols for i in s.split(',')})
            groups.append(len(cols))
            size.append(int(body))
    ids = {n: i for i, n in enumerate(names)}
    for n, (root, proof) in THEOREMS.items():
        target = 'Grassmannian.Target' + n
        require(target in ids and kinds[ids[target]] == 'def' and modules[ids[target]] == DEFINITIONS[n],
                f'Expected definition {target} in {DEFINITIONS[n]}')
        if not checkpoint:
            require(root in ids and kinds[ids[root]] == 'thm' and modules[ids[root]] == proof,
                    f'Expected theorem {root} in {proof}')
            require(ids[target] in types[root], f'Wrong statement for {root}')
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

    def check(seen, allowed):
        result = stats(seen)
        require(set(result['open']) <= allowed, f"Unexpected inputs {result['open']}")
        require(set(result['axioms']) <= STANDARD | ({'sorryAx'} if result['open'] else set()),
                f"Unexpected axioms {result['axioms']}")
        return result

    result = {'library': check(closure(own), inputs.keys())}
    require(set(result['library']['open']) == inputs.keys(), 'Missing external declarations')
    for name, module in inputs.items():
        i = ids[name]
        require(kinds[i] == 'thm' and modules[i] == module, f'Unexpected owner of {name}')
        check(closure(types[name]), set())
    section_five = {i for i in own if modules[i].startswith(PAPER + 'NoConjugate.')}
    result['NoConjugate'] = check(closure(section_five), set())
    for root, allowed in CHECKPOINT.items():
        require(root in ids and kinds[ids[root]] == 'thm', f'Missing proved result {root}')
        result[root] = check(closure([ids[root]]), {input_decl(x) for x in allowed})
    if not checkpoint:
        for root, _ in THEOREMS.values():
            check(closure(types[root]), set())
            result[root] = check(closure([ids[root]]), MAIN_INPUTS)
            require(set(result[root]['open']) == MAIN_INPUTS, f'Missing external input for {root}')
    return result


def verify(out, build, checkpoint):
    files, lines = sources(checkpoint)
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
            checks = re.findall(r"'Grassmannian\.replayEq(1[12])' "
                                r"(?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",
                                process.stdout)
            require(sorted(n for n, _ in checks) == ['11', '12'],
                    'Missing statement equivalence')
            for n, axioms in checks:
                require(set(filter(None, axioms.split(', '))) <= STANDARD, f'Unexpected axioms in replayEq{n}')
    graph = out / 'deps.tsv.gz'
    with (out / 'deps.tsv').open('rb') as raw, gzip.open(graph, 'wb') as zipped:
        shutil.copyfileobj(raw, zipped)
    (out / 'deps.tsv').unlink()
    result = dict(files=files, lines=lines, checkpoint=checkpoint, **measure(graph, checkpoint))
    (out / 'summary.json').write_text(json.dumps(result, indent=2) + '\n')
    print(files, 'files,', lines, 'lines')
    for root in CHECKPOINT if checkpoint else (root for root, _ in THEOREMS.values()):
        print(root, result[root]['project'], 'declarations,', len(result[root]['open']), 'inputs')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, help='directory for a fresh graph, logs and summary')
    modes = parser.add_mutually_exclusive_group()
    modes.add_argument('--no-build', action='store_true', help='use the immediately preceding successful build')
    modes.add_argument('--sources-only', action='store_true', help='check source imports and admissions without Lean')
    parser.add_argument('--checkpoint', action='store_true', help='verify the completed Stage 1 declarations')
    args = parser.parse_args()
    if args.sources_only:
        files, lines = sources(args.checkpoint)
        print(files, 'files,', lines, 'lines. Source checks passed.')
        sys.exit(0)
    with TemporaryDirectory() as tmp:
        verify((args.out or Path(tmp)).resolve(), not args.no_build, args.checkpoint)
