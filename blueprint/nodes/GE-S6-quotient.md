---
id: GE-S6-quotient
kind: step
status: formalized
source: "paper/sections/06-conclusion.tex:48-61"
package: special
statement_inputs: [GE-D4-chi, GE-D1-flow, GE-D1-metric, GE-D1-sphere, GE-D1-base]
proof_inputs: [GE-X-GR-model, GE-X-GR-strip, GE-S4-hyp]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
layer: paper
ml: []
lean_target: GrassmannianYangyang.stripQuotient
lean_module: GrassmannianYangyang.Frozen.Paper.StripQuotient
provider_target: GrassmannianYangyang.Provider.stripQuotient
provider_module: GrassmannianYangyang.Provider.Paper.StripQuotient
lean_fingerprint: n1:000000005d93c507
---

# GE-S6-quotient: No-focal-points quotient

## Statement

For a fixed oriented no-focal-points surface with χ<0 use a compact time-preserving expansive mixing quotient. Nearby points have a common local center-stable and center-unstable intersection, unique up to the flow orbit (GR Theorem 5.1(iv) p. 20 and paper/sections/06-conclusion.tex:53–56). Its fibres arise from transverse intervals of parallel vectors in maximal flat strips, or are singletons.

For each such metric there exists a continuous surjection q from the unit bundle to this compact metric flow, intertwining all times.

## Conventions

For lifts c,d use synchronous bounded distance for all real times and fix their relative origin by lim_{t→∞}(dist(d(0),c(t))−t)=0. This is the forward Busemann level through c(0). In flat strip coordinates (s,t), t is unit flow time and the transverse fibre is taken at fixed t. In the quotient compare the forward orbit of a proposed intersection with that of x for t≥0 and its backward orbit with that of y for t≤0. The intersection set must be nonempty and contained in one orbit, with no choice of distinguished time along it (GR Definition 4.1 p. 10 and Theorem 5.1(iv) p. 20).

Use GR Definition 1.1 p. 2. There is ε>0 such that for every x,y and every continuous surjection ρ:ℝ→ℝ fixing zero, if d(ψ_t x,ψ_{ρ(t)}y)≤ε for all real t, then y=ψ_s x for some |s|<ε. This time comparison occurs only in expansivity. The quotient map itself intertwines identical times.

GR arXiv 1703.07455v2, SHA-256 `7feb207ffca369c74fee0f6dd0c61d91fdd916d04d6a635ba1279dbf54db62a4`. Use the specific relation of Def. 4.1 p. 10, namely membership in the same strong stable leaf with bi-asymptotic geodesics for lifts on the same lifted stable leaf.

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Identify the stable-leaf and normalized distance relations before taking the quotient. Retain the orbit form of local product structure and parametrize each fibre by one lifted transverse section (paper/sections/06-conclusion.tex:48–68).

### Step 1: Set up the lifted metric and forward levels

Justification: Give the open disk the smooth structure and metric pulled back by the covering charts of $p$. No smoothness of $p$ in the original Euclidean coordinates is assumed. This is the simply connected universal cover. Its length distance is the displayed $d$ on disk points, because piecewise smoothness of order one can be checked after projection and lengths agree. Paths on the compact interval extend constantly outside it. Lifts are complete unit geodesics by local isometry and unique path lifting. Completeness follows by lifting complete base geodesics.

In polar coordinates about any point the metric is $dr^2+A(r,θ)^2dθ^2$ by the Gauss lemma, with $A$ the normal Jacobi scalar of initial data $(0,1)$. The no-focal hypothesis gives $A>0$ and $A'>0$ for $r>0$, so the exponential has no singularity. Its pullback metric on the tangent plane is complete since length bounds radial change and closed bounded radial disks are compact. Thus the exponential is a covering (lift short radial paths in a normal ball by completeness to produce inverse sheets), hence a diffeomorphism by simple connectivity. In particular every lifted line minimizes, and distance from a point is convex on geodesics by the polar tangential Hessian $A'/A$ and the absolute-value formula through the center.

For a lifted line $c$ set $B_c(x)=\lim_{T→∞}(d(x,c(T))-T)$, a finite decreasing limit by the triangle inequality and $d(c(0),c(T))=T$. It is 1-Lipschitz and $B_c(c(u))=-u$. The source stable condition is $B_c(b(u))=-u$ for every real $u$.

### Step 2: Show that a stable lift stays forward bounded

Justification: Suppose $b$ satisfies this condition. The convex functions $u↦d(b(u),c(T))-T$ converge pointwise to $-u$. Their derivatives at zero converge to $-1$ by squeezing between the two secant slopes on $[-1,0]$ and $[0,1]$. First variation gives convergence of the initial direction from $b(0)$ toward $c(T)$ to $b'(0)$. Thus for fixed $s≥0$ the points at length $s$ along those segments converge to $b(s)$.

Moving every point toward $c(T)$ by distance $s$, stopping at the center, is 1-Lipschitz. In the polar metric the radial coordinate is truncated by $r↦\max(r-s,0)$ and the angular length coefficient decreases, so path lengths cannot increase. Apply this to $b(0),c(0)$ and pass to the limit to get $d(b(s),c(s))≤d(b(0),c(0))$.

For any two forward bounded-distance rays their forward levels differ by a constant. Here are details for this implication. At a fixed polar center $x$, the minimum over directions of $A(r,θ)$ tends to infinity. Indeed along any ray take the Jacobi scalar $J$ vanishing at time $-1$ with derivative one there. It stays positive for $r≥0$, and the constant Wronskian gives $(J/A)'=-J(0)/A^2$ for $r>0$. Bounded $A$ would force $J/A$ negative. Monotonicity and compactness of the direction circle make growth uniform for this center. Join the time-$T$ points of the two rays by a segment of uniformly bounded length. Its minimum radius from $x$ tends to infinity, so the polar angular variation tends to zero by the length bound divided by that minimum angular coefficient. First variation now shows that the gradients at $x$ of the two distance functions differ by a vector tending to zero. Integrate the difference along any fixed compact connecting path, using the bound twice the speed and dominated convergence. The limiting difference is independent of $x$. In particular a stable $b$ has $B_b=B_c$ by evaluation at $b(0)$.

### Step 3: Exclude a second stable lift and identify the two relations

Justification: If $b$ and $hb$ are stable lifts of the same marked direction relative to $c$, where $h$ is a deck transformation, Step 2 gives $B_b=B_{hb}=B_b∘h^{-1}$. Also $d(b(t),hb(t))$ is bounded for $t≥0$. Use [GE-S4-hyp](GE-S4-hyp.md) at a base point, identifying the two universal covers by the based covering equivalence. The auxiliary hyperbolic distance and $d$ are uniformly comparable by compactness of the base applied to the two tangent norms and then to lengths. Deck maps are isometries for both.

If $h$ is nonidentity, its hyperbolic action translates along an axis. Indeed it preserves the pulled-back orientation, and displacements have a uniform positive lower bound for all nonidentity deck maps by lifting a finite evenly covered cover with positive Lebesgue number. In the upper half-plane the orientation-preserving isometries are real fractional linear maps (translations, positive dilations and the stabilizer rotations realize every oriented frame, which determines an isometry by geodesics). A map with an interior fixed point is excluded by freeness, and one double boundary fixed point gives a translation after conjugating that point to infinity, with arbitrarily small displacement high in the half-plane. The remaining case is $z↦λz$ with $λ>1$ after ordering the two fixed points. The displacement formula $\cosh d_{\rm hyp}(z,λz)=1+(λ-1)^2|z|^2/(2λ(\Im z)^2)$ bounds $|\Re z|/\Im z$ on $b([0,∞))$. Powers of $h$ therefore move every such point into one compact set by scaling the height into $[1,λ]$. This contradicts invariance of the continuous $B_b$ with values $-t$ there. Thus $h=1$.

A source-related pair gives the project condition by using its stable witnesses at $u=0$ and their bounded distance. Conversely take project witnesses $c,b$. Apply [GE-X-GR-strip](GE-X-GR-strip.md) at $c$ with the given covering, Euler, orientation and no-focal data. Both $c$ and $b$ belong to its sectionLines. Its distance formula gives $d(b(u),c(T))=\sqrt{a^2+(T-u)^2}$ for a fixed transverse separation $a$, hence the full stable condition. For any other stable pair, move its first lift to $c$ by a common deck transformation, preserving the equations. The second lift must then be $b$ by the uniqueness just proved, so the required synchronous bound holds for every stable pair.

### Step 4: Remove the shift from the local product conclusion

Justification: Apply [GE-X-GR-model](GE-X-GR-model.md) with the same hypotheses. Keep its compact metric space, continuous flow, continuous surjection and time identity. Substitute Step 3 into the equality-of-fibres clause. Take expansivity with its given constant $e>0$ and mixing unchanged.

The shifted intersection clause uses GR Lemma 5.9, p. 25, on the cover of Remark 4.9, pp. 18–19. At scales below the covering scale choose nearby lifts of the two centers. A local intersection lifts near both centers at time zero. Uniqueness of close lifts keeps it in the same sheets along the positive and negative half-orbits by continuity, using the uniform local isometry scale from compactness. Thus the lifted intersections lie on the single orbit of Lemma 5.9 and projection carries that orbit to one orbit. This is the orbit assertion already included in the cited input. It does not assert uniqueness of the small shift on p. 19.

For each $0<ε<e/2$ choose a sufficiently small admissible shifted tolerance $0<η<ε/2$ such that $|s|≤η$ implies $d_X(ψ_s u,u)<ε/2$ uniformly in $u$ by compactness. Take its supplied $δ$. For centers within $δ$, the shifted witness $z$ belongs to the target unshifted set $W$ by the triangle inequality on the forward half-orbit and the original bound on the backward one. To include even the extra points in this larger $W$, compare any $w∈W$ to $z$. Their distances at each equal time are at most $2ε<e$. Expansivity with the identity reparametrization puts $w$ on the same orbit. This proves the eventual assertion for all sufficiently small positive $ε$.

### Step 5: Identify the whole projected interval

Justification: For $y$ choose $v$ over it and a lift $c$ of its trajectory. Use the strip input at $c$ to obtain $0≤L≤Q$ and $a$ on $[0,L]$. At each $s$ there, let $v_s$ be the projected initial unit velocity of $a(s,·)$, necessarily the direction in its lift witness. Extend arbitrarily outside the interval using $v$. Step 3 puts all these vectors over $y$. Conversely for any $w$ over $y$ take project witnesses from the fibre equality and move the first lift to $c$. The other is now a section line, hence equals $a(s,·)$ for some $s$. Projecting and differentiating at zero gives $w=v_s$. The image equality and the strip input's distance formula give the last conjunct whenever $L>0$, and $L=0$ gives a singleton.

The map $s↦v_s$ is continuous. The distance formula makes both evaluations $a(s,0)$ and $a(s,1)$ continuous in the lifted metric topology, and the initial velocity is the smooth inverse exponential of the second point based at the first, followed by the covering differential. If two projected velocities agree, the lifted lines are deck translates and are both stable relative to $c$ by Step 3. The uniqueness there forces agreement, and the distance formula at time zero forces the parameters equal. Corestricting to the fibre gives a continuous bijection from a compact interval to a Hausdorff space, hence a homeomorphism. For $L>0$ invert it and rescale by $1/L$ to obtain precisely the required homeomorphism onto $[0,1]$.

## Lean correspondence

Frozen interface: `GrassmannianYangyang.stripQuotient` in `GrassmannianYangyang/Frozen/Paper/StripQuotient.lean`.

Provider: `GrassmannianYangyang.Provider.stripQuotient` in `GrassmannianYangyang/Provider/Paper/StripQuotient.lean`, built from:
- `GrassmannianYangyang/Provider/Paper/StripQuotient/CoverMetric.lean` (`scalar_normal_jacobi_ode`, `no_conjugate_points_of_no_focal`, `isNormalDomain_univ_universalCover`, `dist_riemannianExp_universalCover`, `dist_geodesic_universalCover`, `polarJacobian_pos_and_deriv_pos`, `diskHomeomorphUniversalCover`, `diskDist_eq_dist`, `lifts_iff_universalCover_geodesic`, `riemannianEDist_comparable`, `exists_pos_le_hyperbolic_displacement`);
- `GrassmannianYangyang/Provider/Paper/StripQuotient/Busemann.lean` (`busemann`, `tendsto_busemann`, `busemann_lipschitz`, `busemann_self`, `busemann_comp_isometry`, `polarJacobian_mono`, `convexOn_dist_geodesic`, `radialContract`, `dist_radialContract_le`, `hasDerivAt_dist_along_curve`, `dist_le_dist_zero_of_stable`);
- `GrassmannianYangyang/Provider/Paper/StripQuotient/BusemannGradient.lean` (`exists_forall_polarJacobian_ge`, `busemann_sub_eq_const_of_forward_bounded`, `busemann_eq_of_stable`);
- `GrassmannianYangyang/Provider/Paper/StripQuotient/HyperbolicDeck.lean` (`diskDist`, `exists_compact_orbit_return_of_bounded_displacement`);
- `GrassmannianYangyang/Library/Dynamics/StableLeafRelation.lean` (`tendsto_sqrt_sq_add_sub_sq_sub`, `unique_stable_lift`, `grRelated_iff_related`, shared with `GE-S6-spec`);
- `GrassmannianYangyang/Provider/Paper/StripQuotient/LocalProduct.lean` (`unshifted_local_product`).

Conditional solely on the external stubs `GE-X-GR-model` (`externalGRModel`) and `GE-X-GR-strip` (`externalGRStrip`) (plus the accepted `GE-S4-hyp` `auxiliaryHyperbolicModel`).

## Open issues

The project deliberately reads the local product condition of GR p. 19 up to the flow orbit. Literal uniqueness of the small time shift fails for x=y. Uniform continuity on the compact flow makes the displacement by any sufficiently small shift uniformly small at all times, so y itself belongs to both local center sets. Statement review must check this interpretation against GR pp. 19–20, especially Theorem 5.1(iv).

Confirm the one-ε formulation with continuous surjective time change against GR Definition 1.1 p. 2 during statement review.

Propose external GE-X-GR-model for compact metrizability and the continuous expansive mixing flow with local product structure induced by all real times on this quotient of a closed oriented smooth genus>1 surface without focal points. Propose GE-X-GR-strip for the flat strip and bounded convex horosphere section assertions on its cover. An abstract semiconjugacy alone does not identify the fibres.
- [note] Citation support (owner check msg_1e7fc15f972a): although the statement cites only Gelfert–Ruggiero Theorem 5.1(iv), uniqueness up to orbit uses Lemma 5.9 on the cover, transported through the locally isometric covering of Remark 4.9 below the covering scale (see GE-X-GR-model).

## Review log
- 2026-12-14 | reviewer: ctx_b81aa6c7ee1f | scope: statement | verdict: pass | campaign/reviews/special-leaves-statement-v1.md
- 2026-12-14 | reviewer: ctx_79358268f7cd | scope: expansion | verdict: pass | campaign/reviews/special-quotient-expansion-v1.md
- 2026-12-14 | reviewer: ctx_8e81a72ee521 | scope: acceptance | verdict: pass | campaign/reviews/lead2-s6-quotient-acceptance-v1.md
