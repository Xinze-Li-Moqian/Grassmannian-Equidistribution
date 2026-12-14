---
id: GE-S1-curves
kind: step
status: statement-frozen
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:25-43 · overleaf/sections/02-preliminaries.tex:64-69 · paper/sections/01-introduction.tex:47-49"
package: main
statement_inputs: [GE-D1-curve, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.closedGeodesicOrbits
lean_module: GrassmannianYangyang.Frozen.Paper.ClosedGeodesicOrbits
lean_fingerprint: n1:0000000063961215
---

# GE-S1-curves: Marked orbit and curve correspondence

## Statement

Each marked orbit gives a closed unit-speed geodesic with matching period and velocity lift. Conversely each such curve determines a marked orbit with that period.

If φ_T z=z, t↦πφ_t z descends to ℝ/Tℤ, has length T, and its arclength integral of each continuous base test equals the time integral over [0,T].

## Conventions

Let T_j>0 be marked unit-speed periods. Cumulative laws divide the sum of time integrals through j=N by ∑_{j≤N}T_j. The line space identifies v and −v. The line law Λ_g is the image of Liouville probability.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-curve](GE-D1-curve.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. Use the defining geodesic flow equation and the flow law to obtain periodicity of position and velocity. Unit speed identifies the volume element with dt.

The source argument is located at paper/sections/01-introduction.tex:47-49.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.trajectory_isClosedGeodesic` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.lift_trajectory` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.exists_trajectory_of_closed` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:51` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_50421e8a8b40 | scope: statement | verdict: fail | campaign/reviews/main-pair-statement-v1.md
- 2026-12-13 | reviewer: ctx_4e2dc582367f | scope: statement | verdict: pass | campaign/reviews/main-curves-statement-v2.md
