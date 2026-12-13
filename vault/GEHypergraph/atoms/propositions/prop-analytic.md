---
id: e2ff85fced87
type: proposition
references:
  - "[[ref-abbondandolo-majer|Theorem 3.1]]"
---

# Proposition 3.4

## Statement

> [!proposition] Proposition 3.4
> Let $g$ be a real-analytic metric on a closed connected oriented surface. Suppose its geodesic flow has a hyperbolic periodic orbit $\Gamma$ admitting a negative compactly supported index variation and a transverse homoclinic. Then $\mathcal P_g=\{m_g\}$.

## Proof

> [!note]- Proof (click to expand)
> For $\mu\in\mathcal P_g$ form $u$ as in [[positive-frequency|(2.6)]]. [[lem-analytic|Lemma 3.3]] makes $u$ analytic near $\Gamma$. It is analytic on the flow saturation of this neighborhood, since flow maps are analytic and preserve $u$ as a distribution. Invariance is therefore a pointwise identity there. Write $c$ for the value on $\Gamma$. Both $W^s(\Gamma)$ and $W^u(\Gamma)$ lie in the saturation, and $u=c$ on them by convergence to $\Gamma$ in forward and backward time, respectively.
>
> Take an analytic transverse section $\Sigma$ through $p\in\Gamma$. Its local return is analytic by the implicit function theorem. By the analytic stable manifold theorem [⁠[[ref-abbondandolo-majer|1]], Theorem 3.1], choose analytic coordinates on $\Sigma$ with $p=(0,0)$ and the local stable curve given by $y=0$. If the germ of $u|_\Sigma-c$ at $p$ is nonzero, its convergent power series gives
>
> $$
> u|_\Sigma(x,y)-c=y^m B(x,y),\qquad m\ge1,\qquad B(x,0)\not\equiv0 .
> $$
>
> Successive returns of the forward tail of the transverse homoclinic give distinct points $(x_n,0)\to(0,0)$, $x_n\ne0$, at which global unstable arcs cross the local stable curve transversely. Along each arc $u=c$. Dividing by $y^m$ off the stable curve and taking the limit at the crossing gives $B(x_n,0)=0$. This contradicts the one-variable analytic identity theorem. The argument allows negative multipliers and complex-valued $u$.
>
> Thus $u=c$ in an open flow box. By [[lem-analytic|(3.2)]], $u-c$ satisfies [[analytic-wavefront|(2.8)]] on the connected analytic manifold $S_gM$, so $u\equiv c$. Its zeroth mode vanishes, hence $c=0$. The negative modes of $\mu-m_g$ are conjugates of the positive ones, and its zeroth mode is zero. Therefore $\mu=m_g$.
