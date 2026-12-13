---
id: GE-S2-cont
kind: step
status: statement-frozen
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:29-33 · paper/sections/02-preliminaries.tex:4-9"
package: measures
statement_inputs: [GE-D1-normal, GE-D1-area, GE-D1-liouville, GE-D2-radial, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.weakContinuityMeasures
lean_module: GrassmannianYangyang.Frozen.Paper.WeakContinuity
lean_fingerprint: n1:0000000033c38e6d
---

# GE-S2-cont: Weak continuity of area and Liouville laws

## Statement

On the fixed reference unit bundle the Liouville law depends continuously on the smooth metric, as do area and normalized area on the base.

For g_j→g smoothly the geodesic spray and the radially pulled-back geodesic flows depend continuously on g (in the smooth metric topology), A_{g_j}→A_g, and the area probabilities and radial Liouville probabilities converge weakly.

## Conventions

Source difference (project variant, coordinator 2026-12-13, measures proposal campaign/worker-reports/measures-statement-interface-proposal.md §2.1): paper/sections/02-preliminaries.tex:6-7 says X_g depends continuously on g in the smooth topology. No C^∞ topology on vector fields over S_{g_*}M is available, so this node states continuity of the spray and of the radially pulled-back flows instead. The statement review must confirm that every consumer (GE-S2-weak, GE-S2-graph, GE-L2.1, GE-L4.1, GE-S3-Gdelta, GE-S5-residual, GE-T1.4) needs only this form.

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-normal](GE-D1-normal.md), [GE-D1-area](GE-D1-area.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D2-radial](GE-D2-radial.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. In finite charts use smooth dependence of inverse metric, Christoffel symbols and radial maps. The area density converges uniformly. Integrate continuous tests in local orthonormal frames varying smoothly with the metric, then sum with a partition of unity and divide by the positive total area.

The source argument is located at paper/sections/02-preliminaries.tex:4-9.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.weakContinuityMeasures` in `GrassmannianYangyang.Frozen.Paper.WeakContinuity`. Strict library implementation for area, normalized area, radial Liouville continuity, joint radial-flow continuity, and geodesic spray continuity in the smooth metric topology.

- Import `GrassmannianEquidistribution.SmoothMetric.continuous_liouville_reference` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Liouville.lean:88` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.continuous_area` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Area.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.continuous_areaProbability` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Area.lean:57` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.continuous_radialFlow` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean:53` at `836d63c`.
- Import `GrassmannianEquidistribution.continuous_metricSpray` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MetricDependence.lean:91` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
