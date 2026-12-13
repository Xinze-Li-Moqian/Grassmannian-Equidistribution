# 6. Proof of the main theorem
@page 12
Hopf’s theorem [9] states that a closed surface without conjugate points has nonpositive total curvature and that equality forces its Gaussian curvature to vanish identically. The nonorientable case also follows by lifting to the orientation cover. By Gauss–Bonnet, $\mathcal N$ is empty if $\chi(M)>0$, and it consists of flat metrics if $\chi(M)=0$. Flat metrics have empty smooth interior: an arbitrarily small nonconstant conformal perturbation has nonzero curvature somewhere. Hence $\mathcal O=\varnothing$ when $\chi(M)\ge 0$. This also completes the vacuous cases of Theorem 1.3.

@page 13
On $\mathcal C$, intersect the residual set of Theorem 1.2 with the Li–Staffa residual set. The resulting metrics satisfy (1.2). On $\mathcal O$, Theorem 1.3 gives a residual set with the stronger individual convergence (1.6). This implies cumulative convergence: for each test function, split the weighted average into a fixed finite initial part and a tail on which the normalized orbit errors are uniformly small. The total length tends to infinity, since nonconstant closed geodesics of a fixed compact metric have a positive length lower bound.

Finally, $\mathcal C\cup\mathcal O=\mathrm{Met}^\infty(M)\setminus\partial\mathcal N$ is open dense. The exceptional subsets in $\mathcal C$ and $\mathcal O$ are relatively meagre, hence meagre in the ambient metric space; adjoining the nowhere dense set $\partial\mathcal N$ leaves a meagre set. The complement contains a dense $G_\delta$, which we take as $\mathcal R$. This proves (1.2). Since $\Lambda_g$ has full support, every nonempty open subset of $G_1(M)$ meets a tangent-line lift of a closed geodesic. Theorem 1.1 follows.

::: corollary 6.1
For every smooth metric on $S^2$ or $\mathbb{RP}^2$, a base-equidistributed sequence of closed geodesics is Grassmannian-equidistributed.
:::

::: proof 6.1
For $S^2$, [2, Lemma 5.2 and its proof] gives $Xu=0$, $u_0=u_1=0\Rightarrow u=0$ for distributions; the proof explicitly does not use positive curvature. Apply it to $u=\mu-m_g$ for $\mu\in\mathcal P_g$. Thus $\mathcal P_g=\{m_g\}$, and the weak-limit argument following (3.4) applies. For $\mathbb{RP}^2$, lift to $S^2$ and descend.
:::

::: remark 6.2
Uniform base projection alone does not determine an invariant even measure for every metric. For example, on a flat torus, normalized area times the probability equally supported on a fixed pair of opposite directions is invariant and is not Liouville measure. Proposition 4.3 uses both the specified endpoint current and the specified base projection. The two conclusions in Theorems 1.2 and 1.3 are accordingly kept separate.
:::
