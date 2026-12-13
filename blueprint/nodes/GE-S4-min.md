---
id: GE-S4-min
kind: step
status: scaffold
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:60-65"
package: currents
statement_inputs: [GE-D1-region]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
---

# GE-S4-min: Global minimization on the universal cover

## Statement

When g has no conjugate points its exponential map is a covering, hence the lifted exponential is bijective on the simply connected cover. Each pair of points is joined by a unique minimizing geodesic segment.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-region](GE-D1-region.md).

## Proof

Outline. The source argument is located at paper/sections/04-currents.tex:60-65. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/Nonconjugate.lean:62` at `836d63c`.
- Import `GrassmannianEquidistribution.bijective_exp_on_cover` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean:32` at `836d63c`.
- Import `GrassmannianEquidistribution.dist_exp_of_injective` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MinimizeLift.lean:51` at `836d63c`.

## Open issues



## Review log
