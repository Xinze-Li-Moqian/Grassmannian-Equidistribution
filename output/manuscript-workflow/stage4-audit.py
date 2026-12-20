from cycle import *
from pypdf import PdfReader
from collections import Counter,defaultdict
import xml.etree.ElementTree as ET
F=W/'final'
R=F/'source'
prev=W/'stage0'
seen=[]
doc=flat(R,seen=seen)
src=tex(R)
assert sorted(seen)==sorted(src) and len(src)==57
assert src==tex(L)=={r['file']:r['sha256'] for r in read('inputs',F)}
assert src['macros.tex']==tex(B)['macros.tex'] and src['references.tex']==tex(B)['references.tex']
assert all((F/f'main.{e}').read_bytes()==(F/f'stable.{e}').read_bytes() for e in ['aux','out','toc'])
wr=re.findall(r'^.*(?:Warning|[OU][^\n]*full \\[hv]box|Missing character|^!|^.*Error:).*$',(F/'main.log').read_text(),re.M)
assert not wr,wr
with zipfile.ZipFile(F/'source.zip') as z:
 assert {f:digest(z.read(f)) for f in z.namelist()}==src
assert not any(u['status'] not in ('checked','unchanged-checked') for u in U)
checkpoints()
vers=[]
for u in U:
 i=u['id']
 d=W/'units'/i
 assert digest((W/'STYLE.md').read_bytes())==(d/'style.sha256').read_text()
 for ext in ['aux','log','pdf','toc','out']: assert (d/('main.'+ext)).stat().st_size
 with zipfile.ZipFile(d/'source.zip') as z:
  assert set(z.namelist())==set(src)
  assert digest(z.read(u['actual_file']))==src[u['actual_file']]==u['verified_hash']
  for a in A:
   if a['unit']==i and a['proposed_file']:
    assert digest(z.read(a['actual_file']))==src[a['actual_file']]
 vers.append(dict(unit=i,status=u['status'],tex_sha256=u['verified_hash'],style_sha256=(d/'style.sha256').read_text(),unit_source_zip_sha256=digest((d/'source.zip').read_bytes()),main_pdf_sha256=digest((d/'main.pdf').read_bytes()),review=str((d/'review.md').relative_to(W))))
write('checkpoints',vers,F)
def clean(t):return re.sub(r'(?<!\\)%[^\n]*','',t)
s=clean(doc)
assert s.count(r'\reviewed')==2 and s.count(r'\reviewmarksfalse')==1 and not re.search(r'\breviewmarkstrue\b',s)
assert re.findall(r'\\label\{([^}]+)\}\s*\\reviewed\b',s)==['cor:negative']
assert len(re.findall(r'\(Fully AI-generated\)',s))==2
assert re.search(r'\\begingroup\s*\\definecolor\{IntroGreen\}\{HTML\}\{005A36\}\s*\\color\{IntroGreen\}\s*\\hypersetup\{allcolors=IntroGreen\}.*?Related work.*?Outline of the proof.*?\\par\\endgroup',s,re.S)
assert not re.search(r'\b[UA]\d{3}\b',s)
assert not re.search(r'\\(?:stepcounter|addtocounter|setcounter)\{(?:section|theorem|equation|figure)',s)
idx=[k for k in seen if k.endswith('index.tex')]
units=[i['actual_file'] for i in U]
assert [k for k in seen if k.startswith('sections/') and k not in idx]==units
assert len(idx)==7
for i,j in enumerate(idx,1):
 v=clean((R/j).read_text())
 assert v.count('\\section{')==1
 assert [k+'.tex' for k in re.findall(r'\\input\{(.*?)\}',v)]==[u['actual_file'] for u in U if u['index']==j]
 assert re.fullmatch(r'\s*\\section\{Further consequences and examples\}\\label\{sec:conclusion\}\s*(\\input\{[^}]+\}\s*){2}',v) if i==7 else True
assert re.findall(r'\\input\{(sections/[^}]+/index)\}',(R/'main.tex').read_text())==[x[:-4] for x in idx]
assert all((R/u['actual_file']).read_text().count(r'\subsection{')==(1 if '.' in u['location'] else 0) for u in U)
assert all((R/u['actual_file']).read_text().count(r'\subsubsection{')==int(u['subsubsections']) for u in U)
assert len(re.findall(r'\\begin\{figure\}',s))==19 and s.count(r'\begin{tikzpicture}')==22
assert sorted(a['actual_file'] for a in A if a['proposed_file'])==sorted(f for f in src if f.startswith('figures/'))
assert all('candidates/' not in f for f in src)
assert all(a['status']=='candidate' and digest((W/a['actual_file']).read_bytes())[:12]==a['snapshot_hash'] for a in A if not a['proposed_file'])
new=labels(F)
old=labels(prev)
aux=(F/'main.aux').read_text()
dests={m[1]:m[2] for m in re.finditer(r'^\\newlabel\{([^{}]+)\}\{\{.*?\}\{\d+\}\{.*\}\{([^{}]+)\}\{\}\}',aux,re.M)}
assert set(old)<=set(new)==set(dests)
assert len(old)==114 and len(new)==127
labelslist=re.findall(r'\\label\{([^{}]+)\}',s)
assert sorted(labelslist)==sorted(new)
assert {k for k in old if old[k][0]!=new[k][0]}=={'lem:length-bound','prop:angular'}
assert new['sec:reduction-main']==new['sec:reduction-closing'] and new['def:admissible']==new['eq:conditions']
assert set(re.findall(r'\\(?:eq|page)?ref\{([^}]+)\}',s))<=set(new)
assert all(dests[k].startswith('equation.') for k in re.findall(r'\\eqref\{([^}]+)\}',s))
unitassets={a['actual_file']:a['unit'] for a in A}
unitfiles={u['actual_file']:u['id'] for u in U}
locs={}
citing=defaultdict(list)
refrows=[]
occurs=defaultdict(list)
owner=lambda f:unitfiles.get(f) or unitassets.get(f) or f
for f in seen:
 t=clean((R/f).read_text())
 for m in re.finditer(r'\\(label|ref|eqref|pageref)\{([^}]+)\}',t):
  key=m[2]; line=t.count('\n',0,m.start())+1
  if m[1]=='label':
   locs[key]=(owner(f),f,line)
  else:
   occurs[key].append(f'{owner(f)}@{line}')
   refrows.append(dict(source=f,line=line,cmd=m[1],target=key,number=new[key][0],page=new[key][1],dest=dests[key]))
 for m in re.finditer(r'\\cite(?:\s*\[([^]]*)\])?\s*\{([^}]+)\}',t):
  for k in m[2].split(','):citing[k].append((f,1+t.count('\n',0,m.start()),' '.join((m[1] or '').split())))
write('references',refrows,F)
biblist=re.findall(r'\\bibitem\{([^}]+)\}',s)
bibaux=dict(re.findall(r'^\\bibcite\{([^}]+)\}\{(\d+)\}',aux,re.M))
assert len(biblist)==40 and set(biblist)==set(citing)==set(bibaux)==set(re.findall(r'^\\citation\{([^}]+)\}',aux,re.M))
assert bibaux==dict(re.findall(r'^\\bibcite\{([^}]+)\}\{(\d+)\}',(prev/'main.aux').read_text(),re.M))
assert Counter(biblist).most_common(1)[0][1]==1
write('labels',[dict(label=k,owner=locs[k][0],tex=locs[k][1],line=locs[k][2],legacy=old.get(k,('',''))[0],oldpage=old.get(k,('',''))[1],number=new[k][0],page=new[k][1],change=('新增' if k not in old else ('顺延' if old[k][0]!=new[k][0] else '保留')),destination=dests[k],callers=' '.join(occurs[k])) for k in new],F)
allold={v['label']:v for v in read('statements',prev)}
envs=[]
def norm(t):
 t=re.sub(r'\\label\{[^{}]+\}','',t)
 t=re.sub(r'\\input\{figures/[^}]+\}',r'FIG',t)
 return ' '.join(t.split())
for u in U:
 t=(R/u['actual_file']).read_text()
 for m in re.finditer(r'\\begin\{(theorem|lemma|definition|proposition|corollary|remark|notation)\}.*?\\end\{\1\}',t,re.S):
  key=re.search(r'\\label\{([^}]+)\}',m[0])[1]
  orig=allold.get(key)
  if orig:
   assert orig['kind']==m[1] and orig['unit']==u['id']
   t0=orig['statement']
   status='逐字相同' if t0==m[0] else ('仅定位或排版' if norm(t0)==norm(m[0]) else '已复读')
  else:
   t0='';status='原文约定单列'
  envs.append(dict(unit=u['id'],kind=m[1],label=key,number=new[key][0],page=new[key][1],check=status,statement=m[0],previous=t0))
assert len(envs)==36 and {e['label'] for e in envs}==set(allold)|{'def:currents'}
assert len({dests[e['label']] for e in envs})==36
for e in envs[:4]:
 assert e['kind']=='theorem' and e['statement'].replace(r'\label{eq:closing}','')==e['previous']
write('statements',envs,F)
print('statements',Counter(e['check'] for e in envs),[e['label'] for e in envs if e['check']=='已复读'])
print('labels',len(new),'destinations',Counter(k.split('.')[0] for k in set(dests.values())))
bare=re.sub(r'\\cite(?:\s*\[[^]]*\])?\s*\{[^}]+\}','',s)
hardcoded=re.findall(r'(?i)\b(?:theorems?|sections?|lemmas?|propositions?|definitions?|equations?|remarks?|corollar(?:y|ies)|figures?)[~\s]+\d+(?:\.\d+)*|\(\d+\.\d+\)',bare)
assert hardcoded==['Corollary~4'],hardcoded
print('one external standalone reference',hardcoded)
r=PdfReader(F/'main.pdf')
nd=r.named_destinations
def target(obj):return r.get_destination_page_number(obj)+1
assert all(target(v) in range(1,len(r.pages)+1) for v in nd.values())
assert all(dests[k] in nd and target(nd[dests[k]])==int(new[k][1]) for k in new)
assert r.metadata.author=='Xinze Li and Yangyang Li'
assert r.metadata.title=='A C∞-closing lemma and equidistribution of closed geodesics on surfaces'
assert len(r.pages)==41
assert len(list((F/'pages').glob('page-*.png')))==len(r.pages)
def walk(nodes,level=1):
 for node in nodes:
  if isinstance(node,list):yield from walk(node,level+1)
  else:yield level,node.title,target(node),node['/Top']
def toc(d):
 a=[]
 for line in (d/'main.toc').read_text().splitlines():
  m=re.fullmatch(r'\\contentsline \{(.*?)\}\{\\toc\1 \{\}\{([^}]*)\}\{(.*)\}\}\{(\d+)\}\{([^}]*)\}%',line)
  assert m,line
  lev,no,t,p,key=m.groups()
  title=t.split(r'\hskip')[0].replace(r"\'e",'é').replace(r'\nonbreakingspace ',' ')
  title=re.sub(r'\\ref \{([^}]+)\}',lambda k:labels(d)[k[1]][0],title)
  a.append((lev.count('sub')+1,(no+'. ' if no else '')+title,int(p),key))
 return a
headings=toc(F)
assert [(j,t,k) for j,t,p,k in headings]==[(j,t,k) for j,t,p,k in toc(prev)]
outline=list(walk(r.outline))
assert [(j,t,p) for j,t,p,k in headings]==[(j,t,p) for j,t,p,k in outline]
assert all(target(nd[n])==p and nd[n]['/Top']==q for (j,t,p,n),(l,v,pg,q) in zip(headings,outline))
trail={b:[k for k in dests if dests[k]==b] for j,t,p,b in headings}
assert all(trail[b] for j,t,p,b in headings if t!='References')
write('headings',[dict(level=j,title=t,labels=' '.join(trail[k]),page=p,bookmark=k,top=q) for (j,t,p,k),(_,_,_,q) in zip(headings,outline)],F)
links=[]
for page_no,page in enumerate(r.pages,1):
 for ref in page.get('/Annots',[]):
  ob=ref.get_object()
  assert ob['/Subtype']=='/Link'
  rect=list(map(float,ob['/Rect']))
  assert 0<=rect[0]<rect[2]<=612 and 0<=rect[1]<rect[3]<=792,rect
  a=ob['/A']
  if a['/S']=='/GoTo':
   d=a['/D'];assert d in nd,d
   bound=target(nd[d]);ty='引用' if d.startswith('cite.') else '内部'
  else:
   assert a['/S']=='/URI' and a['/URI'].startswith('https://'),a
   d=a['/URI'];bound='';ty='外链'
  links.append(dict(page=page_no,source=' '.join(map(str,rect)),kind=ty,destination=d,target_page=bound))
write('links',links,F)
pdfref=set(x['destination'] for x in links if x['kind']!='外链')
assert {dests[k] for k in occurs if occurs[k]}<=pdfref
assert all('cite.'+k in pdfref and 'cite.'+k in nd for k in biblist)
assert next(k for k in ('section.1',) if k in pdfref)
assert all(any(x['page']==1 and x['destination']==b for x in links) for j,t,p,b in headings if j==1)
biblio=clean((R/'references.tex').read_text())
expected=[*re.findall(r'\\href\{(https://[^}#]+)\}',biblio)]
expected += ['https://doi.org/'+i for i in re.findall(r'\\doi\{([^}]+)\}',biblio)]
expected += ['https://arxiv.org/abs/'+i for i in re.findall(r'\\arxiv\{([^}]+)\}',biblio)]
pdfuri={x['destination'] for x in links if x['kind']=='外链'}
assert set(expected)==pdfuri,(set(expected)-pdfuri,pdfuri-set(expected))
write('citations',[dict(key=k,number=bibaux[k],page=target(nd['cite.'+k]),file=f,line=n,span=span) for k in biblist for f,n,span in citing[k]],F)
print('bookmarks',len(outline),'link areas',Counter(x['kind'] for x in links),'distinct external links',len(pdfuri),'ref commands',len(refrows),'citations',sum(map(len,citing.values())))
old_eq=re.findall(r'\\begin\{equation\}.*?\\end\{equation\}',flat(B),re.S)
cur_eq=re.findall(r'\\begin\{equation\}.*?\\end\{equation\}',doc,re.S)
assert len(old_eq)==len(cur_eq)==26
eqs=[]
for before,now in zip(old_eq,cur_eq):
 k=re.search(r'\\label\{([^}]+)\}',now)[1]
 assert k=='eq:closing' or k in before
 eqs.append(dict(label=k,number=new[k][0],page=new[k][1],same=norm(before)==norm(now),original=before,final=now))
 if not eqs[-1]['same']:print(k,'change',before,now)
write('equations',eqs,F)
assert len(new)==len(set(dests.values()))+2
box=[]
raw=(F/'bbox.html').read_text()
# Some large math delimiters yield XML-invalid control characters in Poppler's text layer.
# Retain their full bounding boxes and the unmodified extraction on disk.
tree=ET.fromstring(re.sub(r'[\x00-\x08\x0b\x0c\x0e-\x1f]','\ufffd',raw))
for p,pg in enumerate(tree.findall('.//{*}page'),1):
 words=pg.findall('.//{*}word')
 assert all('??' not in (w.text or '') for w in words)
 left=min(float(w.get('xMin')) for w in words);right=max(float(w.get('xMax')) for w in words)
 top=min(float(w.get('yMin')) for w in words);bottom=max(float(w.get('yMax')) for w in words)
 assert 0<left<right<612 and 0<top<bottom<792
 box.append(dict(page=p,words=len(words),xmin=left,xmax=right,ymin=top,ymax=bottom,sha256=digest((F/f'pages/page-{p:02}.png').read_bytes())))
assert len(box)==len(r.pages)
write('page-metrics',box,F)
print('bbox',min(x['xmin'] for x in box),max(x['xmax'] for x in box),[(x['page'],x['xmin'],x['xmax']) for x in box if x['xmin']<79 or x['xmax']>533])
print('types',Counter(e['kind'] for e in envs))
summary=dict(pages=len(r.pages),source_sha256=digest((F/'source.zip').read_bytes()),pdf_sha256=digest((F/'main.pdf').read_bytes()),source_files=len(src),sections=len(idx),units=len(U),formal_environments=Counter(e['kind'] for e in envs),formal_comparison=Counter(e['check'] for e in envs),numbered_equations=len(eqs),equations_unchanged=sum(int(i['same']) for i in eqs),figures=19,displays=3,previews=2,original_labels=len(old),new_labels=len(new)-len(old),labels=len(new),references=len(refrows),bookmarks=len(outline),named_destinations=len(nd),annotations=Counter(x['kind'] for x in links),external_urls=len(pdfuri),bibitems=len(biblist),citations=sum(map(len,citing.values())),final_warnings=wr,missing_labels=[],unresolved_destinations=[],inconsistent_page_numbers=[],stable_aux_toc_out=True)
(F/'audit.json').write_text(json.dumps(summary,ensure_ascii=False,indent=2)+'\n')

