from pathlib import Path
import re,sys
t=Path("sections/preliminaries")
labels={k:p.stem for p in t.glob("*.tex") for k in re.findall(r'\\label{(.*?)}',p.read_text())}
files=[Path("main.tex"),Path("references.tex"),*sorted(Path("sections").rglob("*.tex")),*sorted(Path("figures").rglob("*.tex"))]
for p in files:
 s=p.read_text()
 assert len(re.findall(r'\\begin{',s))==len(re.findall(r'\\end{',s)),p
 if t in p.parents: continue
 a=[f"{n}: {k}" for n,line in enumerate(s.splitlines(),1) for k in re.findall(r'\\(?:eq)?ref{(.*?)}',line) if k in labels]
 if a: print(str(p),' | '.join(a))
print(len(files),'files')
