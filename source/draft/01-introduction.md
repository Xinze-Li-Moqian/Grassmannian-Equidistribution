# 1. Introduction
@page 1
Let $M$ be a closed connected smooth surface. We denote by $\mathrm{Met}^\infty(M)$ the space of smooth Riemannian metrics endowed with the $C^\infty$ topology, and by
$$
G_1(M)=\{(x,P): x\in M,\ P\subset T_xM\text{ is a one-dimensional unoriented subspace}\}
$$
the Grassmannian bundle of tangent lines. For $g\in\mathrm{Met}^\infty(M)$, set $A_g=\mathrm{Area}_g(M)$. The normalized Liouville measure on $S_gM$ and its pushforward to $G_1(M)$ are denoted by $m_g$ and $\Lambda_g$, respectively. In a local orthonormal frame,
$$
dm_g=\frac{dA_g}{A_g}\frac{d\theta}{2\pi},\qquad \int_{G_1(M)}H\,d\Lambda_g=\frac{1}{A_g}\int_M\frac{1}{\pi}\int_0^\pi H(x,[v_\theta])\,d\theta\,dA_g(x).\tag{1.1}
$$
These definitions do not require an orientation of $M$.

Base equidistribution of closed geodesics for generic smooth Riemannian metrics on every closed surface was proved by Li and Staffa [11, Theorem 1.1]; see also Liu and Liu [12, Theorem 1.4]. We prove the corresponding statement for tangent lines.

::: theorem 1.1
Let $M$ be a closed connected smooth surface, possibly nonorientable. There exists a residual subset $\mathcal R\subset\mathrm{Met}^\infty(M)$ such that, for every $g\in\mathcal R$, there is a sequence of nonconstant closed $g$-geodesics $\{\gamma_j\}_{j\ge 1}$ satisfying
$$
\lim_{N\to\infty}\frac{\displaystyle\sum_{j=1}^{N}\int_0^{\ell_g(\gamma_j)}H(\gamma_j(s),[\dot\gamma_j(s)])\,ds}{\displaystyle\sum_{j=1}^{N}\ell_g(\gamma_j)}=\int_{G_1(M)}H\,d\Lambda_g\qquad\text{for every }H\in C(G_1(M)).\tag{1.2}
$$
Here each geodesic is parametrized by $g$-arclength. In particular, the tangent-line lifts of closed geodesics are dense in $G_1(M)$.
:::

The geodesics in Theorem 1.1 all belong to one fixed metric. They are not required to be embedded, and integrals count each traversal. The equidistribution asserted in (1.2) is cumulative and normalized by total length.

@page 2
## 1.1. Relation with previous results
The distinction between base and Grassmannian equidistribution is essential. The Riemannian statements in [11, 12] test functions on $M$. Irie [10, Theorem 1.1 and Corollary 1.4] proved full phase-space equidistribution for generic contact forms adapted to a fixed cooriented contact structure on a closed three-manifold. Liu and Liu [12, the paragraph following Theorem 1.2] explicitly observe that their reversible Finsler result extends to all even functions on the unit cotangent bundle. Neither statement supplies genericity within the subspace of Riemannian metrics. Contreras, Knieper, Mazzucchelli, and Schulz [4, Introduction, pp. 1699–1700] explicitly left open phase-space equidistribution for generic Riemannian metrics on closed surfaces, including the weaker conclusion that periodic directions are dense.

Marques, Neves, and Song [14, Introduction, final paragraph] asked whether equidistribution holds in the Grassmannian bundle, following their theorem for embedded minimal hypersurfaces in ambient dimensions three through seven. Theorem 1.1 answers the natural two-dimensional closed-geodesic analogue of this question, with immersed closed geodesics allowed.

Some cases of Theorem 1.1 already follow from established results. On $S^2$, the injectivity statement in Bohr–Lefeuvre–Paternain [2, Lemma 5.2 and its proof] upgrades every base-equidistributed sequence to Grassmannian equidistribution; the same holds on $\mathbb{RP}^2$ by lifting. We record this direct consequence as Corollary 6.1. For any fixed higher-genus metric without focal points, individual periodic measures can already approximate Liouville measure: the time-preserving quotient in Gelfert–Ruggiero [7, Theorems A and 5.1(iv), (vii), and Corollary 6.4] has periodic specification, and its nontrivial fibers lie in countably many periodic flat strips [7, Lemma 3.7 and Corollary 3.8]. These strips have Liouville measure zero. Periodic approximation downstairs therefore lifts to Liouville approximation upstairs. In particular, the negative-curvature and nonpositive-curvature cases are included among these existing consequences.

Han [8, Theorem 1.1] proves, on oriented surfaces, uniqueness of an invariant probability with normalized area projection under the assumption that the Liouville measure is ergodic. His result yields the same base-to-phase upgrade for metrics satisfying that assumption. Theorem 1.1 makes no ergodicity assumption and takes genericity in the entire space of Riemannian metrics. The contribution is this unrestricted generic Riemannian conclusion, beyond the previously available statements and their special-case consequences.

## 1.2. Outline of the proof
We describe the two parts of the proof. Let
$$
\mathcal N=\{g\in\mathrm{Met}^\infty(M): g\text{ has no conjugate points}\},\qquad \mathcal C=\mathrm{Met}^\infty(M)\setminus\mathcal N,\qquad \mathcal O=\mathrm{Int}_{C^\infty}\mathcal N.\tag{1.3}
$$
The set $\mathcal N$ is closed. Thus $\mathcal C\cup\mathcal O$ is open and dense. Write $\varphi^g_t$ for the geodesic flow and $R(x,v)=(x,-v)$ for reversal.

::: theorem 1.2
There is a residual subset of $\mathcal C$ such that, for every metric $g$ in this subset, $m_g$ is the unique probability measure $\mu$ on $S_gM$ satisfying
$$
(\varphi^g_t)_*\mu=\mu\quad(t\in\mathbb R),\qquad R_*\mu=\mu,\qquad \pi_*\mu=A_g^{-1}dA_g.\tag{1.4}
$$
Consequently, for such a metric every base-equidistributed sequence of closed geodesics satisfies (1.2).
:::

For a closed geodesic $\gamma$ of length $\ell$, define its symmetrized orbital measure and probability by
$$
\nu_\gamma(\phi)=\frac{1}{2}\int_0^\ell\bigl(\phi(\gamma(s),\dot\gamma(s))+\phi(\gamma(s),-\dot\gamma(s))\bigr)\,ds,\qquad \eta_\gamma=\ell^{-1}\nu_\gamma.\tag{1.5}
$$

::: theorem 1.3
There is a residual subset of $\mathcal O$ such that, for every metric $g$ in this subset, there exists a sequence of geometrically distinct closed geodesics $\gamma_j$ with
$$
\eta_{\gamma_j}\rightharpoonup m_g.\tag{1.6}
$$
:::

@page 3
The proof of Theorem 1.2 starts with an invariant-measure support property: normalized area projection forces the support to contain every direction with conjugate points. Combined with base equidistribution, this produces a periodic orbit with a negative index variation. Generic surface dynamics and analytic approximation then give a dense set of metrics for which one such orbit is hyperbolic and has a transverse homoclinic. Analytic regularity and unique continuation imply measure rigidity at those metrics. A closed-graph argument gives the residual statement.

For Theorem 1.3, we approximate the Liouville current by weighted individual closed curves. Conformal variations select nearby metrics for which the corresponding orbital measures have the required base projection. A sharp angular intersection inequality identifies their limits. Nondegeneracy of closed geodesics in $\mathcal O$ then permits a Baire-category argument at a fixed metric.

We use the established results on base equidistribution, invariant distributions, homoclinics, and geodesic currents in their cited forms. The support property, the analytic rigidity argument, and the conformal selection argument are proved below. No identification of the $C^\infty$ interior in (1.3) with a $C^2$ interior is needed.
