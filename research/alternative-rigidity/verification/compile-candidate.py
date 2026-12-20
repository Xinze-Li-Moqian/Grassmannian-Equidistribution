"""Build in a throwaway copy, keeping the live Overleaf tree read-only.
Run with optional --keep /absolute/empty/work-directory for visual inspection.
"""
import argparse, difflib, hashlib, json, os, re, shutil, subprocess, tempfile
from pathlib import Path

V = Path(__file__).resolve().parent
A = V.parent
root = A.parents[1]
p=argparse.ArgumentParser()
p.add_argument('--keep',type=Path)
p.add_argument('--original',action='store_true',help='also compile unchanged manuscript')
p.add_argument('--source',type=Path,default=root/'overleaf')
p.add_argument('--out',type=Path,default=V/'tex')
p.add_argument('--artifacts',type=Path,default=A)
args=p.parse_args()
src=args.source.resolve()
deliver=args.artifacts.resolve()
if deliver==src or src in deliver.parents: raise RuntimeError('no artifacts under Overleaf')
deliver.mkdir(exist_ok=True,parents=True)
out=args.out.resolve()
out.mkdir(exist_ok=True,parents=True)
tmp=tempfile.TemporaryDirectory(prefix='paper-alt-') if not args.keep else None
work=Path(tmp.name) if tmp else args.keep.resolve()
if src==work or work in src.parents or src in work.parents: raise RuntimeError('staging must be outside the source tree')
work.mkdir(exist_ok=True,parents=True)
if list(work.iterdir()): raise RuntimeError('staging directory must be empty')
def sha(f): return hashlib.sha256(f.read_bytes()).hexdigest()
def source_hashes(): return {str(p.relative_to(src)):sha(p) for p in sorted(src.rglob('*.tex'))}
def write(p,s):
    p.parent.mkdir(exist_ok=True,parents=True)
    p.write_text(s)
manifest=source_hashes()
for name in manifest:
    write(work/name,(src/name).read_text())

def compile(name):
    cmd=['pdflatex','-interaction=nonstopmode','-halt-on-error','-file-line-error','-shell-restricted',name+'.tex']
    old=None
    for n in range(1,8):
        proc=subprocess.run(cmd,cwd=work,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        log=(work/(name+'.log')).read_text(errors='replace')
        write(out/(name+'.log'),log)
        if proc.returncode:
            print(proc.stdout.decode(errors='replace')[-2100:]); raise RuntimeError(name+' failed')
        state=tuple(sha(work/(name+'.'+ext)) for ext in ('aux','out','toc') if (work/(name+'.'+ext)).exists())
        if old==state: break
        old=state
    else: raise RuntimeError('references did not stabilize')
    for suffix in ['.aux','.out','.toc']:
        f=work/(name+suffix)
        if f.is_file(): shutil.copyfile(f,out/f.name)
    pdf=work/(name+'.pdf')
    summary=subprocess.check_output(['pdfinfo',pdf],text=True)
    pages=int(re.search(r'Pages:\s+(\d+)',summary).group(1))
    text=subprocess.check_output(['pdftotext','-layout',pdf,'-'],text=True)
    issues=re.findall(r'(?m)^.*(?:Warning:|Overfull |Underfull |multiply defined|undefined references|^! ).*$',log)
    aux=(work/(name+'.aux')).read_text()
    stat=dict(pages=pages,passes=n,labels=len(re.findall(r'^\\newlabel\{',aux,re.M)),
        entries=len(re.findall(r'^\\bibcite\{',aux,re.M)),issues=issues,question_marks=text.count('??'),
        fingerprint=sha(pdf),command=cmd)
    print(name,stat,flush=True)
    if stat['question_marks'] or any(('undefined' in s or 'multiply defined' in s or 'destination with' in s or 'does not exist' in s) for s in issues):
        raise RuntimeError('unresolved labels or destinations: '+name)
    if name!='original': shutil.copyfile(pdf,deliver/pdf.name)
    return stat
stats={}
if args.original:
    shutil.copyfile(work/'main.tex',work/'original.tex')
    stats['original']=compile('original')
# Update only two descriptions of the old proof in this disposable integration copy.
outline='sections/01-introduction/20-outline.tex'
opening='sections/03-conjugate-points/00-opening.tex'
s=(work/outline).read_text()
i=s.index('In Section~\\ref{sec:analytic} we return')
j=s.index('On $\\mathcal O$',i)
s=s[:i]+r"""In Section~\ref{sec:analytic} we apply the same support argument
to every open subset of $\mathcal K_g$. This gives a dense set
of periodic vectors there. We also use the three times to show
that $u=(F-1)/2$ is smooth on $\mathcal K_g$. At any periodic
vector admitting a nondegenerate return, the differential of
this first integral vanishes. A conformal perturbation preserving
a given closed geodesic, followed by a Baire argument, shows that
such vectors are generically dense in $\mathcal K_g$. Thus $u$ is
locally constant there. Its one-sided Fourier expansion propagates
a constant germ throughout $S^gM$, and $u_0=0$ gives $u=0$.
On a nonorientable surface the argument applies to a local branch
of the positive Fourier part on the orientation cover. This proves
Theorem~\ref{thm:rigidity}.

"""+s[j:]
write(work/outline,s)
s=(work/opening).read_text()
a=s.index('In Section~\\ref{sec:dynamics}')
b=s.index('\\pagebreak',a)
write(work/opening,s[:a]+r"""In Section~\ref{sec:dynamics} we shall use the support inclusion
to find periodic vectors in every open subset of $\mathcal K_g$.
We first record the consequence for $\mathcal K_g$ itself.

"""+s[b:])
main=(work/'main.tex').read_text()
entry=r'\input{sections/04-rigidity/index}'
assert main.count(entry)==1
new=main.replace(entry,r'\input{section4-alternative}').replace('pdftitle={A C','pdftitle={Research draft. A C')
write(work/'candidate-full.tex',new)
shutil.copyfile(A/'section4-alternative.tex',work/'section4-alternative.tex')
# The four references used solely for the previous proof remain in the
# historical manuscript. Do not leave uncited bibliography entries in this copy.
removed=['AbbondandoloMajer','CO','Contreras','Whitney']
bibtext=(work/'references.tex').read_text()
for key in removed:
    pat=r'(?m)^\\bibitem\{'+re.escape(key)+r'\}\n(?:[^\n]+\n)+\n'
    bibtext,count=re.subn(pat,'',bibtext)
    if count!=1: raise RuntimeError('bibliography changed for '+key)
write(work/'references.tex',bibtext)
delta=[]
for rel in ['main.tex',outline,opening,'references.tex']:
    revised=new if rel=='main.tex' else (work/rel).read_text()
    delta.extend(difflib.unified_diff((src/rel).read_text().splitlines(keepends=True),
        revised.splitlines(keepends=True),'a/'+rel,'b/'+rel))
write(out/'context.patch',''.join(delta))
stats['candidate-full']=compile('candidate-full')
cites=lambda t:{k for group in re.findall(r'^\\citation\{([^}]+)\}',t,re.M) for k in group.split(',')}
entries=lambda t:set(re.findall(r'^\\bibcite\{([^}]+)\}',t,re.M))
candidate_aux=(work/'candidate-full.aux').read_text()
if entries(candidate_aux)!=cites(candidate_aux):
    raise RuntimeError('bibliography mismatch: '+str(entries(candidate_aux)^cites(candidate_aux)))
# Only external labels required by this section are imported in the reading copy.
sec=(work/'section4-alternative.tex').read_text()
internal=set(re.findall(r'\\label\{([^}]+)\}',sec))
external=set(re.findall(r'\\(?:eq)?ref\{([^}]+)\}',sec))-internal
aux=(work/'candidate-full.aux').read_text()
used=[line for line in aux.splitlines() if line.startswith('\\newlabel{') and line.split('{',1)[1].split('}',1)[0] in external]
if len(used)!=len(external): raise RuntimeError('missing external reference')
write(work/'companion.aux','\n'.join(used)+'\n')
shutil.copyfile(work/'companion.aux',out/'companion.aux')
# Keep the original bibliography numbers and entries in the standalone copy.
bib=(work/'references.tex').read_text()
keys=set(re.findall(r'\\cite(?:\[[^]]+\])?\{([^}]+)\}',sec))
items=re.findall(r'(?s)\\bibitem\{([^}]+)\}(.*?)(?=\\bibitem\{|\\end\{thebibliography\})',bib)
nos=dict(re.findall(r'\\bibcite\{([^}]+)\}\{(\d+)\}',aux))
assert keys.issubset(nos)
refs=bib[:bib.index(r'\bibitem')]+''.join(r'\bibitem['+nos[k]+']{'+k+'}'+body for k,body in items if k in keys)+r'\end{thebibliography}'
pre=main.split(r'\title[')[0].replace(r'\usepackage[colorlinks',r'\usepackage{xr-hyper}'+'\n'+r'\usepackage[colorlinks')
wrapper=pre+r"""
\hypersetup{pdftitle={Generic rigidity of invariant measures. Candidate Section 4}}
\externaldocument{companion}[candidate-full.pdf]
\begin{document}
\markboth{Generic rigidity of invariant measures}{Generic rigidity of invariant measures}
\setcounter{section}{3}
\input{section4-alternative}
"""+refs+'\n'+r'\end{document}'+'\n'
figure_no=int(re.search(r'\\newlabel\{fig:marked-returns\}\{\{(\d+)\}',aux).group(1))
wrapper=wrapper.replace(r'\setcounter{section}{3}',r'\setcounter{section}{3}'+'\n'+r'\setcounter{figure}{'+str(figure_no-1)+'}')
write(work/'reading-copy.tex',wrapper)
write(out/'reading-copy.tex',wrapper)
stats['section4-alternative']=compile('reading-copy')
(work/'reading-copy.pdf').replace(work/'section4-alternative.pdf')
(deliver/'reading-copy.pdf').replace(deliver/'section4-alternative.pdf')
if source_hashes()!=manifest: raise RuntimeError('upstream source changed during the build')
write(out/'results.json',json.dumps(dict(build=stats,external=sorted(external),
    internal=sorted(internal),citations=sorted(keys),sourceSha256=manifest,
    sectionSha256=sha(A/'section4-alternative.tex'),official_sources_unchanged=True,
    removedUncitedInCopy=removed,uncitedInCopy=sorted(entries(candidate_aux)-cites(candidate_aux))),indent=2)+'\n')
if tmp: tmp.cleanup()
