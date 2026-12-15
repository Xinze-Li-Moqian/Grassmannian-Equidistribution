"""Count actual Lean modules using the source verifier's comment-aware parser."""
import sys, subprocess, json, io, tarfile, hashlib
from pathlib import Path
root=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(root/'formalization/tools'))
from verify import IMPORT, source_code

def tree(rev):
    if rev=='work':
        base=root/'formalization'
        return {str(f.relative_to(base)):f.read_bytes() for f in [*base.glob('Grassmannian/**/*.lean'),base/'Grassmannian.lean']}
    data=subprocess.check_output(['git','archive',rev,'formalization'],cwd=root)
    with tarfile.open(fileobj=io.BytesIO(data)) as tar:
        return {f.name[14:]:tar.extractfile(f).read() for f in tar if f.isfile()
                and f.name.startswith('formalization/Grassmannian') and f.name.endswith('.lean')}

def stats(t):
    def module(f):return f[:-5].replace('/','.')
    dep={module(f):{m[2] for m in IMPORT.finditer(source_code(v.decode()))} for f,v in t.items()}
    core=set()
    def visit(m):
        if m not in core:
            core.add(m)
            for x in dep[m]:visit(x)
    visit('Grassmannian.Paper.Main')
    ext={k:v for k,v in t.items() if module(k) not in core and module(k)!='Grassmannian'}
    def size(group):return [len(group),sum(len(t[k].splitlines()) for k in group),sum(len(t[k]) for k in group)]
    return dict(total=size(t),core=size(set(t)-set(ext)-{'Grassmannian.lean'}),extensions=size(ext),entry=size(['Grassmannian.lean'])),ext

if __name__=='__main__':
    for rev in sys.argv[1:] or ['3499e9c5','0980bccf','work']:
        t=tree(rev)
        sizes,ext=stats(t)
        print(rev,sizes)
        if rev=='work':
            for f in sorted(ext):print(len(t[f].splitlines()),f)
