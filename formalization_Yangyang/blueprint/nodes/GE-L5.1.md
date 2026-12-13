---
id: GE-L5.1
kind: lemma
status: scaffold
source: "§5 lem:minimizing (overleaf/sections/05-selection.tex:6) · overleaf/sections/05-selection.tex:6-9 · paper/sections/05-selection.tex:9-25"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-region, GE-D1-metric]
proof_inputs: [GE-S5-displacement]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-L5.1: Lemma 5.1 · Marked minimization

## Statement

For a metric without conjugate points, every closed geodesic minimizes
length in its free homotopy class.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use [GE-S5-displacement](GE-S5-displacement.md) for this implication. The detailed argument is located at paper/sections/05-selection.tex:9-25.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.lemma51` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean:60` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.traversal_length` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_1/Proof.lean:34` at `836d63c`.

## Open issues

- [doubt] Lean uses piecewise C¹ competitors with a common monodromy, with no χ bound. If all rectifiable loops are intended, add the approximation bridge.

## Review log
