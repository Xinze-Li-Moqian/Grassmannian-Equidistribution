from paper import *
def check_tree(rows):
 now=tex(L)
 assert now==source0 or set(now)==set(source0)|{contact} or set(now)==set(source0)
 assert h(N/'STYLE.md')==h(W/'STYLE.md')
 assert tex(O)==source0,'Parallel changes in formal directory. Compare before continuing.'
 state=source0
 queue=order
 if (N/'checks/history/preflight').is_dir():
  state=inz(N/'units/U003/source.zip')
  queue=['U004','U005']
 for key in queue:
  if rows[key]['status']=='pending':break
  if rows[key]['status']=='editing':break
  state=inz(N/'units'/key/'source.zip')
 assert diff(state,now)<=allowed(key),(key,diff(state,now))
 return key,now
def active():
 rows={r['id']:r for r in table(N/'units.csv')}
 k,state=check_tree(rows)
 return rows,k,state
def change(data):
 rows,u,state=active()
 assert data[0]==u
 assert rows[u]['status'] in ['pending','editing']
 if rows[u]['status']=='pending':
  rows[u]['status']='editing'
  save(N/'units.csv',list(rows.values()))
  log(u+' '+rows[u]['anchor']+' 复核中。')
 updates={}
 for k,ops in data[1].items():
  f=getroot(k)
  assert f in allowed(u)
  p=L/f
  if isinstance(ops,str):
   assert k=='A025' and not p.exists()
   updates[p]=ops.rstrip()+'\n'
   continue
  s=p.read_text()
  for x in ops:
   a,b,*count=x
   assert s.count(a)==(count[0] if count else 1),(k,a[:150],s.count(a))
   s=s.replace(a,b)
  updates[p]=s
 for p,s in updates.items():
  assert (h(p) if p.exists() else None)==state.get(p.relative_to(L).as_posix())
  p.write_text(s)
 print(u,'edited',*[p.name for p in updates])
def marks():
 return {t:h(C/('main.'+t)) for t in ('out','toc','aux')}
def run(pages):
 rows,u,state=active()
 assert rows[u]['status']=='editing'
 s,order_=expand(L)
 assert re.findall(r'\\label\{([^}]+)\}',s)==re.findall(r'\\label\{([^}]+)\}',expand(S)[0])
 assert re.findall(r'\\label\{([^}]+)\}\s*\\reviewed\b',s)==['cor:negative']
 assert s.count('Fully AI-generated')==2
 env=dict(os.environ,TEXMFHOME=str(L.parent/'emptytex'),TEXMFCONFIG=str(L.parent/'emptytex'))
 for i in range(1,7):
  prev=marks()
  with (C/'last.txt').open('w') as o:
   cmd=['pdflatex','-interaction=nonstopmode','-halt-on-error','-file-line-error','-output-directory='+str(C),'main.tex']
   r=subprocess.run(cmd,cwd=L,stdout=o,stderr=subprocess.STDOUT,env=env)
  if r.returncode!=0:print((C/'last.txt').read_text()[-2600:]);raise SystemExit(r.returncode)
  if marks()==prev:break
 else:raise ValueError('auxiliary files did not stabilize')
 assert state==tex(L)
 assert labels(C).keys()==labels(B).keys()
 a,b=labels(B),labels(C)
 for k in b:
  for q in ['number','dest']: assert a[k][q]==b[k][q],(k,q)
 warn=warnings(C)
 print(u,'runs',i,'stable',len(b),'labels;',*re.findall(r'\(\d+ pages.*, \d+ bytes\)',(C/'last.txt').read_text()),'warnings',warn)
 assert all('Underfull \\vbox' in r and 'output is active' in r for r in warn),warn
 subprocess.run(['pdftotext','-layout','main.pdf','text.txt'],cwd=C,check=True)
 text=(C/'text.txt').read_text().split('\f')[:-1]
 n=int(u[1:])
 begin=b[us[u]['anchor']]['page']
 end=b[us['U%03d'%(n+1)]['anchor']]['page'] if n<25 else int(next(p for p,v in enumerate(text,1) if 'References' in v and p>36))
 print('unit pages',begin,end)
 print('figures',[(r['label'],b[r['label']]['page']) for r in assets.values() if r['unit']==u and r['label']])
 if not pages:pages=[begin,end]
 for number in range(int(pages[0]),int(pages[-1])+1):
  first=next((v.strip() for v in text[number-1].splitlines()[2:] if len(v.strip())>6),'')
  print(number,first[:85],'//',text[number-1].strip().splitlines()[-1].strip()[:85])
 subprocess.run(['pdftoppm','-png','-r','112','-f',str(pages[0]),'-l',str(pages[-1]),'main.pdf','page'],cwd=C,check=True)
 dump(C/'check.json',dict(unit=u,pass_count=i,tree=state,run_pages=pages,stable=prev,main=h(C/'main.pdf'),style=h(N/'STYLE.md'),warnings=warn))
def finish(rev):
 rows,u,state=active()
 assert rows[u]['status']=='editing' and rev[0]==u
 q=json.loads((C/'check.json').read_text())
 assert q['tree']==state and q['unit']==u and marks()==q['stable'] and q['main']==h(C/'main.pdf') and q['style']==h(W/'STYLE.md')
 _,reason,math,vis,figs=rev
 here=N/'units'/u
 here.mkdir()
 def status(t):return 'checked' if t!=source0.get(name) else 'unchanged-checked'
 sub=table(N/'assets.csv')
 figids=[]
 for a in sub:
  if a['unit']!=u or a['status']=='candidate':continue
  k=a['id'];name=a['source'];figids.append(k)
  at=[n for n,line in enumerate((L/us[u]['source']).read_text().splitlines(),1) if r'\input{'+name[:-4]+'}' in line]
  assert len(at)==1
  a.update(status=status(state[name]),sha256=state[name],input_at=at[0],decision=figs[k])
 assert set(figs)==set(figids)
 name=us[u]['source']
 delta=sorted(allowed(u)&diff(source0,state))
 rows[u].update(status='checked' if delta else 'unchanged-checked',verified_hash=state[name],change_summary=reason,math=math,figures=' '.join(figids),evidence='units/'+u+'/review.md')
 for ext in ['aux','out','toc','pdf','log']:shutil.copyfile(C/('main.'+ext),here/('main.'+ext))
 shutil.copyfile(C/'check.json',here/'check.json')
 with zipfile.ZipFile(here/'source.zip','x',zipfile.ZIP_DEFLATED) as z:
  for name in state:z.write(L/name,arcname=name)
 assert inz(here/'source.zip')==state
 note='# '+u+' · '+us[u]['title']+'\n\n'+reason+'\n\n'+math+'\n\n'+vis+'\n\n'
 for k,v in figs.items():note+=k+' · '+v+'\n\n'
 note+='编译 '+str(q['pass_count'])+' 遍后 aux、toc、out 均与上一次相同，127 个标签的编号和目标保持。'
 if q['warnings']:note+='下游分页留待定稿复核。'+str(q['warnings'])
 else:note+='该快照未报排版和引用警告。'
 note+='\n\n规范 SHA-256 为 '+q['style']+'。编译时刻的完整输入保存于 source.zip。最终页码见总表。\n'
 (here/'review.md').write_text(note)
 save(N/'assets.csv',sub)
 save(N/'units.csv',list(rows.values()))
 log('['+u+'](units/'+u+'/review.md) '+rows[u]['status']+' · '+reason+' '+vis)
 print(u,rows[u]['status'],len(delta),'files changed, snapshot',h(here/'source.zip')[:12])
if __name__=='__main__':
 cmd=sys.argv[1]
 if cmd=='edit':change(json.load(sys.stdin))
 if cmd=='build':run(list(map(int,sys.argv[2:])))
 if cmd=='close':finish(json.load(sys.stdin))

