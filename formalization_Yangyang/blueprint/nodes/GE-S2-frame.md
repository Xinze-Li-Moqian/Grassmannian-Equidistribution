---
id: GE-S2-frame
kind: step
status: scaffold
source: "§2 lem:jacobi-transport (overleaf/sections/02-preliminaries.tex:120) · overleaf/sections/02-preliminaries.tex:112-118 · paper/sections/02-preliminaries.tex:74-77"
package: jacobi
statement_inputs: [GE-D1-flow, GE-D1-angle]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-frame: Oriented frame brackets

## Statement

In an oriented angular chart X,H=[V,X],V form a frame with [X,H]=KV and [H,V]=X.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-angle](GE-D1-angle.md).

## Proof

Outline. The source argument is located at paper/sections/02-preliminaries.tex:74-77. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Surface.AngularFrame.frame_equations_of_le` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/ChartFields.lean:62` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.AngularData.HasSurfaceFrame.brackets` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/SurfaceAtlas.lean:53` at `836d63c`.

## Open issues



## Review log
