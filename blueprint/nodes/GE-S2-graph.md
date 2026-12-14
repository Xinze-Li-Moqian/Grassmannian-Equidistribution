---
id: GE-S2-graph
kind: step
status: accepted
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
provider_target: GrassmannianYangyang.Provider.admissibleClosedGraph
provider_module: GrassmannianYangyang.Provider.Paper.ClosedGraph
layer: paper
lean_fingerprint: n1:0000000041af59d8
audited_by: milestone-20261214T0209Z-690435c4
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

Outline: Transport admissibility to the fixed reference sphere, where each defining equality is closed. Apply compactness of admissible probabilities on each of the two compact bundles. See `overleaf/sections/02-preliminaries.tex:29-33` and `paper/sections/02-preliminaries.tex:11-24`.

### Step 1: Radial pushforward characterizes reference admissibility

For each metric g and probability μ on Y, the pushforward of μ by R_g belongs to P_g exactly when μ belongs to `r.referenceAdmissible g`.

Justification: Apply `admissible_to_reference` to the admissible pushforward. Mapping back recovers μ by `radial_probability_inverse`. Conversely, `reference_to_admissible` transports all three conditions to the native sphere.

### Step 2: The graph is closed

The equivalence of Step 1 identifies the graph pointwise with the graph of reference admissibility.

Justification: Apply `reference_closed_graph`. For each fixed time the transported flow depends continuously on metric and point, so pushforward varies continuously in the weak topology on the compact reference bundle. Reversal and projection are fixed continuous maps. These are the continuity arguments of [GE-S2-weak](GE-S2-weak.md), and normalized area varies continuously as in [GE-S2-cont](GE-S2-cont.md). Each equality therefore defines a closed set in the product by Hausdorffness of the measure spaces. Intersecting over all times and the other two equalities gives closedness directly.

### Step 3: The reference fibres are compact

For fixed g the admissible probabilities on Y form a compact set.

Justification: Step 1 identifies this set with `r.referenceAdmissible g`. Apply `compact_referenceAdmissible`, which uses closedness of the constraints in the compact space of probabilities on Y.

### Step 4: The intrinsic fibres are compact

For fixed g the set P_g is compact on the native sphere.

Justification: Apply `compact_admissible` to g. The same closed constraints now use the native flow, reversal and projection on the compact unit sphere bundle of g.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.admissibleClosedGraph` in `GrassmannianYangyang.Frozen.Paper.ClosedGraph`. Strict library implementation stating closedness of the reference admissible graph and compactness of both reference and intrinsic admissible fibres.

- Import `GrassmannianEquidistribution.admissible_closed_graph` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:43` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.reference_closed_graph` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:87` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.compact_referenceAdmissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:96` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
- 2026-12-13 | reviewer: ctx_f634db6d161c | scope: acceptance | verdict: pass | campaign/reviews/measures-acceptance-v1-limits.md
