---
id: GE-S5-axis
kind: step
status: statement-frozen
source: "§5 lem:minimizing (overleaf/sections/05-selection.tex:6) · paper/sections/05-selection.tex:14-19"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere]
proof_inputs: [GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.liftedAxis
lean_module: GrassmannianYangyang.Frozen.Paper.LiftedAxis
lean_fingerprint: n1:00000000edb580e9
---

# GE-S5-axis: Lift to a marked axis

## Statement

The chosen closed geodesic of period T lifts to an axis for δ, and a competitor in the class lifts from some y to δy, allowing inversion.

For g∈N and any such lift γ̃ one has γ̃(t+T)=δγ̃(t) for all real t, hence d(γ̃(0),δⁿγ̃(0))=nT for n≥1.

## Conventions

Use the pullback length metric upstairs. For fixed endpoints take the infimum of lengths on [0,1] of projected piecewise C¹ paths with continuous lifts joining those endpoints. Local isometry gives equal lengths on the cover. Infimizing over projected paths without fixing the lifted endpoints would forget the deck class. Choose the orientation and lift once so the marked translation is δ, hence the nth traversal uses δⁿ (paper/sections/05-selection.tex:14–19).

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Uniqueness of lifts propagates the identity at the initial point. Use minimization on the simply connected cover, and choose the competitor lift by conjugating its deck element and reversing if needed.

Use [GE-S4-min](GE-S4-min.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:14-19.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.axis_of_periodic` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:51` at `836d63c`.
- Import `GrassmannianEquidistribution.exists_displacement_le_length` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/LengthLift.lean:47` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_859bf9102eea | scope: statement | verdict: pass | campaign/reviews/geodesics-four-statement-v1.md
