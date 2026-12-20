"""One-time guarded local install from the independently verified Overleaf clone."""
from paper import *
if not __debug__:raise RuntimeError('Run without -O.')
v=L.parent/'verified'
pub,tree,parent=(F/'source-commit.txt').read_text().splitlines()
assert subprocess.check_output(['git','rev-parse','HEAD','HEAD^{tree}','HEAD^'],cwd=v).decode().splitlines()==[pub,tree,parent]
assert subprocess.check_output(['git','status','--porcelain'],cwd=v)==b''
source=tex(v)
assert source==inz(F/'source.zip')==tex(F/'source')==tex(L)
baseline={r['file']:r['sha256'] for r in table(B/'local-files.csv')}
def local():return {p.relative_to(O).as_posix():h(p) for p in O.rglob('*') if p.is_file()}
assert {k:v for k,v in baseline.items() if k.endswith('.tex')}==source0
initial=local()
assert local()==baseline,('Local changes require review before installing',diff(initial,baseline))
assert set(source)-set(source0)=={contact} and not (set(source0)-set(source))
assert len(diff(source,source0))==21
tmp=N/'checks/install'
tmp.mkdir()
for k in sorted(diff(source,source0)):
 t=tmp/k
 t.parent.mkdir(parents=True,exist_ok=True)
 shutil.copyfile(v/k,t)
 assert h(t)==source[k] and (O/k).parent.resolve()==(O/k).parent
for k in [contact]+sorted(diff(source,source0)-{contact}):
 d=O/k
 if k==contact:
  os.link(tmp/k,d)
 else:
  assert not d.is_symlink() and h(d)==source0[k]==h(S/k)
  old=tmp/'previous'/k
  old.parent.mkdir(parents=True,exist_ok=True)
  os.link(d,old)
  assert os.path.samefile(old,d) and h(d)==source0[k]
  os.replace(tmp/k,d)
  assert h(old)==source0[k]
 assert h(d)==source[k]
assert local()==dict(baseline,**source)
assert tex(O)==source
save(F/'remote-files.csv',[dict(file=f,baseline=source0.get(f,''),action='新增' if f==contact else '保留' if source0[f]==source[f] else '修改',delivery_sha256=source[f],clone_sha256=h(v/f),local_sha256=h(O/f),worktree_sha256=h(L/f)) for f in expand(v)[1]])
log('独立回读的稿件已同步至本地正式目录。逐文件核对保护既有内容，仅写入 21 个已验收的变化。原有 AGENTS.md、main.pdf、overleaf-source.zip 未改动，最新文稿只认 notation/final。')
print('Local source installed and verified',pub,len(source),Counter(r['action'] for r in table(F/'remote-files.csv')))

