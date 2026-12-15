"""Sum all versioned Lean sources, also counting drivers and standalone experiments."""
import sys,subprocess,json
from pathlib import Path
root=Path(__file__).resolve().parents[1]
def git(*args):return subprocess.check_output(['git',*args],cwd=root)
def classify(f):
    if f.startswith('formalization/Grassmannian'):return 'active'
    if f.startswith('formalization/tools/'):return 'drivers'
    if f.startswith('research/'):return 'priorResearch'
    if f.startswith('structural/'):return 'structuralResearch'
    return 'other'
def files(rev):
    import tarfile,io
    names=git('ls-tree','-r','--name-only',rev).decode().splitlines()
    data=git('archive',rev,*[f for f in names if f.endswith('.lean')])
    with tarfile.open(fileobj=io.BytesIO(data)) as tar:
        for f in tar:
            if f.isfile() and f.name.endswith('.lean'):
                yield f.name,tar.extractfile(f).read()
def census(rev):
    counts={}
    for f,b in files(rev):
        for k in ('all',classify(f)):
            row=counts.setdefault(k,[0,0,0])
            row[0]+=1
            row[1]+=len(b.splitlines())
            row[2]+=len(b)
    return counts
print(json.dumps({r:census(r) for r in ('3499e9c5','0980bccf',sys.argv[1] if len(sys.argv)>1 else 'HEAD')},indent=2))
