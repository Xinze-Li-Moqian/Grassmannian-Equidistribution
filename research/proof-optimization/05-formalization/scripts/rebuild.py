"""Rebuild the captured Grassmannian library. Upstream *package* objects are read only.
No live Grassmannian project object enters LEAN_PATH.
"""
import argparse, concurrent.futures as cf, hashlib, importlib.util, json, os, pathlib, re
import subprocess, sys, time, zipfile
from pathlib import Path

home=Path(__file__).resolve().parents[1]
repository=home.parents[2]
capture=home.parent/'00-baseline'
snapshot=capture/'sources-and-history.zip'
work=home/'.work'
src=work/'src'
lib=work/'lib'
logs=home/'logs'
pkgs=repository/'formalization/.lake/packages'
lean=Path.home()/'.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean'
def digest(b): return hashlib.sha256(b).hexdigest()
def extract():
    assert digest(snapshot.read_bytes())==(capture/'archive.sha256').read_text().split()[0]
    expected={l[66:]:l[:64] for l in (capture/'files.sha256').read_text().splitlines()}
    with zipfile.ZipFile(snapshot) as z:
        for name in z.namelist():
            if not name.startswith('formalization/'):continue
            rel=Path(name).relative_to('formalization')
            assert '..' not in rel.parts
            contents=z.read(name)
            assert digest(contents)==expected[name]
            dst=src/rel
            dst.parent.mkdir(parents=True,exist_ok=True)
            if not dst.exists() or digest(dst.read_bytes()) != expected[name]:dst.write_bytes(contents)
    lib.mkdir(parents=True,exist_ok=True)
    logs.mkdir(parents=True,exist_ok=True)

def env(include=None):
    paths=[str(lib)]
    if include:paths.insert(0,str(include))
    for pkg in json.loads((src/'lake-manifest.json').read_text())['packages']:
        p=pkgs/pkg['name']/'.lake/build/lib/lean'
        if p.is_dir():paths.append(str(p))
    return dict(os.environ,LEAN_PATH=os.pathsep.join(paths),LEAN_NUM_THREADS='1')

def checker():
    spec=importlib.util.spec_from_file_location('grass_verifier',src/'tools/verify.py')
    mod=importlib.util.module_from_spec(spec)
    sys.dont_write_bytecode=True
    spec.loader.exec_module(mod)
    return mod

def run(args):
    extract()
    version=subprocess.check_output([lean,'--version'],text=True).strip()
    project=checker()
    count,lines=project.sources()
    info=dict(snapshot_sha256=digest(snapshot.read_bytes()),toolchain=(src/'lean-toolchain').read_text().strip(),
              compiler=version,project_files=count,source_lines=lines,packages={})
    assert info['toolchain'].split(':v')[1] in version
    for pkg in json.loads((src/'lake-manifest.json').read_text())['packages']:
        rev=subprocess.check_output(['git','-C',pkgs/pkg['name'],'rev-parse','HEAD'],text=True).strip()
        assert rev ==pkg['rev'],(pkg['name'],rev,pkg['rev'])
        info['packages'][pkg['name']]=rev
    print(version,count,lines,flush=True)
    (logs/'build-info.json').write_text(json.dumps(info,indent=2)+'\n')
    modules={}
    deps={}
    for p in sorted((src/'Grassmannian').rglob('*.lean'))+[src/'Grassmannian.lean']:
        k='.'.join(p.relative_to(src).with_suffix('').parts)
        modules[k]=p
        deps[k]={dep for _,dep in project.IMPORT.findall(project.source_code(p.read_text()))}
    for k,s in deps.items():assert s<=modules.keys(),k
    heights={}
    def priority(k):
        if k not in heights:
            heights[k]=max([priority(j)+1 for j in modules if k in deps[j]]+[0])
        return heights[k]
    queue=sorted(modules,key=lambda k:(-priority(k),k))
    env0=env()
    def build(k):
        p=modules[k]
        out=lib/p.relative_to(src).with_suffix('.olean')
        out.parent.mkdir(parents=True,exist_ok=True)
        stamp=out.with_suffix('.checked')
        if args.resume and stamp.exists() and out.is_file() and stamp.read_text()==info['snapshot_sha256']:
            return True,'cached',''
        start=time.monotonic()
        cmd=[str(lean),'-j1','-R',str(src),'-o',str(out),str(p.relative_to(src))]
        r=subprocess.run(cmd,cwd=src,env=env0,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
        if not r.returncode:stamp.write_text(info['snapshot_sha256'])
        return not r.returncode,round(time.monotonic()-start,3),r.stdout
    running={}
    done=set()
    rows=[]
    with cf.ThreadPoolExecutor(max_workers=args.jobs) as pool, (logs/'build.log').open('w') as log:
        while queue or running:
            while len(running)<args.jobs:
                k=next((j for j in queue if deps[j]<=done),None)
                if k is None: break
                queue.remove(k)
                running[pool.submit(build,k)]=k
            assert running,'cycle'
            for fut in cf.wait(running,return_when=cf.FIRST_COMPLETED).done:
                k=running.pop(fut)
                ok,sec,output=fut.result()
                if output or not ok:print(k,output,file=log,flush=True)
                if not ok:
                    print('Failed:',k,output[:2000],flush=True)
                    sys.exit(1)
                done.add(k)
                rows.append(f'{k}\t{sec}\t{digest(modules[k].read_bytes())}\n')
                if len(done)%50==0 or len(done)==len(modules):
                    print(len(done),k,flush=True)
                    print(len(done),k,file=log,flush=True)
        print('PASS',len(done),'project source files',file=log)
    (logs/'modules.tsv').write_text('module\tseconds\tsha256\n'+''.join(sorted(rows)))
    print('PASS',len(done),'project source files',flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--jobs',type=int,default=2)
    parser.add_argument('--resume',action='store_true',help='reuse only successful objects from this exact snapshot')
    run(parser.parse_args())

