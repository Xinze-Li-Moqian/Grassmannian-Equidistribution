"""Check the source delta, printed math, cross-references and PDF annotations."""
from paper import *
from pypdf import PdfReader
import xml.etree.ElementTree as ET
if not __debug__:raise RuntimeError('Run without -O.')
R=F/'source'
prev=B
src=tex(R)
doc,seen=expand(R)
orig,seen0=expand(S)
arows=assets
assert source0==inz(B/'source.zip')
assert len(src)==60 and src==tex(L)
assert [f for f in seen if f!=model]==seen0 and seen.count(model)==1
assert diff(src,source0)=={unit,model}
assert len(us)==25 and len(assets)==27
assert h(W/'STYLE.md')==h(B/'STYLE.md')
assert len([q for q in seen if q.endswith('/index.tex')])==7
assert h(R/model)==h(N/'supplied/ks-plate.tex')==inz(N/'supplied/ks-figures.zip')['ks-plate.tex']
assert not warnings(F)
for ext in ['toc','out','aux']:assert h(F/('main.'+ext))==h(F/('stable.'+ext))
save(F/'inputs.csv',files(R))
def clean(t):return re.sub(r'(?<!\\)%[^\n]*','',t)
s,s0=clean(doc),clean(orig)
assert s.count(r'\reviewed')==2 and s.count(r'\reviewmarksfalse')==1
assert re.findall(r'\\label\{([^}]+)\}\s*\\reviewed\b',s)==['cor:negative']
assert s.count('(Fully AI-generated)')==2 and r'\definecolor{IntroGreen}{HTML}{005A36}' in s
assert not re.search(r'\b[UA]\d{3}\b',s)
assert not re.search(r'\\(?:stepcounter|addtocounter|setcounter)\{(?:section|theorem|equation|figure)',s)
assert s.count(r'\begin{figure}')==21 and s.count(r'\begin{tikzpicture}')==25
aux=(F/'main.aux').read_text()
old,new=labels(B),labels(F)
assert set(new)==set(old)|{key} and len(new)==129
assert sorted(re.findall(r'\\label\{([^}]+)\}',s))==sorted(new)
cmdre=r'\\(?:label|(?:eq|page)?ref)\{[^}]+\}'
assert Counter(re.findall(cmdre,s))==Counter(re.findall(cmdre,s0))+Counter([r'\label{'+key+'}',r'\ref{'+key+'}',r'\ref{prop:analytic}'])
for pat in (r'\\cite(?:\s*\[[^]]*\])?\s*\{[^}]+\}', r'\\(?:begin|end)\{(?:theorem|lemma|corollary|definition|proposition|remark|notation|proof|equation)\}',r'\\(?:sub)*section\{.*?\}'):
 assert re.findall(pat,s0)==re.findall(pat,s)
dests={k:v['dest'] for k,v in new.items()}
for k,v in old.items():
 if k.startswith('fig:'):
  expect=int(v['number'])+int(int(v['number'])>=12)
  assert new[k]['number']==str(expect) and new[k]['dest']=='figure.'+str(expect)
 else:assert (new[k]['number'],new[k]['dest'])==(v['number'],v['dest'])
assert len(set(dests.values()))==127 and new['sec:reduction-main']==new['sec:reduction-closing'] and new['def:admissible']==new['eq:conditions']
assert all(dests[k].startswith('equation.') for k in re.findall(r'\\eqref\{([^}]+)\}',s))
assert new[key]==dict(number='12',page=23,dest='figure.12')
assert all(new[k]['page']==p for k,p in [('fig:return',19),('fig:homoclinic',21),('fig:twist',24)])
t0,t=[(d/unit).read_text() for d in [S,R]]
start=t.index(r'\begin{figure}')
end=t.index(r'\end{figure}')+len(r'\end{figure}')
fig=t[start:end]
assert key in fig and t.index(r'\label{def:kupka-smale}')<t.index(r'\end{definition}')<start<end<t.index('The first condition leaves')
guide=r"""Figure~\ref{fig:ks-transversality} illustrates the second
condition on a transverse disk, both for distinct periodic
orbits and for a single periodic orbit."""
assert t[t.index(r'\end{definition}')+len(r'\end{definition}'):start].strip()==guide
caption=(N/'supplied/figure.tex').read_text().split(r'\caption{')[1].split(r'}'+'\n'+r'\label')[0]
assert caption in fig and r'Proposition~\ref{prop:analytic}' in fig
assert t.count(r'\begin{samepage}')==t.count(r'\end{samepage}')==1
def unwrap(v):return v.replace(r'\begin{samepage}','').replace(r'\end{samepage}','')
assert unwrap(t.replace(guide+'\n\n'+fig+'\n\n',''))==t0
def proofs(t):return [unwrap(v) for v in re.findall(r'\\begin\{proof\}.*?\\end\{proof\}',t,re.S)]
assert proofs(s)==proofs(s0)
assert s.count(r'_\#')==s0.count(r'_\#') and s.count('_*')==s0.count('_*')
assert s.count(r'D_p\Phi')==s0.count(r'D_p\Phi')
assert all(h(F/'pages'/f'page-{i:02d}.png')==h(B/'pages'/f'page-{i:02d}.png') for i in range(2,23))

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
save(F/'labels.csv',[dict(label=k,owner=locs[k][0],tex=locs[k][1],line=locs[k][2],legacy=old[k]['number'] if k in old else '',oldpage=old[k]['page'] if k in old else '',number=v['number'],page=v['page'],destination=dests[k],callers=' '.join(occurs[k])) for k,v in new.items()])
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
   assert p[0]==q[0] and p[1]==q[1]
   status='逐字保留'
   store_.append(dict(unit=i,kind=p[1],label=k,number=new[k]['number'],page=new[k]['page'],check=status,original=p[0],final=q[0]))
 save(F/(kind+'.csv'),store_)
 print(kind,Counter(e['check'] for e in store_),[e['label'] for e in store_ if e['check']=='逐式复核'])
assert len(envs)==36 and len(eqs)==26
assert all(q['original']==q['final'] for q in envs+eqs)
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
assert len(r.pages)==43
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
fonts=(F/'fonts.txt').read_text().splitlines()[2:]
assert fonts and all(l.split()[-5:-2]==['yes','yes','yes'] for l in fonts)
assert not any(kw in (F/'main.log').read_text() for kw in ('Missing character','multiply defined','undefined references','destination with the same identifier'))
assert len(refrows)==222 and len(outline)==39 and len(nd)==215
assert len(links)==352
assert all(79<row['xmin'] and row['xmax']<533 for row in box)
save(F/'targets.csv',[dict(destination=k,page=target(v),top=v.get('/Top',''),left=v.get('/Left','')) for k,v in nd.items()])
figs=[k for k in new if k.startswith('fig:')]
firsts=list(dict.fromkeys(q['target'] for q in refrows if q['target'].startswith('fig:')))
print('First citations in order',firsts==figs)
assert firsts==figs and firsts[11]=='fig:ks-transversality'
assert new['prop:analytic']==dict(number='4.4',page=20,dest='theorem.4.4')
assert new['def:kupka-smale']==dict(number='4.5',page=23,dest='theorem.4.5')
assert sum(z['page']==23 and z['destination']=='figure.12' and z['target_page']==23 for z in links)==1
assert sum(z['page']==23 and z['destination']=='theorem.4.4' and z['target_page']==20 for z in links)==1
assert 8==firsts.index('fig:linear-return-models') and firsts.index('fig:return')==9
assert all(target(nd[dests[k]])==new[k]['page'] for k in figs)
save(F/'figures.csv',[dict(label=k,asset=next(i for i,d in assets.items() if d['label']==k),old_number=old.get(k,{}).get('number',''),old_page=old.get(k,{}).get('page',''),number=new[k]['number'],page=new[k]['page'],calls=' '.join(occurs[k]),dest=dests[k]) for k in figs])
summary=dict(baseline=(B/'revision.txt').read_text().splitlines()[0],pages=len(r.pages),base_pages=43,pdf_sha256=h(F/'main.pdf'),style_sha256=h(B/'STYLE.md'),source_files=len(src),files_changed=sorted(diff(src,source0)),sections=7,units=len(us),formal_environments=Counter(x['kind'] for x in envs),formal_comparison=Counter(x['check'] for x in envs),numbered_equations=len(eqs),equations_unchanged=sum(x['original']==x['final'] for x in eqs),proofs_unchanged_except_pagination=len(proofs(s)),figures=len(figs),diagrams=4,previews=2,labels=len(new),new_labels=list(set(new)-set(old)),changed_numbers=sum(old[k]['number']!=new[k]['number'] for k in old),changed_pages=sum(old[k]['page']!=new[k]['page'] for k in old),references=len(refrows),bookmarks=len(outline),named_destinations=len(nd),annotations=Counter(x['kind'] for x in links),external_urls=len(pdfuri),bibitems=len(biblist),citations=sum(map(len,citing.values())),fonts_embedded_unicode=len(fonts),final_warnings=warnings(F),missing_labels=[],unresolved_destinations=[],inconsistent_page_numbers=[],stable_aux_toc_out=True,rendered_verified=len(box),model_sha256=src[model],unique_tikz_inputs=doc.count(r'\begin{tikzpicture}'),new_pushforward=doc.count(r'_\#'))
summary.update(status={'checked':1,'unchanged-checked':24},assets={'checked':1,'unchanged-checked':24,'candidate':2})
assert summary['changed_numbers']==9
if (F/'source.zip').exists():
 assert inz(F/'source.zip')==src
 summary['source_sha256']=h(F/'source.zip')
dump(F/'audit.json',summary)
