from cycle import *
F=W/'final'
root=F/'source'
checkpoints()
assert all(u['status'] in ('checked','unchanged-checked') for u in U)
assert not call('git','status','--porcelain')
assert set(tex(L))==set(call('git','ls-files').splitlines())
assert not (set(tex(root))-set(tex(L)))
for name in tex(L):
 (root/name).parent.mkdir(exist_ok=True,parents=True)
 shutil.copyfile(L/name,root/name)
assert tex(root)==tex(L)
seen=[]
flat(root,seen=seen)
assert sorted(seen)==sorted(tex(L))
write('inputs',[dict(file=name,sha256=tex(root)[name]) for name in seen],F)
snapshot(root,F/'source.zip')
(F/'source-commit.txt').write_text(call('git','log','-1','--format=%H%n%T%n%s'))
print('source',len(seen),call('git','rev-parse','HEAD'))
