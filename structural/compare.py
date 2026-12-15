"""Compare certified sources, compiled statements and dependency vectors."""
from inventory import tree, stats, root
from pathlib import Path
import json, hashlib, argparse, gzip
parser=argparse.ArgumentParser()
parser.add_argument('output',type=Path)
parser.add_argument('--second',type=Path)
parser.add_argument('--other-build',type=Path)
args=parser.parse_args()
here=Path(__file__).resolve().parent
out=args.output.resolve()
def read(p):
    return json.loads(p.read_text())
def check(ok,msg):
    if not ok: raise ValueError(msg)
def sha(data):return hashlib.sha256(data).hexdigest()
rev=['3499e9c5','0980bccf','efad5550']
folders=[root/'research/baseline',root/'research/optimized',out]
source=[tree(r) for r in rev]
sizes=[stats(t)[0] for t in source]
audits=[read(p/'independent.json') for p in folders]
builds=[read(p/'build.json') for p in folders]
graphs=[read(p/'metrics.json') for p in folders]
for i,d in enumerate(folders):
    check(read(d/'sources.json')=={k:sha(b) for k,b in source[i].items()},'source inventory '+rev[i])
    check(sizes[i]['total']==[audits[i][k] for k in ('files','lines','bytes')], 'source totals')
    for k in ('lean','pins','threads','platform'):
        check(builds[i][k]==builds[0][k],k)
    for group in ('signatures','fixedSources'):
        for k,v in audits[-1][group].items():
            check(audits[i][group][k]==v,k)
    for k in ('union','shared','library','Grassmannian.theorem11','Grassmannian.corollary12',
              'Grassmannian.theorem13','Grassmannian.theorem14'):
        old=audits[i][k]
        check(set(audits[-1][k]['open'])<=set(old['open']),'new dependency '+k)
        for label in ('local','proofObjects','total','depth','hyperedges','definitions','theorems'):
            key={'local':'project','total':'reachable'}.get(label,label)
            check(old[key]==graphs[i][k][label],(k,key))
history=read(here/'history.json')
check(set(history)==source[1].keys()-source[2].keys(),'history')
for f,rec in history.items():
    check(sha(source[1][f])==rec['sha256'],'history hash '+f)
if args.second:
    second=read(args.second)['current']
    check(sha(gzip.open(out/'deps.tsv.gz').read())==second['uncompressedSHA256'],'secondary graph')
    for k in ('union','shared','library','Grassmannian.theorem11','Grassmannian.corollary12',
              'Grassmannian.theorem13','Grassmannian.theorem14'):
        for field in ('project','proofObjects','open','hyperedges','reachable'):
            check(second['rows'][k][field]==audits[-1][k][field],('second',k,field))
if args.other_build:
    for f in ['summary.json','independent.json']:
        check(read(out/f)==read(args.other_build/f),'reproducibility '+f)
    check(gzip.open(out/'deps.tsv.gz').read()==gzip.open(args.other_build/'deps.tsv.gz').read(),'reproducibility graph')
lines=['# Complexity comparison','',
       'Source profiles count every line including comments. The core is the transitive import closure of Paper.Main. The separate top-level entry imports that core and the active extensions. Reachability below follows compiled constants instead of imports.','']
def table(title,rows):
    lines.extend(['## '+title,'','| Measure | Canonical | Previous | New | Δ previous | Δ % | Δ canonical | Δ % |',
                  '|---|---:|---:|---:|---:|---:|---:|---:|'])
    for label,values in rows:
        a,b,c=values
        def fmt(n):return f'{n:,.2f}' if isinstance(n,float) else f'{n:,}'
        def delta(x):return f'{fmt(c-x)} | {c/x-1:+.2%}' if x else f'{fmt(c-x)} | –'
        lines.append(f'| {label} | {fmt(a)} | {fmt(b)} | {fmt(c)} | {delta(b)} | {delta(a)} |')
    lines.append('')
table('Source and build',[(key+' '+field,[z[key][i] for z in sizes]) for key in
    ('total','core','extensions','entry') for i,field in enumerate(('files','lines','bytes'))]+
    [('Clean build seconds',[b['seconds'] for b in builds]),('Peak child RSS in MiB',[b['peakRSS']/2**20 for b in builds])])
lines.extend(['The revisions are '+', '.join(rev)+'. All three use '+builds[-1]['lean']+
    ' with the same Lake pins and six Lean threads. The two older clean runs are archived. The new clean checkout ran alongside other jobs. RSS is the maximum reported child process figure on Darwin, not the sum of concurrent workers. These single runs give no isolated speed comparison.',''])
for key in ('union','shared','Grassmannian.theorem11','Grassmannian.corollary12',
            'Grassmannian.theorem13','Grassmannian.theorem14','library'):
    table(key,[(k,[g[key][k] for g in graphs]) for k in
        ('local','total','definitions','theorems','hyperedges','statementObjects','definitionObjects',
         'proofObjects','maxProofDepth','maxTypeDepth','theoremDepth','projectDepth','depth','inputs','upstreamProofObjects')])
lines.extend(['The union counts each declaration once, the shared row uses the intersection. Depth counts are longest paths after contracting cycles. maxProofDepth is expression depth in theorems, independent of path depth. Each nonempty type, body or inductive prerequisite set contributes one hyperedge. Object counts use the Lean expression DAG per declaration. See the archived graph documentation for the extraction convention.',
'','## Full accounting',''])
retired=sum(x['lines'] for x in history.values())
priorExt=stats(source[1])[1]
both=sum(rec['lines'] for f,rec in history.items() if f in priorExt)
same=sum(len(v.splitlines()) for k,v in source[2].items() if k in source[1])-sum(len(v.splitlines()) for k,v in source[1].items() if k in source[2])
fresh=sum(len(v.splitlines()) for k,v in source[2].items() if k not in source[1])
lines.extend([f'Net change in files present in both trees is {same:+,} lines. New modules contribute {fresh:,}. The 25 earlier modules with no current file account for {retired:,} lines, including {both:,} already outside the previous core. Adding all these historical modules back as an inventory gives {sizes[-1]["total"][1]+retired:,} lines. That mixed inventory is not a build target. The complete previous library remains buildable at 0980bccf.',
    '', 'Source reductions include replacing obsolete implementations and retiring independent experiments. The current core, proof terms and root closures should be used to assess the mathematical effect. The previous core alone exceeded 100,000 lines.',''])
(out/'comparison.md').write_text('\n'.join(lines))
(out/'profiles.json').write_text(json.dumps(dict(zip(rev,sizes)),indent=2)+'\n')
print('Checked exact source inventories, compiled signatures and target bodies, manifest, toolchain and dependency sets.')
