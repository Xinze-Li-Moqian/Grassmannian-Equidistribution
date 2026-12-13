---
id: GE-L5.1
kind: lemma
status: statement-specified
source: "§5 lem:minimizing (overleaf/sections/05-selection.tex:6) · overleaf/sections/05-selection.tex:6-9 · paper/sections/05-selection.tex:9-25"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region, GE-D1-metric]
proof_inputs: [GE-S5-displacement]
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
---

# GE-L5.1: Lemma 5.1 · Marked minimization

## Statement

Project scope. Compare against piecewise C¹ loops whose lifts have the same monodromy after choosing orientation and initial lift. No Euler bound is needed. GE-S5-log, GE-S5-shrink and GE-S4-crofton use smooth competitors. The periodic-index argument is an alternative use outside the selected proof of nondegeneracy.

For a metric without conjugate points, every closed geodesic minimizes
length in its free homotopy class.

## Conventions

Here minimization compares the full marked length with every piecewise C¹ closed competitor in the same unoriented free homotopy class. The identical inequality extends to continuous rectifiable competitors with metric length.

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Lift the free homotopy on a parameter rectangle after reversing the competitor if necessary. Uniqueness of lifting on the two vertical sides gives one common deck transformation. Even for a rectifiable competitor the lifted path has the same length by subdivision into evenly covered isometric neighborhoods. Its endpoints therefore have distance at most B, which is all the displacement argument uses.

Choose lifts with common deck displacement, iterate the lifted competitor and divide the axis estimate by the iteration number. The endpoint cost vanishes in the limit.

Use [GE-S5-displacement](GE-S5-displacement.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:9-25.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.lemma51` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean:60` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.traversal_length` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean:34` at `836d63c`.

## Open issues

The strict import covers the piecewise C¹ comparison with aligned lifts. Supply the alignment and metric-length extension separately for full rectifiable coverage.

## Review log
