---
id: GE-S2-closed
kind: step
status: statement-frozen
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/01-introduction.tex:138-140 · paper/sections/02-preliminaries.tex:56-60"
package: jacobi
statement_inputs: [GE-D1-region, GE-D1-metric]
proof_inputs: [GE-S2-segment, GE-S2-persist]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.closedNoConjugate
lean_module: GrassmannianYangyang.Frozen.Paper.ClosedNoConjugate
lean_fingerprint: n1:00000000d16fca03
---

# GE-S2-closed: Closedness of N

## Statement

The set of metrics with no conjugate points is closed in the smooth topology. A negative test at one direction witnesses openness of the complement.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S2-segment](GE-S2-segment.md), [GE-S2-persist](GE-S2-persist.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:56-60.

## Lean correspondence

Draft `GrassmannianYangyang.closedNoConjugate` in `GrassmannianYangyang.Frozen.Paper.ClosedNoConjugate`. Source conclusion. The existing proof takes the Morse index result as a premise. It remains a proof obligation here.

- Import `GrassmannianEquidistribution.SmoothMetric.isClosed_noConjugatePoints` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:76` at `836d63c`.
- Adapt `ExternalInputs.closed_no_conjugate` from `formalization/ExternalInputs/Applications.lean:49` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
