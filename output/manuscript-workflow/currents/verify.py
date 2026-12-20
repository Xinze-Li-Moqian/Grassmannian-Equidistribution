"""Read-only verification of the geodesic currents revision. Python 3.9+, standard library."""
import argparse, base64, csv, hashlib, json, math, re, zipfile
from pathlib import Path, PurePosixPath
from collections import Counter
from fractions import Fraction
if not __debug__:
    raise SystemExit('请使用未设置优化标志的 Python 3。')
N=Path(__file__).resolve().parent
B=N/'base'
F=N/'final'
S=B/'source'
R=F/'source'
def sha(b):
    return hashlib.sha256(b).hexdigest()
def digest(p):
    return sha(p.read_bytes())
def read(p):
    return p.read_text(encoding='utf-8')
def obj(p):
    return json.loads(read(p))
def table(p):
    with p.open(encoding='utf-8-sig',newline='') as f:
        return list(csv.DictReader(f))
def data(name):
    return table(F/(name+'.csv'))
def valid(rel):
    return bool(rel) and not rel.startswith('/') and '\\' not in rel and all(t not in ('.','..','') for t in rel.split('/'))
def check_manifest(p):
    seen=set()
    for row in read(p).splitlines():
        code,rel=row.split('  ',1)
        assert valid(rel) and rel not in seen and re.fullmatch('[0-9a-f]{64}',code),rel
        f=p.parent/rel
        assert f.resolve()==f and f.is_file() and digest(f)==code,rel
        seen.add(rel)
    return seen
def hashes(root):
    return {p.relative_to(root).as_posix():digest(p) for p in sorted(root.rglob('*.tex'))}
def archive(p):
    with zipfile.ZipFile(p) as z:
        names=[t.filename for t in z.infolist() if not t.is_dir()]
        assert len(set(names))==len(names)==60 and z.testzip() is None,p
        assert all(valid(s) and s.endswith('.tex') for s in names),p
        return {s:sha(z.read(s)) for s in names}
def stable(root,pages):
    log=read(root/'main.log')
    assert not re.search(r'Warning|(?:Over|Under)full \\[hv]box|Missing character|^!|Error:',log,re.M),root
    assert re.search(r'Output written on .*?\.pdf \('+str(pages)+r' pages?[,)]',log.replace('\n',' ')),root
    for e in ('aux','toc','out'):
        assert digest(root/('main.'+e))==digest(root/('stable.'+e)),(root,e)
    return {e:digest(root/('main.'+e)) for e in ('aux','toc','out')}
def verify_sources(old,new,pub):
    for root,src in [(B,old),(F,new)]:
        assert src==archive(root/'source.zip')=={q['file']:q['sha256'] for q in table(root/'inputs.csv')},root
        reached=[]
        def add(k):
            assert k in src and k not in reached,k
            reached.append(k)
            for sub in re.findall(r'\\input\{([^}]+)\}',read(root/'source'/k)):
                add(sub+'.tex')
        add('main.tex')
        assert set(src)==set(reached)
    assert old.keys()==new.keys()
    changed={p for p in old if old[p]!=new[p]}
    assert len(changed)==12 and not any(re.search('^(sections|figures)/0[234]-',k) for k in changed)
    assert changed=={r['file'] for r in data('changes')}=={r['source'] for r in data('installation')}
    for e in data('changes'):
        k=e['file']
        assert old[k]==e['sha_before'] and new[k]==e['sha_after'],k
    for e in data('installation'):
        k=e['source']
        assert old[k]==e['before'] and new[k]==e['installed']==e['published'],k
    remote=data('remote-files')
    assert len(remote)==60 and {v['path'] for v in remote}==set(old)
    for v in remote:
        k=v['path']
        assert old[k]==v['baseline'] and new[k]==v['prepared']==v['published']==v['installed']==v['archived'],k
    orig,tree=read(B/'revision.txt').splitlines()[:2]
    rev,rev_tree,parent=read(F/'source-commit.txt').splitlines()
    assert orig==pub['baseline']==pub['pre_push_main']==parent and tree==pub['baseline_tree']
    assert rev==pub['pushed']==pub['post_push_main']==pub['fresh_clone_commit']
    assert rev_tree==pub['fresh_clone_tree']==pub['prepared_tree']
    assert orig.startswith('4e4ae68') and rev.startswith('0da7531') and pub['branch']=='main'
    assert digest(F/'source.zip')==pub['published_source_zip_sha256']
    log=read(F/'overleaf.txt').splitlines()
    assert log[0].split()==[orig,'refs/heads/main'] and log[-1].split()==[rev,'refs/heads/main']
    assert len(re.findall(r'^diff --git ',read(F/'manuscript.diff'),re.M))==12
    return changed
def verify_units(old,new,changed):
    for src,out in [('assets','artwork'),('units','units')]:
        assert digest(N/(src+'.csv'))==digest(F/(out+'.csv'))
    uu=data('units')
    assert Counter(q['status'] for q in uu)=={'checked':9,'unchanged-checked':16}
    for q in uu:
        k=q['actual_file']
        assert new[k]==q['verified_hash'] and old[k]==q['baseline_hash'],k
        assert (k in changed)==(q['status']=='checked')
        folder=N/'units'/q['id']
        assert (folder/'review.md').stat().st_size>0
        assert len(table(folder/'paragraphs.csv'))==int(q['paragraph_count'])
    runs=table(N/'records/status.csv')
    assert len(runs)==9 and {v['id'] for v in runs}=={v['id'] for v in uu if v['status']=='checked'}
    for t in runs:
        d=N/t['run'];k=t['source']
        assert t['status']=='checked' and t['baseline']==old[k]
        assert digest(d/'source'/k)==t['digest']==new[k]
        if d!=F:
            spec=obj(d/'result.json')
            assert spec['id']==t['id'] and spec['stable']
            # Four interim builds still included an underfull page in the later section.
            expected=[r'Underfull \vbox (badness 1902) has occurred while \output is active []'] if t['id'] in ('U019','U016','U020','U021') else []
            assert spec['alerts']==expected and all(a in read(d/'main.log') for a in expected)
            assert spec['sha256']==digest(d/'main.pdf') and len(hashes(d/'source'))==60
    arts=data('artwork')
    assert Counter(a['status'] for a in arts)=={'checked':1,'unchanged-checked':24,'candidate':2}
    for a in arts:
        k=a['source']
        if a['status']=='candidate':
            assert digest(N/k)==a['sha256']==a['baseline_hash']
            for field in ('preview_tex','preview_pdf'):
                fn=a[field].split('/',1)[1]
                assert valid(fn) and (N/fn).is_file()
        else:
            assert new[k]==a['sha256'] and old[k]==a['baseline_hash']
    assert sum(a['id']=='A017' and a['status']=='checked' for a in arts)==1
    assert len(data('all-paragraphs'))==309 and len(data('section-comparison'))==44
    assert all(q['old_number']==q['number'] for q in data('figures')) and len(data('figures'))==21
    statements=data('statements')
    assert len(statements)==38 and sum(x['final']==x['original'] for x in statements)==33
    principal=[x for x in statements if x['label'] in {'thm:main','cor:closing-lemma','thm:rigidity','thm:individual'}]
    assert len(principal)==4 and all(x['final']==x['original'] for x in principal)
    eq=data('equations')
    assert len(eq)==26 and all(x['number']==x['before_number'] for x in eq)
    assert {x['number'] for x in eq if x['original']!=x['final']}=={'5.1','5.2','5.3','5.4','5.5'}

def verify_notation():
    stats=obj(F/'symbol-counts.json')
    assert not stats['retired_hits'] and stats['macros_unchanged'] and len(data('notation'))==21
    assert Counter(q['macro'] for q in data('currents'))=={'CountingCurrent':35,'LiouvilleCurrent':28}
    assert Counter(q['macro'] for q in data('objects'))==stats['final'] and len(data('pairings'))==16
    whole='\n'.join(read(p) for p in R.rglob('*.tex'))
    assert not re.search(r'(?<![a-zA-Z])C_\{?[gh]\b',whole)
    assert not re.search(r'(?<![a-zA-Z])i\(\s*c(?:\b|_)',whole)
    assert not re.search(r'w_n\s*c_n\s*\\rightharpoonup',whole)
    for m in ('CountingCurrent','LiouvilleCurrent'):
        assert whole.count('\\'+m+'{')==stats['final'][m]
    for s in (r'\newcommand{\CountingCurrent}[1]{\eta_{#1}}',r'\newcommand{\LiouvilleCurrent}[1]{\mathcal{L}_{#1}}'):
        assert whole.count(s)==1
    for m in ('Ar','Len','orbmeas','Liouville','LiouvilleProb'):
        def decl(d):
            return [v.split('%')[0].strip() for v in read(d/'macros.tex').splitlines() if v.startswith('\\newcommand{\\'+m+'}')]
        assert decl(S)==decl(R) and len(decl(S))==1
    for x in data('objects'):
        assert '\\'+x['macro']+'{'+x['argument']+'}' in read(R/x['source']).splitlines()[int(x['line'])-1]
    def shifts(d):
        text=read(d/'sections/07-consequences/20-quotient.tex')
        return text[text.index('Fix finitely many continuous'):text.index('Lift each periodic orbit')]
    assert shifts(R).count(r'\varepsilon')==16 and shifts(R).replace(r'\varepsilon',r'\delta')==shifts(S)
    assert len(data('normalization'))==12
    for r in data('normalization'):
        line=read(R/r['file']).splitlines()[int(r['line'])-1]
        assert r['tex']==line.strip() and r['formula'] in line.replace('{','').replace('}',''),r
    calc=obj(F/'normalization-tests.json')
    assert math.isclose(calc['angle'],2/math.pi,rel_tol=1e-12) and calc['conversion']==calc['direct_length']==1
    assert all(math.isclose(y,-4/(math.pi*(4*k*k-1)),abs_tol=2e-12) for k,y in enumerate(calc['absolute_sine_even_coefficients'],1))
    trials=data('multiplicities')
    assert len(trials)==16 and Counter(q['sided'] for q in trials)=={'1':8,'2':8}
    for r in trials:
        m=int(r['downstairs'])
        assert m==int(r['cosets'])==int(r['upstairs'])*(3-int(r['sided']))
        assert int(r['one_crossing'])==2*m*m
        assert Fraction(r['arclength'])==Fraction(17*m,5)
        assert Fraction(r['weighted_rectangles'])==2*Fraction(5*m,63)**2
def verify_evidence(pub):
    audit=obj(F/'audit.json')
    assert digest(F/'main.pdf')==audit['pdf_sha256']==pub['delivery_pdf_sha256']
    assert digest(N/'STYLE.md')==audit['style_sha256']
    assert all(not audit[k] for k in ('final_warnings','missing_labels','unresolved_destinations','inconsistent_page_numbers'))
    assert audit['stable_aux_toc_out'] and audit['rendered_verified']==audit['pages']==47
    stable(B,46)
    assert stable(F,47)==pub['stable']
    for source in ('stock','remote'):
        d=N/'checks'/source
        assert stable(d,47)==pub['stable']
        assert digest(d/'main.pdf')==pub['rebuild_pdf_sha256'][source]
        pg=data(source+'-compare')
        assert [q['page'] for q in pg]==[str(i) for i in range(1,48)]
        for a,b in zip(pg,data('pages')):
            assert a['page']==b['page'] and b['review'] and b[source+'_match']=='True'
            assert a['delivered']==a['independent']==b['rendered']
    assert len(data('pages'))==47 and len(data('headings'))==41
    # The earlier unadjusted clean build differed on p.33. The final independent builds agree everywhere.
    assert [q['page'] for q in data('passes') if q['same']!='True']==['33']
    assert all(q['final']==p['rendered'] for q,p in zip(data('passes'),data('pages')))
    labs={r['label']:r for r in data('labels')}
    destinations={r['destination']:r['page'] for r in data('targets')}
    assert len(labs)==133 and len(destinations)==228
    changed={k:(r['legacy'],r['number']) for k,r in labs.items() if r['legacy']!=r['number']}
    assert changed=={'def:counting-current':('','5.3'),'def:liouville-current':('','5.4'),'lem:length-bound':('5.3','5.5'),'prop:angular':('5.4','5.6')}
    assert labs['def:currents']['page']==labs['def:counting-current']['page']==labs['fig:endpoints']['page']=='34'
    assert labs['def:liouville-current']['page']=='36'
    assert data('anchor')[-1]['ok']=='True'
    for k,r in labs.items():
        assert destinations[r['destination']]==r['page'],k
    refs=data('references')
    assert len(refs)==265
    for r in refs:
        t=labs[r['target']]
        assert (t['number'],t['page'],t['destination'])==(r['number'],r['page'],r['dest'])
    bib={q['key']:q['number'] for q in data('bibliography')}
    assert len(bib)==41 and len(data('citations'))==68 and bib['BonahonCurrents']=='6'
    for v in data('citations'):
        assert bib[v['key']]==v['number']
    assert len(data('links'))==396
    for row in data('links'):
        if row['kind']!='外链':
            assert destinations[row['destination']]==row['target_page']
    report=obj(F/'report-check.json')
    assert report['pages']==len(report['outline'])==5 and not report['warnings'] and report['all_files_listed']
    assert len(report['links'])==4 and read(N/'checks/report.log').count('Warning')==0
def verify_reader():
    qa=obj(N/'checks/reader/reader-qa.json')
    assert digest(F/'review.html')==qa['sha256'] and not qa['errors'] and not qa['requests']
    page=read(F/'review.html')
    dataset=json.loads(page.split('<script id="dataset" type="application/json">',1)[1].split('</script>',1)[0])
    assert len(dataset['heads'])==9 and len(dataset['rows'])==len(data('reading-index'))==44
    assert len(dataset['docs'])==10 and page.count('<details>')==12
    for k,v in dataset['docs'].items():
        assert sha(base64.b64decode(v.split(',',1)[1],validate=True))==qa['downloads'][k]
    for n,row in enumerate(dataset['rows'],1):
        assert int(row['id'])==n
        for key,d,t in [('old',S,'before'),('new',R,'after')]:
            lines=read(d/row['source']).splitlines()
            a=row[key+'_lines'].split('–')
            assert '\n'.join(lines[int(a[0])-1:int(a[-1])])==row[key],n
            for p,lo,hi in row[t]:
                assert str(p) in dataset['views'][t] and 60<lo<hi<730
    assert qa['views']['problems']==[] and len(qa['screens'])==26
def run():
    parser=argparse.ArgumentParser(description='校验计数流修订稿、历史稿和本地审阅包。')
    parser.add_argument('--compare',type=Path,help='另行核对指定的 TeX 文件夹或源码 ZIP。只读。')
    args=parser.parse_args()
    pub=obj(F/'published.json')
    old,new=hashes(S),hashes(R)
    changed=verify_sources(old,new,pub)
    verify_units(old,new,changed)
    verify_notation()
    verify_evidence(pub)
    verify_reader()
    manifest=N/'DELIVERY.sha256'
    inventory=check_manifest(manifest)
    assert {'verify.py','final/review.html','final/source.zip','final/main.pdf','base/main.pdf','final/report.pdf','units.csv','assets.csv'}<=inventory
    if (N/'SHA256SUMS').exists():
        assert 'final/review-package.zip' in check_manifest(N/'SHA256SUMS')
    print('本地审阅材料校验通过。清单共 %d 项。'%len(inventory))
    if args.compare:
        ext=args.compare.resolve()
        if ext.is_dir():
            other=hashes(ext)
        elif ext.is_file() and zipfile.is_zipfile(ext):
            other=archive(ext)
        else:
            raise SystemExit('未找到待比较目录或源码包。')
        changed_elsewhere=sorted(k for k in set(new)|set(other) if new.get(k)!=other.get(k))
        if changed_elsewhere:
            raise SystemExit('发现与交付版不同的文件。请保留现状并另行核对。\n'+'\n'.join(changed_elsewhere))
        print('外部稿件与定稿 60 份 TeX 逐字节一致。')
    print('PASS 0da7531 · 47 页 · 21 项记号 · 44 组对照 · 133 个标签 · 396 处链接')
if __name__=='__main__':
    run()

