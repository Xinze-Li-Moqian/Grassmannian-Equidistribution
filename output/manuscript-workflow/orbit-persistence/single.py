from paper import *
p=N/'checks/figure/source'
src=L
for name in ('macros.tex',model):
 (p/name).parent.mkdir(parents=True,exist_ok=True)
 shutil.copy2(src/name,p/name)
host=(src/unit).read_text()
pre=(src/'main.tex').read_text().split(r'\begin{document}')[0]
fig=re.search(r'\\begin\{figure\}.*?\\end\{figure\}',host,re.S)[0]
assert r'\label{fig:persistent-crossing}' in fig
num=labels(B)[key]['number']
(p/'main.tex').write_text(pre+r'''\hypersetup{pdftitle={Persistence under metric perturbations}}
\begin{document}
\pagestyle{empty}
\thispagestyle{empty}
\setcounter{figure}{'''+str(int(num)-1)+'}\n'+fig+r'''
\end{document}
''')
print('standalone, figure',num)
