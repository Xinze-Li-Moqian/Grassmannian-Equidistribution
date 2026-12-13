---
id: GE-D2-index
kind: definition
status: scaffold
source: "§2 eq:index (overleaf/sections/02-preliminaries.tex:82) · overleaf/sections/02-preliminaries.tex:70-88 · paper/sections/02-preliminaries.tex:40-55"
package: jacobi
statement_inputs: [GE-D1-flow, GE-D1-base, GE-D1-jacobi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-D2-index: Compact index variation

## Statement

Use Gaussian curvature equal to half scalar curvature and integrate the difference of squared derivative and curvature times squared function over ℝ. Negative means strictly negative on some smooth compactly supported real b. The normal is parallel over the parameter line.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md), [GE-D1-jacobi](GE-D1-jacobi.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.negativeIndex` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.normalIndex` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:30` at `836d63c`.

## Open issues



## Review log
