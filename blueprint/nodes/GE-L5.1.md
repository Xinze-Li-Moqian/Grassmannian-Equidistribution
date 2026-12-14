---
id: GE-L5.1
kind: lemma
status: statement-frozen
source: "§5 lem:minimizing (overleaf/sections/05-selection.tex:6) · overleaf/sections/05-selection.tex:6-9 · paper/sections/05-selection.tex:9-25"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere]
proof_inputs: [GE-S5-displacement, GE-S5-axis]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.minimizingPeriod
lean_module: GrassmannianYangyang.Frozen.Paper.MinimizingPeriod
lean_fingerprint: n1:000000002768ee5a
---

# GE-L5.1: Lemma 5.1 · Marked minimization

## Statement

Project specialization of Lemma 5.1. Let g have no conjugate points. For every deck transformation δ, every unit-speed closed g-geodesic γ with marked period T>0 representing δ and every piecewise C¹ loop c on [0,1] with monodromy δ, T≤length_g(c). No Euler characteristic bound is required.

## Conventions

After choosing orientations and initial lifts, both lifted traversals must end at δ applied to their respective initial points. The marked traversal includes multiplicity.

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. The comparison uses the chosen representatives of unoriented classes.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Lift γ and c with the given common displacement δ. Let x and y be their respective starting points and B the length of c. Local isometry preserves the length of the lifted competitor. Concatenating n translates and joining the two starting and ending points gives nT≤2d(x,y)+nB by [GE-S5-displacement](GE-S5-displacement.md). Divide by n and let n tend to infinity. See paper/sections/05-selection.tex:9–25.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.lemma51` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean:60` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.traversal_length` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean:34` at `836d63c`.

## Open issues

To apply this comparison starting only from a free homotopy, align the monodromies by lifting that homotopy after choosing orientations. Rectifiable competitors beyond the piecewise C¹ class are outside this node.

## Review log
- 2026-12-13 | reviewer: ctx_859bf9102eea | scope: statement | verdict: pass | campaign/reviews/geodesics-four-statement-v1.md
