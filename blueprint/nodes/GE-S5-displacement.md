---
id: GE-S5-displacement
kind: step
status: statement-frozen
source: "§5 lem:minimizing (overleaf/sections/05-selection.tex:6) · paper/sections/05-selection.tex:18-24"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region]
proof_inputs: [GE-S5-axis]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.displacement
lean_module: GrassmannianYangyang.Frozen.Paper.Displacement
lean_fingerprint: n1:000000004f50637d
---

# GE-S5-displacement: Asymptotic displacement lower bound

## Statement

The axis gives nT≤2d(x,y)+nB for each n>0 by concatenating translates. Let n tend to infinity to obtain T≤B with no orientability or primitivity restriction.

Here g∈N, x lies on the axis, y starts the lifted competitor of length B, and distance is for the lifted metric.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Connect x to y, run n translates and return from δⁿy to δⁿx. The two connectors have equal length because δ is an isometry.

Use [GE-S5-axis](GE-S5-axis.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:18-24.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.displacement_le_of_axis` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:30` at `836d63c`.
- Import `GrassmannianEquidistribution.period_le_displacement` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:93` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_a222261f9c01 | scope: statement | verdict: pass | campaign/reviews/geodesics-bridges-statement-v1.md
