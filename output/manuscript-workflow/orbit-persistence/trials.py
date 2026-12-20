from paper import *
from concurrent.futures import ThreadPoolExecutor
from pypdf import PdfReader
first=N/'checks/first'
def setup(n,t):
 d=N/'checks'/n
 assert not d.exists()
 shutil.copytree(first/'source',d/'source')
 (d/'source'/unit).write_text(t)
 for e in ('aux','toc','out'):shutil.copy2(first/('stable.'+e),d/('main.'+e))
 return d
def compile_one(d):
 env=dict(os.environ)
 env['TEXMFHOME']=env['TEXMFCONFIG']=str(L.parent/'emptytex')
 with open(d/'pass.txt','w') as f:
  subprocess.run(['pdflatex','-interaction=nonstopmode','-file-line-error','-halt-on-error','-output-directory=..','main.tex'],cwd=d/'source',env=env,stdout=f,check=True)
 subprocess.run(['pdftotext','-layout','main.pdf','text.txt'],cwd=d,check=True)
 check(d,False)
def check(d,detail=False):
 r=PdfReader(d/'main.pdf')
 nd=r.named_destinations
 lab=labels(d)
 texts=(d/'text.txt').read_text().strip().split('\f')
 gaps=[k for k,v in lab.items() if v['page']!=r.get_destination_page_number(nd[v['dest']])+1]
 print(d.name,len(texts),'alerts:',warnings(d)[:2],gaps,'27,28,29 end:',[q.strip()[-26:] for q in texts[26:29]],'last:',texts[-1].strip().splitlines()[1].strip()[:14],flush=True)
 if detail:
  alt=(first/'text.txt').read_text().split('\f')
  for i,t in enumerate(texts,1):
   if i<27 or t==alt[i-1]:continue
   s=' '.join(' '.join(t.strip().splitlines()[1:]).split())
   print(i,s[:23],'...',s[-39:])
def run(cases):
 with ThreadPoolExecutor(max_workers=3) as p:list(p.map(compile_one,[setup(n,t) for n,t in cases]))
orig=(first/'source'/unit).read_text()
def change(t,a,b,rep):
 i=t.index(a);j=t.index(b,i)
 return t[:i]+rep+t[j:]
tight=change(orig,r'In coordinates on $\Sigma$ we solve',r'If $z\in\mathcal K_g$',r'''Since $D_z\Phi_g-I$ is invertible, the implicit function theorem
applied to $\Phi_h(w)-w=0$ in coordinates on $\Sigma$ gives
a fixed point $z_h\to z$ (Figure~\ref{fig:persistent-crossing}(a)).
It remains hyperbolic by $C^1$ convergence. The return times
converge, so $\Gamma_h\to\Gamma$. ''')
def arc(t):
 return change(t,'By Lemma~\\ref{lem:local-curves}, short arcs',r'Since $\overline D$ remains',r'''By Lemma~\ref{lem:local-curves}, short arcs about the chosen
points vary continuously in $C^1$. Since the flow is transverse
to $D$, so do the hitting maps near the chosen travel times.
In coordinates on $D$ the images are arcs $a_h(u)$ in
$W^s(\Gamma_h)$ and $b_h(v)$ in $W^u(\Gamma_h)$.

We solve $a_h(u)-b_h(v)=0$. At $h=g$ the arcs cross transversely
at $q=a_g(u_0)=b_g(v_0)$, since $D$ cuts out the common flow
direction. Thus the derivative in $(u,v)$ has independent columns
$a_g'(u_0)$ and $-b_g'(v_0)$. The implicit function theorem with
continuous parameter $h$ gives a nearby transverse crossing
$q_h\to q$ (Figure~\ref{fig:persistent-crossing}(c)).
''')
compact=arc(tight)
lean=change(compact,'Use the radial identification',r'Since $D_z\Phi_g-I$',r'''Use the radial identification of Section~\ref{sec:preliminaries}
with reference metric $g$. Since the geodesic vector field involves
only the metric and its first derivatives, $h\to g$ in $C^2$ gives
$C^1$ convergence of the vector fields and of their flows on bounded
time intervals. Fix a disk $\Sigma$ transverse to the flow at
$z\in\Gamma$. By transversality the hitting times near the period,
and hence the return maps $\Phi_h$, vary continuously in $C^1$.

''')
if __name__=='__main__':
 if len(sys.argv)>1:
  for n in sys.argv[1:]:check(N/'checks'/n,True)
 else:run([('tight',tight),('compact',compact),('lean',lean)])
