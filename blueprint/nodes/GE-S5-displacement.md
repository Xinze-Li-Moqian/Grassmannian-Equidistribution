---
id: GE-S5-displacement
kind: step
status: scaffold
source: "§5 lem:minimizing (overleaf/sections/05-selection.tex:6) · paper/sections/05-selection.tex:18-24"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region]
proof_inputs: [GE-S5-axis]
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
---

# GE-S5-displacement: Asymptotic displacement lower bound

## Statement

The axis gives nT≤2d(x,y)+nB for each n>0 by concatenating translates. Let n tend to infinity to obtain T≤B with no orientability or primitivity restriction.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Use [GE-S5-axis](GE-S5-axis.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:18-24.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.displacement_le_of_axis` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:30` at `836d63c`.
- Import `GrassmannianEquidistribution.period_le_displacement` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Axis.lean:93` at `836d63c`.

## Open issues



## Review log
