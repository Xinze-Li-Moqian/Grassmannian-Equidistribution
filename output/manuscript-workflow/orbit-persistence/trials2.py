from trials import *
def shorter(t):
 return change(t,'Fix a second disk',r'\begin{figure}',r'''Choose a second transverse disk $D$ through $q$ with
$\overline D\cap\Gamma=\varnothing$. The orbit of $q$ meets
the interiors of the local stable and unstable curves at $z$
in forward and backward time, respectively. From these points we
reach $D$ in finite time, flowing backward on the stable side and
forward on the unstable side (Figure~\ref{fig:persistent-crossing}(b)).
''')
def compressed(t):
 return change(t,'Use the radial identification',r'If $z\in\mathcal K_g$',r'''Use the radial identification of Section~\ref{sec:preliminaries}
with reference metric $g$. As $h\to g$ in $C^2$, the geodesic
vector fields converge in $C^1$ and so do their flows on bounded
time intervals. Fix a disk $\Sigma$ transverse to $\Gamma$ at $z$.
By transversality the hitting times near the period, hence the
return maps $\Phi_h$, converge in $C^1$.

In coordinates on $\Sigma$, the derivative of $\Phi_g-I$ at $z$
is invertible by hyperbolicity. The implicit function theorem
gives fixed points $z_h\to z$ of $\Phi_h$, still hyperbolic
(Figure~\ref{fig:persistent-crossing}(a)). Convergence of the
return times gives $\Gamma_h\to\Gamma$. ''')
def dense(t):
 return change(t,'Use the radial identification',r'Fix a second disk',r'''Use the radial identification of Section~\ref{sec:preliminaries}
with reference metric $g$. Since the geodesic vector field uses
only first derivatives of the metric, $h\to g$ in $C^2$ gives $C^1$
convergence of the fields and of the flows on bounded time intervals.
Fix a disk $\Sigma$ transverse to the flow at $z\in\Gamma$.
Transversality gives $C^1$ convergence of the hitting times near the
period and hence of the return maps $\Phi_h$.

In coordinates on $\Sigma$ we solve $\Phi_h(w)-w=0$. Since
$D_z\Phi_g-I$ is invertible, the implicit function theorem yields
a fixed point $z_h\to z$, still hyperbolic
(Figure~\ref{fig:persistent-crossing}(a)). The return times converge,
so $\Gamma_h\to\Gamma$. If $z\in\mathcal K_g$, choose $s<T$
with $B_{z,s}(T)<0$ as in \eqref{eq:conjugate-sign}. The same
inequality holds at $z_h$ for these times. Flow invariance gives
$\Gamma_h\subset\mathcal K_h$.

''')
def marked(t):
 return change(t,'Fix a second disk',r'\begin{figure}',r'''Take a second transverse disk $D$ through $q$ with
$\overline D\cap\Gamma=\varnothing$. The forward tail of the
orbit of $q$ meets the interior of $W^s_{\mathrm{loc}}(z)$
and the backward tail meets the interior of $W^u_{\mathrm{loc}}(z)$.
From these points we reach $D$ in finite time, backward on the
stable side and forward on the unstable side
(Figure~\ref{fig:persistent-crossing}(b)).
''')
def style(t):
 return change(t,'By Lemma~\\ref{lem:local-curves}, short arcs',r'Since $\overline D$ remains',r'''Short arcs about these two points vary continuously in $C^1$
by Lemma~\ref{lem:local-curves}. By transversality to $D$ the same
holds for the hitting maps near the chosen travel times. In
coordinates on $D$ the images are arcs $a_h(u)$ in $W^s(\Gamma_h)$
and $b_h(v)$ in $W^u(\Gamma_h)$.

At $h=g$ these arcs cross transversely at $q=a_g(u_0)=b_g(v_0)$
since $D$ cuts out the common flow direction. Thus the derivative
of $a_h(u)-b_h(v)$ in $(u,v)$ at this solution has independent
columns $a_g'(u_0)$ and $-b_g'(v_0)$. The implicit function theorem
with continuous parameter $h$ gives a transverse crossing $q_h\to q$
(Figure~\ref{fig:persistent-crossing}(c)).
''')
def sparse(t):
 return change(t,'By Lemma~\\ref{lem:local-curves}, short arcs',r'Since $\overline D$ remains',r'''By Lemma~\ref{lem:local-curves} and transversality to $D$,
the short arcs about these points and the hitting maps near
the chosen travel times vary continuously in $C^1$.
In coordinates on $D$ write the transported arcs as
$a_h(u)$ in $W^s(\Gamma_h)$ and $b_h(v)$ in $W^u(\Gamma_h)$.
At $q=a_g(u_0)=b_g(v_0)$ they cross transversely since $D$ cuts
out the common flow direction. Thus the derivative of
$(u,v)\mapsto a_g(u)-b_g(v)$ has independent columns
$a_g'(u_0)$ and $-b_g'(v_0)$. Applying the implicit function
theorem to $a_h(u)-b_h(v)=0$ gives a transverse crossing
$q_h\to q$ (Figure~\ref{fig:persistent-crossing}(c)).
''')
if __name__=='__main__':
 run([('brief',sparse(shorter(compressed(orig)))),('foil',style(marked(dense(orig)))),('crest',marked(dense(compact)))])
