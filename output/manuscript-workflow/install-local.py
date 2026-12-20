from preflight import *
V=L.parent/'verified'
verify()
def gate(r,*args):return subprocess.check_output(['git',*args],cwd=r,text=True)
assert gate(V,'rev-parse','HEAD').strip()==target and tex(V)==t1
assert gate(V,'rev-parse','HEAD^{tree}').strip()==tree
assert not gate(V,'status','--porcelain')
assert gate(O,'rev-parse','HEAD').strip()=='40da05f988ccd1039558c91a0aecd14435335520'
assert not gate(O,'diff','--cached','--name-only')
assert gate(O,'status','--porcelain')==(W/'stage0/local.txt').read_text()
other=lambda:{str(p.relative_to(O)):digest(p.read_bytes()) for p in O.rglob('*') if p.is_file() and p.suffix!='.tex'}
excluded=other()
assert set(excluded)=={'AGENTS.md','main.pdf','overleaf-source.zip'}
def put(src,dst,h):
 assert not dst.exists() and not dst.is_symlink()
 dst.parent.mkdir(mode=0o755,parents=True,exist_ok=True)
 assert dst.resolve().parent==dst.parent
 raw=src.read_bytes()
 assert digest(raw)==h
 with dst.open('xb') as handle:handle.write(raw)
 assert digest(dst.read_bytes())==h
backup=W/'stage0/local-retained'
backup.mkdir(exist_ok=False)
# Retain copies of the unchanged common files and the former entry point.
for rel in sorted(set(t0)&set(t1)):
 src=O/rel
 put(src,backup/rel,t0[rel])
 shutil.copystat(src,backup/rel)
for rel in sorted(set(t1)-set(t0)):put(V/rel,O/rel,t1[rel])
tmp=W/'stage0/entry-after-check.tmp'
put(V/'main.tex',tmp,t1['main.tex'])
assert all(digest((O/k).read_bytes())==h for k,h in t0.items())
assert all(digest((O/k).read_bytes())==h for k,h in t1.items() if k!='main.tex')
assert digest((O/'main.tex').read_bytes())==digest((backup/'main.tex').read_bytes())==t0['main.tex']
os.replace(tmp,O/'main.tex')
seen=[]
flat(O,seen=seen)
assert sorted(seen)==sorted(t1)
for rel in sorted(set(t0)-set(t1)):
 src=O/rel;dst=backup/rel
 dst.parent.mkdir(parents=True,exist_ok=True)
 assert not dst.exists() and src.is_file() and not src.is_symlink() and digest(src.read_bytes())==t0[rel]
 src.rename(dst)
 assert digest(dst.read_bytes())==t0[rel]
assert tex(backup)==t0
assert tex(O)==tex(V)==tex(L)==tex(F/'source')==t1
assert not gate(O,'diff','--cached','--name-only')
assert excluded==other()
assert gate(O,'rev-parse','HEAD').strip()=='40da05f988ccd1039558c91a0aecd14435335520'
(W/'stage0/retained-hashes.json').write_text(json.dumps({'retained_old_tex':tex(backup),'unchanged_non_tex':excluded},indent=2)+'\n')
log('### 更新本地正式源码\n\n安装前再次比对原 32 份源码、主仓库的原状态以及新克隆。先写 54 个新路径，复查原文件散列才切换 main.tex，旧的 7 节与 22 件图移存至 stage0/local-retained。原入口、宏和书目也留有副本，复算 32/32 与基线相同。现有 AGENTS.md、旧的 main.pdf 和 overleaf-source.zip 保持原样。主仓库未暂存、提交或推送。')
print('saved',len(tex(backup)),'installed',len(tex(O)),'preserved',list(other()))
