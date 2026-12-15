"""Check fixed statements and summarize three independent graph extractions."""
from pathlib import Path
import hashlib, gzip, json, sys
from core import inventory

versions = ['Canonical', 'Previous', 'Manuscript']
root = Path(__file__).resolve().parent
out = Path(sys.argv[1])
folders = [out/name for name in ('canonical','previous','final')]
sources = [Path(p) for p in sys.argv[2:]]
assert len(sources)==3

def data(key):
    return [json.loads((f/(key+'.json')).read_text()) for f in folders]

def graph_hash(f):
    return hashlib.sha256(gzip.open(f/'deps.tsv.gz').read()).hexdigest()

inv=list(map(inventory,sources))
reports=data('independent')
build=data('build')
graphs=data('metrics')
for source,rep,src in zip(inv,reports,data('sources')):
    assert {k:v['sha256'] for k,v in source.items()}==src
    assert sum(v['lines'] for v in source.values())==rep['lines']
assert len({j['lean'] for j in build})==1 and build[0]['pins']==build[1]['pins']==build[2]['pins']
removed={'SingularSupport','UniqueContinuation'}
assert reports[0]['signatures']==reports[1]['signatures']
assert reports[0]['fixedSources']==reports[1]['fixedSources']
for key,loss in [('signatures',{'Grassmannian.Surfaces.external'+s for s in removed}),
                 ('fixedSources',{'Grassmannian/External/'+s+'.lean' for s in removed})]:
    assert reports[2][key]=={k:v for k,v in reports[1][key].items() if k not in loss}
roots=['Grassmannian.'+name for name in ('theorem11','corollary12','theorem13','theorem14')]
for key in roots+['union']:
    assert reports[1][key]['open']==reports[2][key]['open']
    assert set(reports[2][key]['open'])<=set(reports[0][key]['open'])
assert reports[2]['library']['open']==reports[2]['union']['open']
assert len(reports[2]['library']['open'])==7
for j in [0,1]:
    prior=root.parent/['baseline','optimized'][j]
    assert graph_hash(prior)==graph_hash(folders[j])
    assert reports[j]['signatures']==json.loads((prior/'independent.json').read_text())['signatures']
def size(i,core):
    return sum(v['lines'] for k,v in i.items() if v['core']==core and k!='Grassmannian.lean')
rows=[('Lean files',[v['files'] for v in reports]),('Active lines',[v['lines'] for v in reports]),
      ('Paper.Main import closure, lines',[size(i,True) for i in inv]),
      ('Extension lines',[size(i,False) for i in inv]),('Umbrella lines',[i['Grassmannian.lean']['lines'] for i in inv])]
for k in ['union','library']:
    for name,field in [('Local declarations','local'),('Local hyperedges','hyperedges'),('Local theorem body objects','proofObjects'),('Maximum proof expression depth','maxProofDepth'),('Project dependency depth','projectDepth'),('All reachable declarations','total'),('Upstream theorem body objects','upstreamProofObjects'),('Admitted inputs','inputs')]:
        rows.append((name+' ('+k+')',[g[k][field] for g in graphs]))
rows+= [('Build seconds',[round(x['seconds'],2) for x in build]),('Peak child RSS in bytes',[x['peakRSS'] for x in build])]
table=['| Measure | Canonical | Previous optimized | New optimized |','|---|---:|---:|---:|']
for name,vals in rows:
    table.append('| '+name+' | '+' | '.join(format(x,',') for x in vals)+' |')
table+=['','| Root | Local declarations | Proof objects | Expression depth | Open inputs |','|---|---:|---:|---:|---:|']
for key in roots:
    table.append('| '+key+' | '+' | '.join(' → '.join(format(g[key][field],',') for g in graphs)
                 for field in ('local','proofObjects','maxProofDepth','inputs'))+' |')
table+=['','| Local closure | Previous proof objects | New proof objects | Previous inputs | New inputs |','|---|---:|---:|---:|---:|']
for n in ['supportInclusion','conjugateMember','analyticRigidity','arc_unique','propagate','positivePart','denseRigidity']:
    pair=[g['focus'][n] for g in graphs[1:]]
    table.append('| '+n+' | '+' | '.join([format(x['proof'],',') for x in pair]+[str(len(x['inputs'])) for x in pair])+' |')
(out/'tables.md').write_text('\n'.join(table)+'\n')
(out/'evidence.json').write_text(json.dumps(dict(
    sourceTotals=dict(rows),hashes=[graph_hash(f) for f in folders],matchingSignatures=reports[2]['signatures'],
    remaining=reports[2]['library']['open'],retired={k:v for k,v in inv[1].items() if k not in inv[2]},
    priorCoreRetired=sum(v['lines'] for k,v in inv[1].items() if v['core'] and k not in inv[2]),
    promoted=sum(v['lines'] for k,v in inv[2].items() if k in inv[1] and v['core'] and not inv[1][k]['core'])
    ),indent=2)+'\n')
print('\n'.join(table))
