"""Reproduce comparison tables and an OR index over the three AND graphs."""
import gzip, json, csv
from pathlib import Path

here = Path(__file__).resolve().parent
dirs = ['baseline', 'eight', 'optimized']
def load(file):
    return [json.loads((here / d / (file+'.json')).read_text()) for d in dirs]

m, s, b = map(load, ['metrics','independent','build'])
for key in ['fixedSources','signatures']:
    assert s[0][key] == s[1][key] == s[2][key]
for key in ['lean','pins','threads','platform']:
    assert b[0][key] == b[1][key] == b[2][key]
assert [x['union']['inputs'] for x in m]==[9,8,7]

lines = []
put = lines.append
def fmt(n):
    return f'{n:,.2f}' if isinstance(n,float) else f'{n:,}'
def table(title, rows):
    put('\n## '+title+'\n')
    put('| Measure | Main | Eight | Seven | Eight vs main | Seven vs main |')
    put('|---|---:|---:|---:|---:|---:|')
    for label, vals in rows:
        a, x, y = vals
        def change(v):
            return f'{(v/a-1)*100:+.3f}%' if a and v!=a else ('=' if v==a else 'new')
        put('| '+' | '.join([label,*map(fmt,vals),change(x),change(y)])+' |')

put("""# Complexity comparison

Main is `3499e9c5`, Eight is `51b3f235` and Seven is `8ceee42a`. Changes are signed. A smaller value is preferable for each measured cost. All three use the same public statements and pinned packages. The independent type and source comparisons are assertions in [compare.py](compare.py).""")
table('Whole source and clean compilation',
      [(k,[t[k] for t in s]) for k in ('files','lines','bytes')]+
      [('Wall seconds',[t['seconds'] for t in b]), ('Peak child RSS, bytes',[t['peakRSS'] for t in b])])
put("""
Count every Lean source in the Grassmannian target, including independent results, generated declarations in the compiled metrics, and the umbrella import. Source totals exclude audit programs. One fresh project build per revision with six Lean threads used the same upstream cache. Darwin reports the maximum resident set of a child via getrusage, not aggregate concurrent memory. Build wall time includes Lake work, elaboration, kernel checks and output. It excludes graph extraction and separate replay. Builds and audits overlapped under variable load. These timings are observations only. No isolated elaborator timing, speedup or memory advantage is inferred.""")
keys = dict(local='Local declarations',total='With upstream',theorems='Theorem declarations',definitions='Definitions',
    predicates='Of which return Prop',hyperedges='Local hyperedges',allEdges='With upstream, edges',
    proofObjects='Theorem body objects',statementObjects='Theorem type objects',definitionObjects='Definition body objects',
    upstreamProofObjects='Upstream theorem objects',maxProofDepth='Max proof depth',maxTypeDepth='Max local type depth',
    theoremDepth='Theorem dependency depth',projectDepth='Local dependency depth',depth='Full dependency depth',inputs='Distinct admitted inputs')
for key, title in [('union','Union of the four results'),('library','Entire library'),('shared','Intersection of the four closures')]+[
    ('Grassmannian.'+r,t) for r,t in zip(('theorem11','corollary12','theorem13','theorem14'),('1.1','1.2','1.3','1.4'))]:
    table(title,[(v,[t[key][k] for t in m]) for k,v in keys.items()])
table('Upstream declarations in the union',[(k,[t['union']['upstream'].get(k,0) for t in m])
    for k in sorted(set().union(*(t['union']['upstream'] for t in m)))])
common = sorted(set.intersection(*(set(t['focus']) for t in m)))
for k,title in [('directBody','Single theorem body objects'),('proof','Objects in individual local proof closures'),
                ('reachable','Declarations in individual local closures')]:
    table(title,[(n,[t['focus'][n][k] for t in m]) for n in common])
def module(t,name,i):
    return sum(a[i] for k,a in t['modules'].items() if k.endswith('.'+name))
mods=['KleinModel','ExtendTests','ZeroGerm','SelectPrimeMark','UniformLengthConvergence','SimultaneousMoments',
    'PenaltyMaximizers','FixedCurveCurrentSequence','OrientationCoverIntersection',
    'Proposition_4_2.Continuation','Proposition_4_2.Recovery','ArcMoments','ArcBridge','Proposition_4_2.Propagate']
table('Module theorem objects including auxiliary proofs',[(n,[module(t,n,1) for t in m]) for n in mods])
table('Same modules restricted to the four results',[(n,[module(t,n,3) for t in m]) for n in mods])
put("""
Closures overlap. Summing their differences would double count savings. Module totals include private auxiliaries and are sensitive to file splits. In particular Recovery was extracted from Continuation. The union is the principal comparison. A zero for an absent file is a bookkeeping convention. New theorems and critical chains are listed in the individual metrics files.

## Selection

For each portfolio take all union costs above plus file, source line and byte counts, and the corresponding whole-library costs. Ignore noisy runtime for selection. Dominance requires componentwise weak improvement and a strict improvement somewhere. Library-wide costs preserve the cost of retaining independent mathematics.""")
vectors = [[x[k] for k in ('files','lines','bytes')]+[t[scope][key] for scope in ['union','library'] for key in keys] for t,x in zip(m,s)]
def dominates(u,v):
    return all(a<=c for a,c in zip(u,v)) and u!=v
front=[d for d,v in zip(dirs,vectors) if not any(dominates(u,v) for u in vectors)]
uv=[[t['union'][k] for k in keys] for t in m]
coreFront=[d for d,v in zip(dirs,uv) if not any(dominates(u,v) for u in uv)]
put('\nOn the static costs of the four-proof union alone the frontier is '+', '.join(coreFront)+'. The canonical version uses fewer source files than either candidate. Eight minimizes reachable declarations, edges and source length. Seven minimizes open inputs and union proof objects.')
put('\nThe nondominated portfolios among the three builds are '+', '.join(front)+'. This frontier depends on the chosen measurements and explored proofs.')
(here/'COMPLEXITY_COMPARISON.md').write_text('\n'.join(lines)+'\n')

# Cross-version references point to actual theorem bodies and their complete premise groups.
names = ['Grassmannian.Surfaces.'+n for n in common]
names += ['Grassmannian.'+x for x in ['theorem11','corollary12','theorem13','theorem14']]
index={n:[] for n in names}
for d in dirs:
    with (here/d/'depth.tsv').open() as f:
        hashes={r['name']:r for r in csv.DictReader(f,delimiter='\t',quoting=csv.QUOTE_NONE) if r['name'] in index}
    with gzip.open(here/d/'deps.tsv.gz','rt') as f:
        for r in csv.DictReader(f,delimiter='\t',quoting=csv.QUOTE_NONE):
            n=r['name']
            if n not in index: continue
            assert r['kind']=='thm'
            index[n].append(dict(graph=d+'/deps.tsv.gz',id=int(r['id']),module=r['module'],
                typeHash=hashes[n]['typeHash'],bodyHash=hashes[n]['bodyHash'],
                bodyAND=[int(x) for x in r['value'].split(',') if x]))
index={n:rows for n,rows in index.items() if len(rows)==3 and len({r['typeHash'] for r in rows})==1
       and len({r['bodyHash'] for r in rows})>1}
(here/'alternatives.json').write_text(json.dumps(dict(portfolios=dirs,frontier=front,unionFrontier=coreFront,
    changedBodies=index),indent=2)+'\n')
print(front, list(index))
