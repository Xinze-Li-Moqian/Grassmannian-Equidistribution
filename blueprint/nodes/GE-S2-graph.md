---
id: GE-S2-graph
kind: step
status: scaffold
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:29-33 · paper/sections/02-preliminaries.tex:11-24"
package: measures
statement_inputs: [GE-D1-admissible, GE-D2-radial]
proof_inputs: [GE-S2-weak, GE-S2-cont]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-graph: Closed graph and compact fibres

## Statement

The reference admissible graph is closed and its fibres are compact in weak probability topology.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Use [GE-S2-weak](GE-S2-weak.md), [GE-S2-cont](GE-S2-cont.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:11-24.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.admissible_closed_graph` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:43` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.reference_closed_graph` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:87` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.compact_referenceAdmissible` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:96` at `836d63c`.

## Open issues



## Review log
