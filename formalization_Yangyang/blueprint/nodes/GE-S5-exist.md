---
id: GE-S5-exist
kind: step
status: scaffold
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:33-39"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
---

# GE-S5-exist: Existence in a nontrivial class

## Statement

Every nontrivial class at a compact connected metric has a closed geodesic representative. A shortest deck displacement yields a minimizing segment with no corner at the seam.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. The source argument is located at paper/sections/05-selection.tex:33-39. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.exists_representative` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Existence.lean:28` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.minimal_no_corner` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Corner.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.UnitTangent.minimal_segment` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Minimum.lean:33` at `836d63c`.

## Open issues

- [note] The paper uses compactness of loops. The library realizes a shortest displacement instead.

## Review log
