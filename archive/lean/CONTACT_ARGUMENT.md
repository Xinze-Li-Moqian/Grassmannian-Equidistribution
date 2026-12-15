# Area of a transverse return

[Lean proof](../../formalization/Grassmannian/Dynamics/Contact/ContactReturn.lean) · [Contact form and pullback](../../formalization/Grassmannian/Dynamics/Contact/Pullback.lean)

**Proposition.** Let $g$ be a smooth Riemannian metric on a closed surface, $p\in S^g M$ and $T>0$ a period of $p$ under the geodesic flow $\varphi_t$. There is a smooth transverse disk through $p$ on which the return germ near time $T$ has differential of determinant one at the mark. Equivalently, this differential preserves a nonzero alternating two-form on the parameter plane.

**Proof.** Write $\pi$ for the base projection and $\lambda$ for the canonical contact form on $S^g M$,
$$
\lambda_{(x,v)}(\zeta)=g_x(v,d\pi\,\zeta).
$$
The geodesic flow preserves $\lambda$. Indeed, for a variation through unit-speed geodesics with variation field $J$, metric compatibility and the torsion-free identity give
$$
\frac{d}{dt}\langle\dot\gamma,J\rangle
 =\langle\dot\gamma,D_tJ\rangle
 =\frac12\,\partial_s|\partial_t\gamma_s|^2\big|_{s=0}=0.
$$
Also $\lambda(X)=1$ for the flow generator $X$. Thus for a smooth parametrized disk $f$, a change of parameters $H$ and a time function $\tau$, the map $k(u)=\varphi_{\tau(u)}f(H(u))$ satisfies
$$
k^*\lambda=H^*(f^*\lambda)+d\tau,\qquad
k^*d\lambda=H^*(f^*d\lambda).
$$
In plane coordinates let $f^*d\lambda=A_f\,du_1\wedge du_2$. Then
$$
A_k(u)=\det DH(u)\,A_f(H(u)).
\tag{1}
$$
These identities are local and require only two derivatives for the area formula.

To see that the transverse area is nonzero, fix a smooth local orthonormal frame $e_1,e_2$ near $x=\pi(p)$. Write
$$
v(y,\theta)=\cos\theta\, e_1(y)+\sin\theta\,e_2(y),
\qquad p=(x,v(x,\theta_0)).
$$
Set $n=\partial_\theta v(x,\theta_0)$ and let $c$ be the unit-speed geodesic with $c(0)=x$ and $\dot c(0)=n$. On a neighborhood of the origin define
$$
k(s,t)=(c(s),v(c(s),\theta_0+t)).
$$
Its contact form is $\langle v(c(s),\theta_0+t),\dot c(s)\rangle\,ds$. Consequently $A_k(0)=-\langle n,n\rangle=-1$.

Take a smooth flow box at $p$ with central disk $f$, $f(0)=p$. In this box write $k(u)=\varphi_{\tau(u)}f(H(u))$. Since $H(0)=0$, (1) gives $-1=\det DH(0)\, A_f(0)$, hence $A_f(0)\ne0$.

Flow for time $T$ and project back to the central disk along the local trajectories. This defines a smooth return $P$ and a smooth time $\delta$ near the origin with $P(0)=0$, $\delta(0)=T$ and
$$
f(P(u))=\varphi_{\delta(u)}f(u).
$$
Apply (1) to the left side with $H=P$ and zero time and to the right side with $H$ the identity. At the origin,
$$
\det DP(0)\,A_f(0)=A_f(0).
$$
Cancellation proves the proposition. The choice of frame was local and the proof applies to every marked period, including multiples. $\square$

## Formal scope

The construction combines Yangyang Li's smooth flow box and contact pullback calculation with a local two-parameter variation and cancellation at the fixed point. In Lean, `contact_patch` computes the signed density, `contactArea_pullback` proves (1), and `symplecticReturn` takes the determinant form of a basis on the parameter plane. A change of regular section conjugates the linearized returns.

The main applications require this invariant area at the mark. Identifying a prescribed horizontal–vertical section and proving a simultaneous realization of all normal Jacobi data would give a stronger result. That additional realization is outside the proposition.
