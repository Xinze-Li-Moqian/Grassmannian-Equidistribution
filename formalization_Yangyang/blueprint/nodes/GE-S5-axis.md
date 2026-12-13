---
id: GE-S5-axis
kind: step
status: scaffold
source: "§5 lem:minimizing (overleaf/sections/05-selection.tex:6) · paper/sections/05-selection.tex:14-19"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region]
proof_inputs: [GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
---

# GE-S5-axis: Lift to a marked axis

## Statement

The chosen closed geodesic of period T lifts to an axis for δ, and a competitor in the class lifts from some y to δy, allowing inversion.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Use [GE-S4-min](GE-S4-min.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:14-19.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.axis_of_periodic` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:51` at `836d63c`.
- Import `GrassmannianEquidistribution.exists_displacement_le_length` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/LengthLift.lean:47` at `836d63c`.

## Open issues



## Review log
