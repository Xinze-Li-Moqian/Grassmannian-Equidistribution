from paper import *
d=N/'checks/anchor-split'
a=N/'checks/first-clean/source'
assert not d.exists()
assert tex(work)==tex(R)
s=(a/un(17)).read_text()
s=once(s,r'\begin{definition}[Geodesic currents and intersection]\label{def:currents}',r'\begin{definition}[Geodesic currents and intersection]')
s=once(s,r'Radon measure on $\mathcal G$. We test',r'''Radon measure on $\mathcal G$.\label{def:currents}
We test''')
s=once(s,r'''We test convergence against continuous
compactly supported functions on $\mathcal G$.\par\nopagebreak''',r'''We test convergence against continuous compactly supported functions
on $\mathcal G$.\par\nopagebreak''')
assert normalized(s.replace(r'\label{def:currents}',''))==normalized((a/un(17)).read_text().replace(r'\label{def:currents}',''))
F.rename(d)
F.mkdir()
w(17).write_text(s)
shutil.copytree(work,R)
assert diff(tex(d/'source'),tex(R))=={un(17)}
save(F/'before-after.csv',[dict(file=f,baseline=source0[f],final=tex(R)[f],changed=f in changed_files) for f in expand(R)[1]])
log('第 2 轮干净构建全部 133 个标签正确，但定义 5.2 在第 33–34 页分开。保留首句末的标签并恢复同页设置，让定义、图 16 和端点关系在一处阅读。')

