"""Build and audit the independent local first integrals note."""
import argparse, hashlib, json, re, shutil, subprocess, tempfile
from pathlib import Path
from collections import Counter
from pypdf import PdfReader, __version__

v=Path(__file__).resolve().parent
ap=argparse.ArgumentParser()
ap.add_argument('--out',type=Path,default=v/'supplement')
ap.add_argument('--artifacts',type=Path,default=v.parent)
ap.add_argument('--images',type=Path)
a=ap.parse_args()
out=a.out.resolve()
name='local-first-integrals'
src=v.parent/(name+'.tex')
pdf=a.artifacts.resolve()/(name+'.pdf')
out.mkdir(exist_ok=True,parents=True)
pdf.parent.mkdir(exist_ok=True,parents=True)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
cmd=['pdflatex','-interaction=nonstopmode','-halt-on-error','-file-line-error','-shell-restricted',src.name]
with tempfile.TemporaryDirectory(prefix='first-integrals-') as tmp:
    w=Path(tmp)
    shutil.copyfile(src,w/src.name)
    old=None
    for i in range(1,8):
        proc=subprocess.run(cmd,cwd=w,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
        log=(w/(name+'.log')).read_text(errors='replace')
        (out/(name+'.log')).write_text(log)
        if proc.returncode:
            print(proc.stdout.decode(errors='replace')[-1600:])
            raise SystemExit(proc.returncode)
        new=tuple(sha(w/(name+'.'+s)) for s in ['aux','out'])
        if old==new:break
        old=new
    else:raise RuntimeError('references not stable')
    for ext in ['aux','out']:shutil.copy2(w/(name+'.'+ext),out/(name+'.'+ext))
    shutil.copy2(w/pdf.name,pdf)
issues=re.findall(r'(?m)^.*(?:Warning:|Overfull |Underfull |multiply defined|undefined references|^! ).*$',log)
src_text=src.read_text()
labels=re.findall(r'\\label\{([^}]+)\}',src_text)
refs=re.findall(r'\\(?:eq)?ref\{([^}]+)\}',src_text)
assert len(labels)==len(set(labels)) and set(refs)<=set(labels)
raw=subprocess.check_output(['pdftotext','-layout',str(pdf),'-'],text=True)
assert '??' not in raw and 'Corollary 5.1' in raw and 'Theorem 1.1' in raw
doc=PdfReader(pdf,strict=True)
dest=doc.named_destinations
for d in dest.values():assert 0<=doc.get_destination_page_number(d)<len(doc.pages)
links=Counter()
for page in doc.pages:
    for ref in page.get('/Annots',[]):
        annot=ref.get_object()
        if annot['/Subtype']!='/Link':continue
        act=annot['/A']
        links[act['/S']]+=1
        if act['/S']=='/GoTo':assert act['/D'] in dest
        else:assert act['/S']=='/URI' and act['/URI'].startswith('https://doi.org/')
info=dict(pages=len(doc.pages),passes=i,labels=len(labels),refs=len(refs),links=links,
          issues=issues,pypdf=__version__,source=sha(src),pdf=sha(pdf),command=cmd)
print(info)
(out/'results.json').write_text(json.dumps(info,indent=2)+'\n')
if a.images:
    a.images.mkdir(exist_ok=True,parents=True)
    subprocess.run(['pdftoppm','-scale-to','900','-png',str(pdf),str(a.images/'page')],check=True)
if issues:raise SystemExit('Layout warnings')
