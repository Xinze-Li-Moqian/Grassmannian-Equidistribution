---
id: GE-S1-curves
kind: step
status: scaffold
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:25-43 · overleaf/sections/02-preliminaries.tex:64-69 · paper/sections/01-introduction.tex:47-49"
package: main
statement_inputs: [GE-D1-curve, GE-D1-orbit, GE-D1-flow, GE-D1-base]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S1-curves: Marked orbit and curve correspondence

## Statement

Each marked orbit gives a closed unit-speed geodesic with matching period and velocity lift. Conversely each such curve determines a marked orbit with that period.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-curve](GE-D1-curve.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. The source argument is located at paper/sections/01-introduction.tex:47-49. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.trajectory_isClosedGeodesic` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.lift_trajectory` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.exists_trajectory_of_closed` from `formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean:51` at `836d63c`.

## Open issues



## Review log
