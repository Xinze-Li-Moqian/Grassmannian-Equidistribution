---
id: 4d0d2f610b3d
type: lemma
---

# Lemma 3.1

## Statement

> [!lemma] Lemma 3.1
> Let $g$ be a smooth metric on a closed connected surface and let $\mu\in\mathcal P_g$. Every direction whose complete geodesic has conjugate points belongs to $\operatorname{supp}\mu$.

## Proof

> [!note]- Proof (click to expand)
> Assume first that $M$ is oriented and form $F$ as in [[positive-frequency|(2.7)]]. Suppose that $z\notin\operatorname{supp}\mu$ and that $\gamma_z$ has conjugate points. The complement of the support is open and invariant. Since $F_0=1$ and $F_1=0$, the regularity theorem in [[regularity|Section 2.2]] makes $F$ smooth near every point of the orbit of $z$.
>
> Around any such point take a product chart $U\times J$ in this smooth locus disjoint from the support. For almost every $x\in U$ we have $\mu_x(J)=0$. By [[positive-frequency|(2.5)]], for $0<r<1$ the angular Abel means of $F$ are
>
> $$
> 1+2\sum_{k\ge1}r^ka_k(x)e^{ik\theta}
> =\int\frac{1+r e^{i(\theta-\phi)}}
> {1-r e^{i(\theta-\phi)}}\,d\mu_x(\phi).
> $$
>
> The left side tends to $F$ in distributions by rapid decay of the test coefficients. On every $J'\Subset J$ the denominator on the right stays uniformly away from zero for $\phi\notin J$ as $r\uparrow1$. The kernel and its angular derivatives thus converge uniformly there. Bounded convergence therefore identifies the limit in distributions with the boundary value of the integral on $U\times J'$. Both representatives are smooth in the angle for almost every $x$. Thus for almost every $x$ the identity and its angular derivative hold for every $\theta\in J'$, giving
>
> $$
> \begin{aligned}
> F(x,\theta)&=i\int\cot\!\left(\frac{\theta-\phi}{2}\right)
> d\mu_x(\phi),\\
> V\operatorname{Im} F(x,\theta)
> &=-\frac12\int\csc^2\!\left(\frac{\theta-\phi}{2}\right)
> d\mu_x(\phi)\le-\frac12 .
> \end{aligned} \tag{3.1}
> $$
>
> The inequality uses that $\mu_x$ has mass one. By smoothness it holds everywhere along the orbit.
>
> Put $h=\operatorname{Im} F$. Since $Xh=0$ in a neighborhood of the orbit, $dh$ annihilates $X$ and is transported by the cotangent flow there. The calculation in [[frame|Section 2.2]] shows that
>
> $$
> j(t)=-dh_{\varphi_t^g z}(V)
> $$
>
> solves $j''+K_g(\gamma_z(t))j=0$. By (3.1) it is at least $1/2$ for every $t\in\mathbb R$. This contradicts [[positive-jacobi|(2.3)]] and the negative variation in [[index-form|(2.2)]].
>
> On a nonorientable surface, use the lift of $\mu$ from [[lift|Section 2.1]]. Conjugate points lift by local isometry and the image of the lifted support lies in $\operatorname{supp}\mu$.
