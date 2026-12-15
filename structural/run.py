"""Build a fresh checkout with pinned packages and measure the project only."""
from pathlib import Path
import argparse, json, os, resource, subprocess, time, hashlib, gzip

p = argparse.ArgumentParser()
p.add_argument('formalization',type=Path)
p.add_argument('output',type=Path)
p.add_argument('packages',type=Path)
args=p.parse_args()
here=Path(__file__).resolve().parent
root=args.formalization.resolve()
out=args.output.resolve()
out.mkdir(parents=True, exist_ok=True)
packages=args.packages.resolve()
def get(*cmd,cwd=root):
    return subprocess.check_output(cmd,cwd=cwd,text=True).strip()
assert not (root/'.lake').exists(), 'use a fresh checkout'
pins={}
for pkg in json.loads((root/'lake-manifest.json').read_text())['packages']:
    d=packages/pkg['name']
    pins[pkg['name']]=get('git','rev-parse','HEAD',cwd=d)
    assert pins[pkg['name']]==pkg['rev'] and not get('git','status','--porcelain','--untracked-files=no',cwd=d)
(root/'.lake').mkdir()
(root/'.lake/packages').symlink_to(packages,target_is_directory=True)
os.environ['LEAN_NUM_THREADS']='6'
files=sorted(root.glob('Grassmannian/**/*.lean'))+[root/'Grassmannian.lean']
def inventory():
    return {str(f.relative_to(root)):hashlib.sha256(f.read_bytes()).hexdigest() for f in files}
inv=inventory()
(out/'sources.json').write_text(json.dumps(inv,indent=2)+'\n')
version=get('lean','--version')
with (out/'build.log').open('w') as log:
    start=time.monotonic()
    subprocess.run(['lake','build'],cwd=root,stdout=log,stderr=subprocess.STDOUT,check=True)
    elapsed=time.monotonic()-start
usage=resource.getrusage(resource.RUSAGE_CHILDREN)
stats=dict(pins=pins,lean=version,threads=6,seconds=elapsed,peakRSS=usage.ru_maxrss,
           platform=os.uname().sysname,bytes=sum(f.stat().st_size for f in files))
(out/'build.json').write_text(json.dumps(stats,indent=2)+'\n')
print(stats,flush=True)
subprocess.run(['python3','tools/verify.py','--no-build','--out',out],cwd=root,check=True)
subprocess.run(['lake','env','lean',here.parent/'research/Depth.lean'],cwd=root,check=True,
               env=dict(os.environ,GE_DEPTH=str(out/'depth.tsv')))
subprocess.run(['python3',here/'independent.py',out,'--project',root],check=True,
               stdout=subprocess.DEVNULL)
assert inv==inventory()
