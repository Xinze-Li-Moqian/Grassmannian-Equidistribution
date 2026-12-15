"""Audit the exported Graph.lean graph by SCC contraction and mask propagation.

This file uses no implementation code from the project. Run in any directory.
  python3 structural/second/check.py structural/result/deps.tsv.gz > new-audit.json
"""
import collections as c
import gzip
from hashlib import sha256
import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[2]
SURFACE = 'Grassmannian.Surfaces.'
MAIN = ['Grassmannian.' + s for s in ['theorem11', 'corollary12', 'theorem13', 'theorem14']]
FOCUS = [SURFACE + s for s in [
    'supportInclusion', 'denseRigidity', 'analyticRigidity', 'conjugateMember',
    'positivePart', 'arc_unique', 'clear', 'weakGap', 'Transport.relation',
    'Transport.adjoint', 'conjugate_fraction', 'analyticSupportInclusion']]
CORE = {'Classical.choice','Quot.sound','propext'}
DIRECT = {SURFACE+'external'+s for s in [
    'Bonahon','GenericJets','Homoclinics','LiStaffa','StableGraph',
    'WhitneyApproximation','WhitneyEmbedding']}
RETIRED = {SURFACE+'external'+s for s in ['SingularSupport','UniqueContinuation']}


def require(cond, why):
    if not cond:
        raise ValueError(why)


def collect(path, prior):
    owners, kinds, names, types, bodies, links, groups = [], [], [], [], [], [], []
    body_deps, type_deps = {}, {}
    digest = sha256()
    with gzip.open(path,'rb') as src:
        for row, raw in enumerate(src, -1):
            digest.update(raw)
            if row < 0:
                continue
            idx, name, owner, k, _, _, te, be, t, b, s = raw.rstrip(b'\n').decode().split('\t')
            require(int(idx) == row, 'bad ID')
            names.append(name)
            kinds.append(k)
            owners.append(owner)
            types.append(int(te))
            bodies.append(int(be))
            groups.append(sum(bool(x) for x in (t,b,s)))
            typ, val, structural = (tuple(map(int,x.split(','))) if x else () for x in (t,b,s))
            links.append(typ+val+structural)
            if owner.split('.')[0] == 'Grassmannian':
                body_deps[row] = val
                type_deps[row] = typ

    ix = {v:i for i,v in enumerate(names)}
    n = len(ix)
    require(n == len(names), 'non-unique name')
    local = set(body_deps)
    sorry = ix['sorryAx']
    axioms = {i for i,k in enumerate(kinds) if k == 'axiom'}
    admissions = {i for i,ls in enumerate(links) if sorry in ls}
    require(not (axioms & local), 'local axiom')
    require({names[i] for i in admissions} == (DIRECT | RETIRED if prior else DIRECT), 'admissions')
    require(all(kinds[i]=='thm' and sorry in body_deps[i] and sorry not in type_deps[i]
                for i in admissions), 'unexpected admission site')
    for r in MAIN:
        target = ix['Grassmannian.Target'+r[-2:]]
        require(target in type_deps[ix[r]] and kinds[target]=='def', 'root under review '+r)
    # Gabow path-based SCC. Component IDs increase from dependencies to users.
    preorder, part = [-1]*n, [-1]*n
    pathstack, candidates, parts = [], [], []
    clock = 0
    sys.setrecursionlimit(8000)

    def visit(v):
        nonlocal clock
        preorder[v] = clock
        clock += 1
        candidates.append(v)
        pathstack.append(v)
        for w in links[v]:
            if preorder[w] == -1:
                visit(w)
            elif part[w] == -1:
                while preorder[candidates[-1]] > preorder[w]:
                    candidates.pop()
        if candidates[-1] != v:
            return
        candidates.pop()
        vs = []
        while True:
            w = pathstack.pop()
            part[w] = len(parts)
            vs.append(w)
            if w == v:
                break
        parts.append(vs)

    for v in range(n):
        if preorder[v] == -1:
            visit(v)
    children, height = [], []
    for j, vs in enumerate(parts):
        below = {part[w] for v in vs for w in links[v]} - {j}
        require(not below or max(below) < j, 'SCC order')
        children.append(below)
        weights = (1,any(v in local for v in vs),any(v in local and kinds[v]=='thm' for v in vs))
        height.append(tuple(weight+max((height[ch][d] for ch in below), default=0)
                            for d,weight in enumerate(weights)))

    starts = MAIN + [r for r in FOCUS if r in ix]
    masks = [0]*len(parts)
    for i,key in enumerate(starts):
        masks[part[ix[key]]] |= 1<<i
    labels = ['library','rootStatements']
    for i in local:
        masks[part[i]] |= 1<<len(starts)
    for r in MAIN:
        for i in type_deps[ix[r]]:
            masks[part[i]] |= 2<<len(starts)
    for j in reversed(range(len(parts))):
        if masks[j]:
            for child in children[j]:
                masks[child] |= masks[j]
    rows = {}
    summary_path = path.with_name('summary.json')
    summary = json.loads(summary_path.read_text()) if summary_path.exists() else {}
    buckets = {}
    for offset,key in enumerate(starts + labels + ['union','shared']):
        if key == 'union':
            selected = [j for j,m in enumerate(masks) if m & 15]
        elif key == 'shared':
            selected = [j for j,m in enumerate(masks) if m & 15 == 15]
        else:
            selected = [j for j,m in enumerate(masks) if m & (1<<offset)]
        own = {v for j in selected for v in parts[j] if v in local}
        thms = {v for v in own if kinds[v]=='thm'}
        defs = {v for v in own if kinds[v]=='def'}
        ax = sorted(names[v] for j in selected for v in parts[j] if v in axioms)
        opened = sorted(names[v] for v in admissions & own)
        require(set(ax) <= CORE | ({'sorryAx'} if opened or key=='shared' else set()), key+' axioms')
        dep, proj, th = (max(height[j][d] for j in selected) for d in range(3))
        record = dict(reachable=sum(len(parts[j]) for j in selected),
                      project=len(own), theorems=len(thms), definitions=len(defs),
                      hyperedges=sum(groups[v] for v in own), proofObjects=sum(bodies[v] for v in thms),
                      statementObjects=sum(types[v] for v in thms), definitionObjects=sum(bodies[v] for v in defs),
                      depth=dep, projectDepth=proj, theoremDepth=th, open=opened, axioms=ax,
                      hasSupport=ix[FOCUS[0]] in own)
        if key in summary:
            for a,b in summary[key].items():
                if a in record:
                    require(record[a]==b, 'summary discrepancy '+key+' '+a)
        rows[key] = record
        if key in ('union','library',FOCUS[0]):
            buckets[key] = {names[v]:(owners[v],bodies[v]) for v in thms}
    for i,r in enumerate(MAIN):
        expect = DIRECT if i < 2 else {SURFACE+'externalBonahon'} if i == 3 else DIRECT-{SURFACE+'externalBonahon'}
        require(set(rows[r]['open']) == expect, 'root inputs '+r)
    require(not rows['rootStatements']['open'], 'root type uses admissions')
    # Independent path witness uses only theorem values. Types cannot witness this path.
    target = ix[FOCUS[0]]
    witnesses = {}
    for r in MAIN:
        pending = c.deque([ix[r]])
        parent = {ix[r]:None}
        while pending and target not in parent:
            for w in body_deps[pending[0]]:
                if w in local and w not in parent:
                    parent[w] = pending[0]
                    pending.append(w)
            pending.popleft()
        witness = []
        w = target if target in parent else None
        while w is not None:
            witness.append(names[w])
            w = parent[w]
        witnesses[r] = witness[::-1]
        require(bool(witness) == rows[r]['hasSupport'] == (not prior and r != MAIN[-1]),
                '3.1 value reachability '+r)
    expected_support = {SURFACE+'externalSingularSupport'} if prior else set()
    require(set(rows[FOCUS[0]]['open']) == expected_support, '3.1 admissions')
    if not prior:
        require(set(rows[FOCUS[0]]['axioms']) == CORE, '3.1 axioms')
        require(rows[FOCUS[3]]['hasSupport'] and not rows[FOCUS[3]]['open'], '3.2 assumptions')
    return dict(uncompressedSHA256=digest.hexdigest(), rows=rows, paths=witnesses), buckets


def compare(old, new):
    before, after = old.keys()-new.keys(), new.keys()-old.keys()
    common = old.keys() & new.keys()
    grouped = c.Counter()
    for sign, data in [(-1,old),(1,new)]:
        for owner, val in data.values():
            grouped[owner] += sign*val
    return dict(removed=len(before), added=len(after), retained=len(common),
                removedObjects=sum(old[k][1] for k in before),
                addedObjects=sum(new[k][1] for k in after),
                retainedDelta=sum(new[k][1]-old[k][1] for k in common),
                moduleDeltas={k:v for k,v in sorted(grouped.items()) if v})


if __name__ == '__main__':
    old, a = collect(ROOT/'research/optimized/deps.tsv.gz',True)
    new, b = collect(Path(sys.argv[1]) if len(sys.argv)>1 else ROOT/'structural/result/deps.tsv.gz',False)
    changes = {k:compare(a[k],b[k]) for k in a}
    for k,x in changes.items():
        gap = new['rows'][k]['proofObjects'] - old['rows'][k]['proofObjects']
        require(gap == x['addedObjects'] - x['removedObjects'] + x['retainedDelta'] ==
                sum(x['moduleDeltas'].values()), 'inconsistent decomposition '+k)
    print(json.dumps(dict(prior=old,current=new,changes=changes),indent=2))
