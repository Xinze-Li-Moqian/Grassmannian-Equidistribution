from paper import *
s=orig(25)
s=swap(s,'A deck transformation identifying','If $\\psi_\\tau',r'''Suppose a deck transformation $\delta$ identifies two vectors
in this interval. Then $\delta$ preserves the maximal strip and
its longitudinal direction. Its longitudinal shift is zero since
the two vectors lie on the same transverse interval.
Thus $\delta$ preserves the interval and has a fixed point,
so it is the identity. This proves injectivity of the projection
on the interval.

''')
a,b='Fix finitely many continuous','Lift each periodic orbit'
window=part(s,a,b)
assert window.count(r'\delta')==16==orig(25).count(r'\delta')
s=swap(s,a,b,window.replace(r'\delta',r'\varepsilon'))
assert part(s,a,b).replace(r'\varepsilon',r'\delta')==part(orig(25),a,b)
assert s[s.index(b):]==orig(25)[orig(25).index(b):]
w(25).write_text(s)
log('U025 将横截区间上的覆盖变换写为 δ。拼接误差改用 ε，反向代换后整个估计与原文逐字相同。第 7 节的算子、商流和定向覆盖使用原来的测度及概率。')
