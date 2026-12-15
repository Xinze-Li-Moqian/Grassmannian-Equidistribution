---
id: d54dadf513d6
type: lemma
references:
  - "[[ref-contreras|(3)–(4)]]"
---

# Local lemma — Hyperbolic cycles near an elliptic point

## Statement

> [!lemma] Local lemma — Hyperbolic cycles near an elliptic point
> Let $\Phi$ be a smooth area-preserving local diffeomorphism of a surface with an irrational elliptic fixed point and nonzero first Birkhoff coefficient there. Suppose that whenever $\Phi^q(w)=w$ with $q\ge1$ and the cycle stays in the chart, $D_w\Phi^q$ has no eigenvalue $1$. Then every neighborhood of the fixed point contains an entire hyperbolic cycle of $\Phi$ distinct from the fixed point.

## Proof

> [!note]- Proof (click to expand)
> In area coordinates centered at the fixed point the cubic Birkhoff normal form [⁠[[ref-contreras|5]], (3)–(4)] reads
>
> $$
> \Phi(z)=e^{i(\alpha+b|z|^2/2)}z+E(z),\qquad
> b\ne0,\qquad E(z)=O(|z|^4),\quad DE(z)=O(|z|^3).
> $$
>
> For a large positive integer $q$ write $z=\sqrt{2s/q}\,e^{i\theta}$. On a fixed compact interval of positive $s$, choose the angular lift close to $\theta+\alpha$. The map in these coordinates satisfies
>
> $$
> \Phi_q(\theta,s)=(\theta+\alpha+bs/q,s)+O_{C^1}(q^{-3/2}).
> $$
>
> Indeed, in $w=\sqrt q\,z$ the remainder $\sqrt q\,E(w/\sqrt q)$ and its first derivatives are of this order. The polar coordinate change now takes place on a fixed annulus away from zero.
>
> Start with $s\in J=[\pi/|b|,5\pi/|b|]$ and take the estimate on a slightly larger compact interval in $(0,\infty)$. Up to a first exit and for at most $q$ steps, the total change of $s$ is bounded by $Cq^{-1/2}$, precluding exit for large $q$. On the starting strip,
>
> $$
> (\Theta,S)=\Phi_q^q(\theta,s)
> =(\theta+q\alpha+bs,s)+O_{C^1}(q^{-1/2}).
> $$
>
> In fact the affine part has constant derivative $A=\left(\begin{smallmatrix}1&b/q\\0&1\end{smallmatrix}\right)$. Products of up to $q$ step derivatives and the corresponding powers of $A$ have norm at most $(1+C/q)^q$. Summing the step errors transported by powers of $A$ gives the bound on values. Telescoping the derivative product against $A^q$ gives the same bound on derivatives.
>
> Choose $p\in\mathbb Z$ with $2\pi\le\operatorname{sgn}(b)(2\pi p-q\alpha)\le4\pi$. Then $\Theta-\theta-2\pi p$ has opposite signs at the endpoints of $J$, and $\Theta_s=b+o(1)$. Its zero set in the strip is a smooth $2\pi$-periodic graph $s=h(\theta)$. The radial displacement $\delta(\theta)=S(\theta,h(\theta))-h(\theta)$ satisfies
>
> $$
> \int_0^{2\pi}\delta(\theta)\,d\theta=0 .
> $$
>
> To see this, write $z=x+iy$. The form $\lambda_q=s\,d\theta=q(x\,dy-y\,dx)/2$ extends over zero with differential $q\,dx\wedge dy$. On a small disk mapped into the chart by $\Phi$, the difference $\Phi^*\lambda_q-\lambda_q$ is closed by area preservation and hence exact. All $q$ steps stay in this disk for large $q$. Summing the pullbacks gives exactness for the iterate on the annulus. On the graph the angle advances by $2\pi p$, so the pullback difference there is $\delta(\theta)\,d\theta$.
>
> At a zero of $\delta$ the iterate fixes the point modulo $2\pi$. Differentiating along the graph gives $\Theta_\theta-1=-\Theta_s h'$ and $\delta'=S_\theta+(S_s-1)h'$. Since the iterate preserves $ds\wedge d\theta$,
>
> $$
> 2-\operatorname{tr}(D \Phi_q^q)=\det(D \Phi_q^q-I)
> =-\Theta_s\,\delta'(\theta).
> $$
>
> Nondegeneracy excludes $\delta\equiv0$ and makes every zero simple. The mean-zero identity therefore gives crossings of both signs. Since $\Theta_s$ has constant sign, at one crossing the determinant is negative and the trace exceeds two. The least-period return is hyperbolic as well, since a power of its derivative is hyperbolic. The entire cycle lies at distance $O(q^{-1/2})$ from the origin.
