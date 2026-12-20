from paper import *
V=N/'supplied'
src=(S/unit).read_text()
fig=(V/'sample.tex').read_text()
fig=fig[fig.index(r'\begin{figure}'):fig.index(r'\end{figure}')+len(r'\end{figure}')].replace(r'\input{10-crossing}',r'\input{'+model[:-4]+'}')
a=src.index(r'Since $D_z\Phi_g-I$')
b=src.index(r'If $z\in\mathcal K_g$',a)
c=src.index('To locate the homoclinic intersection',b)
d=src.index('The forward and backward tails',c)
e=src.index('and forward on the unstable side.',d)
f=src.index('By Lemma~',e)
i=src.index('For $h=g$ these cross',f)
j=src.index(r'Since $\overline D$ remains',i)
t=src[:a]+r'''In coordinates on $\Sigma$ we solve $\Phi_h(w)-w=0$.
At $h=g$ and $w=z$ the derivative in $w$ is $D_z\Phi_g-I$,
which is invertible by hyperbolicity. The implicit function theorem
with continuous parameter $h$ gives a fixed point $z_h\to z$
(Figure~\ref{fig:persistent-crossing}(a)). By $C^1$ convergence
$z_h$ remains hyperbolic. Convergence of the return times gives
$\Gamma_h\to\Gamma$. '''+src[b:c]+r'''Fix a second disk $D$ transverse to the flow at $q$ with
$\overline D\cap\Gamma=\varnothing$.
'''+src[d:e]+r'''and forward on the unstable side (Figure~\ref{fig:persistent-crossing}(b)).
'''+fig+'\n\n'+src[f:i]+r'''For $h=g$ these arcs cross transversely at $q$, since $D$ cuts out
the common flow direction. Write $q=a_g(u_0)=b_g(v_0)$.

We now solve $a_h(u)-b_h(v)=0$ in these coordinates. At $h=g$
and $(u,v)=(u_0,v_0)$ the derivative in $(u,v)$ has independent
columns $a_g'(u_0)$ and $-b_g'(v_0)$. The left-hand side depends
continuously on $h$ in $C^1$, so the implicit function theorem
gives a nearby transverse crossing $q_h\to q$
(Figure~\ref{fig:persistent-crossing}(c)).
'''+src[j:]
assert tex(L)==source0 and t.count(r'\ref{fig:persistent-crossing}')==3
assert h(V/'10-crossing-original.tex')==h(L/model)
(L/unit).write_text(t)
shutil.copy2(V/'10-crossing.tex',L/model)
assert diff(tex(S),tex(L))=={unit,model}
log('引理 4.9 局部对照。第一次隐函数定理在 Σ 的坐标中求固定点，第二次在 D 的坐标中求交点，分别仅对 w 和 (u,v) 求导。按 (a)、(b)、(c) 设置三个引用，使用作者的图和原图注。')
