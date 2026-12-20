from trial import *
v1=(N/'units/U015/v1/source'/un(15)).read_text()
s=once(v1,r'''By Lemma~\ref{lem:cover-ks} in the covering case, $p^*g_0$ is
Kupka--Smale and a lift $\widehat\Gamma$ of $\Gamma$ is
hyperbolic.''',r'''Choose an orientation of $\widehat M$ and a lift $\widehat\Gamma$
of $\Gamma$. Then $p^*g_0$ is Kupka--Smale and $\widehat\Gamma$
is hyperbolic, by Lemma~\ref{lem:cover-ks} in the covering case.''')
s=once(s,r'''Use the radial identification and the weak metric $d_w$ on
$\Prob(S^{g_*}M)$ from Section~\ref{sec:preliminaries}. For $n\ge1$
put''',r'''As in Section~\ref{sec:preliminaries}, use the radial identification
to regard all measures as elements of $\Prob(S^{g_*}M)$ and
let $d_w$ induce the weak topology there. For $n\ge1$ put''')
s=once(s,r'''Since $\overline D$ remains disjoint from $\Gamma_h$, we have
$q_h\notin\Gamma_h$.''',r'''Since $\overline D$ remains disjoint from $\Gamma_h$, the point
$q_h$ is homoclinic to $\Gamma_h$.''')
s=once(s,r'''At $h=g$ and $(u,v)=(u_0,v_0)$ the derivative in $(u,v)$ has
independent columns $a_g'(u_0)$ and $-b_g'(v_0)$. The implicit
function theorem with continuous parameter $h$ gives a solution
$(u_h,v_h)\to(u_0,v_0)$.
Thus $q_h=a_h(u_h)=b_h(v_h)$ tends to $q$, and the crossing''',r'''At $h=g$ the derivative in $(u,v)$ is invertible at $(u_0,v_0)$,
since transversality gives
\[
 \Det\bigl(a_g'(u_0),-b_g'(v_0)\bigr)\ne0.
\]
The implicit function theorem with continuous parameter $h$
therefore gives a solution $(u_h,v_h)\to(u_0,v_0)$.
Thus $q_h=a_h(u_h)=b_h(v_h)$ tends to $q$, and the crossing''')
s=once(s,r'''At $(h,w)=(g,z)$ the derivative in $w$ is $D_z\Phi_g-I$.
Hyperbolicity gives $\Det(D_z\Phi_g-I)\ne0$, so the implicit
function theorem with continuous parameter $h$ gives a fixed
point $z_h\to z$. It remains hyperbolic by $C^1$ convergence''',r'''At $(h,w)=(g,z)$ the derivative in $w$ is $D_z\Phi_g-I$.
Neither multiplier equals $1$, so
\[
 \Det(D_z\Phi_g-I)\ne0.
\]
The implicit function theorem with continuous parameter $h$
now gives a fixed point $z_h\to z$. It remains hyperbolic by
$C^1$ convergence''')
c=once(s,r'''In these coordinates the intersection equation is
\[
 a_h(u)-b_h(v)=0.
\]
At $h=g$ the derivative in $(u,v)$ is invertible at $(u_0,v_0)$,
since transversality gives
\[
 \Det\bigl(a_g'(u_0),-b_g'(v_0)\bigr)\ne0.
\]''',r'''The intersection equation on $D$ and the invertibility condition
for its derivative in $(u,v)$ at $(g,u_0,v_0)$ are
\[
 a_h(u)-b_h(v)=0,\qquad
 \Det\bigl(a_g'(u_0),-b_g'(v_0)\bigr)\ne0.
\]''')
c=once(c,r'''In coordinates on $\Sigma$ the fixed point equation is
\[
 \Phi_h(w)-w=0.
\]
At $(h,w)=(g,z)$ the derivative in $w$ is $D_z\Phi_g-I$.
Neither multiplier equals $1$, so
\[
 \Det(D_z\Phi_g-I)\ne0.
\]''',r'''In coordinates on $\Sigma$ we seek a fixed point near $z$.
The equation and the invertibility condition for its derivative
in $w$ at $(g,z)$ are
\[
 \Phi_h(w)-w=0,\qquad \Det(D_z\Phi_g-I)\ne0.
\]
The latter holds since neither multiplier equals $1$.''')
d=once(s,r'''Fix one such point on each tail. To reach $D$ from these points
we need only flow for finite times, backward on the stable side
and forward on the unstable side (Figure~\ref{fig:persistent-crossing}(b)).''',r'''In particular, we can fix times $t_s>0$ and $t_u<0$ with
\[
 \geoflow{g}{t_s}q\in W^s_{\mathrm{loc}}(z),\qquad
 \geoflow{g}{t_u}q\in W^u_{\mathrm{loc}}(z).
\]
To reach $D$ from these two points we flow for times $-t_s$
and $-t_u$, backward on the stable side and forward on the
unstable side (Figure~\ref{fig:persistent-crossing}(b)).''')
d=once(d,r'''points vary continuously in $C^1$. For each arc we take the
hitting time near the chosen finite travel time to $D$.''',r'''points vary continuously in $C^1$. We use the hitting times
of $D$ near $-t_s$ and $-t_u$, respectively.''')
if __name__=='__main__':trial(15,1,{'short':(15,c),'long':(15,s),'timed':(15,d)},[30,31,32,33,42])
