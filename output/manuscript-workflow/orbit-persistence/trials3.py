from trials2 import *
def aligned(t):
 return change(t,r'In coordinates on $\Sigma$ we solve',r'If $z\in\mathcal K_g$',r'''In coordinates on $\Sigma$ consider the equation
$\Phi_h(w)-w=0$. At $h=g$ and $w=z$ its derivative in $w$
is $D_z\Phi_g-I$, invertible by hyperbolicity. The implicit
function theorem gives a fixed point $z_h\to z$ of $\Phi_h$
(Figure~\ref{fig:persistent-crossing}(a)). The fixed point remains
hyperbolic, and $\Gamma_h\to\Gamma$ since the return times converge.
''')
def solve(t):
 return change(t,r'For $h=g$ these arcs cross',r'Since $\overline D$ remains',r'''For $h=g$ the arcs cross transversely at $q=a_g(u_0)=b_g(v_0)$,
since $D$ cuts out the common flow direction.

In these coordinates the intersection equation is
\[
 a_h(u)-b_h(v)=0.
\]
At $h=g$ and $(u,v)=(u_0,v_0)$ its derivative in $(u,v)$ has
independent columns $a_g'(u_0)$ and $-b_g'(v_0)$.
By the implicit function theorem with continuous parameter $h$
there are solutions $(u_h,v_h)\to(u_0,v_0)$.
The corresponding crossings $q_h=a_h(u_h)=b_h(v_h)$ are
transverse and converge to $q$ (Figure~\ref{fig:persistent-crossing}(c)).
''')
two=solve(aligned(orig))
def select(t):
 return change(t,r'We now solve',r'Since $\overline D$ remains',r'''In these coordinates we solve $a_h(u)-b_h(v)=0$. At $h=g$ and
$(u,v)=(u_0,v_0)$ the derivative in $(u,v)$ has independent columns
$a_g'(u_0)$ and $-b_g'(v_0)$. The implicit function theorem with
continuous parameter $h$ gives $(u_h,v_h)\to(u_0,v_0)$.
Hence $q_h=a_h(u_h)=b_h(v_h)$ tends to $q$, and the crossing
remains transverse by $C^1$ continuity (Figure~\ref{fig:persistent-crossing}(c)).
''')
pair=select(aligned(orig))
def display(t):
 return t.replace(r'In coordinates on $\Sigma$ consider the equation'+'\n'+r'$\Phi_h(w)-w=0$. At $h=g$',r'''In coordinates on $\Sigma$ consider the equation
\[
 \Phi_h(w)-w=0.
\]
At $h=g$''')
both=display(two)
if __name__=='__main__':
 run([('pair',pair),('two',two),('both',both)])
