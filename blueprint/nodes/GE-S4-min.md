---
id: GE-S4-min
kind: step
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:60-65"
package: currents
statement_inputs: [GE-D1-region, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.universalCoverMinimization
lean_module: GrassmannianYangyang.Frozen.Paper.UniversalCoverMinimization
lean_fingerprint: n1:00000000fa6baae9
provider_target: GrassmannianYangyang.Provider.universalCoverMinimization
provider_module: GrassmannianYangyang.Provider.Paper.UniversalCoverMinimization
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-min: Global minimization on the universal cover

## Statement

When g has no conjugate points its exponential map is a covering, hence the lifted exponential is bijective on the simply connected cover. Each pair of points is joined by a unique minimizing geodesic segment.

In particular every lifted unit-speed geodesic γ satisfies d(γ(s),γ(t))=|t−s| for all s,t∈ℝ.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Use the strict no-conjugate-points covering theorem for every base exponential. Transfer geodesic completeness to the locally isometric universal cover, compare its exponential to a simply connected covering of the base, and apply the strict radial distance theorem. The exponential formula based at an arbitrary point on a geodesic gives the all-times assertion.

### Step 1: Every base exponential is a covering

Justification: Install the Riemannian bundle instance on $M$ from the given smooth metric $g$, as in the frozen statement, and the smooth bundle instance from the same metric. Compactness gives geodesic completeness at every $p\in M$. Unfolding the frozen no-conjugate-points predicate yields absence of conjugate times along the footpoint of the complete unit tangent flow of this very metric. This is the hypothesis of `GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate`. Apply it at each $p$ to prove that $\exp_p:T_pM\to M$ is a covering. Its existing proof uses the absence of a kernel for the exponential differential and completeness of the pulled-back tangent-plane metric, as in paper/sections/04-currents.tex:60–65.

### Step 2: Every lifted exponential is bijective

Justification: For any $x\in X$, use `TauCeti.IsLocalRiemannianIsometry.isGeodesicallyCompleteAt_of_isCoveringMap` with the chosen locally isometric covering $q$, the point $x$, and completeness at $q(x)$ from Step 1. Then apply `GrassmannianEquidistribution.bijective_exp_on_cover` with the same data, the simply connected hypothesis on $X$, the lifted completeness at $x$, and the base exponential covering at $q(x)$. In particular, each $y\in X$ has exactly one initial velocity $v\in T_xX$ whose time-one exponential equals $y$.

### Step 3: The unique radial segment minimizes and its length is the norm of its initial velocity

Justification: Use `GrassmannianEquidistribution.dist_exp_of_injective` on $X$ with its Riemannian distance and the completeness and injectivity at $x$ from Step 2. Simple connectivity supplies the preconnected instance required by that theorem. It gives $d(x,\exp_x v)=\lVert v\rVert$ for every $v\in T_xX$. The radial geodesic $t\mapsto\exp_x(tv)$ has constant speed $\lVert v\rVert$ on $[0,1]$, so its length realizes this distance. A geodesic on $[0,1]$ with the same endpoints has this same radial formula on the interval by the exponential equation from its initial data and uniqueness of the initial velocity from Step 2. The constant case $v=0$ gives the zero-distance segment.

### Step 4: The lifted distance along any unit-speed line equals elapsed time

Justification: Take the complete geodesic $\gamma:\mathbb R\to X$, the assumption $\lVert\dot\gamma(u)\rVert=1$ at every time $u$, and arbitrary real times $s,t$. Apply `TauCeti.Manifold.IsGeodesicCurve.eq_riemannianExp_sub_smul` to write $\gamma(t)=\exp_{\gamma(s)}((t-s)\dot\gamma(s))$. The case $s=t$ is also covered by this formula. Step 3 and the norm-scalar identity give $d(\gamma(s),\gamma(t))=\lVert(t-s)\dot\gamma(s)\rVert=|t-s|\cdot 1$.

## Lean correspondence

Candidate `GrassmannianYangyang.universalCoverMinimization` uses a simply connected Riemannian covering with the lifted metric specified by the local-isometry condition. Surjectivity and injectivity of the lifted exponential give exactly one radial geodesic segment between each pair of points, and the distance–norm identity makes that segment minimizing. The last clause gives the distance equality for every complete unit-speed geodesic.

The provider candidate `GrassmannianYangyang.Provider.universalCoverMinimization` assembles the reviewed four steps from the strict library and the pinned Tau Ceti geodesic API. The frozen module can be linked after the coordinator checks the candidate.

Strict library implementations of the exponential and distance components:

- Import `GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Nonconjugate.lean:62` at `836d63c`.
- Import `GrassmannianEquidistribution.bijective_exp_on_cover` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean:32` at `836d63c`.
- Import `GrassmannianEquidistribution.dist_exp_of_injective` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean:51` at `836d63c`.

## Open issues

- [filled] The source obtains minimizing segments from the exponential covering argument. The expansion records the exact covering, completeness, radial distance and arbitrary-time interfaces used to obtain all four frozen conjuncts.

## Review log
- 2026-12-14 | reviewer: ctx_eefd31081690 | scope: statement | verdict: pass | campaign/reviews/currents-mass-minimization-statement-v1.md
- 2026-12-14 | reviewer: ctx_26bc048c059e | scope: expansion | verdict: pass | campaign/reviews/currents-cover-minimization-expansion-v1.md
- 2026-12-14 | reviewer: ctx_0739bbc561ba | scope: acceptance | verdict: pass | campaign/reviews/currents-cover-minimization-acceptance-v1.md
