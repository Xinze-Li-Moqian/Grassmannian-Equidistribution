"""Read-only verification for the manuscript and Kupka-Smale figure. Python 3.9+, standard library only."""
import base64, csv, hashlib, json, re, sys, zipfile
from collections import Counter, defaultdict
from pathlib import Path, PurePosixPath
from html import unescape
if not __debug__:
    raise SystemExit("Please run without -O")
if len(sys.argv) not in (1,3) or (len(sys.argv)==3 and sys.argv[1]!='--compare'):
    raise SystemExit("Usage: python3 verify.py [--compare /path/to/tex-directory]")
root=Path(__file__).resolve().parent
B=root/'base'
F=root/'final'
S=B/'source'
R=F/'source'
def text(p):return p.read_text(encoding='utf-8')
def filehash(p):return digest(p.read_bytes())
def digest(data):return hashlib.sha256(data).hexdigest()
def read(p):
    with (root/p).open(encoding='utf-8-sig',newline='') as f:
        return list(csv.DictReader(f))
def table(name):return read(F/(name+'.csv'))
def legal(s):
    p=PurePosixPath(s)
    return bool(s) and not p.is_absolute() and '..' not in p.parts and '\\' not in s and ':' not in s and p.as_posix()==s
def obj(p):return json.loads(text(p))
def delta(a,b):return sorted(n for n in set(a)|set(b) if a.get(n)!=b.get(n))
def inventory(d):
    if not d.is_dir() or not (d/'main.tex').is_file():
        raise SystemExit('Expected the directory containing main.tex: '+str(d))
    return {p.relative_to(d).as_posix():filehash(p) for p in sorted(d.rglob('*.tex')) if p.is_file()}
def packed(p):
    with zipfile.ZipFile(p) as z:
        names=[e.filename for e in z.infolist() if not e.is_dir()]
        assert len(set(names))==len(names) and all(legal(n) and n.endswith('.tex') for n in names),p
        return {n:digest(z.read(n)) for n in names}
def source(d):
    seen=[]
    def expand(n):
        assert legal(n) and n not in seen,n
        seen.append(n)
        return re.sub(r'\\input\{([^}]+)\}%?\n?',lambda m:expand(m[1]+'.tex'),text(d/n))
    return re.sub(r'(?<!\\)%[^\n]*','',expand('main.tex')),seen
def git_tree(d):
    # Reconstruct the content tree without Git metadata or a connection to a remote.
    def oid(kind,content):
        return hashlib.sha1(kind+b' '+str(len(content)).encode()+b'\0'+content).digest()
    def subtree(path):
        contents=[]
        for q in path.iterdir():
            if q.is_dir():
                raw=subtree(q)
                if not raw:continue
                sort,mode,ref='/',b'40000',oid(b'tree',raw)
            elif q.suffix=='.tex':
                sort,mode,ref='',b'100644',oid(b'blob',q.read_bytes())
            else:continue
            contents.append(((q.name+sort).encode(),mode+b' '+q.name.encode()+b'\0'+ref))
        return b''.join(val for _,val in sorted(contents))
    return oid(b'tree',subtree(d)).hex()
def logcheck(d):
    s=text(d/'main.log')
    assert not re.search(r'Warning|(?:Under|Over)full \\[hv]box|Missing character|^!|Error:',s,re.M),d
    m=re.search(r'Output written on .*?main.pdf \((\d+) pages?, (\d+) bytes\)',s.replace('\n',' '))
    assert m and int(m[2])==(d/'main.pdf').stat().st_size,d
    return int(m[1])
def auxiliary(d):
    result={}
    for line in text(d/'main.aux').splitlines():
        if not line.startswith(r'\newlabel{') or line.startswith(r'\newlabel{tocindent'):continue
        m=re.fullmatch(r'\\newlabel\{([^}]+)\}\{\{(.+?)\}\{(\d+)\}\{.*\}\{([^}]+)\}\{\}\}',line)
        assert m and m[1] not in result,line
        result[m[1]]=(m[2],m[3],m[4])
    return result
def endpoints(d):return {k:(v[0],v[2]) for k,v in auxiliary(d).items()}
def aux_digest(d,prefix='main'):
    return {e:filehash(d/(prefix+'.'+e)) for e in ('aux','toc','out')}
def span(path,nums):
    if not nums:return ''
    values=[int(x) for x in nums.split('–')]
    assert 1<=values[0]<=values[-1]
    return '\n'.join(text(path).splitlines()[values[0]-1:values[-1]])
manifest=root/'CHECKSUMS.sha256'
if manifest.exists():
    entries={}
    for line in text(manifest).splitlines():
        key,name=line.split('  ',1)
        assert legal(name) and name not in entries and (root/name).resolve().is_relative_to(root),name
        assert (root/name).is_file() and key==filehash(root/name),('changed or missing',name)
        entries[name]=key
    assert {'verify.py','STYLE.md','final/source.zip','final/main.pdf','final/report.pdf','final/review.html'}<=set(entries)
    print('Checksum manifest matches',len(entries),'files')
audit=obj(F/'audit.json')
pub=obj(F/'published.json')
old,new=inventory(S),inventory(R)
doc0,seq0=source(S)
doc,seq=source(R)
for folder,tree,order,expected in [(B,old,seq0,59),(F,new,seq,60)]:
    inv=read(folder/'inputs.csv')
    assert len(tree)==len(order)==expected and order==[r['file'] for r in inv]
    assert tree==packed(folder/'source.zip')=={r['file']:r['sha256'] for r in inv}
    assert aux_digest(folder)==aux_digest(folder,'stable')
assert [s for s in seq if s in old]==seq0 and len(delta(old,new))==2
assert text(B/'revision.txt').splitlines()[:2]==[pub['baseline'],git_tree(S)]
assert pub['pre_push_main']==pub['baseline']==audit['baseline']
assert pub['pushed']==pub['post_push_main']==pub['fresh_clone_commit']=='cbf6b0318e77bf62c015f9714295289abba51386'
assert git_tree(R)==pub['prepared_tree']==pub['fresh_clone_tree']
assert text(F/'source-commit.txt').splitlines()[:3]==[pub['pushed'],pub['prepared_tree'],pub['baseline']]
assert pub['delivery_pdf_sha256']==audit['pdf_sha256']==filehash(F/'main.pdf')
assert pub['published_source_zip_sha256']==audit['source_sha256']==filehash(F/'source.zip')
assert pub['other_tracked_files']==0 and pub['tracked_tex_files']==audit['source_files']==60
assert filehash(root/'STYLE.md')==audit['style_sha256']
assert not any(audit[k] for k in ('missing_labels','unresolved_destinations','inconsistent_page_numbers','final_warnings'))
assert logcheck(B)==audit['base_pages']==43 and logcheck(F)==pub['matched_rendered_pages']==audit['pages']==43
assert all(old[k]==new[k] for k in seq if k in ('main.tex','macros.tex','references.tex') or k.endswith('/index.tex') or k.startswith('sections/01-'))
assert len([x for x in seq if x.endswith('/index.tex')])==7
assert r'\label{sec:conclusion}' in doc and doc.count(r'\reviewed')==2 and r'\reviewmarksfalse' in doc
assert re.findall(r'\\label\{([^}]+)\}\s*\\reviewed\b',doc)==['cor:negative']
assert doc.count('(Fully AI-generated)')==2 and not re.search(r'\b[UA]\d{3}\b',doc)

X=root/'before';P=X/'source';original=inventory(P)
orig,seq_first=source(P)
assert original==packed(X/'source.zip')=={r['file']:r['sha256'] for r in read(X/'inputs.csv')}
assert len(original)==len(seq_first)==57 and git_tree(P)==text(X/'head.txt').splitlines()[1]
intermediate=text(X/'notation-revision.txt').splitlines()
assert text(X/'head.txt').splitlines()[0]==intermediate[2] and intermediate[0]==text(B/'revision.txt').splitlines()[2]
assert len(packed(X/'notation-source.zip'))==58 and packed(X/'notation-source.zip')=={r['file']:r['sha256'] for r in read(X/'notation-inputs.csv')}
assert len(delta(packed(X/'notation-source.zip'),old))==2
assert len(table('remote-files'))==60
for r in table('remote-files'):
    assert old.get(r['path'],'')==r['baseline']
    assert all(new[r['path']]==r[k] for k in ('prepared','published','installed','archived'))
assert len(delta(original,new))==23
print('Verified the original, notation and figure revisions and the 60 TeX inputs.')
if len(sys.argv)==3:
    other=inventory(Path(sys.argv[2]).expanduser().resolve())
    changed=delta(other,new)
    if changed:
        changes=set(changed)
        for s in changed:
            print('ADDED' if s not in new else 'MISSING' if s not in other else 'CHANGED',s)
        if changes.intersection({'main.tex','macros.tex','references.tex'}):
            print('Review all dependencies of the changed shared inputs.')
        for un in read('units.csv'):
            affected=[a['id'] for a in read('assets.csv') if a['unit']==un['id'] and a['source'] in changes]
            if affected or un['source'] in changes or un['index'] in changes:
                print('REVIEW',un['id'],un['anchor'],' '.join(affected))
        raise SystemExit('Comparison differs. Preserve these edits and recheck affected units before resuming.')
    print('Comparison matched all 60 TeX files.')

units={v['id']:v for v in read('units.csv')}
art={v['id']:v for v in read('assets.csv')}
assert list(units)==['U%03d'%i for i in range(1,26)]
assert list(art)==['A%03d'%i for i in range(1,28)]
assert Counter(r['status'] for r in units.values())==audit['status']=={'checked':1,'unchanged-checked':24}
assert Counter(r['status'] for r in art.values())=={'checked':1,'unchanged-checked':24,'candidate':2}
assert [u['source'] for u in units.values()]==[n for n in seq if n.startswith('sections/') and not n.endswith('/index.tex')]
owners={i:{v['source']} for i,v in units.items()}
parts=[]
for uid,u in units.items():
    name=u['source']
    assert u['release']==pub['pushed'][:7] and u['verified_hash']==new[name] and u['baseline_hash']==old[name]
    assert u['snapshot_hash']==new[name][:12] and int(u['end'])==len(text(R/name).splitlines())
    assert (root/u['evidence']).is_file() and u['status'] in ('checked','unchanged-checked')
    paragraphs=read(u['paragraphs'])
    assert len(paragraphs)==int(u['paragraph_count'])
    prev=set()
    for i,r in enumerate(paragraphs,1):
        assert r['unit']==uid and r['new_source']==name==r['old_source'] and int(r['new_paragraph'])==i
        assert span(R/name,r['new_lines'])==r['new_text'] and span(S/name,r['old_lines'])==r['old_text'],(uid,i)
        assert (r['old_text']==r['new_text'])==(r['comparison']=='逐字保留') and r['reason']
        if r['old_paragraph']:prev.add(int(r['old_paragraph']))
    assert prev==set(range(1,1+len(re.split(r'\n\s*\n',text(S/name).strip())))),uid
    parts+=paragraphs

assert parts==table('paragraphs-delta') and len(parts)==283
for col,path,count in [('-delta',S,3),('',P,55)]:
    t=table('paragraphs'+col)
    assert len(t)==283
    assert [v for v in t if v['comparison']!='逐字保留']==table('changed-paragraphs'+col)
    assert len(table('changed-paragraphs'+col))==count
    for v in t:
        assert v['old_text']==span(path/v['old_source'],v['old_lines'])
        assert v['new_text']==span(R/v['new_source'],v['new_lines'])
        assert (v['old_text']==v['new_text'])==(v['comparison']=='逐字保留')
for key,a in art.items():
    name=a['source']
    if a['status']=='candidate':
        assert key in ('A018','A024') and name not in new and filehash(root/name)==a['sha256']
        assert all((root/a[p]).is_file() for p in ('preview_pdf','preview_tex'))
        continue
    owners[a['unit']].add(name)
    assert a['sha256']==new[name] and a['host_file']==units[a['unit']]['source']
    assert r'\input{'+name[:-4]+'}' in span(R/a['host_file'],a['input_at'])
    assert int(a['final_page']) in range(1,44)
assert sum(bool(a['number']) for a in art.values())==doc.count(r'\begin{figure}')==21
assert sum(a['kind']=='display' for a in art.values())==4 and doc.count(r'\begin{tikzpicture}')==25
assert art['A025']['unit']=='U012' and art['A025']['final_page']=='18'
assert {n for n in seq if n.startswith('figures/')}=={a['source'] for a in art.values() if a['status']!='candidate'}

m=obj(F/'models.json')
assert m['file']==art['A026']['source'] and m['tikz_sha256']==new[m['file']]==old[m['file']]
assert m['figure_pdf_sha256']==filehash(F/'figure-9.pdf')
assert m['label']==art['A026']['label']=='fig:linear-return-models' and art['A026']['number']=='9'
assert m['figure']==9 and m['asset']=='A026' and m['unit']=='U012' and art['A026']['final_page']=='18'
g=obj(F/'geometry.json')
assert g['figure_pdf_sha256']==filehash(F/'figure-12.pdf')
assert g['figure']==12 and g['asset']=='A027' and g['unit']=='U014'
assert g['label']==art['A027']['label']=='fig:ks-transversality' and art['A027']['number']=='12'
assert art['A027']['final_page']=='23' and art['A027']['source']==g['model']
assert g['sha256']==new[g['model']]==filehash(root/'supplied/ks-plate.tex')
assert delta(old,new)==sorted([units['U014']['source'],g['model']])
assert g['embedded_raster_images']==0 and g['printed_words_matched']==113
assert max(g['max_text_origin_drift_bp'])<.04 and g['shared_rows']
assert g['report_pages']==g['report_bookmarks']==7
assert g['disjoint']['min_gap_bp']==11.5 and g['crossing']['slopes']==['24/59','-4/5']
assert g['crossing']['det']=='-8811' and g['tangency']['common_tangent']=='y=0'
from fractions import Fraction as Q
from math import comb
raw=text(R/g['model'])
disk=raw[raw.index(r'\newcommand{\ksDisk}'):raw.index('% Row headings')]
assert r'\foreach \xx/\kk in {181/0,279/1,377/2}' in raw
assert r'\foreach \yy in {88,0}' in raw and raw.count(r'\ksDisk{\kk}')==1
assert r'\node[km] at (0,0)' in disk and r'\ifnum#1>0' in disk and r'\clip (0,0) ellipse (39bp and 24bp)' in disk
for i,k in enumerate('abcdef'):
 x=(181,279,377)[i%3];y=51 if i<3 else -37
 assert r'\node[ktitle] at ('+str(x)+','+str(y)+') {('+k+')};' in raw
assert all(x in raw for x in [r'$W^u(\Gamma_2)$',r'$W^s(\Gamma_1)$',r'$W^u(\Gamma)$',r'$W^s(\Gamma)$'])
curves=[]
for name,line in re.findall(r'\\draw\[(ks|ku)\] ([^;]+);',disk):
 ctrl=[tuple(Q(f) for f in both) for both in re.findall(r'\(([-.0-9]+),([-.0-9]+)\)',line)]
 assert len(ctrl)==4 and all(ctrl[j][0]<ctrl[j+1][0] for j in range(3))
 def power(v):return [v[0],3*(v[1]-v[0]),3*(v[2]-2*v[1]+v[0]),v[3]-3*v[2]+3*v[1]-v[0]]
 def midpoint(v):return sum(Q(comb(3,j),8)*x for j,x in enumerate(v))
 def derivative(v):return sum(Q(3*comb(2,j),4)*(v[j+1]-v[j]) for j in range(3))
 xs,ys=zip(*ctrl)
 curves.append(dict(pair=len(curves)//2,branch=name,points=ctrl,mid=(midpoint(xs),midpoint(ys)),tangent=(derivative(xs),derivative(ys)),x=power(xs),y=power(ys)))
assert [q['branch'] for q in curves]==['ks','ku']*3
a,b,c,d,e,f=curves
assert a['y']==[-20,57,-57,0] and b['y']==[20,-57,57,0] and a['x']==b['x']
assert a['mid'][1]==-Q(23,4) and b['mid'][1]==Q(23,4)
assert all(q['mid']==(0,0) for q in [c,d,e,f])
for q,sign in ((c,1),(d,-1)):
 assert all(sign*(q['points'][i+1][1]-q['points'][i][1])>0 for i in range(3))
x1,y1=c['tangent'];x2,y2=d['tangent'];det=x1*y2-y1*x2
assert det==-8811 and y1/x1==Q(24,59) and y2/x2==Q(-4,5)
for q,sign in ((e,-1),(f,1)):
 assert q['tangent']==(84,0) and q['x']==[-42,84,0,0]
 assert [z*70 for z in q['y']]==[sign*v for v in (1764,-7056,7056,0)]
assert '(-36,0)--(36,0)' in disk
assert json.loads(json.dumps(curves,default=str))==g['curves']
host=units['U014']['source']
intro=('Figure~\\ref{fig:ks-transversality} illustrates the second\n'
       'condition on a transverse disk, both for distinct periodic\n'
       'orbits and for a single periodic orbit.')
withfig=text(R/host)
author=text(root/'supplied/figure.tex')
figure=author[author.index(r'\begin{figure}'):].strip().replace(r'\input{ks-plate}',r'\input{'+g['model'][:-4]+'}').replace('are disjoint.}',"are disjoint. Panel (e) shows the transverse homoclinic\nintersection required in Proposition~"+r'\ref{prop:analytic}.}')
extra=intro+'\n\n'+figure+'\n\n'
assert '\\end{definition}\n\n'+extra in withfig and withfig.count(extra)==1
for p in (r'\begin{samepage}',r'\end{samepage}'):
    assert withfig.count(p)==1
    withfig=withfig.replace(p,'')
assert withfig.replace(extra,'')==text(S/host)
assert len(re.findall(r'\\begin\{proof\}',doc))==audit['proofs_unchanged_except_pagination']==28
assert all(x in [(q['page'],q['destination'],q['target_page']) for q in table('links')] for x in [('23','figure.12','23'),('23','theorem.4.4','20')])
assert auxiliary(F)['def:kupka-smale'][:2]==('4.5','23')
assert auxiliary(F)['prop:analytic'][:2]==('4.4','20')
assert auxiliary(F)['fig:twist'][:2]==('13','24')
assert len(table('notation-delta'))==346
def tokens(v):
    return [(q['owner'],q['tex'],q['meaning']) for q in table('notation-delta') if q['version']==v]
assert tokens('基线')==tokens('定稿')
print('Checked the six panels from the supplied cubic curves, the original caption, links and proof text.')

assert m['v']==[27,10] and m['hyperbolic']['Av']==[13.5,20] and m['elliptic']['r_squared']==829
assert m['hyperbolic']['det']==m['elliptic']['det']==1 and m['embedded_raster_images']==0
assert max(m['max_text_origin_drift_bp'])<.02 and max(m['elliptic']['maximum_coordinate_rounding_bp'].values())<.001
assert not any(a['status']=='blocked' for a in list(units.values())+list(art.values()))
for col,base_dir,old_map,total in [('-delta',S,old,4),('',P,original,79)]:
    hunks=defaultdict(list)
    for r in table('changes'+col):hunks[r['file']].append(r)
    assert len(table('changes'+col))==total and sorted(hunks)==delta(old_map,new)
    for name,group in hunks.items():
        src=text(base_dir/name).splitlines(keepends=True) if name in old_map else []
        dst=text(R/name).splitlines(keepends=True)
        for r in reversed(group):
            a,b=int(r['start_old'])-1,int(r['count_old'])
            c,d=int(r['start_new'])-1,int(r['count_new'])
            assert ''.join(src[a:a+b])==r['before'] and ''.join(dst[c:c+d])==r['after'],name
            src[a:a+b]=r['after'].splitlines(keepends=True)
        assert src==dst,name

print('Checked the TeX differences, 25 units, 27 assets and 283 text blocks.')
labels=auxiliary(F)
base_labels=auxiliary(B)
targets={r['destination']:r['page'] for r in table('targets')}
assert len(targets)==pub['matched_named_destinations']==215 and len(table('headings'))==39
assert sorted(labels)==sorted(re.findall(r'\\label\{([^}]+)\}',doc))==sorted(x['label'] for x in table('labels'))
for r in table('labels'):
    k=r['label']
    if k in base_labels:
        assert base_labels[k][:2]==(r['legacy'],r['oldpage'])
        if k.startswith('fig:'):assert int(r['number'])==int(r['legacy'])+int(int(r['legacy'])>=12)
        else:assert base_labels[k][2]==r['destination'] and r['legacy']==r['number']
    else:assert k==g['label'] and r['number']=='12'
    assert labels[k]==(r['number'],r['page'],r['destination']) and targets[r['destination']]==r['page'],k
assert sum(base_labels[k][1]!=labels[k][1] for k in base_labels)==38
assert len(table('links'))==pub['matched_link_regions']==352
for r in table('links'):
    if r['kind']!='外链':assert targets[r['destination']]==r['target_page']
assert len(table('references'))==222 and all(r['target'] in labels for r in table('references'))
assert {r['key'] for r in table('literature')}=={r['key'] for r in table('citations')}
assert len(table('literature'))==40 and len(table('citations'))==68
for pattern in (r'\\cite(?:\s*\[[^]]*\])?\s*\{[^}]+\}',r'\\(?:begin|end)\{(?:theorem|lemma|corollary|definition|proposition|remark|proof|equation)\}'):
    matches=lambda d:[' '.join(x.split()) for x in re.findall(pattern,d)]
    assert matches(doc0)==matches(doc)
for name,total,exact in [('statements',36,36),('equations',26,26)]:
    rows=table(name)
    assert len(rows)==total and sum(r['original']==r['final'] for r in rows)==exact
    for r in rows:
        assert r['original'] in text(S/units[r['unit']]['source']) and r['final'] in text(R/units[r['unit']]['source']),(name,r['label'])
        if r['label']:assert labels[r['label']][:2]==(r['number'],r['page'])
assert all(r['original']==r['final'] and r['kind']=='theorem' for r in table('statements')[:4])
assert {r['label'] for r in table('notation-equations') if r['original']!=r['final']}=={'eq:birkhoff','eq:length-variation'}
display=table('displays')
assert len(display)==114 and sum(x['action']=='逐字保留' for x in display)==96
assert len({(r['unit'],v) for r in display for v in r['old_groups'].split(',') if v})==108
for r in display:
    for col,tree,kind in [('original',P,'old'),('final',R,'new')]:
        locs=[x for x in r[kind+'_lines'].split('、') if x]
        raw='\n'.join(span(tree/r['file'],x) for x in locs)
        assert r[col] in re.sub(r'(?<!\\)%[^\n]*','',raw),(r['unit'],r['new_group'],kind)
versions={'基线':P,'定稿':R}
inline=table('inline')
assert Counter(r['version'] for r in inline)=={'基线':1810,'定稿':1881}
for r in inline:
    assert r['tex'] in span(versions[r['version']]/r['file'],r['start']+'–'+r['end']),(r['unit'],r['start'])
syms=table('notation')
assert [r for r in syms if r['tex'] in ('_*',r'_\#')]==table('subscripts')
assert Counter(r['version'] for r in syms)=={'基线':120,'定稿':173}
for r in syms:
    line=span(versions[r['version']]/r['source'],r['line'])
    assert line==r['context'] and line[int(r['column'])-1:].startswith(r['tex']),r['source']
for d,v,want in [(orig,'基线',[42,34,0]),(doc,'定稿',[19,49,38])]:
    for token,number in zip(['_*','^*',r'_\#'],want):
        assert d.count(token)==number==sum(r['version']==v and r['tex']==token for r in syms)
push=[r for r in syms if r['meaning'].startswith('测度前推')]
assert Counter(r['version'] for r in push)=={'基线':24,'定稿':38}
assert all(r['tex']==r'_\#' for r in push if r['version']=='定稿')
assert Counter(r['meaning'] for r in syms if r['version']=='定稿' and r['tex']=='_*')=={'参考度量下标':10,'角参数下标':6,'覆盖对合在 currents 上的作用':3}
print('Checked formulas, 293 symbol positions, 129 labels, destinations, references and citations.')
for kind in ('remote','stock'):
    d=root/'checks'/kind
    assert aux_digest(d)==aux_digest(d,'stable')==pub['stable']==aux_digest(F)
    assert logcheck(d)==43 and filehash(d/'main.pdf')==pub['rebuild_pdf_sha256'][kind]
    match=table(kind+'-compare')
    assert len(match)==len(table('pages'))==43
    for i,(a,b) in enumerate(zip(match,table('pages')),1):
        assert str(i)==a['page']==b['page']
        assert a['delivered']==a['independent']==b['rendered']==filehash(F/'pages'/('page-%02d.png'%i))
        assert all(b[k]=='True' for k in ['remote_match','stock_match'])

assert len(table('report-inspection'))==7
for q in table('report-inspection'):
    assert q['rendered']==filehash(root/'reports'/('page-'+q['page']+'.png'))
assert set(labels)-set(base_labels)=={g['label']}
assert len(table('figures'))==21
assert [r['label'] for r in table('figures')]==list(dict.fromkeys(x['target'] for x in table('references') if x['target'].startswith('fig:')))
html=text(F/'review.html')
payload=re.search(r'const rows=(\[.*?\]),syms=(\[.*?\]),units=(\{.*?\}),pdfs=(\{.*?\});\n',html)
assert payload
rows,idx,us,pdfs=[json.loads(x) for x in payload.groups()]
for k,path in [('old',X/'main.pdf'),('fig',F/'figure-9.pdf'),('plate',F/'figure-12.pdf'),('new',F/'main.pdf'),('rep',F/'report.pdf')]:
    assert base64.b64decode(pdfs[k],validate=True)==path.read_bytes()
assert list(us)==list(units) and [{k:v for k,v in q.items() if k!='unit'} for q in idx]==syms
assert len(rows)==len({r['id'] for r in rows})==303 and sum(r['changed'] for r in rows)==56
for r in rows:
    for i,(tree,k) in enumerate([(P,'old'),(R,'new')]):
        code=unescape(re.sub(r'</?mark>','',r['src'][i])).rstrip('\n')
        assert code==span(tree/r['file'],r[k]),(r['id'],k)
qa=obj(root/'checks/reader/reader-qa.json')
assert qa['errors']==qa['network']==[] and qa['checked_links']==len(idx) and sum(qa['groups'].values())==len(rows)

assert len(rows)==qa['groups_total'] and qa['pdf_links']==22 and qa['verified_images']==5 and qa['changed_total']==56
assert all(qa[k][0]==qa[k][1] and not qa[k][2] for k in ('phone','desktop','narrow','local-phone','local-desktop'))
print('PASS cbf6b03. Verified 43 manuscript pages, seven report pages and five embedded PDFs.')
