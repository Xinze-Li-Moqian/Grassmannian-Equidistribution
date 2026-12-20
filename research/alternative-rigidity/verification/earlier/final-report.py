"""Check consistency of the evidence, source digests, proof dependency data and deliverables.
This index never substitutes for Lean. Recompute the evidence using reproduce.sh.
"""
from pathlib import Path
import argparse,collections,csv,hashlib,json,re,sys,zipfile
from urllib.parse import unquote,urlsplit

V=Path(__file__).resolve().parent
A=V.parent
root=A.parents[1]
F=root/'formalization'
O=root/'overleaf'
p=argparse.ArgumentParser(description=__doc__)
p.add_argument('--audit',type=Path,default=V)
p.add_argument('--artifacts',type=Path,default=A)
p.add_argument('--paper-only',action='store_true')
p.add_argument('--read-only',action='store_true')
args=p.parse_args()
work=args.audit.resolve()
art=args.artifacts.resolve()
if not __debug__:raise RuntimeError('Python assertions must be enabled')
if O in work.parents or O==work:raise RuntimeError('Select a non-manuscript audit directory')
def digest(b):return hashlib.sha256(b).hexdigest()
def sha(q):return digest(q.read_bytes())
def read(f):return json.loads(f.read_text())
def load(s):return read(work/(s+'.json'))
def save(k,d):
    data=json.dumps(d,indent=2,sort_keys=True,ensure_ascii=False)+'\n'
    dest=work/(k+'.json')
    if args.read_only:
        assert read(dest)==d,('changed evidence',k)
    else:dest.write_text(data)
def check_hashes(base,items):
    for f,h in items.items():
        assert sha(base/f)==h,f
def pass_log(f):
    lines=(work/f).read_text().rstrip().splitlines()
    assert lines[-1].startswith('PASS'),(f,lines[-1])
def main():
    report={'scope':'paper' if args.paper_only else 'full'}
    original=read(V/'baseline/source.json')
    check_hashes(root,original)
    report['unchanged_manuscript_files']=len(original)
    tex=load('tex/results')
    check_hashes(O,tex['sourceSha256'])
    assert tex['official_sources_unchanged'] and not tex['uncitedInCopy']
    assert tex['sectionSha256']==sha(A/'section4-alternative.tex')
    links=load('tex/links')['files']
    docs={}
    for name,n in [('original',47),('candidate-full',35),('section4-alternative',5)]:
        t=tex['build'][name]
        assert (t['pages'],t['issues'],t['question_marks'])==(n,[],0),t
        if name=='original':continue
        q=art/(name+'.pdf')
        assert sha(q)==t['fingerprint'] and links[q.name]['pages']==n
        docs[name]=dict(pages=n,pdf=sha(q),labels=t['labels'],bib=t['entries'],links=links[q.name]['counts'])
    for name,src,k,n in [('研究报告','研究报告.md','report',10),
                         ('local-first-integrals','local-first-integrals.tex','supplement',9)]:
        t=load(k+'/results')
        assert t['pages']==n and not t['issues'] and not t.get('mismatches')
        assert t['source']==sha(A/src) and t['pdf']==sha(art/(name+'.pdf'))
        docs[name]=dict(pages=n,pdf=t['pdf'],source=t['source'],links=t.get('links'))
    report['pdf']=docs
    pack=load('packages/results')
    assert len(pack['check'])==4 and {x['pdf']:x['pages'] for x in pack['check']}=={k:t['pages'] for k,t in docs.items()}
    for name in ['paper','lean']:
        item=pack[name]
        fp=art/item['file']
        assert sha(fp)==item['sha256'] and fp.stat().st_size==item['size']
        with zipfile.ZipFile(fp) as z:
            assert z.testzip() is None and len(z.namelist())==len(set(z.namelist()))==item['items']
            if name=='paper':
                for fn in [n+'.pdf' for n in docs]+['section4-alternative.tex','local-first-integrals.tex','研究报告.md','report.tex']:
                    base=art if fn.endswith('.pdf') else work/'report' if fn=='report.tex' else A
                    assert z.read('manuscript/'+fn)==(base/fn).read_bytes(),fn
            else:
                for fn in z.namelist():
                    k=fn.removeprefix('formalization/')
                    if k=='ALTERNATIVE.md':continue
                    actual=V/k.removeprefix('audit/') if k.startswith('audit/') else F/k
                    assert z.read(fn)==actual.read_bytes(),fn
    report['zip']=pack
    print('PASS. Four PDFs and both archives. Original manuscript digests unchanged.')
    if args.paper_only:
        save('acceptance',report)
        return
    baseline=read(V/'baseline/lean.json')
    previous=baseline.pop('formalization/Grassmannian.lean')
    check_hashes(root,baseline)
    header=(F/'Grassmannian.lean').read_text().splitlines(keepends=True)
    prefix='public import Grassmannian.Paper.Theorem_1_3.Alternative.'
    assert sum(l.startswith(prefix) for l in header)==7
    assert previous==digest(''.join(l for l in header if not l.startswith(prefix)).encode())
    research=read(V/'baseline/inputs.json')
    scratch='research/lean/PeriodicRigidity.lean'
    assert sha(root/scratch)==research[scratch]
    report['baseline']={'unchanged_formalization_files':len(baseline),'new_imports':7,
        'scratch_unchanged':True,'independently_updated_reading_files':[k for k,h in research.items()
             if not (root/k).is_file() or sha(root/k)!=h]}
    cold=load('cold/input')
    check_hashes(F,cold)
    assert len(cold)==688
    for key in ['closures','scope','regression','overlaps','summary','new-files']:
        assert load('final/'+key)==load('cold/'+key),key
    projects=load('final/new-files')
    check_hashes(F,projects)
    assert len(projects)==119
    assert set(cold)=={p.removeprefix('formalization/') for p in baseline}|set(projects)|{'Grassmannian.lean'}
    scope=load('final/scope')
    assert scope['files']==681 and scope['newModules']==119
    before=load('final/regression')
    assert before['baseline']==before['current'] and len(before['current'])==4
    for f in ['cold/progress.log','final/build-progress.log','final/extras-progress.log',
              'final/replay-all.log','pure/run.log','pure/PureReplay.log','final/AllNewReplay.log',
              'final/Replay.log','final/independent.log','final/audit.log']:pass_log(f)
    order=(work/'final/topological-order.txt').read_text().splitlines()
    imports=load('final/imports')
    idx={n:i for i,n in enumerate(order)}
    assert set(idx)==set(imports) and len(idx)==len(order)==681
    assert all(idx[m]>idx[d] for m,ds in imports.items() for d in ds)
    report['library']=dict(scope=scope,old_roots_unchanged=4,cold_files=len(cold),acyclic=len(order))
    warnings={}
    for d in ['cold','pure','final']:
        src=(work/d/'lake.log').read_text()
        lines=[l for l in src.splitlines() if l.startswith('warning:')]
        assert not any(l[9:].split(':',1)[0] in projects for l in lines)
        assert 'Build completed successfully' in src
        admissions=[l for l in lines if 'declaration uses' in l and 'sorry' in l]
        assert len(admissions)==(0 if d=='pure' else 9)
        assert all('Grassmannian/External/' in l for l in admissions)
        warnings[d]={'legacy':len(lines),'registered':len(admissions),'new':0}
    report['warnings']=warnings
    print('PASS. Baseline digests, original proof fingerprints, cold build, import DAG.')
    checks=load('final/independent')
    assert len(checks)==121
    assert {e['path'] for e in checks}==set(projects)|{'../'+scratch,'Grassmannian/Paper/Theorem_1_3/Proof.lean'}
    for e in checks:
        assert e['code']==0 and e['sha256']==sha(F/e['path'])
        if e['path']=='../'+scratch:
            assert e['log'].count('depends on axioms:')==4 and 'sorryAx' not in e['log']
        else:assert not e['log'].strip()
    extras=load('final/extra')
    assert len(extras)==20
    conditional=set()
    for n,x in extras.items():
        assert x['ok'] and not x['returncode'] and not x['warnings'],n
        src=V/('verify-marked-generic.sh' if n=='marked-generic' else n+'.lean')
        if not src.exists():src=V/'notes'/src.name
        assert x['source']==sha(src) and x['log']==sha(work/'final'/(n+'.log')),n
        conditional|={k for k,ax in x['axioms'].items() if 'sorryAx' in ax}
    assert conditional=={'Grassmannian.'+k for k in ('theorem13','theorem13_via_liStaffa',
        'theorem13_via_genericJets','Surfaces.externalLiStaffa','Surfaces.Alternative.genericNondegeneratePeriods',
        'Surfaces.regular','Surfaces.positiveJacobi','Surfaces.supportInclusion')}|{'RigidityCheck.downstream11','RigidityCheck.downstream12'}
    ax=['Classical.choice','Quot.sound','propext']
    key='Grassmannian.theorem13_alternative'
    assert extras['CheckAlternative']['axioms'][key]==extras['NoWidth']['axioms'][key]==ax
    assert extras['StatementAudit']['axioms']['RigidityCheck.expanded']==ax
    closure=load('final/closures')
    assert len(closure)==85 and closure[key]['open']==closure[key]['sourceExternal']==[]
    assert closure[key]['axioms']==ax and closure[key]['reachable']==81769
    assert closure['Grassmannian.theorem13_via_liStaffa']['open']==['Grassmannian.Surfaces.externalLiStaffa']
    assert len(closure['Grassmannian.theorem13']['open'])==8
    report['proofs']={k:closure['Grassmannian.'+k] for k in ['theorem13','theorem13_alternative',
         'theorem13_via_liStaffa','theorem13_of_liStaffa','NoWidth.genericLocalIntegralRigidity']}
    report['checks']=dict(individual=len(checks),extra=len(extras),closures=len(closure),
        conditional_prints=sorted(conditional),axiom_prints=sum(len(x['axioms']) for x in extras.values()))
    print('PASS. Direct elaboration, explicit statement, 20 extra scripts, proof closures.')
    isolated=load('pure/result')
    assert isolated['modules']==305 and not isolated['externalModules'] and not isolated['oldEntry']
    path=work/'pure/lean-standalone.zip'
    assert sha(path)==isolated['sha256']
    files=load('pure/sources')
    assert len(files)==311 and len(load('pure/imports'))==305
    with zipfile.ZipFile(path) as z:
        assert z.testzip() is None and set(z.namelist())=={'rigidity/'+k for k in files}
        for k,h in files.items():
            assert digest(z.read('rigidity/'+k))==h
            assert not k.startswith('Grassmannian/External/')
            if k=='Grassmannian.lean':
                assert digest(('module\n\npublic import '+isolated['root']+'\n').encode())==h
            else:assert sha((V if k in ('NoWidth.lean','PureReplay.lean') else F)/k)==h,k
    with (work/'final/new-declarations.tsv').open() as h:rows=list(csv.DictReader(h,delimiter='\t'))
    register=load('final/register')
    assert len(rows)==1947 and register['counts']==dict(collections.Counter(e['kind']+'_'+e['status_for_written_type'] for e in rows))
    assert sorted(r['declaration'] for r in rows if r['status_for_written_type']=='B')==sorted(register['registeredTheorems'])
    roots={r['declaration'] for r in rows if r['status_for_written_type']=='A'}
    for name,k,n in [('pure/PureReplay',2,81785),('final/Replay',13,95473),('final/AllNewReplay',1943,96877)]:
        s=(work/(name+'.log')).read_text()
        assert f'Fresh environment. {n} constants, axioms #[propext, Classical.choice, Quot.sound]' in s
        accepted=re.findall(r'^kernel accepted (.+)$',s,re.M)
        assert len(set(accepted))==len(accepted)==k and key in accepted
        assert 'sorryAx' not in s
        if k==1943:assert set(accepted)==roots
    report['isolated']=isolated
    report['registered']=register
    report['fresh_replays']={'two_roots':81785,'thirteen_roots':95473,'all_1943_roots':96877}
    print('PASS. Three empty-environment kernel replays agree with the register.')
    # Resolve links only in author-facing Markdown, not generated LaTeX or log files.
    records=[]
    for src in [*sorted(A.glob('*.md')),*sorted((A/'sources').glob('*.md')),V/'README.md']:
        body=re.sub(r'(?ms)^~~~.*?^~~~|^\x60\x60\x60.*?^\x60\x60\x60','',src.read_text())
        for match in re.finditer(r'\]\(([^)\n]+)\)',body):
            link=match.group(1)
            url=urlsplit(link)
            if url.scheme or link.startswith('#'):continue
            local=(src.parent/unquote(url.path)).resolve()
            if local==V/'acceptance.json' or local==V/'links.json':continue
            assert local.exists(),(src.name,link)
            records.append([str(src.relative_to(A)),link])
    report['local_md_links']=len(records)
    save('links',records)
    save('acceptance',report)
    print('PASS. Local links and final evidence index.')
if __name__=='__main__':main()
