"""Final read-back of source, cycle records, PDF, hyperlinks and typesetting."""
from paper import *
from pypdf import PdfReader
import xml.etree.ElementTree as ET
from difflib import SequenceMatcher
if not __debug__: raise RuntimeError('Run without -O.')
R=F/'source'
prev=B
src=tex(R)
doc,seen=expand(R)
orig,seen0=expand(S)
urows={r['id']:r for r in table(N/'units.csv')}
arows={r['id']:r for r in table(N/'assets.csv')}
assert list(urows)==list(us) and list(arows)==list(assets)
assert h(W/'STYLE.md')==h(N/'STYLE.md')
assert len(src)==58 and src==inz(F/'source.zip')==tex(L) and source0==inz(B/'source.zip')
assert [f for f in seen if f!=contact]==seen0 and seen.count(contact)==1
assert diff(src,source0)<=set.union(*(allowed(k) for k in us))
assert len(diff(src,source0))==21
assert not warnings(F)
for ext in ['toc','out','aux']:
 assert h(F/('main.'+ext))==h(F/('stable.'+ext))==h(C/('main.'+ext))
assert h(F/'text.txt')==h(C/'text.txt')
save(F/'inputs.csv',files(R))
checkpoints=[]
state=source0
hist=N/'checks/history'
initial={x['id']:x for x in table(hist/'units.csv')}
rechecked=['U004','U005']
for run,i in enumerate(order+rechecked):
 prior=i in rechecked and run<len(order)
 p=hist/i if prior else N/'units'/i
 q=initial[i] if prior else urows[i]
 x=json.loads((p/'check.json').read_text())
 snapshot=inz(p/'source.zip')
 assert snapshot==x['tree'] and x['unit']==i
 changes=diff(snapshot,state)
 assert changes<=allowed(i),(i,changes)
 assert q['status']==('checked' if changes else 'unchanged-checked')
 if not prior:assert all(snapshot[f]==src[f] for f in allowed(i))
 assert q['verified_hash']==snapshot[q['source']] and q['baseline_hash']==source0[q['source']]
 assert x['style']==h(N/'STYLE.md') and x['main']==h(p/'main.pdf')
 assert x['warnings']==warnings(p)
 assert all('Underfull \\vbox' in r for r in x['warnings'])
 assert x['stable']=={k:h(p/('main.'+k)) for k in ('aux','toc','out')}
 assert {k:(v['number'],v['dest']) for k,v in labels(p).items()}=={k:(v['number'],v['dest']) for k,v in labels(B).items()}
 checkpoints.append(dict(order=len(checkpoints)+1,unit=i,version='初核留档' if prior else '验收',status=q['status'],files_changed=' '.join(sorted(changes)),style_sha256=x['style'],tex_sha256=q['verified_hash'],snapshot_sha256=h(p/'source.zip'),snapshot_pdf_sha256=x['main'],last_runs=x['pass_count'],warnings=' '.join(x['warnings']),review=(p/'review.md').relative_to(N).as_posix()))
 state=snapshot
assert state==src
save(F/'checkpoints.csv',checkpoints)
idx=[i for i in seen if i.endswith('/index.tex')]
assert [q['source'] for q in us.values()]==[i for i in seen if i.startswith('sections/') and i not in idx]
assert len(idx)==7 and all(src[f]==source0[f] for f in idx+['main.tex','macros.tex','references.tex'])
for p in idx:
 t=(R/p).read_text()
 assert t.count(r'\section{')==1
 assert [v+'.tex' for v in re.findall(r'\\input\{([^}]+)\}',t)]==[q['source'] for q in us.values() if q['index']==p]
assert r'\label{sec:conclusion}' in (R/idx[-1]).read_text()
assert all((R/v['source']).read_text().count(r'\subsubsection{')==int(v['subsubsections']) for v in us.values())
assert all(src[f]==source0[f] for f in seen if f.startswith('sections/01'))
for k,a in arows.items():
 f=a['source']
 if a['status']=='candidate':
  assert k in ('A018','A024') and f not in src and h(W/f)==a['sha256']
 else:
  assert src[f]==a['sha256']
  assert a['status']==('checked' if src[f]!=source0.get(f) else 'unchanged-checked')
  line=(R/a['host_file']).read_text().splitlines()[int(a['input_at'])-1]
  assert r'\input{'+f[:-4]+'}' in line
  assert a['host_file']==us[a['unit']]['source']
assert {v['source'] for v in arows.values() if v['status']!='candidate'}=={k for k in seen if k.startswith('figures/')}
assert doc.count(r'\begin{figure}')==19 and doc.count(r'\begin{tikzpicture}')==23
def clean(t):return re.sub(r'(?<!\\)%[^\n]*','',t)
s,s0=clean(doc),clean(orig)
assert s.count(r'\reviewed')==2 and s.count(r'\reviewmarksfalse')==1
assert re.findall(r'\\label\{([^}]+)\}\s*\\reviewed\b',s)==['cor:negative']
assert s.count('(Fully AI-generated)')==2 and r'\definecolor{IntroGreen}{HTML}{005A36}' in s
assert not re.search(r'\b[UA]\d{3}\b',s)
assert not re.search(r'\\(?:stepcounter|addtocounter|setcounter)\{(?:section|theorem|equation|figure)',s)
aux=(F/'main.aux').read_text()
old,new=labels(B),labels(F)
assert set(new)==set(old) and len(new)==127
assert sorted(re.findall(r'\\label\{([^}]+)\}',s))==sorted(new)
for pattern in (r'\\(?:label|(?:eq|page)?ref)\{[^}]+\}',r'\\cite(?:\s*\[[^]]*\])?\s*\{[^}]+\}', r'\\(?:begin|end)\{(?:theorem|lemma|corollary|definition|proposition|remark|notation|proof|figure|equation)\}'):
 matches=lambda t:[' '.join(v.split()) for v in re.findall(pattern,t)]
 # The proof of orbital projection now cites (1.3) at the application to the two atoms.
 if 'label' in pattern:
  newrefs=matches(s)
  basepos=matches(s0).index(r'\label{eq:area-projection}')+2
  assert newrefs.pop(basepos)==r'\eqref{eq:orbital}' and newrefs==matches(s0)
 else:assert matches(s0)==matches(s),pattern
dests={k:v['dest'] for k,v in new.items()}
assert all((v['number'],v['dest'])==(old[k]['number'],old[k]['dest']) for k,v in new.items())
assert len(set(dests.values()))==125 and new['sec:reduction-main']==new['sec:reduction-closing'] and new['def:admissible']==new['eq:conditions']
assert all(dests[k].startswith('equation.') for k in re.findall(r'\\eqref\{([^}]+)\}',s))
unitfiles={q['source']:k for k,q in us.items()}
unitassets={q['source']:q['unit'] for q in arows.values()}
def owner(f):return unitfiles.get(f) or unitassets.get(f) or f
occurs=defaultdict(list)
locs={}
refrows=[]
citing=defaultdict(list)
for f in seen:
 t=clean((R/f).read_text())
 for m in re.finditer(r'\\(label|ref|eqref|pageref)\{([^}]+)\}',t):
  key=m[2];line=t.count('\n',0,m.start())+1
  if m[1]=='label':
   locs[key]=(owner(f),f,line)
  else:
   occurs[key].append(f'{owner(f)}@{line}')
   refrows.append(dict(source=f,owner=owner(f),line=line,cmd=m[1],target=key,number=new[key]['number'],page=new[key]['page'],dest=dests[key]))
 for m in re.finditer(r'\\cite(?:\s*\[([^]]*)\])?\s*\{([^}]+)\}',t):
  for key in m[2].split(','):citing[key].append((f,1+t.count('\n',0,m.start()),' '.join((m[1] or '').split())))
biblist=re.findall(r'\\bibitem\{([^}]+)\}',s)
bibaux=dict(re.findall(r'^\\bibcite\{([^}]+)\}\{(\d+)\}',aux,re.M))
assert len(biblist)==40 and set(biblist)==set(citing)==set(bibaux)==set(re.findall(r'^\\citation\{([^}]+)\}',aux,re.M))
assert bibaux==dict(re.findall(r'^\\bibcite\{([^}]+)\}\{(\d+)\}',(prev/'main.aux').read_text(),re.M))
save(F/'references.csv',refrows)
save(F/'labels.csv',[dict(label=k,owner=locs[k][0],tex=locs[k][1],line=locs[k][2],legacy=old[k]['number'],oldpage=old[k]['page'],number=v['number'],page=v['page'],destination=dests[k],callers=' '.join(occurs[k])) for k,v in new.items()])
envs=[]
eqs=[]
for kind,pat,store_ in [('statements',r'\\begin\{(theorem|lemma|definition|proposition|corollary|remark|notation)\}.*?\\end\{\1\}',envs),('equations',r'\\begin\{(equation)\}.*?\\end\{\1\}',eqs)]:
 for i,u in us.items():
  f=u['source']
  a,b=[list(re.finditer(pat,(d/f).read_text(),re.S)) for d in [S,R]]
  assert len(a)==len(b)
  for p,q in zip(a,b):
   k=re.search(r'\\label\{([^}]+)\}',q[0])[1]
   assert p[1]==q[1] and (r'\label{'+k+'}') in p[0]
   normalized=q[0].replace(r'\leavevmode\label{def:equidistribution}%',r'\label{def:equidistribution}').replace(r'\leavevmode\label{cor:negative}\reviewed','\\label{cor:negative}\n\\reviewed')
   status=('逐字保留' if p[0]==q[0] else '标签分页') if p[0]==normalized else (('仅前推下标' if q[0]==normalized else '前推下标与标签分页') if p[0].replace('_*',r'_\#')==normalized else '逐式复核')
   store_.append(dict(unit=i,kind=p[1],label=k,number=new[k]['number'],page=new[k]['page'],check=status,original=p[0],final=q[0]))
 save(F/(kind+'.csv'),store_)
 print(kind,Counter(e['check'] for e in store_),[e['label'] for e in store_ if e['check']=='逐式复核'])
assert len(envs)==36 and len(eqs)==26
assert all(q['kind']=='theorem' and q['check']=='逐字保留' for q in envs[:4])
assert {q['label'] for q in eqs if q['original']!=q['final']}=={'eq:birkhoff','eq:length-variation'}
assert all(q['original'].replace('_*',r'_\#').replace('DE(z)',r'\dd E_z')==q['final'] for q in eqs)
assert [q['label'] for q in envs if q['check']=='逐式复核']==['lem:jacobi-transport','lem:orientation-lift']
def write(stem,rows,folder):save(folder/(stem+'.csv'),rows)
digest=sha

bare=re.sub(r'\\cite(?:\s*\[[^]]*\])?\s*\{[^}]+\}','',s)
hardcoded=re.findall(r'(?i)\b(?:theorems?|sections?|lemmas?|propositions?|definitions?|equations?|remarks?|corollar(?:y|ies)|figures?)[~\s]+\d+(?:\.\d+)*|\(\d+\.\d+\)',bare)
assert hardcoded==['Corollary~4'],hardcoded
print('one external standalone reference',hardcoded)
r=PdfReader(F/'main.pdf')
nd=r.named_destinations
def target(obj):return r.get_destination_page_number(obj)+1
assert all(target(v) in range(1,len(r.pages)+1) for v in nd.values())
assert all(dests[k] in nd and target(nd[dests[k]])==int(new[k]['page']) for k in new)
assert r.metadata.author=='Xinze Li and Yangyang Li'
assert r.metadata.title=='A C∞-closing lemma and equidistribution of closed geodesics on surfaces'
assert len(r.pages)==42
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
  title=re.sub(r'\\ref \{([^}]+)\}',lambda k:labels(d)[k[1]]['number'],title)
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
assert all(h(C/p.name)==h(p) for p in (F/'pages').glob('page-*.png'))
pre=N/'checks/history/preflight'
assert [p.name for p in sorted((F/'pages').glob('page-*.png')) if h(pre/'pages'/p.name)!=h(p)]==['page-06.png','page-08.png']
assert [k.split() for k in (F/'text.txt').read_text().split('\f')]==[k.split() for k in (pre/'text.txt').read_text().split('\f')]
fonts=(F/'fonts.txt').read_text().splitlines()[2:]
assert fonts and all(l.split()[-5:-2]==['yes','yes','yes'] for l in fonts)
assert not any(kw in (F/'main.log').read_text() for kw in ('Missing character','multiply defined','undefined references','destination with the same identifier'))
assert len(refrows)==219 and len(outline)==39 and len(nd)==212
assert not any(x['warnings'] for x in checkpoints)
assert all(79<row['xmin'] and row['xmax']<533 for row in box)
save(F/'targets.csv',[dict(destination=k,page=target(v),top=v.get('/Top',''),left=v.get('/Left','')) for k,v in nd.items()])
prepdf=PdfReader(pre/'main.pdf')
pretargets=prepdf.named_destinations
save(F/'label-recheck.csv',[dict(label=k,number=new[k]['number'],preflight_aux=labels(pre)[k]['page'],preflight_target=1+prepdf.get_destination_page_number(pretargets[dests[k]]),final_aux=new[k]['page'],final_target=target(nd[dests[k]])) for k in new if labels(pre)[k]['page']!=new[k]['page']])
stat=Counter(q['status'] for q in urows.values())
summary=dict(baseline=(B/'head.txt').read_text().splitlines()[0],pages=len(r.pages),base_pages=41,source_sha256=h(F/'source.zip'),pdf_sha256=h(F/'main.pdf'),style_sha256=h(N/'STYLE.md'),source_files=len(src),files_changed=len(diff(source0,src)),sections=len(idx),units=len(us),status=stat,checkpoints=len(checkpoints),formal_environments=Counter(x['kind'] for x in envs),formal_comparison=Counter(x['check'] for x in envs),numbered_equations=len(eqs),equations_unchanged=sum(x['original']==x['final'] for x in eqs),figures=19,diagrams=4,previews=2,labels=len(old),new_labels=0,changed_numbers=0,changed_pages=sum(old[k]['page']!=new[k]['page'] for k in old),references=len(refrows),references_added=['eq:orbital'],bookmarks=len(outline),named_destinations=len(nd),annotations=Counter(x['kind'] for x in links),external_urls=len(pdfuri),bibitems=len(biblist),citations=sum(map(len,citing.values())),fonts_embedded_unicode=len(fonts),final_warnings=warnings(F),missing_labels=[],unresolved_destinations=[],inconsistent_page_numbers=[],stable_aux_toc_out=True,rendered_verified=len(box),old_subscript_star=orig.count('_*'),new_subscript_star=doc.count('_*'),new_pushforward=doc.count(r'_\#'))
dump(F/'audit.json',summary)
