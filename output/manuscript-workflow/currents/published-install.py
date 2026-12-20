"""Copy only the twelve verified TeX files, rechecking each destination immediately before rename."""
from guards import *
import tempfile,stat
guard_original();guard_release();guard_origin()
base=(B/'revision.txt').read_text().splitlines()[0]
rev,tree,parent=(F/'source-commit.txt').read_text().splitlines()
v=L.parent/'verified'
assert parent==base and git(v,'rev-parse','HEAD')==git(L,'rev-parse','HEAD')==rev
assert git(v,'rev-parse','HEAD^{tree}')==tree==git(L,'rev-parse','HEAD^{tree}')
assert git(v,'rev-parse','HEAD^')==parent
assert (F/'overleaf.txt').read_text().splitlines()[-1]==rev+'\trefs/heads/main'
assert tex(v)==tex(L)==tex(R)==inz(F/'source.zip')
assert not git(v,'status','--porcelain') and not git(L,'status','--porcelain')
assert len(git(v,'ls-files').splitlines())==len(tex(v))==60
rows=[]
for r in sorted(changed_files):
 p=O/r
 assert p.is_file() and not p.is_symlink() and p.resolve().is_relative_to(O)
 assert h(p)==source0[r]
 mode=stat.S_IMODE(p.stat().st_mode)
 with tempfile.NamedTemporaryFile(mode='wb',delete=False,dir=p.parent,prefix='.sync-geodesic-',suffix='.tmp') as temp:
  temp.write((v/r).read_bytes())
  temp.flush();os.fsync(temp.fileno())
 q=Path(temp.name)
 q.chmod(mode)
 assert h(q)==h(R/r)
 assert h(p)==source0[r],f'Parallel edit of {r}'
 os.replace(q,p)
 rows.append(dict(source=r,before=source0[r],installed=h(p),published=h(v/r)))
 save(N/'records/installation.csv',rows)
assert diff(inventory(O),json.loads((B/'local.json').read_text()))==changed_files
assert all(r['installed']==r['published'] for r in rows)
assert tex(O)==tex(v)
guard_root()
save(F/'installation.csv',rows)
log('独立 Overleaf 克隆验证后逐文件二次核对，原子更新本地 12 项。除正式 TeX 外的本地文件与基线相同。未写 GitHub 暂存区。')
print(len(rows),rev)

