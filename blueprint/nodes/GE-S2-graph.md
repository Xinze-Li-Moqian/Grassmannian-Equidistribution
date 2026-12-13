---
id: GE-S2-graph
kind: step
status: statement-frozen
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:29-33 · paper/sections/02-preliminaries.tex:11-24"
package: measures
statement_inputs: [GE-D1-admissible, GE-D2-radial, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-weak, GE-S2-cont]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.admissibleClosedGraph
lean_module: GrassmannianYangyang.Frozen.Paper.ClosedGraph
lean_fingerprint: n1:0000000041af59d8
---

# GE-S2-graph: Closed graph and compact fibres

## Statement

The reference admissible graph is closed and its fibres are compact in weak probability topology.

In Met^∞(M) × Prob(Y), if (g_j,μ_j)→(g,μ) and μ_j∈P_{g_j} for all j, then μ∈P_g.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Use the weak-limit result for both symmetries and the marginal, then continuity of normalized area. The spaces are metrizable and each closed fibre lies in compact Prob(Y).

Use [GE-S2-weak](GE-S2-weak.md), [GE-S2-cont](GE-S2-cont.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:11-24.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.admissibleClosedGraph` in `GrassmannianYangyang.Frozen.Paper.ClosedGraph`. Strict library implementation stating closedness of the reference admissible graph and compactness of both reference and intrinsic admissible fibres.

- Import `GrassmannianEquidistribution.admissible_closed_graph` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:43` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.reference_closed_graph` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:87` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.compact_referenceAdmissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:96` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
