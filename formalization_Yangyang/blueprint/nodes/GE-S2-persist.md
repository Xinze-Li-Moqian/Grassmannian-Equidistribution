---
id: GE-S2-persist
kind: step
status: scaffold
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/02-preliminaries.tex:56-60"
package: jacobi
statement_inputs: [GE-D2-index, GE-D2-radial]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-persist: Fixed-test persistence and transport

## Statement

A fixed negative test remains negative under small C² changes of metric and direction. Time translation and reversal preserve existence of a test by changing its parameter.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. The source argument is located at paper/sections/02-preliminaries.tex:56-60. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.continuous_normalIndex_C2` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Persistence.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.normalIndex_persists` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Persistence.lean:58` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.negativeIndex_flow` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Invariance.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.negativeIndex_reverse` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_3/Invariance.lean:48` at `836d63c`.

## Open issues



## Review log
