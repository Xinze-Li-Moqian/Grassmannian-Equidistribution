---
id: GE-S2-sheet
kind: step
status: statement-frozen
source: "§2 lem:orientation-lift (overleaf/sections/02-preliminaries.tex:36) · overleaf/sections/02-preliminaries.tex:36-55 · paper/sections/02-preliminaries.tex:26-36"
package: measures
statement_inputs: [GE-D2-cover, GE-D1-area, GE-D1-flow, GE-D1-reverse, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-normal]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientationSheetLift
lean_module: GrassmannianYangyang.Frozen.Paper.SheetLift
lean_fingerprint: n1:00000000afdba62f
---

# GE-S2-sheet: Equal-weight lift and area factor

## Statement

Averaging over the two preimages on each continuous test produces a probability lifting the original. Flow and reversal intertwine and the upstairs area has twice the mass.

For every downstairs probability μ, Π∗μ̂=μ. If μ∈P_g then μ̂∈P_ĝ, and Π∗m_ĝ=m_g.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-cover](GE-D2-cover.md), [GE-D1-area](GE-D1-area.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-reverse, GE-D1-admissible, GE-D1-liouville](GE-D1-reverse.md).

## Proof

Outline. Sheet averages are continuous in evenly covered charts and preserve 1 and positivity. Pullbacks average to the original test. Flow and flip permute the preimages bijectively. Integrating a base test with weights ½ gives dA_ĝ/(2A_g), and local isometry preserves angular probability.

The source argument is located at paper/sections/02-preliminaries.tex:26-36.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.orientationSheetLift` in `GrassmannianYangyang.Frozen.Paper.SheetLift`. Strict library implementation using `GrassmannianYangyang.orientationCover`.

- Import `GrassmannianEquidistribution.OrientationLift.lift_integral` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:43` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.area_mass` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean:40` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.area_lift` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Area.lean:79` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.sphereProjection_flow` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean:73` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.sphereProjection_reverse` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Directions.lean:60` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.lift_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:52` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.map_liouville` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_2/Proof.lean:86` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_91f5356f21ee | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch2.md
