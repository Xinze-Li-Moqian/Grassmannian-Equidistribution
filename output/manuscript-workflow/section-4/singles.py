from paper import *
meta={9:'Linear return models',10:'Stable and unstable manifolds',11:'Transverse homoclinic returns',12:'Kupka--Smale transversality',13:'Birkhoff twist',14:'Angular closure',15:'Persistence under metric perturbations'}
for n in map(int,sys.argv[1:]):
 src=F/'source' if (F/'source/main.tex').is_file() else work
 item=next(a for a in assets.values() if a['label'].startswith('fig:') and labels(B)[a['label']]['number']==str(n))
 host=(src/us[item['unit']]['source']).read_text()
 fig=next(x for x in re.findall(r'\\begin\{figure\}.*?\\end\{figure\}',host,re.S) if item['label'] in x)
 d=N/f'checks/fig{n}'
 p=d/'source'
 for name in ('macros.tex',item['source']):
  (p/name).parent.mkdir(parents=True,exist_ok=True)
  shutil.copy2(src/name,p/name)
 pre=(src/'main.tex').read_text().split(r'\begin{document}')[0]
 fig=fig.replace(r'\ref{prop:analytic}',r'\textcolor{ReferenceBlue}{'+labels(B)['prop:analytic']['number']+'}')
 (p/'main.tex').write_text(pre+r'''\hypersetup{pdftitle={'''+meta[n]+r'''}}
\begin{document}
\pagestyle{empty}
\thispagestyle{empty}
\setcounter{figure}{'''+str(n-1)+'}\n'+fig+r'''
\end{document}
''')
 def execute(*args,where=d):
  with (d/'output.txt').open('a') as f:subprocess.run(args,cwd=where,stdout=f,stderr=subprocess.STDOUT,check=True)
 execute('latexmk','-norc','-pdf','-interaction=nonstopmode','-halt-on-error','-file-line-error','-outdir=..','main.tex',where=p)
 assert not warnings(d),warnings(d)
 dest=F/f'figure-{n}.pdf'
 execute('pdfcrop','--margins','8','main.pdf',dest)
 execute('pdftotext','-bbox',dest,'bbox.html')
 execute('pdftoppm','-r','264','-png','-singlefile',dest,F/f'figure-{n}')
 execute('pdftoppm','-r','123','-png','-singlefile',dest,'view')
 print(n,h(dest)[:16],item['label'])

