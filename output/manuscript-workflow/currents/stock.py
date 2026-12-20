from guards import *
guard_original()
guard_origin()
guard_release()
d=L.parent/'verified'
rev,tree,b0=(F/'source-commit.txt').read_text().splitlines()
assert (F/'overleaf.txt').read_text().splitlines()[0]==b0+'\trefs/heads/main'
assert (F/'overleaf.txt').read_text().splitlines()[-1]==rev+'\trefs/heads/main'
assert git(d,'rev-parse','HEAD')==rev and git(d,'rev-parse','HEAD^{tree}')==tree and git(d,'rev-parse','HEAD^')==b0
assert tex(d)==tex(R)==tex(L)==inz(F/'source.zip')
assert git(d,'status','--porcelain')==''
assert len(git(d,'ls-files').splitlines())==60
q=N/'checks/remote/source'
shutil.copytree(d,q,ignore=shutil.ignore_patterns('.git'))
assert inventory(q)==tex(R)
log('Overleaf 远端查询与再次独立克隆一致，提交 '+rev[:7]+'。全部 60 份正式源码与 ZIP 逐字节相同。已在空目录开始远端副本复编。')
print('remote clone',rev,'tracked files',len(tex(d)))

