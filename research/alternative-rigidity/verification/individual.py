"""Run each new source directly, in addition to normal Lake builds."""
from pathlib import Path
import concurrent.futures, hashlib, json, os, subprocess, sys, time

v = Path(__file__).resolve().parent
out = Path(sys.argv[1]).resolve() if len(sys.argv) > 1 else v/'final'
f = Path.cwd()
assert (f/'lean-toolchain').is_file()
sources = json.loads((out/'new-files.json').read_text())
sources.update({'Grassmannian/Paper/Theorem_1_3/Proof.lean':None,
                '../research/lean/PeriodicRigidity.lean':None})
env = dict(os.environ, LEAN_NUM_THREADS='2')
def check(item):
    rel,orig=item
    s=hashlib.sha256((f/rel).read_bytes()).hexdigest()
    assert orig is None or s==orig
    cmd=['lake','env','lean','-j2',rel]
    start=time.monotonic()
    proc=subprocess.run(cmd,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    return dict(path=rel,command=cmd,sha256=s,code=proc.returncode,sec=round(time.monotonic()-start,2),log=proc.stdout)
with concurrent.futures.ThreadPoolExecutor(max_workers=2) as pool:
    results=[]
    for r in pool.map(check,sources.items()):
        results.append(r)
        print(r['path'],r['code'],r['sec'],r['log'],flush=True)
(out/'independent.json').write_text(json.dumps(results,indent=2,ensure_ascii=False)+'\n')
assert all(r['code']==0 for r in results)
print('PASS',len(results),'standalone checks, files with output:',sum(bool(r["log"]) for r in results))

