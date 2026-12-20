from paper import *
from pypdf import PdfReader
from blocks import blocks
from datetime import datetime,timezone
import difflib
k=sys.argv[1]
mode=sys.argv[2]
unitfile=paths[k]
status=table(N/'records/unit-status.csv')
s=next(z for z in status if z['id']==k)
num=keys.index(k)
assert all(t['status']=='checked' for t in status[:num])
if mode=='start':
 assert s['status']=='pending'
 s['status']='editing'
 log(f"{k} 开始。{sys.argv[3]}")
 save(N/'records/unit-status.csv',status)
 sys.exit()
possible=set(list(paths.values())[:num+1])|({model} if num==5 else set())
assert diff(tex(work),tex(S))==possible,diff(tex(work),tex(S))
d=N/'units'/k;d.mkdir(exist_ok=True)
if mode=='build':
 i=1+len(list(d.glob('v*')))
 t=d/('v'+str(i))
 t.mkdir()
 s['run']=t.relative_to(N).as_posix()
 shutil.copytree(work,t/'source')
 save(N/'records/unit-status.csv',status)
 print('running',t.name,flush=True)
 cmd=['bash',str(N/'compile.sh'),s['run']]
 proc=subprocess.run(cmd,env={**os.environ,'N':str(N)},capture_output=True)
 (t/'run.txt').write_bytes(proc.stdout+proc.stderr)
 print(proc.stdout.decode()[-1600:],proc.stderr.decode()[-350:])
 if proc.returncode:sys.exit(1)
 a,b=labels(B),labels(t)
 assert all(b[m]['number']==a[m]['number'] for m in a)
 assert set(b)-set(a)==({'sec:choosing-orbit'} if num>=4 else set())|({'sec:rigid-genericity'} if num>=5 else set())
 assert len(set(r['dest'] for r in b.values()))==len(set(r['dest'] for r in a.values()))+len(b)-len(a)
 pdf=PdfReader(t/'main.pdf')
 dest=pdf.named_destinations
 links=[x.get_object()['/A'] for p in pdf.pages for x in p.get('/Annots',[])]
 assert all(z['/S']=='/URI' or z['/D'] in dest for z in links)
 assert all(v['dest'] in dest for v in b.values())
 for f in paths.values():
  new=(work/f).read_text()
  old=(S/f).read_text()
  for env in ['definition','lemma','theorem','proposition']:
   pattern=r'\\begin\{'+env+r'\}.*?\\end\{'+env+r'\}'
   assert re.findall(pattern,new,re.S)==re.findall(pattern,old,re.S),(f,env)
  assert re.findall(r'\\label\{([^}]+)\}',old)==[z for z in re.findall(r'\\label\{([^}]+)\}',new) if z in a],f
  assert re.findall(r'\\input\{([^}]+)\}',old)==re.findall(r'\\input\{([^}]+)\}',new),f
 root=work/unitfile
 assert tex(work)==tex(t/'source')
 info=dict(id=k,total_pages=len(pdf.pages),labels=len(b),links=len(links),first=b[us[k]['anchor']]['page'],through=b[us['U%03d'%(int(k[1:])+1)]['anchor']]['page'],delta=sorted(possible),alerts=warnings(t),pdf=h(t/'main.pdf'),file=h(root),unchanged_statements=True,stable=True)
 dump(t/'result.json',info)
 print(info['first'],info['through'],info['labels'],info['links'],info['alerts'][:3])
 (t/'change.diff').write_text(''.join(difflib.unified_diff((S/unitfile).read_text().splitlines(True),root.read_text().splitlines(True),fromfile='base/'+unitfile,tofile=unitfile)))
 (t/'view').mkdir()
 subprocess.run(['pdftoppm','-scale-to','640','-f',str(info['first']),'-l',str(info['through']),'-png',str(t/'main.pdf'),str(t/'view/p')],check=True)
 if info['alerts']:sys.exit(2)
elif mode=='accept':
 t=N/s['run']
info=json.loads((t/'result.json').read_text())
if mode=='accept':
 assert tex(work)==tex(t/'source')
 if info['alerts']:
  assert k!='U015'
  downstream=re.findall(r'Underfull \\vbox[^\n]*\n\s*\[(\d+)',(t/'main.log').read_text())
  assert len(downstream)==len(info['alerts']) and all(int(p)>info['through'] for p in downstream)
  log(f"{k} 页外记录。过渡稿第 {','.join(downstream)} 页有垂直疏松，移交该单元分页复查，最终稿须清零。")
 from notes import readmap
 save(d/'paragraphs.csv',readmap(int(k[1:]),work))
 s.update(status='checked',result=h(work/unitfile),verified=h(t/'main.pdf'))
 save(N/'records/unit-status.csv',status)
 log(f"{k} 通过 {s['run']}，全稿 {info['total_pages']} 页，定位 {info['first']}–{info['through']} 页。"+sys.argv[3])
 print('accepted',k,s['run'])

