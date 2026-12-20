"""Save one pre-reviewed TeX state and check the admissible source delta and complete document."""
from paper import *
from pypdf import PdfReader
import difflib
k=uid(int(sys.argv[1]));verb=sys.argv[2]
status=table(N/'records/status.csv')
s=next(q for q in status if q['id']==k)
num=keys.index(k)
assert all(t['status']=='checked' for t in status[:num])
units=keys[:num+1]
extra={'macros.tex',model}
if 'U018' in units:extra.add('references.tex')
delta={paths[i] for i in units}|extra
assert diff(tex(work),source0)==delta,sorted(delta^diff(tex(work),source0))
assert all(h(work/a['source'])==a['digest'] for a in status[:num])
d=N/'units'/k;d.mkdir(exist_ok=True,parents=True)
prev=N/status[num-1]['run'] if num else B
if verb in ('build','inspect'):
 if verb=='build':
  t=d/f"v{len(list(d.glob('v*')))+1}"
  t.mkdir()
  shutil.copytree(work,t/'source')
 else:t=d/sys.argv[3]
 assert tex(t/'source')==tex(work)
 s['run']=t.relative_to(N).as_posix()
 s['status']='editing'
 save(N/'records/status.csv',status)
 if verb=='build':
  print('Full manuscript',s['run'],flush=True)
  proc=subprocess.run(['bash',str(N/'unit-compile.sh'),s['run'],str(prev)],env={**os.environ,'N':str(N)},capture_output=True)
  (t/'run.txt').write_bytes(proc.stdout+proc.stderr)
  print(proc.stdout.decode()[-380:],proc.stderr.decode()[-350:])
  if proc.returncode:sys.exit(1)
 a,b=labels(B),labels(t)
 assert set(b)-set(a)==({'def:counting-current','def:liouville-current'}if num else {'def:counting-current'})
 assert not set(a)-set(b)
 for key0,y in a.items():
  n=y['number']
  if key0 in ('lem:length-bound','prop:angular'):n='5.'+str(int(n.split('.')[1])+1+int(num>=1))
  assert b[key0]['number']==n,(key0,b[key0],n)
 assert not warnings(B)
 pdf=PdfReader(t/'main.pdf');dest=pdf.named_destinations
 links=[x.get_object()['/A'] for p in pdf.pages for x in p.get('/Annots',[])]
 assert all(z['/S']=='/URI' or z['/D'] in dest for z in links)
 assert all(z['dest'] in dest for z in b.values())
 src,order=expand(t/'source');base,oldorder=expand(S)
 assert order==oldorder and len(order)==60
 assert src.count(r'\begin{tikzpicture}')==base.count(r'\begin{tikzpicture}')==25
 assert re.findall(r'\\label\{([^}]+)\}',base)==[p for p in re.findall(r'\\label\{([^}]+)\}',src) if p in a]
 for env in ('theorem','lemma','proposition','corollary','remark'):
  pat=r'\\begin\{'+env+r'\}.*?\\end\{'+env+r'\}'
  first=re.findall(pat,base,re.S);second=re.findall(pat,src,re.S)
  assert len(first)==len(second)
  for x,y in zip(first,second):
   if x==y:continue
   assert any(q in x for q in [r'\label{lem:length-bound}',r'\label{prop:angular}']),x[:120]
 assert all(h(t/('main.'+q))==h(t/('stable.'+q)) for q in ('aux','toc','out'))
 edited=sorted(diff(tex(t/'source'),tex(prev/'source')))
 assert set(edited)==({paths[k]}|({'macros.tex',model} if not num else {'references.tex'}if num==1 else set()))
 s1=b[us[k]['anchor']]['page']
 s2=b[us[uid(int(k[1:])+1)]['anchor']]['page'] if k!='U025' else b['sec:quotient']['page']+2
 info=dict(id=k,pages=len(pdf.pages),first=s1,last=s2,sha256=h(t/'main.pdf'),digest=h(work/paths[k]),labels=len(b),destinations=len(dest),links=len(links),edited=edited,alerts=warnings(t),stable=True)
 dump(t/'result.json',info)
 lines=[]
 for file in edited:lines+=difflib.unified_diff((prev/'source'/file).read_text().splitlines(True),(work/file).read_text().splitlines(True),fromfile='a/'+file,tofile='b/'+file)
 (t/'change.diff').write_text(''.join(lines))
 assert len(list((t/'pages').glob('page-*.png')))==len(pdf.pages)
 print(k,info['pages'],s1,s2,info['labels'],info['links'],info['alerts'][:4])
 if info['alerts']:sys.exit(2)
elif verb=='accept':
 t=N/s['run'];z=json.loads((t/'result.json').read_text())
 assert z['digest']==h(work/paths[k]) and z['sha256']==h(t/'main.pdf') and tex(t/'source')==tex(work)
 if z['alerts']:
  assert all(v.startswith('Underfull \\vbox')for v in z['alerts'])
  down=re.findall(r'Underfull \\vbox[^\n]*\n\s*\[(\d+)',(t/'main.log').read_text())
  assert len(down)==len(z['alerts']) and all(int(i)>z['last']for i in down) and num!=len(keys)-1
  log('本次过渡稿的后续页垂直疏松，随下游编辑连续复核。页码 '+','.join(down)+'。')
 s.update(status='checked',digest=z['digest'],pages=f"{z['first']}–{z['last']}",review=sys.argv[3])
 save(N/'records/status.csv',status)
 log(f"{k} 验收 {s['run']}，全稿 {z['pages']} 页。"+sys.argv[3])
 print(k,s['run'],z['digest'][:12])
else:raise ValueError(verb)

