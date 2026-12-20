from config import *
import datetime as dt
D=W/'checks/build'
D.mkdir(exist_ok=True)
U=read('units')
A=read('assets')
def file(u):return L/u['actual_file']
def call(*a):return subprocess.check_output(a,cwd=L,text=True)
def pages(u,d):
 tab=labels(d);i=U.index(u)
 a=int(tab[u['anchor']][1])
 b=int(tab[U[i+1]['anchor']][1]) if i+1<len(U) else int(re.search(r'\\tocsection \{\}\{\}\{References\}\}\{(\d+)',(d/'main.toc').read_text())[1])
 return a,max(a,b)
def checkpoints():
 for v in U:
  if v['verified_hash']:
   assert digest(file(v).read_bytes())==v['verified_hash'],v['id']
 for a in A:
  if a['status']=='checked':
   assert digest((L/a['actual_file']).read_bytes())[:12]==a['snapshot_hash'] or a.get('new_hash')==digest((L/a['actual_file']).read_bytes())[:12]
def build(out):
 for suf in ['aux','toc','out']:
  if not (D/f'main.{suf}').exists():shutil.copy(W/f'anchors/main.{suf}',D)
 def state():return [(D/('main.'+s)).read_bytes() for s in ('aux','out','toc')]
 for i in range(1,6):
  prev=state()
  with (out/f'run{i}.txt').open('w') as f:
   r=subprocess.run(['pdflatex','-interaction=nonstopmode','-halt-on-error','-file-line-error','-output-directory='+str(D),'main.tex'],cwd=L,stdout=f,stderr=subprocess.STDOUT)
  if r.returncode:
   print((out/f'run{i}.txt').read_text()[-1400:]);sys.exit(1)
  if prev==state():break
 else:raise RuntimeError('unstable')
 for s in ('aux','out','toc','log','pdf'):shutil.copy(D/('main.'+s),out)
 warnings=re.findall(r'^(?:.*Warning.*|[OU][^\n]*full \\[hv]box.*|!.*|Missing character.*)$',(out/'main.log').read_text(),re.M)
 print(i,'passes',warnings)
 assert set(labels(W/'anchors'))<=set(labels(out))
 assert not any(('Underfull' not in w) for w in warnings)
 snapshot(L,out/'source.zip')
 return warnings
def scan(d,a,b,dpi=62,stem='view'):
 subprocess.run(['pdftoppm','-f',str(a),'-l',str(b),'-r',str(dpi),'-png',str(d/'main.pdf'),str(d/stem)],check=True)
def cycle(id,act,notes):
 u=U[id-1];uid=u['id']
 out=W/'units'/uid
 out.mkdir(exist_ok=True)
 p=file(u);original=W/'checks/base'/u['actual_file']
 if act=='start':
  assert u['status']=='pending' and not any(v['status']=='editing' for v in U)
  checkpoints()
  assert p.read_bytes()==original.read_bytes()
  u['status']='editing';write('units',U)
  (out/'style.sha256').write_text(digest((W/'STYLE.md').read_bytes()))
  t=p.read_text()
  tags=re.findall(r'\\label\{([^}]+)\}',t)
  callers={tag:[v['id'] for v in U if re.search(r'\\(?:eq)?ref\{'+re.escape(tag)+r'\}',file(v).read_text())] for tag in tags}
  inf=dict(references=re.findall(r'\\(?:eq)?ref\{([^}]+)\}',t),callers=callers,focus=u['focus'],figures=u['in_paper_assets'])
  print(inf)
  (out/'context.json').write_text(json.dumps(inf,indent=2,ensure_ascii=False))
  print(p)
  return
 assert u['status']=='editing'
 if act=='build':
  for f in list(out.glob('run*.txt'))+list(out.glob('view-*.png')):
   f.rename(out/('previous-'+f.name))
  before=original.read_text()
  t=p.read_text()
  diff=''.join(difflib.unified_diff(before.splitlines(True),t.splitlines(True),fromfile='anchors/'+u['actual_file'],tofile='revised/'+u['actual_file']))
  (out/'revision.diff').write_text(diff)
  w=build(out)
  a,b=pages(u,out)
  scan(out,a,b)
  issues=' / '.join(w) or '无警告'
  (out/'build-result.txt').write_text(f'主稿引用稳定，第 {a}–{b} 页。{issues}\n')
  print(uid,a,b)
  return
 if act=='done':
  checkpoints()
  with zipfile.ZipFile(out/'source.zip') as z:assert {f:digest(z.read(f)) for f in z.namelist()}==tex(L)
  assert (out/'style.sha256').read_text()==digest((W/'STYLE.md').read_bytes())
  summary,reason,fig,review,issue=notes
  a,b=pages(u,out)
  status='checked' if p.read_bytes()!=original.read_bytes() else 'unchanged-checked'
  u.update(status=status,change_summary=summary,evidence=f'units/{uid}/review.md · main.log · main.pdf pp.{a}–{b} · source.zip',open_issues=issue,verified_hash=digest(p.read_bytes()))
  (out/'review.md').write_text(f"# {uid} · {u['focus']}\n\n{summary}\n\n## 逐段判断及数学核查\n\n{reason}\n\n## 图与版面\n\n{fig}\n\n{review}\n\n"+(out/'build-result.txt').read_text()+'\n\n待核项为 '+(issue or '无')+'。\n\n版本以同目录 source.zip 为准，context.json 记录调用关系，revision.diff 相对于锚点版。\n')
  for item in A:
   if item['unit']!=uid:continue
   if item['proposed_file']:
    item['status']='checked'
    item['decision']='保留。'+fig
    item['evidence']=f'units/{uid}/review.md'
   else:
    item['decision']=fig
    item['evidence']=f'units/{uid}/review.md'
  write('assets',A);write('units',U)
  log(f"- {uid} · {status} · {summary} 见 [核对记录](units/{uid}/review.md)。")
  print(uid,status)
if __name__=='__main__':cycle(int(sys.argv[1]),sys.argv[2],sys.argv[3:])
