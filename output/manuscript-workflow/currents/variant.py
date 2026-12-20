from paper import *
from pypdf import PdfReader
d=N/'checks'/('layout-'+sys.argv[1]);d.mkdir()
g=N/'checks/first-clean'
shutil.copytree(R,d/'source')
q=d/'source'/un(17);s=q.read_text()
s=s.replace('\\begin{samepage}\n','').replace('\\end{samepage}\n','')
if sys.argv[1]=='simple': pass
if sys.argv[1]=='inside':
 s=once(s,'[Geodesic currents and intersection]\n','[Geodesic currents and intersection]\n\\samepage\n')
if sys.argv[1]=='allowed':
 s=once(s,r'\begin{definition}[Geodesic',r'''\pagebreak[0]
\begin{samepage}
\begin{definition}[Geodesic''')
 s=once(s,r'''of linked lines.
\end{definition}''',r'''of linked lines.
\end{definition}
\end{samepage}''')
q.write_text(s)
for ext in ('toc','aux','out'):shutil.copy(g/('main.'+ext),d)
with (d/'screen.txt').open('wb') as fp:subprocess.run(['pdflatex','-interaction=nonstopmode','-halt-on-error','-file-line-error','-output-directory=..','main.tex'],cwd=d/'source',stdout=fp,check=True)
subprocess.run(['pdftotext','-layout',d/'main.pdf',d/'text.txt'],check=True)
t=(d/'text.txt').read_text().split('\f')
r=PdfReader(d/'main.pdf');q=labels(d)['def:currents']
print(d.name,len(r.pages),q,r.get_destination_page_number(r.named_destinations[q['dest']])+1,warnings(d))
print('diff pages',[i for i,(x,y) in enumerate(zip(t,(g/'text.txt').read_text().split('\f')),1) if x!=y])
print(t[32][-161:],t[33][:176])

