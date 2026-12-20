"""Read-only verification for the notation revision. Python 3.9+, standard library only."""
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
for folder,tree,order,expected in [(B,old,seq0,57),(F,new,seq,58)]:
    inv=read(folder/'inputs.csv')
    assert len(tree)==len(order)==expected and order==[r['file'] for r in inv]
    assert tree==packed(folder/'source.zip')=={r['file']:r['sha256'] for r in inv}
    assert aux_digest(folder)==aux_digest(folder,'stable')
assert [s for s in seq if s in old]==seq0 and len(delta(old,new))==21
assert text(B/'head.txt').splitlines()[:2]==[pub['baseline'],git_tree(S)]
assert pub['pre_push_main']==pub['baseline']==audit['baseline']
assert pub['pushed']==pub['post_push_main']==pub['fresh_clone_commit']=='ff02169c1362c39c6de66f771c39f9b73adce33c'
assert git_tree(R)==pub['prepared_tree']==pub['fresh_clone_tree']
assert text(F/'source-commit.txt').splitlines()[:3]==[pub['pushed'],pub['prepared_tree'],pub['baseline']]
assert pub['delivery_pdf_sha256']==audit['pdf_sha256']==filehash(F/'main.pdf')
assert pub['published_source_zip_sha256']==audit['source_sha256']==filehash(F/'source.zip')
assert pub['other_tracked_files']==0 and pub['tracked_tex_files']==audit['source_files']==58
assert filehash(root/'STYLE.md')==audit['style_sha256']
assert not any(audit[k] for k in ('missing_labels','unresolved_destinations','inconsistent_page_numbers','final_warnings'))
assert logcheck(B)==audit['base_pages']==41 and logcheck(F)==pub['matched_rendered_pages']==audit['pages']==42
assert all(old[k]==new[k] for k in seq if k in ('main.tex','macros.tex','references.tex') or k.endswith('/index.tex') or k.startswith('sections/01-'))
assert len([x for x in seq if x.endswith('/index.tex')])==7
assert r'\label{sec:conclusion}' in doc and doc.count(r'\reviewed')==2 and r'\reviewmarksfalse' in doc
assert re.findall(r'\\label\{([^}]+)\}\s*\\reviewed\b',doc)==['cor:negative']
assert doc.count('(Fully AI-generated)')==2 and not re.search(r'\b[UA]\d{3}\b',doc)
assert len(table('remote-files'))==58
for r in table('remote-files'):
    assert all(value==new[r['file']] for k,value in r.items() if k.endswith('_sha256')) and old.get(r['file'],'')==r['baseline']
print('Baseline and published Git content trees match. Checked all 58 TeX inputs.')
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
    print('Comparison matched all 58 TeX files.')

units={v['id']:v for v in read('units.csv')}
art={v['id']:v for v in read('assets.csv')}
assert list(units)==['U%03d'%i for i in range(1,26)]
assert list(art)==['A%03d'%i for i in range(1,26)]
assert Counter(r['status'] for r in units.values())==audit['status']=={'checked':17,'unchanged-checked':8}
assert Counter(r['status'] for r in art.values())=={'checked':4,'unchanged-checked':19,'candidate':2}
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
assert parts==table('paragraphs') and len(parts)==280 and len({(r['unit'],r['old_paragraph']) for r in parts if r['old_paragraph']})==274
assert [r for r in parts if r['comparison']!='逐字保留']==table('changed-paragraphs') and len(table('changed-paragraphs'))==48
for key,a in art.items():
    name=a['source']
    if a['status']=='candidate':
        assert key in ('A018','A024') and name not in new and filehash(root/name)==a['sha256']
        assert all((root/a[p]).is_file() for p in ('preview_pdf','preview_tex'))
        continue
    owners[a['unit']].add(name)
    assert a['sha256']==new[name] and a['host_file']==units[a['unit']]['source']
    assert r'\input{'+name[:-4]+'}' in span(R/a['host_file'],a['input_at'])
    assert int(a['final_page']) in range(1,43)
assert sum(bool(a['number']) for a in art.values())==doc.count(r'\begin{figure}')==19
assert sum(a['kind']=='display' for a in art.values())==4 and doc.count(r'\begin{tikzpicture}')==23
assert art['A025']['unit']=='U012' and art['A025']['final_page']=='18'
assert {n for n in seq if n.startswith('figures/')}=={a['source'] for a in art.values() if a['status']!='candidate'}
# Reapply each source hunk in memory, starting at the end of its file.
hunks=defaultdict(list)
for r in table('changes'):hunks[r['file']].append(r)
assert len(table('changes'))==68 and sorted(hunks)==delta(old,new)
for name,group in hunks.items():
    src=text(S/name).splitlines(keepends=True) if name in old else []
    dst=text(R/name).splitlines(keepends=True)
    for r in reversed(group):
        a,b=int(r['start_old'])-1,int(r['count_old'])
        c,d=int(r['start_new'])-1,int(r['count_new'])
        assert ''.join(src[a:a+b])==r['before'] and ''.join(dst[c:c+d])==r['after'],name
        src[a:a+b]=r['after'].splitlines(keepends=True)
    assert src==dst,name
state=old
checks=table('checkpoints')
assert [x['unit'] for x in checks]==list(units)[3:]+list(units)[:3]+['U004','U005']
assert endpoints(B)==endpoints(F) and len(endpoints(B))==127
for i,r in enumerate(checks,1):
    d=(root/r['review']).parent
    u=r['unit']
    summary=obj(d/'check.json')
    snap=packed(d/'source.zip')
    assert int(r['order'])==i and (d/'review.md').is_file()
    assert summary['tree']==snap and u==summary['unit']
    assert delta(state,snap)==r['files_changed'].split() and set(delta(state,snap))<=owners[u],(i,u)
    assert snap[units[u]['source']]==r['tex_sha256']
    assert summary['style']==audit['style_sha256']==r['style_sha256']
    assert filehash(d/'source.zip')==r['snapshot_sha256']
    assert filehash(d/'main.pdf')==r['snapshot_pdf_sha256']==summary['main']
    assert not summary['warnings'] and not r['warnings'] and logcheck(d) in (41,42)
    assert aux_digest(d)==summary['stable'] and endpoints(d)==endpoints(B)
    if r['version']=='验收':
        assert r['status']==units[u]['status'] and all(snap[n]==new[n] for n in owners[u])
    else:assert i in (1,2)
    state=snap
assert state==new
print('Replayed 68 changes in 21 files. Checked 25 units, 27 snapshots, 280 text blocks and 25 assets.')

labels=auxiliary(F)
base_labels=auxiliary(B)
targets={r['destination']:r['page'] for r in table('targets')}
assert len(targets)==pub['matched_named_destinations']==212 and len(table('headings'))==39
assert sorted(labels)==sorted(re.findall(r'\\label\{([^}]+)\}',doc))==sorted(x['label'] for x in table('labels'))
for r in table('labels'):
    k=r['label']
    assert base_labels[k]==(r['legacy'],r['oldpage'],r['destination'])
    assert labels[k]==(r['number'],r['page'],r['destination']) and targets[r['destination']]==r['page'],k
assert sum(base_labels[k][1]!=labels[k][1] for k in labels)==68
assert len(table('links'))==pub['matched_link_regions']==349
for r in table('links'):
    if r['kind']!='外链':assert targets[r['destination']]==r['target_page']
assert len(table('references'))==219 and all(r['target'] in labels for r in table('references'))
assert {r['key'] for r in table('literature')}=={r['key'] for r in table('citations')}
assert len(table('literature'))==40 and len(table('citations'))==68
for pattern in (r'\\cite(?:\s*\[[^]]*\])?\s*\{[^}]+\}',r'\\(?:begin|end)\{(?:theorem|lemma|corollary|definition|proposition|remark|proof|figure|equation)\}'):
    matches=lambda d:[' '.join(x.split()) for x in re.findall(pattern,d)]
    assert matches(doc0)==matches(doc)
for name,total,exact in [('statements',36,27),('equations',26,24)]:
    rows=table(name)
    assert len(rows)==total and sum(r['original']==r['final'] for r in rows)==exact
    for r in rows:
        assert r['original'] in text(S/units[r['unit']]['source']) and r['final'] in text(R/units[r['unit']]['source']),(name,r['label'])
        if r['label']:assert labels[r['label']][:2]==(r['number'],r['page'])
assert all(r['original']==r['final'] and r['kind']=='theorem' for r in table('statements')[:4])
assert {r['label'] for r in table('equations') if r['original']!=r['final']}=={'eq:birkhoff','eq:length-variation'}
display=table('displays')
assert len(display)==114 and sum(x['action']=='逐字保留' for x in display)==96
assert len({(r['unit'],v) for r in display for v in r['old_groups'].split(',') if v})==108
for r in display:
    for col,tree,kind in [('original',S,'old'),('final',R,'new')]:
        locs=[x for x in r[kind+'_lines'].split('、') if x]
        raw='\n'.join(span(tree/r['file'],x) for x in locs)
        assert r[col] in re.sub(r'(?<!\\)%[^\n]*','',raw),(r['unit'],r['new_group'],kind)
versions={'基线':S,'定稿':R}
inline=table('inline')
assert Counter(r['version'] for r in inline)=={'基线':1810,'定稿':1867}
for r in inline:
    assert r['tex'] in span(versions[r['version']]/r['file'],r['start']+'–'+r['end']),(r['unit'],r['start'])
syms=table('notation')
assert [r for r in syms if r['tex'] in ('_*',r'_\#')]==table('subscripts')
assert Counter(r['version'] for r in syms)=={'基线':120,'定稿':172}
for r in syms:
    line=span(versions[r['version']]/r['source'],r['line'])
    assert line==r['context'] and line[int(r['column'])-1:].startswith(r['tex']),r['source']
for d,v,want in [(doc0,'基线',[42,34,0]),(doc,'定稿',[19,49,38])]:
    for token,number in zip(['_*','^*',r'_\#'],want):
        assert d.count(token)==number==sum(r['version']==v and r['tex']==token for r in syms)
push=[r for r in syms if r['meaning'].startswith('测度前推')]
assert Counter(r['version'] for r in push)=={'基线':24,'定稿':38}
assert all(r['tex']==r'_\#' for r in push if r['version']=='定稿')
assert Counter(r['meaning'] for r in syms if r['version']=='定稿' and r['tex']=='_*')=={'参考度量下标':10,'角参数下标':6,'覆盖对合在 currents 上的作用':3}
print('Checked formulas, 292 symbol positions, 127 label identities, destinations, references and citations.')
for kind in ('remote','stock'):
    d=root/'checks'/kind
    assert aux_digest(d)==aux_digest(d,'stable')==pub['stable']==aux_digest(F)
    assert logcheck(d)==42 and filehash(d/'main.pdf')==pub['rebuild_pdf_sha256'][kind]
    match=table(kind+'-compare')
    assert len(match)==len(table('pages'))==42
    for i,(a,b) in enumerate(zip(match,table('pages')),1):
        assert str(i)==a['page']==b['page']
        assert a['delivered']==a['independent']==b['rendered']==filehash(F/'pages'/('page-%02d.png'%i))
        assert all(b[k]=='True' for k in ['cycle_match','remote_match','stock_match'])
assert len(table('report-inspection'))==5
for r in table('report-inspection'):
    assert filehash(root/'reports'/('page-'+r['page']+'.png'))==r['rendered'] and r['same_text_cjk']=='True'
html=text(F/'review.html')
payload=re.search(r'const rows=(\[.*?\]),syms=(\[.*?\]),units=(\{.*?\}),pdfs=(\{.*?\});\n',html)
assert payload
rows,idx,us,pdfs=[json.loads(x) for x in payload.groups()]
for k,path in [('old',B/'main.pdf'),('new',F/'main.pdf'),('rep',F/'report.pdf')]:
    assert base64.b64decode(pdfs[k],validate=True)==path.read_bytes()
assert list(us)==list(units) and [{k:v for k,v in q.items() if k!='unit'} for q in idx]==syms
assert len(rows)==len({r['id'] for r in rows})==298 and sum(r['changed'] for r in rows)==47
for r in rows:
    for i,(tree,k) in enumerate([(S,'old'),(R,'new')]):
        code=unescape(re.sub(r'</?mark>','',r['src'][i])).rstrip('\n')
        assert code==span(tree/r['file'],r[k]),(r['id'],k)
qa=obj(root/'checks/reader/reader-qa.json')
assert qa['errors']==qa['network']==[] and qa['checked_links']==len(idx) and sum(qa['groups'].values())==len(rows)
print('Verified all 42 rendered pages, 5 report pages, 3 embedded PDFs and 298 comparisons.')
print('PASS — ff02169. This checks the recorded files and evidence, not the truth of the mathematical results.')

