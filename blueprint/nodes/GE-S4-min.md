---
id: GE-S4-min
kind: step
status: statement-frozen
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

Outline. Reference argument (paper/sections/04-currents.tex:60–71).

~~~tex
Let $g$ have no conjugate points. On the simply connected cover any
two points are joined by a unique geodesic segment, which minimizes
length. Indeed, each exponential map is a local diffeomorphism, and
its pullback metric on the tangent plane is complete by the Gauss
lemma, since radial distance controls escape to infinity. The map is
therefore a covering and hence a diffeomorphism. Uniform metric
comparison on $M$ makes the lifted $g$-geodesics uniform
quasigeodesics in the hyperbolic plane. They have distinct ideal
endpoints and stay at uniformly bounded Hausdorff distance from
the hyperbolic lines with those endpoints. See
\cite[Corollary~2.5 and Proposition~2.6]{Constantine} in the
nonsingular case.
~~~

The source argument is located at paper/sections/04-currents.tex:60-65.

## Lean correspondence

Candidate `GrassmannianYangyang.universalCoverMinimization` uses a simply connected Riemannian covering with the lifted metric specified by the local-isometry condition. Surjectivity and injectivity of the lifted exponential give exactly one radial geodesic segment between each pair of points, and the distance–norm identity makes that segment minimizing. The last clause gives the distance equality for every complete unit-speed geodesic.

Strict library implementations of the exponential and distance components:

- Import `GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Nonconjugate.lean:62` at `836d63c`.
- Import `GrassmannianEquidistribution.bijective_exp_on_cover` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean:32` at `836d63c`.
- Import `GrassmannianEquidistribution.dist_exp_of_injective` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean:51` at `836d63c`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_eefd31081690 | scope: statement | verdict: pass | campaign/reviews/currents-mass-minimization-statement-v1.md
