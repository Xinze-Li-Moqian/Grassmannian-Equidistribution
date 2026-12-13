---
id: GE-S2-sheet
kind: step
status: scaffold
source: "§2 lem:orientation-lift (overleaf/sections/02-preliminaries.tex:36) · overleaf/sections/02-preliminaries.tex:36-55 · paper/sections/02-preliminaries.tex:26-36"
package: measures
statement_inputs: [GE-D2-cover, GE-D1-area, GE-D1-flow, GE-D1-reverse]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-sheet: Equal-weight lift and area factor

## Statement

Averaging over the two preimages on each continuous test produces a probability lifting the original. Flow and reversal intertwine and the upstairs area has twice the mass.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-cover](GE-D2-cover.md), [GE-D1-area](GE-D1-area.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-reverse](GE-D1-reverse.md).

## Proof

Outline. The source argument is located at paper/sections/02-preliminaries.tex:26-36. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.OrientationLift.lift_integral` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:43` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.area_mass` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean:40` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.area_lift` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean:79` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.sphereProjection_flow` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean:73` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.sphereProjection_reverse` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean:60` at `836d63c`.

## Open issues



## Review log
