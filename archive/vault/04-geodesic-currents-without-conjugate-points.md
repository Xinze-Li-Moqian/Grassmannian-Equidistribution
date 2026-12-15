---
topic: grassmannian-equidistribution
type: topic
section: "4"
---

# 4 Geodesic currents without conjugate points

Throughout this section $\chi(M)<0$. We will compare measures for different metrics by recording the two ideal endpoints of a typical lifted geodesic. Different lines can have the same endpoints. Our aim is to show that for Liouville measure the endpoint data together with the base projection determine the measure.

Fix an auxiliary hyperbolic metric, so the ideal boundary of the universal cover $\widetilde M$ is a circle. A geodesic current is a $\pi_1(M)$-invariant Radon measure on the space of unordered pairs of distinct points of this circle. Convergence is tested on continuous compactly supported functions. Call two pairs *linked* if their four endpoints alternate. The intersection $i(\alpha,\beta)$ is the mass for $\alpha\otimes\beta$ of *ordered* pairs of linked unoriented lines modulo the diagonal deck action. Equivalently, restrict the product to a Borel fundamental domain on linked pairs. In the hyperbolic plane each such pair has a unique crossing, so one may use a fundamental domain for the crossing point. This is Bonahon’s convention [⁠[[ref-bonahon|3]], proof of Proposition 4.5]. In particular a transverse self-crossing contributes twice to $i(c,c)$.

![[bonahon]]

## 4.1 The current of an invariant measure

Let $g$ have no conjugate points. On the simply connected cover any two points are joined by a unique geodesic segment, which minimizes length. Indeed, each exponential map is a local diffeomorphism, and its pullback metric on the tangent plane is complete by the Gauss lemma, since radial distance controls escape to infinity. The map is therefore a covering and hence a diffeomorphism. Uniform metric comparison on $M$ makes the lifted $g$-geodesics uniform quasigeodesics in the hyperbolic plane. They have distinct ideal endpoints and stay at uniformly bounded Hausdorff distance from the hyperbolic lines with those endpoints. See [⁠[[ref-constantine|4]], Corollary 2.5 and Proposition 2.6] in the nonsingular case.

![[endpoints]]

Two distinct lifted $g$-lines meet at most once, by uniqueness of segments, and a meeting is transverse by uniqueness of initial data. Intersecting lines have no common ideal endpoint. Otherwise the two rays from their intersection to that endpoint would be at bounded Hausdorff distance by tracking, hence at bounded distance at equal times by minimization and the triangle inequality. But by Green’s divergence theorem [⁠[[ref-green1954|12]]], in the uniform form of [⁠[[ref-mr|20]], Proposition A.1], distinct rays from a point diverge. Here we may pass to the orientation cover. Each line extends to a simple arc in the closed disk. A crossing changes the side of the other arc, and there can be no second crossing. The lines therefore cross exactly when their endpoints alternate.

Let $\nu$ be a finite measure on $S_gM$ invariant under the flow and reversal. Lift it locally to $S_g\widetilde M$, with the same mass on each lift of an evenly covered set. In flow boxes the lifted measure is the product of a transverse measure and arclength $dt$, by translation invariance. These transverse measures agree under transport and define a measure on actual oriented lines. Indeed, the lifted flow acts freely and properly, since a segment with both ends in a compact set has bounded time by minimization. Forget orientation, adding the two transverse measures, and push forward by the endpoint map. Denote the resulting current by $\mathcal C_g(\nu)$. Tracking implies that lines with endpoints in a compact set of pairs all meet a fixed compact ball. Their transverse mass is finite by integrating over a slightly larger ball where each spends a uniformly positive time, as made explicit in [[lem-current-continuity|(4.6)]] below.

No inverse to the endpoint map is needed. For the pairing pull a fundamental domain on linked endpoint pairs back to pairs of actual lines. This is again a fundamental domain, by equivariance and freeness of the action on linked pairs. For a common metric every such pair crosses exactly once, even when several lines have the same endpoints. Thus the actual crossing point may equally well be used to choose the domain. For the orbital measure of a closed geodesic $\gamma$, each orientation contributes half the traversal multiplicity on every lift, giving $\mathcal C_g(\nu_\gamma)=c$, the current of its class.

![[liouville-current]]

![[lem-current-continuity]]

![[lem-length-bound]]

## 4.2 A sharp angular inequality

We next bound self-intersection in terms of the angular distributions over individual base points. The argument uses short segments so that no regularity of the conditional measures in the angle or the base point is needed.

![[prop-angular]]
