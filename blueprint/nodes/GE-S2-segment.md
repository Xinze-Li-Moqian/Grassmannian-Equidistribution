---
id: GE-S2-segment
kind: step
status: scaffold
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/02-preliminaries.tex:50-55"
package: jacobi
statement_inputs: [GE-D2-index, GE-D1-jacobi]
proof_inputs: [GE-X-morseIndex]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-segment: From segment index to a compact test

## Statement

Conjugate times along a complete unit-speed curve are equivalent to a negative compact normal test. Extend beyond the later endpoint, remove the tangential term and approximate in the Dirichlet space. Conversely enclose the support in the segment interior.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md), [GE-D1-jacobi](GE-D1-jacobi.md).

## Proof

Outline. Use [GE-X-morseIndex](GE-X-morseIndex.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:50-55.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.interior_conjugate_iff_negative_test` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Segment.lean:30` at `836d63c`.
- Import `GrassmannianEquidistribution.negative_segment_index_iff` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Normal.lean:36` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.conjugateDirection_iff_negativeIndex` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Proof.lean:34` at `836d63c`.

## Open issues



## Review log
