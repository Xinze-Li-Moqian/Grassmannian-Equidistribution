from paper import *
from concurrent.futures import ThreadPoolExecutor
def trial(n,v,variants,pages):
 for name,(f,z) in variants.items():
  d=N/'checks'/name
  d.mkdir(exist_ok=True)
  shutil.copytree(work,d/'source',dirs_exist_ok=True)
  (d/'source'/un(f)).write_text(z)
  b=N/'units'/f'U{n:03}'/f'v{v}'
  for ext in ('aux','out','toc'):
   shutil.copy2(b/('main.'+ext),d/('main.'+ext))
 def run(k):
  d=N/'checks'/k
  with (d/'test.txt').open('w') as o:
   r=subprocess.run(['pdflatex','-interaction=nonstopmode','-halt-on-error','-file-line-error','-output-directory=..','main.tex'],cwd=d/'source',stdout=o)
   if r.returncode:print('fail',k);return
  subprocess.run(['pdftotext','-layout',d/'main.pdf',d/'text.txt'])
  subprocess.run(['pdftoppm','-f',str(min(pages)),'-l',str(max(pages)),'-scale-to','585','-png',d/'main.pdf',str(d/'p')])
  text=(d/'text.txt').read_text().split('\f')
  print(k,len(text)-1,[z for z in warnings(d) if 'may have changed' not in z])
  print(' '.join(str(i)+':'+text[i-1].strip()[-60:].strip() for i in pages))
 with ThreadPoolExecutor(max_workers=3) as ex:list(ex.map(run,variants))

