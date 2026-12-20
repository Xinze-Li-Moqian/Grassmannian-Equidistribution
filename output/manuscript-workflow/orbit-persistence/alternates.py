from trials3 import *
intro=change(orig,r'In coordinates on $\Sigma$ we solve',r'If $z\in\mathcal K_g$',r'''In local coordinates on $\Sigma$ we solve $\Phi_h(w)-w=0$.
At $h=g$ and $w=z$ the derivative in $w$ is $D_z\Phi_g-I$,
which is invertible by hyperbolicity. The implicit function theorem
with continuous parameter $h$ gives a fixed point $z_h\to z$
(Figure~\ref{fig:persistent-crossing}(a)). The fixed point
remains hyperbolic by $C^1$ convergence, and the return times
converge, so $\Gamma_h\to\Gamma$. ''')
def cross(t):
 return change(t,r'For $h=g$ these arcs cross',r'Since $\overline D$ remains',r'''For $h=g$ the arcs cross transversely at $q=a_g(u_0)=b_g(v_0)$,
since $D$ cuts out the common flow direction.

In these coordinates we solve $a_h(u)-b_h(v)=0$.
At $h=g$ and $(u,v)=(u_0,v_0)$ the derivative in $(u,v)$ has
independent columns $a_g'(u_0)$ and $-b_g'(v_0)$. The implicit
function theorem gives a solution $(u_h,v_h)\to(u_0,v_0)$.
Thus $q_h=a_h(u_h)=b_h(v_h)$ tends to $q$, and the crossing
remains transverse by $C^1$ continuity
(Figure~\ref{fig:persistent-crossing}(c)).
''')
clear=cross(intro)
linked=change(clear,r'In local coordinates on $\Sigma$ we solve',r'choose $s<T$',r'''In coordinates on $\Sigma$ we seek a fixed point of $\Phi_h$:
\[
 \Phi_h(w)-w=0 .
\]
At $(h,w)=(g,z)$ the derivative in $w$ is $D_z\Phi_g-I$,
invertible by hyperbolicity. The implicit function theorem gives
a fixed point $z_h\to z$, still hyperbolic
(Figure~\ref{fig:persistent-crossing}(a)). Since the return times
converge, $\Gamma_h\to\Gamma$.

If $z\in\mathcal K_g$,
''').replace('we seek a fixed point of $\\Phi_h$:','the fixed point equation is').replace(r'In these coordinates we solve $a_h(u)-b_h(v)=0$.',r'''On $D$ the intersection equation becomes
\[
 a_h(u)-b_h(v)=0.
\]''').replace('The implicit\nfunction theorem gives a solution','The implicit\nfunction theorem with continuous parameter $h$ gives a solution')
specific=change(clear,r'At $h=g$ and $w=z$',r'choose $s<T$',r'''At $(h,w)=(g,z)$ the derivative in $w$ is $D_z\Phi_g-I$,
invertible by hyperbolicity. By the implicit function theorem
there is a fixed point $z_h\to z$ (Figure~\ref{fig:persistent-crossing}(a)).
The fixed point remains hyperbolic by $C^1$ convergence, and
$\Gamma_h\to\Gamma$ since the return times converge.

If $z\in\mathcal K_g$,
''').replace(r'In these coordinates we solve $a_h(u)-b_h(v)=0$.',r'''In coordinates on $D$ we solve
\[
 a_h(u)-b_h(v)=0.
\]''').replace('function theorem gives a solution','function theorem with continuous parameter $h$ gives a solution')
if __name__=='__main__':
 run([('clear',clear),('linked',linked),('specific',specific)])
