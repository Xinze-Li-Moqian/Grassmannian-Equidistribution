"""Compile the three proposed substitutions in a fresh copy of the live paper."""
from pathlib import Path
import shutil, subprocess, sys
here=Path(__file__).resolve().parent
src,out=map(Path,sys.argv[1:])
out.mkdir(parents=True,exist_ok=False)
for f in [*src.glob('*.tex'),*src.glob('sections/*.tex'),*src.glob('appendices/*.tex'),*src.glob('figures/*.tex')]:
    dest=out/f.relative_to(src)
    dest.parent.mkdir(exist_ok=True)
    shutil.copyfile(f,dest)
intro=out/'sections/01-introduction.tex'
intro.write_text(intro.read_text().replace(
    r"""and the angular kernel
gives $-Vh\geq1/2$ almost everywhere outside $\supp\mu$.""",
    r"""and a finite Fourier sum
gives $-Vh\geq1/2$ in the sense of distributions outside $\supp\mu$."""))
pre=out/'sections/02-preliminaries.tex'
a=pre.read_text()
cut=a.index('To detect gaps in the angular support')
assert a[cut:].count(r'\begin{lemma}')==1 and a.endswith('\\end{proof}\n')
pre.write_text(a[:cut]+r"""For the relation between positive modes and the fiberwise
Carath\'eodory transform, see Han \cite[Section~2.3, Steps~2--3]{Han}.
""")
def insert(chapter,start,stop,name):
    path,=(out/'sections').glob(chapter+'-*.tex')
    s=path.read_text()
    a=s.index(start)
    b=s.index(stop,a)
    path.write_text(s[:a]+(here/(name+'.tex')).read_text().rstrip()+'\n\n'+s[b:])
insert('03','Suppose first that $M$ is oriented.', 'If $M$ is nonorientable', 'A')
insert('04','Choose a minimizing time', 'Summing over $k$ and','B')
insert('04','It remains to propagate constancy',r'\end{proof}','C')
subprocess.run(['latexmk','-pdf','-interaction=nonstopmode','-halt-on-error','main.tex'],cwd=out,check=True)
