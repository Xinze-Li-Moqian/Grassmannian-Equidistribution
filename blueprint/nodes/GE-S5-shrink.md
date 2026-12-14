---
id: GE-S5-shrink
kind: step
status: statement-frozen
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:41-48"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region, GE-D5-conformal, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere]
proof_inputs: [GE-L5.1]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.sameTrace
lean_module: GrassmannianYangyang.Frozen.Paper.SameTrace
lean_fingerprint: n1:00000000d99eae59
---

# GE-S5-shrink: Coincidence of traces

## Statement

At a metric in O two representatives have equal periods and traces. A nonnegative bump away from the second trace would shorten the first in the same class while preserving the second.

Both representatives are unit-speed and belong to the same nontrivial free class.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md), [GE-D5-conformal](GE-D5-conformal.md).

## Proof

Outline. Apply minimality twice. If traces differ choose f≥0 supported off the second trace and positive on part of the first. For small ε>0, exp(−2εf)g stays in O and preserves the second geodesic while strictly shortening the competitor.

Use [GE-L5.1](GE-L5.1.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:41-48.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.trace_subset` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Trace.lean:59` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.traversal_lt_of_shrink` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Trace.lean:39` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.conformal_same_orbit` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean:29` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.same_period` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean:69` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_a222261f9c01 | scope: statement | verdict: pass | campaign/reviews/geodesics-bridges-statement-v1.md
