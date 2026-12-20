"""Index build evidence. Reproduce with reproduce.sh. This script never runs Lean."""
import argparse,hashlib,json
from pathlib import Path
V=Path(__file__).resolve().parent
A=V.parent
root=A.parents[1]
p=argparse.ArgumentParser()
p.add_argument('--read-only',action='store_true')
p.add_argument('--audit',type=Path,default=V)
p.add_argument('--artifacts',type=Path,default=A)
p.add_argument('--paper-only',action='store_true')
args=p.parse_args()
work=args.audit
def load(q):return json.loads(q.read_text())
def sha(q):return hashlib.sha256(q.read_bytes()).hexdigest()
def same(base,ds):
    for q,h in ds.items():assert sha(base/q)==h,q
    return len(ds)
if not __debug__:raise RuntimeError('Python assertions required')
r={'unchanged_manuscript':same(root,load(V/'baseline/source.json'))}
T=load(work/'tex/results.json')['build']
docs={}
for slug,record in [('candidate-full',T['candidate-full']),('section4-alternative',T['section4-alternative']),
                    ('研究报告',load(work/'report/results.json')),('local-first-integrals',load(work/'supplement/results.json'))]:
    digest=sha(args.artifacts/(slug+'.pdf'))
    assert not record['issues'] and digest==record.get('pdf',record.get('fingerprint'))
    docs[slug]=dict(pages=record['pages'],sha256=digest)
r['pdf']=docs
packages=load(work/'packages/results.json')
for k in ('lean','paper'):
    q=packages[k]
    assert sha(args.artifacts/q['file'])==q['sha256']
    r[k]=q
if not args.paper_only:
    r['source_count']=same(root/'formalization',load(V/'sources.json'))
    closures=load(work/'final/closures.json')
    before=load(work/'final/regression.json')
    assert before['baseline']==before['current']
    r['roots']={k:closures['Grassmannian.'+k] for k in ['theorem13','theorem13_alternative',
       'theorem13_via_liStaffa','theorem13_via_distributions','Surfaces.Alternative.lowModeSingularSupport']}
    for k,n in [('theorem13',8),('theorem13_alternative',0),('theorem13_via_liStaffa',1),
                ('theorem13_via_distributions',0),('Surfaces.Alternative.lowModeSingularSupport',0)]:
        item=r['roots'][k]
        assert len(item['open'])==n
        if not n:assert set(item['axioms'])=={'Classical.choice','Quot.sound','propext'}
    r['scope']=load(work/'final/scope.json')
    r['register']=load(work/'final/register.json')
    r['closures']=len(closures)
    assert 'Build completed successfully' in (work/'final/lake.log').read_text()
    assert 'sorryAx' not in (work/'pure/NoWidth.log').read_text()
    assert 'identical types' in (work/'final/CheckAlternative.log').read_text()
dest=work/'acceptance.json'
if args.read_only:assert load(dest)==r
else:dest.write_text(json.dumps(r,ensure_ascii=False,indent=2)+'\n')
print('PASS. Recorded file digests, package hashes and applicable proof data.')

