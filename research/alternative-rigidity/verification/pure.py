"""Build the unconditional route with no historical entry or external module available.
Use the pinned upstream package cache but no project build products. Run from formalization.
"""
from pathlib import Path
import argparse, collections, hashlib, json, os, re, shutil, subprocess, sys, tempfile, zipfile
V = Path(__file__).resolve().parent
D = Path.cwd()
sys.dont_write_bytecode = True
sys.path.insert(0, str(D / "tools"))
import verify

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument('out', type=Path)
parser.add_argument('--keep', type=Path, help='new directory for the isolated proof')
parser.add_argument('--prepare-only', action='store_true')
args = parser.parse_args()
out = args.out.resolve()
out.mkdir(parents=True, exist_ok=True)
root = 'Grassmannian.Paper.Theorem_1_3.Alternative.Proof'
if args.keep:
    dest = args.keep.resolve()
    dest.mkdir(parents=True)
else:
    sandbox = tempfile.TemporaryDirectory(prefix='rigidity-pure-')
    dest = Path(sandbox.name)
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def save(fn,x): (out/fn).write_text(json.dumps(x,indent=2,ensure_ascii=False,sort_keys=True)+'\n')
def cp(p):
    q=dest/p
    q.parent.mkdir(parents=True,exist_ok=True)
    shutil.copy2(D/p,q)
    assert sha(q)==sha(D/p)
    return sha(q)
dag={}
files={}
danger = re.compile(r'\b(?:sorry(?:Ax)?|admit|axiom|unsafe|partial|native_decide|implemented_by|extern|run_tac|run_cmd|ofReduceBool|trustCompiler|bv_decide)\b')
def visit(m):
    if m in dag:return
    assert m.startswith('Grassmannian.') and not m.startswith(verify.EXTERNAL), m
    assert m not in verify.PROOFS.values() and m!=verify.MAIN, m
    p=m.replace('.','/')+'.lean'
    files[p]=cp(p)
    code=verify.source_code((dest/p).read_text())
    found=danger.findall(code)
    if found: raise RuntimeError((m,found))
    deps=sorted({d for _,d in verify.IMPORT.findall(code)})
    dag[m]=deps
    for d in deps:visit(d)
visit(root)
assert not (dest/'Grassmannian/External').exists()
for p in ['lake-manifest.json','lakefile.toml','lean-toolchain']:files[p]=cp(p)
for p in ['NoWidth.lean','PureReplay.lean']:
    shutil.copy2(V/p,dest/p)
    files[p]=sha(dest/p)
(dest/'Grassmannian.lean').write_text('module\n\npublic import '+root+'\n')
files['Grassmannian.lean']=sha(dest/'Grassmannian.lean')
save('sources.json',files)
save('imports.json',dag)
print(f'Isolated modules {len(dag)}. No External folder, other project theorem, admission or forbidden keyword.', flush=True)
with zipfile.ZipFile(out/'lean-standalone.zip','w',zipfile.ZIP_DEFLATED,compresslevel=8) as z:
    for p in sorted(files):
        info=zipfile.ZipInfo('rigidity/'+p)
        info.compress_type=zipfile.ZIP_DEFLATED
        info.external_attr=0o100644 << 16
        z.writestr(info,(dest/p).read_bytes())
if args.prepare_only:
    sys.exit(0)
(dest/'.lake').mkdir()
(dest/'.lake/packages').symlink_to((D/'.lake/packages').resolve(),target_is_directory=True)
env=dict(os.environ, LEAN_NUM_THREADS=os.environ.get('PROOF_THREADS','3'))
env.pop('LEAN_PATH',None)
env.pop('LEAN_SRC_PATH',None)
def run(fn,*cmd):
    print('Running',' '.join(cmd),flush=True)
    with (out/fn).open('w') as f:
        rc=subprocess.run(cmd,cwd=dest,env=env,stdout=f,stderr=subprocess.STDOUT).returncode
    log=(out/fn).read_text()
    if rc:
        print(log[-3000:],flush=True)
        raise SystemExit(rc)
    if 'declaration uses \u0060sorry\u0060' in log or 'sorryAx' in log:
        raise RuntimeError(fn+' unexpected admission')
    print(log.rstrip().splitlines()[-1],flush=True)
    return log
path=run('paths.log','lake','env','printenv','LEAN_PATH')
assert str(D/'.lake/build') not in path
build=run('lake.log','lake','build',root)
test=run('NoWidth.log','lake','env','lean','-j2','NoWidth.lean')
assert "'Grassmannian.theorem13_alternative' depends on axioms:" in test
replay=run('PureReplay.log','lake','env','lean','-j2','PureReplay.lean')
assert 'PASS.' in replay
assert not (dest/'Grassmannian/External').exists()
for p,s in files.items():assert sha(dest/p)==s
save('result.json',dict(root=root,modules=len(dag),oldEntry=False,externalModules=[],build=build.rstrip().splitlines()[-1],
    checks=test.count('depends on axioms:'),kernel=replay.splitlines(),sha256=sha(out/'lean-standalone.zip')))
print('PASS. Source-only build and empty-kernel replay.',flush=True)
