---
topic: grassmannian-equidistribution
type: topic
section: "1"
---

# 1 Introduction

A closed geodesic on a surface assigns a length to each disk it meets. How is that length distributed among tangent lines in the disk? For a generic smooth Riemannian metric on a closed surface, Li and Staffa [⁠[[ref-li-staffa|18]], Theorem 1.1] and Liu and Liu [⁠[[ref-liu-liu|19]], Theorem 1.4] proved that a sequence of closed geodesics can distribute its cumulative length according to area. We prove that one can choose the sequence so that, in addition, the tangent lines are uniformly distributed in angle over every disk.

![[liouville]]

![[thm-main]]

All the geodesics in [[eq-grassmannian|(1.2)]] belong to one metric. Repetitions and self-intersections are allowed, and each traversal contributes its full length. For instance, in a smoothly bounded disk $D$ with a local orthonormal frame, the fraction of total length spent in $D$ with line angle in an interval $I$ modulo $\pi$ tends to $\operatorname{Area}_g(D)|I|/(\pi A_g)$. This follows by approximation since the boundary of the test set is $\Lambda_g$-null.

We call a sequence *base-equidistributed* if [[eq-grassmannian|(1.2)]] holds for tests depending only on $x$. The right side then equals the normalized area integral. By uniform approximation it suffices to test smooth functions on $M$, since the averages have mass one.

## 1.1 Relation with previous results

Marques, Neves and Song [⁠[[ref-mns|21]], Introduction, final paragraph] asked whether their equidistribution theorem for embedded minimal hypersurfaces in ambient dimensions three through seven extends to the Grassmannian bundle. [[thm-main|Theorem 1.1]] answers the two-dimensional analogue for immersed closed geodesics. In dimensions three through six, De Rosa and Halavati [⁠[[ref-de-rosa-halavati|8]], Theorem 1.3] obtain Grassmannian equidistribution at a fixed metric for embedded hypersurfaces stationary for a sequence of elliptic anisotropies converging smoothly to the area integrand.

For a fixed cooriented contact structure on a closed three-manifold, Irie [⁠[[ref-irie|16]], Theorem 1.1 and Corollary 1.4] proved equidistribution in phase space for generic contact forms. In the paragraph following their Theorem 1.2, Liu and Liu [⁠[[ref-liu-liu|19]], pp. 3–4] observe that for generic symmetric Finsler metrics $F$ the convergence of $1$-currents in their equation (1.1) extends to all smooth tests on the unit cotangent bundle $S_F^*M$ satisfying $f(x,p)=f(x,-p)$. Their Riemannian closed-geodesic theorem uses tests on the base. Genericity among contact forms or among symmetric Finsler metrics need not restrict to genericity among Riemannian metrics.

Contreras, Knieper, Mazzucchelli and Schulz [⁠[[ref-ckms|6]], pp. 1699–1700] pointed out that for generic Riemannian metrics both equidistribution in the unit tangent bundle and density of periodic directions were open. [[thm-main|Theorem 1.1]] gives the former by counting both orientations with equal weight. Indeed, for $\phi\in C(S_gM)$ one takes $H(x,[v])=\bigl(\phi(x,v)+\phi(x,-v)\bigr)/2$ in [[eq-grassmannian|(1.2)]]. In particular, periodic directions are dense in $S_gM$.

One way to recover angular information from base equidistribution is to show that projection to $M$ determines the limiting measure. Flaminio [⁠[[ref-flaminio|9]]] proved this injectivity for even invariant distributions on the positively curved two-sphere, as recalled by Bohr, Lefeuvre and Paternain [⁠[[ref-blp|2]], Section 1.2]. Their proof of [⁠[[ref-blp|2]], Lemma 5.2] gives injectivity on the two-sphere without a curvature restriction. See [[cor-sphere|Corollary 6.1]] for the consequence on $S^2$ and $\mathbb{RP}^2$.

Katok, Knieper and Weiss [⁠[[ref-kkw|17]], Conjecture 3] asked whether Liouville measure is the only invariant probability projecting to normalized volume on a compact negatively curved manifold. Han [⁠[[ref-han|13]], Theorem 1.1] proved this in dimension two, more generally on connected complete oriented surfaces of finite area with ergodic Liouville measure. No symmetry under velocity reversal is needed in his theorem. Together with the ergodicity theorem of Rodriguez Hertz, Rodriguez Hertz and Wu [⁠[[ref-rhw|22]], Theorem 1.1], this gives uniqueness on closed surfaces of nonpositive curvature and negative Euler characteristic, by passage to the orientation cover when necessary. In these cases every base-equidistributed sequence satisfies [[eq-grassmannian|(1.2)]]. [[thm-rigidity|Theorem 1.2]] below uses reversal symmetry, automatic for the measures associated with tangent lines. It makes the first angular Fourier mode vanish, a property we use in the transport equation. We make no ergodicity assumption.

![[no-focal]]

We give the deduction from Gelfert and Ruggiero [⁠[[ref-gr|10]]] in [[no-focal|Section 6]].

## 1.2 Two open sets of metrics

Why should an area constraint control the angles? On a geodesic with conjugate points the transport equation forces extra regularity of the distributions that describe the angular law. When conjugate points are absent, we use a second constraint, the distribution of ideal endpoints on the universal cover.

![[regions]]

![[thm-rigidity]]

![[orbital]]

![[thm-individual]]

[[thm-rigidity|Theorem 1.2]] applies to *every* sequence with the prescribed base distribution. [[thm-individual|Theorem 1.3]] selects a sequence for which convergence holds *one geodesic at a time*. Together with base equidistribution on $\mathcal C$ and length averaging on $\mathcal O$, these statements give [[thm-main|Theorem 1.1]].

On $\mathcal C$, we first prove that the support of every measure satisfying [[eq-conditions|(1.4)]] contains every direction with conjugate points. Base equidistribution then gives a closed orbit with a negative index variation on a compact interval. At a generic smooth metric, a local argument near an elliptic point allows us to choose a hyperbolic orbit retaining this variation. We obtain a transverse homoclinic for that orbit, passing to the orientation cover if necessary. Both the variation and the crossing persist under analytic approximation. At the approximating metrics, analytic regularity near the orbit and unique continuation give uniqueness. A closed graph argument yields [[thm-rigidity|Theorem 1.2]].

On $\mathcal O$ we approximate the Liouville current by weighted individual closed curves. A conformal variation selects nearby metrics at which the associated orbital measures have the desired base projection in the limit. A sharp angular intersection inequality then determines the entire limit. Nondegeneracy of the closed geodesics in $\mathcal O$ permits a Baire argument at a fixed metric. Throughout, the interior in [[regions|(1.3)]] is taken in the smooth topology.
