from paper import *
assert tex(L)==tex(O)==source0
assert all(v['status']=='checked' and v['digest']==h(work/v['source']) for v in table(N/'records/status.csv'))
assert len(changed_files)==12 and diff(source0,tex(work))==changed_files
assert inventory(work)==tex(work) and not R.exists()
assert all(k in expand(work)[1] for k in changed_files)
assert not any((d/'main.aux').exists() for d in [F])
shutil.copytree(work,R)
save(F/'before-after.csv',[dict(file=f,baseline=source0[f],final=tex(R)[f],changed=f in changed_files) for f in expand(R)[1]])
log('九个修改单元逐一完成，变更限于 12 份正式 TeX。独立干净目录启动 latexmk 和额外稳定性复编。')

