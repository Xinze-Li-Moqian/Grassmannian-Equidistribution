---
id: 8f030a577a6b
type: lemma
references:
  - "[[ref-sw|Proposition B.2]]"
---

# Lemma 3.3

## Statement

> [!lemma] Lemma 3.3
> Let $g$ be a real-analytic metric on a closed oriented surface. Suppose that $Xu=0$ and that in every local oriented analytic angular chart
>
> $$
> u(x,\theta)=\sum_{k\ge1}a_k(x)e^{ik\theta},
> \qquad \sup_{k\ge1}\|a_k\|_{L^\infty(K)}<\infty
> $$
>
> for each compact subset $K$ of the base chart. Then
>
> $$
> \operatorname{WF}_A(u)\subset
> \{(z,\xi):\xi(X_z)=0,\ \xi(V_z)>0\}. \tag{3.2}
> $$
>
> Moreover, $u$ is analytic near every direction with a negative compactly supported index variation.

## Proof

> [!note]- Proof (click to expand)
> We first exclude $\xi(V)<0$. In analytic base and angle coordinates take a fixed smooth compactly supported base cutoff $\chi$ equal to one near the given base point. Choose angular cutoffs $\psi_N$ supported in a common compact subinterval, equal to one on a common neighborhood of the given angle, with uniformly bounded derivatives through order two and
>
> $$
> \|\psi_N^{(N+2)}\|_\infty\le C(CN)^N .
> $$
>
> Indeed, convolve a fixed smooth cutoff with $N$ copies of a unit-mass mollifier rescaled to support radius $\varepsilon/N$, for small fixed $\varepsilon$. Apply two derivatives to the cutoff and one to each mollifier, whose differentiated $L^1$ norm is $O(N)$.
>
> The distributions $u_N=\chi\psi_Nu$ form a bounded set in $\mathcal E'$ since two integrations by parts in the angle bound their action on a test by a fixed $C^2$ seminorm times $C\sum_{k\ge1}k^{-2}$. Use the Fourier phase $e^{-i(x\cdot\xi_x+\theta\xi_\theta)}$. The base factor satisfies $|\widehat{\chi a_k}|\le\|\chi a_k\|_{L^1}$ uniformly in $k$. For the angular factor, integration by parts $N+2$ times for $|\tau|\ge1$ and the trivial bound otherwise give $|\widehat\psi_N(\tau)|\le C(CN)^N(1+|\tau|)^{-N-2}$, increasing $C$ if necessary. Thus in a cone $\xi_\theta\le-c|\xi|$, $c>0$,
>
> $$
> \begin{aligned}
> |\widehat u_N(\xi_x,\xi_\theta)|
> &\le C(CN)^N\sum_{k\ge1}(1+|\xi_\theta-k|)^{-N-2}\\
> &\le C'(C'N)^N(1+|\xi|)^{-N}.
> \end{aligned} \tag{3.3}
> $$
>
> Here $|\xi_\theta-k|\ge c|\xi|+k$. The criterion in [⁠[[ref-sw|23]], Proposition B.2] requires a bounded sequence agreeing with $u$ near the point and satisfying this conic estimate. A fixed smooth base cutoff is admissible because all the decay in this cone comes from the angular factor.
>
> Analytic elliptic regularity for $X$ gives $\operatorname{WF}_A(u)\subset\{\xi(X)=0\}$. Since each $\varphi_t^g$ is an analytic diffeomorphism and $(\varphi_t^g)^*u=u$, covariance makes $\operatorname{WF}_A(u)$ invariant under cotangent transport. For $(z,\xi)\in\operatorname{WF}_A(u)$ take $\xi_t$ and $j(t)=\xi_t(V)$ as in [[frame|Section 2.2]]. Then $j$ is a nonnegative Jacobi solution and cannot vanish together with its derivative. A zero would be a minimum, so $j>0$. This proves (3.2).
>
> Over a direction with a negative variation, such a solution is impossible by [[positive-jacobi|(2.3)]]. Hence there is no analytic wavefront covector there. By closedness and conicity, the same holds over a neighborhood, and $u$ is analytic on that neighborhood.
