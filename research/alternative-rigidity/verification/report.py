"""Typeset and verify the author's Chinese reading copy from its Markdown source."""
import argparse,hashlib,json,os,re,shutil,subprocess,tempfile
from pathlib import Path
from pypdf import PdfReader
v=Path(__file__).resolve().parent
a=v.parent
ap=argparse.ArgumentParser()
ap.add_argument('--out',type=Path,default=v/'report')
ap.add_argument('--artifacts',type=Path,default=a)
ap.add_argument('--images',type=Path)
args=ap.parse_args()
out=args.out.resolve()
out.mkdir(exist_ok=True,parents=True)
art=args.artifacts.resolve()
art.mkdir(exist_ok=True,parents=True)
def sha(f):return hashlib.sha256(f.read_bytes()).hexdigest()
src=a/'研究报告.md'
doc=src.read_text()
paper=doc.splitlines()[0].removeprefix('# ')
sections=re.split(r'(?m)^## (.+?)\n',doc)
titles=sections[1::2]
assert len(titles)==10
latex=r"""\documentclass[a4paper,11pt]{article}
\usepackage[margin=25mm,top=29mm,bottom=25mm,headheight=23pt,headsep=20pt,footskip=30pt]{geometry}
\usepackage{amsmath,amssymb,mathtools}
\usepackage{fontspec,xeCJK}
\setCJKmainfont[Script=Default,BoldFont=FandolHei-Regular.otf,ItalicFont=FandolKai-Regular.otf]{FandolSong-Regular.otf}
\setCJKsansfont[Script=Default,BoldFont=FandolHei-Bold.otf]{FandolHei-Regular.otf}
\setCJKmonofont[Script=Default]{FandolFang-Regular.otf}
\setmonofont[Scale=0.89]{lmmono10-regular.otf}
\usepackage{xcolor,fancyhdr,enumitem}
\definecolor{pine}{HTML}{146359}
\definecolor{ink}{HTML}{142E39}
\definecolor{muted}{HTML}{51696C}
\definecolor{linecolour}{HTML}{B5CCC5}
\usepackage[unicode,colorlinks,linkcolor=pine,urlcolor=pine,bookmarksopen]{hyperref}
\hypersetup{pdftitle={Theorem 1.3 的两条证明},pdfsubject={闭曲面测地流与泛型测度刚性}}
\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\color{muted}\sffamily\small 闭曲面上的测地流 \quad\textcolor{pine}{/}\quad 泛型测度刚性}
\fancyhead[R]{\color{pine}\sffamily\small THEOREM 1.3}
\fancyfoot[L]{\color{muted}\small\sffamily 数学研究报告 \quad 2026 年 12 月}
\fancyfoot[R]{\color{pine}\sffamily\bfseries\thepage\ \textcolor{muted}{/ 10}}
\renewcommand{\headrule}{\hbox to\headwidth{\color{linecolour}\leaders\hrule height 0.7pt\hfill}}
\setlength{\parindent}{0pt}
\setlength{\parskip}{5.0pt}
\setlength{\emergencystretch}{1em}
\setlist[enumerate]{label=\textcolor{pine}{\sffamily\bfseries\arabic*.},leftmargin=2em,itemsep=5pt,topsep=5pt}
\providecommand{\tightlist}{\setlength{\itemsep}{5pt}\setlength{\parskip}{0pt}}
\newcommand{\subhead}[1]{\par\addvspace{8pt}{\sffamily\bfseries\fontsize{13}{17}\selectfont\color{pine}#1\par}\nobreak\smallskip}
\newcommand{\chaptertitle}[2]{%
  \pdfbookmark[1]{#2}{part#1}%
  {\sffamily\bfseries\fontsize{19}{26}\selectfont\color{ink}%
   \textcolor{pine}{#1}\hspace{.75em}#2\par}\vspace{5pt}}
\begin{document}
\raggedbottom
\fontsize{11.7bp}{18.4bp}\selectfont
\setlength{\abovedisplayskip}{6pt}
\setlength{\belowdisplayskip}{6pt}
\setlength{\abovedisplayshortskip}{2pt}
\setlength{\belowdisplayshortskip}{5pt}
\pdfbookmark[0]{Theorem 1.3 的两条证明}{report}
"""
for n,(title,body) in enumerate(zip(titles,sections[2::2]),1):
    if n==1:
        latex+=r'{\color{pine}\sffamily\bfseries\fontsize{22}{28}\selectfont '+paper+r'\par}\vspace{9pt}'+'\n'
    else:latex+='\\clearpage\n'
    latex+='\\chaptertitle{'+f'{n:02d}'+'}{'+title+'}\n'
    chunk=subprocess.check_output(['pandoc','-f','markdown+tex_math_single_backslash','-t','latex',
        '--wrap=none'],input=body,text=True)
    chunk=re.sub(r'\\subsubsection\{([^}]+)\}\\label\{[^}]+\}',r'\\subhead{\1}',chunk)
    latex+=chunk+'\n'
latex+=r'\end{document}'+'\n'
tex=out/'report.tex'
tex.write_text(latex)
cmd=['xelatex','-interaction=nonstopmode','-halt-on-error','-file-line-error','-shell-restricted',tex.name]
with tempfile.TemporaryDirectory(prefix='report-zh-') as tmp:
    work=Path(tmp)
    shutil.copyfile(tex,work/tex.name)
    env=dict(os.environ,XDG_CACHE_HOME=tmp,TEXMFVAR=str(work/'texmf-var'))
    old=None
    for i in range(1,6):
        r=subprocess.run(cmd,cwd=work,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        log=(work/'report.log').read_text(errors='replace')
        (out/'report.log').write_text(log)
        if r.returncode:print(r.stdout.decode(errors='replace')[-1600:]);raise SystemExit(r.returncode)
        new=tuple(sha(work/('report.'+ext)) for ext in ('out','aux'))
        if old==new:break
        old=new
    else:raise RuntimeError('no convergence')
    pdf=art/'研究报告.pdf'
    shutil.copy2(work/'report.pdf',pdf)
issues=re.findall(r'(?m)^.*(?:Warning:|Overfull |Underfull |Missing character:|undefined references|^! ).*$',log)
r=PdfReader(pdf,strict=True)
for d in r.named_destinations.values():assert 0<=r.get_destination_page_number(d)<len(r.pages)
raw=subprocess.check_output(['pdftotext','-layout',str(pdf),'-'],text=True)
pages=raw.rstrip('\n\f').split('\f')
match=[n for n,(title,p) in enumerate(zip(titles,pages),1) if title not in re.sub(r'\s+','',p)]
info=dict(pages=len(r.pages),passes=i,issues=issues,mismatches=match,source=sha(src),pdf=sha(pdf),
    command=cmd,characters=[len(p) for p in pages],bookmarks=len(r.named_destinations))
print(info)
for j,p in enumerate(pages,1): print(j,' '.join(p.split())[:48], ' '.join(p.split())[-42:])
(out/'results.json').write_text(json.dumps(info,indent=2)+'\n')
if args.images:
    args.images.mkdir(exist_ok=True,parents=True)
    subprocess.run(['pdftoppm','-scale-to','920','-png',str(pdf),str(args.images/'p')],check=True)
if issues or match or len(r.pages)!=len(titles):raise SystemExit('Check page layout')

