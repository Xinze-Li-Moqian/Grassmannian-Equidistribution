---
id: 88f2dcf203af
type: proposition
rigor: stated
---

# Proposition 3.4 — Analytic rigidity: 𝒫_g = {m_g}

Analytic rigidity: 𝒫_g = {m_g}.

## Statement

> [!proposition] Proposition 3.4
> Let $g$ be a real-analytic metric on a closed connected oriented surface. Suppose its geodesic flow has a hyperbolic periodic orbit $\Gamma$ which admits a negative compact index variation and a transverse homoclinic. Then $\mathcal P_g=\{m_g\}$.


## Proof

> [!note]- Proof (click to expand)
> 1. Analyticity near $\Gamma$. For $\mu\in\mathcal P_g$ form $u$ by [[def-u|(2.6)]]; $|a_k|\le1$, so [[lem-3-3|Lemma 3.3]] applies and $u$ is analytic near $\Gamma$. Analyticity propagates along flow images, since $u$ is flow-invariant and each $\varphi_t$ is analytic.
>
> 2. Constant on stable and unstable curves. Take an analytic transverse section through $p\in\Gamma$. The Poincaré map is analytic and hyperbolic, so the local stable curve is analytic; choose analytic coordinates with $W^s_{loc}=\{y=0\}$ and $p=(0,0)$, and set $c=u(p)$. Points of $W^s_{loc}$ converge to $p$ under forward iteration, so invariance and continuity give $u=c$ on $W^s_{loc}$. For a point on a global unstable arc meeting the analytic neighbourhood, follow it backward until it stays in that neighbourhood and take the limit: $u=c$ on every such arc.
>
> 3. Constant on an open set. Let $H=u|_{\text{section}}-c$. If its germ at $p$ were nonzero, write $H(x,y)=y^mB(x,y)$ with $m\ge1$ (it vanishes on $y=0$) and $B(x,0)\not\equiv0$. Forward iterates of the transverse homoclinic give distinct points $q_n=(x_n,0)\to(0,0)$, $x_n\ne0$, where global unstable arcs cross the stable curve transversely. $H$ vanishes on those arcs; dividing by $y^m$ away from $y=0$ and passing to the crossing gives $B(x_n,0)=0$. By the [[std-identity|identity theorem]] $B(\cdot,0)\equiv0$, a contradiction. So $u=c$ on a nonempty open flow box.
>
> 4. Unique continuation. By (3.2), $WF_A(u-c)\subset\{\xi(V)>0\}$, so $WF_A(u-c)\cap(-WF_A(u-c))=\varnothing$. As $u-c$ vanishes on an open set of the connected manifold $S_gM$, [[w15-d2|unique continuation]] gives $u\equiv c$; since $u_0=0$, $c=0$.
>
> 5. Conclusion. $u=0$, i.e. all positive modes of $\mu-m_g$ vanish; the negative modes are their conjugates (μ is real), and the zeroth and odd modes vanish. Therefore $\mu=m_g$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 6.
> - Rests on: [[def-p|Invariant, reversal-symmetric probabilities with area projection (1.4)]], [[def-u|Positive-frequency part of μ − m_g (2.6)–(2.7)]], [[def-modes|Disintegration of an invariant measure (2.5)]], [[lem-3-3|Lemma 3.3]], [[std-stable|Analytic stable manifolds]], [[std-identity|Identity theorem]], [[w15-d2|Vanishing on an open set propagates (Strohmaier–Witten)]].
