"""Rebuild the complete library in a fresh directory containing only sources and the upstream cache."""
from pathlib import Path
import argparse,json,os,shutil,subprocess,tempfile,hashlib
V=Path(__file__).resolve().parent
D=Path.cwd()
ap=argparse.ArgumentParser(description=__doc__)
ap.add_argument('out',type=Path)
ap.add_argument('--keep',type=Path)
ap.add_argument('--compare',type=Path)
args=ap.parse_args()
out=args.out.resolve()
out.mkdir(exist_ok=True,parents=True)
if args.keep:
    dest=args.keep.resolve()
    dest.mkdir(parents=True)
else:
    tmp=tempfile.TemporaryDirectory(prefix='alternative-cold-')
    dest=Path(tmp.name)
files=sorted((D/'Grassmannian').rglob('*.lean'))+[D/'Grassmannian.lean']
files += [D/p for p in ['lean-toolchain','lakefile.toml','lake-manifest.json','README.md',
                         'tools/verify.py','tools/Graph.lean','tools/Statements.lean']]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def checksums():return {str(p.relative_to(D)):sha(p) for p in files}
before=checksums()
for p in files:
    q=dest/p.relative_to(D)
    q.parent.mkdir(parents=True,exist_ok=True)
    shutil.copy2(p,q)
assert not list(dest.rglob('*.olean'))
assert before=={k:sha(dest/k) for k in before}
(out/'input.json').write_text(json.dumps(before,indent=2)+'\n')
(dest/'.lake').mkdir()
(dest/'.lake/packages').symlink_to((D/'.lake/packages').resolve(),target_is_directory=True)
env=dict(os.environ,CHECK_FILES='no')
env.pop('LEAN_PATH',None)
env.pop('LEAN_SRC_PATH',None)
subprocess.run(['sh',str(V/'build.sh'),str(out)],cwd=dest,check=True,env=env)
assert before==checksums()
if args.compare:
    for p in ['closures.json','new-files.json','regression.json','overlaps.json','scope.json','summary.json']:
        assert json.loads((out/p).read_text())==json.loads((args.compare/p).read_text()),p
        print('identical',p,flush=True)
print('PASS. Fresh library build, source digests and audited closures.',flush=True)
