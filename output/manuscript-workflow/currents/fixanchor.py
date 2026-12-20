from paper import *
assert tex(R)==tex(work)
d=N/'checks/first-clean'
assert not d.exists()
F.rename(d)
F.mkdir()
s=w(17).read_text()
s=once(s,r"""\begin{samepage}
\begin{definition}[Geodesic currents and intersection]\label{def:currents}
A \emph{geodesic current} on $M$ is a $\Gamma$-invariant positive
Radon measure on $\mathcal G$. We test convergence against continuous
compactly supported functions on $\mathcal G$.\par\nopagebreak""",r"""\begin{definition}[Geodesic currents and intersection]
A \emph{geodesic current} on $M$ is a $\Gamma$-invariant positive
Radon measure on $\mathcal G$.\label{def:currents}
We test convergence against continuous compactly supported functions
on $\mathcal G$.""")
s=once(s,r"""\end{definition}
\end{samepage}""",r"""\end{definition}""")
w(17).write_text(s)
shutil.copytree(work,R)
assert diff(tex(d/'source'),tex(R))=={un(17)}
def same(t):
 return normalized(re.sub(r'\\(?:begin\{samepage\}|end\{samepage\}|label\{def:currents\}|par\\nopagebreak)','',t))
assert same((d/'source'/un(17)).read_text())==same(s)
save(F/'before-after.csv',[dict(file=f,baseline=source0[f],final=tex(R)[f],changed=f in changed_files) for f in expand(R)[1]])
log('独立检查时发现 def:currents 的 aux 页为 33 而实页和目标在 34。单独重开 U017。把语义标签移到首句末，移除同页排版辅助，文字及数学内容不变。前一整编稿及诊断保存在 checks/first-clean。')

