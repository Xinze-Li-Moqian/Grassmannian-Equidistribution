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
assert len(src)==60 and src==tex(work)
assert seen0==seen and seen.count(model)==1
assert diff(src,source0)==changed_files
assert len(us)==25 and len(assets)==27
assert (N/'STYLE.md').read_text().startswith((B/'STYLE.md').read_text().rstrip())
assert len([q for q in seen if q.endswith('/index.tex')])==7
assert h(R/model)==h(work/model)
assert all(tex(R)[x]==source0[x] for x in src if x.startswith('figures/') and x!=model)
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
added={'def:counting-current','def:liouville-current'}
assert set(new)==set(old)|added and len(new)==133
assert sorted(re.findall(r'\\label\{([^}]+)\}',s))==sorted(new)
dests={k:v['dest'] for k,v in new.items()}
moves={'lem:length-bound':'5.5','prop:angular':'5.6'}
for k,v in old.items():
 assert new[k]['number']==moves.get(k,v['number']),k
 if k not in moves:assert new[k]['dest']==v['dest'],(k,new[k]['dest'],v['dest'])
assert new['def:counting-current']['number']=='5.3' and new['def:liouville-current']['number']=='5.4'
assert len(set(dests.values()))==131 and new['sec:reduction-main']==new['sec:reduction-closing'] and new['def:admissible']==new['eq:conditions']
assert all(dests[k].startswith('equation.') for k in re.findall(r'\\eqref\{([^}]+)\}',s))
assert new['fig:endpoints']['number']=='16'
assert new['sec:choosing-orbit']['number']=='4.4.4' and new['sec:rigid-genericity']['number']=='4.5.5'
def proofs(t):return re.findall(r'\\begin\{proof\}.*?\\end\{proof\}',t,re.S)
assert len(proofs(s))==len(proofs(s0))==28
for tk in (r'_\#',r'_*'):
 print('tokens',tk,s0.count(tk),s.count(tk))
assert all(h(R/z)==h(S/z) for z in src if z.startswith(('sections/02-','sections/03-','sections/04-')))
assert all((R/z).read_bytes()==(S/z).read_bytes() for z in src if z not in changed_files)
assert all((R/z).read_bytes()==(work/z).read_bytes() for z in src)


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
assert len(biblist)==41 and set(biblist)==set(citing)==set(bibaux)==set(re.findall(r'^\\citation\{([^}]+)\}',aux,re.M))
oldbib=dict(re.findall(r'^\\bibcite\{([^}]+)\}\{(\d+)\}',(prev/'main.aux').read_text(),re.M))
assert list(oldbib)==[k for k in biblist if k!='BonahonCurrents']
assert biblist.index('BonahonCurrents')==biblist.index('Bonahon')+1
assert {k:str(i+1) for i,k in enumerate(biblist)}==bibaux
assert re.sub(r'\\bibitem\{BonahonCurrents\}.*?(?=\\bibitem)', '', (R/'references.tex').read_text(),flags=re.S)==(S/'references.tex').read_text()
save(F/'bibliography.csv',[dict(key=k,old=oldbib.get(k,''),number=bibaux[k],uses=len(citing[k])) for k in biblist])
save(F/'references.csv',refrows)
save(F/'labels.csv',[dict(label=k,owner=locs[k][0],tex=locs[k][1],line=locs[k][2],legacy=old[k]['number'] if k in old else '',oldpage=old[k]['page'] if k in old else '',number=v['number'],page=v['page'],destination=dests[k],callers=' '.join(occurs[k])) for k,v in new.items()])
def indexed(path,pat):
 t=path.read_text()
 result={}
 for q in re.finditer(pat,t,re.S):
  k=re.search(r'\\label\{([^}]+)\}',q[0])[1]
  assert k not in result
  result[k]=(q[1],q[0])
 return result
def current_form(t):
 t=t.replace(r'i(c,C_g)',r'i(\CountingCurrent{c},C_g)')
 t=t.replace('C_g',r'\LiouvilleCurrent{g}').replace('C_h',r'\LiouvilleCurrent{h}')
 t=t.replace('w_nc_n',r'w_n\CountingCurrent{c_n}')
 return re.sub(r'\s+', '',t)
envs=[]
eqs=[]
for kind,pat,store_ in [('statements',r'\\begin\{(theorem|lemma|definition|proposition|corollary|remark|notation)\}.*?\\end\{\1\}',envs),('equations',r'\\begin\{(equation)\}.*?\\end\{\1\}',eqs)]:
 for i,u in us.items():
  f=u['source']
  a,b=[indexed(d/f,pat) for d in [S,R]]
  assert list(a)==[k for k in b if k in a]
  for k,(cl,t) in b.items():
   if k in a:assert a[k][0]==cl
   else:assert k in added and cl=='definition'
   b0=a.get(k,('',''))[1]
   note='逐字保留'
   if not b0:
    note='独立编号定义'
   elif b0!=t:
    if k=='def:currents':
     note='补全端点对空间、群作用、有序对与弱拓扑'
    elif k=='prop:angular':
     assert current_form(b0.replace('where the second limit uses','where the first limit is in the space of currents and the second uses'))==current_form(t),k
     note='分清流与轨道测度的两种极限'
    elif k=='eq:crofton-density':
     assert current_form(b0)==current_form(t.replace(r'\dd\LiouvilleCurrent{g}','').replace('=','',1))
     note='标出横截测度，密度和角域逐项保留'
    else:
     assert current_form(b0)==current_form(t),(k,b0,t)
     note='流的符号等价替换'
   store_.append(dict(unit=i,kind=cl,label=k,before_number=old.get(k,{}).get('number',''),number=new[k]['number'],page=new[k]['page'],check=note,original=b0,final=t))
 save(F/(kind+'.csv'),store_)
 print(kind,len(store_),Counter(e['check'] for e in store_))
assert len(envs)==38 and len(eqs)==26
assert {e['label'] for e in envs if e['original']!=e['final']}==added|{'def:currents','prop:angular','lem:length-bound'}
assert {e['label'] for e in eqs if e['original']!=e['final']}=={'eq:crofton-density','eq:crofton','eq:length-current','eq:length-bound','eq:conformal-bound'}
assert all(t['original']==t['final'] for t in envs if t['kind']=='theorem')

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
assert 43<=len(r.pages)<65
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
assert [(j,t,k) for j,t,p,k in headings if k not in [dests[x] for x in added]]==[(j,t,k) for j,t,p,k in toc(prev)]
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
old_nd=PdfReader(B/'main.pdf').named_destinations
new_expected={'theorem.5.5','theorem.5.6','cite.BonahonCurrents'}|{'page.'+str(p) for p in range(47,len(r.pages)+1)}
assert len(old_nd)==224 and len(outline)==41 and set(nd)==set(old_nd)|new_expected,(set(nd)-set(old_nd),set(old_nd)-set(nd))
assert all(79<row['xmin'] and row['xmax']<533 for row in box)
save(F/'targets.csv',[dict(destination=k,page=target(v),top=v.get('/Top',''),left=v.get('/Left','')) for k,v in nd.items()])
figs=[k for k in new if k.startswith('fig:')]
firsts=list(dict.fromkeys(q['target'] for q in refrows if q['target'].startswith('fig:')))
print('First citations in order',firsts==figs)
assert firsts==figs and firsts[11]=='fig:ks-transversality'
assert new['prop:analytic']['number']=='4.4'
assert new['def:kupka-smale']['number']=='4.5'
assert sum(z['destination']=='figure.15' for z in links)==3
assert sum(z['destination']=='figure.12' for z in links)>=1
assert 8==firsts.index('fig:linear-return-models') and firsts.index('fig:return')==9
assert all(target(nd[dests[k]])==new[k]['page'] for k in figs)
save(F/'figures.csv',[dict(label=k,asset=next(i for i,d in assets.items() if d['label']==k),old_number=old.get(k,{}).get('number',''),old_page=old.get(k,{}).get('page',''),number=new[k]['number'],page=new[k]['page'],calls=' '.join(occurs[k]),dest=dests[k]) for k in figs])
summary=dict(baseline=(B/'revision.txt').read_text().splitlines()[0],pages=len(r.pages),base_pages=46,pdf_sha256=h(F/'main.pdf'),style_sha256=h(N/'STYLE.md'),source_files=len(src),files_changed=sorted(diff(src,source0)),sections=7,units=len(us),formal_environments=Counter(x['kind'] for x in envs),formal_comparison=Counter(x['check'] for x in envs),numbered_equations=len(eqs),equations_unchanged=sum(x['original']==x['final'] for x in eqs),proofs=len(proofs(s)),proofs_unchanged=sum(a==b for a,b in zip(proofs(s0),proofs(s))),figures=len(figs),diagrams=4,previews=2,labels=len(new),new_labels=sorted(set(new)-set(old)),changed_numbers=sum(old[k]['number']!=new[k]['number'] for k in old),changed_pages=sum(old[k]['page']!=new[k]['page'] for k in old),references=len(refrows),bookmarks=len(outline),named_destinations=len(nd),annotations=Counter(x['kind'] for x in links),external_urls=len(pdfuri),bibitems=len(biblist),citations=sum(map(len,citing.values())),fonts_embedded_unicode=len(fonts),final_warnings=warnings(F),missing_labels=[],unresolved_destinations=[],inconsistent_page_numbers=[],stable_aux_toc_out=True,rendered_verified=len(box),model_sha256=src[model],unique_tikz_inputs=doc.count(r'\begin{tikzpicture}'),new_pushforward=doc.count(r'_\#'))
summary.update(status={'checked':len(keys),'unchanged-checked':25-len(keys)},assets={'checked':1,'unchanged-checked':24,'candidate':2})
assert summary['changed_numbers']==2
if (F/'source.zip').exists():
 assert inz(F/'source.zip')==src
 summary['source_sha256']=h(F/'source.zip')
dump(F/'audit.json',summary)
