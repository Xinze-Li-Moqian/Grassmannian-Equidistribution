from paper import *
from concurrent.futures import ThreadPoolExecutor
def set_version(name,src):
 d=N/'checks'/name
 d.mkdir(parents=True,exist_ok=False)
 (d/'source').mkdir()
 for x in tex(L):
  p=d/'source'/x
  p.parent.mkdir(parents=True,exist_ok=True)
  shutil.copy2(L/x,p)
 (d/'source'/unit).write_text(src)
 (d/'unit.tex').write_text(src)
 for ext in ['aux','toc','out']:
  shutil.copy2(N/f'checks/first/main.{ext}',d/f'main.{ext}')
 return d
def build(d):
 env=dict(os.environ)
 env['TEXMFHOME']=env['TEXMFCONFIG']=str(L.parent/'emptytex')
 with open(d/'pass.txt','w') as f:
  subprocess.run(['pdflatex','-interaction=nonstopmode','-file-line-error','-halt-on-error','-output-directory=..','main.tex'],cwd=d/'source',env=env,stdout=f,check=True)
 subprocess.run(['pdftotext','-layout','main.pdf','text.txt'],cwd=d,check=True)
 print(d.name,warnings(d),len(labels(d)),flush=True)
orig=(L/unit).read_text()
t1=orig.replace('disk. Consequently',r'disk. \begingroup\postdisplaypenalty=10000\relax Consequently').replace('is exact on the annulus.',r'is exact on the annulus.\endgroup')
t2=orig.replace(r'For large $q$'+'\nthe annulus',r'\begin{samepage}For large $q$'+'\nthe annulus').replace('is exact on the annulus.',r'is exact on the annulus.\end{samepage}')
t3=orig.replace(r'\subsubsection{Hyperbolic cycles',r'\begingroup'+'\n'+r'\setlength{\abovedisplayskip}{5pt plus 2pt minus 2pt}'+'\n'+r'\setlength{\belowdisplayskip}{5pt plus 2pt minus 2pt}'+'\n'+r'\subsubsection{Hyperbolic cycles').rstrip()+'\n'+r'\endgroup'+'\n'
if __name__=='__main__':
 pairs=[('sentence',t1),('group',t2),('compact',t3)]
 assert len(set(t for name,t in pairs if t!=orig))==len(pairs)
 with ThreadPoolExecutor(max_workers=3) as pool:list(pool.map(build,[set_version(name,t) for name,t in pairs]))
