---
id: GE-S2-frame
kind: step
status: statement-frozen
source: "§2 lem:jacobi-transport (overleaf/sections/02-preliminaries.tex:120) · overleaf/sections/02-preliminaries.tex:112-118 · paper/sections/02-preliminaries.tex:74-77"
package: jacobi
statement_inputs: [GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientedFrameBrackets
lean_module: GrassmannianYangyang.Frozen.Paper.OrientedFrameBrackets
lean_fingerprint: n1:0000000011ed97d5
---

# GE-S2-frame: Oriented frame brackets

## Statement

On the oriented unit tangent bundle, X,H,V form a global frame, H=[V,X], [X,H]=(K_g ∘ π)V and [H,V]=X.

## Conventions

Assume M oriented. On S_gM write X for the geodesic generator, V=∂θ for positive rotation in an oriented orthonormal frame, H=[V,X] and [A,B]f=A(Bf)−B(Af). Time ranges over ℝ.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. In a positive orthonormal frame write X as the horizontal lift of (cos θ,sin θ). Differentiating vertically gives the perpendicular horizontal lift H, then −X. The horizontal part of [X,H] vanishes by zero torsion and its vertical coefficient is the curvature by the connection structure equation (BLP §2.1).

The source argument is located at paper/sections/02-preliminaries.tex:74-77. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Surface.AngularFrame.frame_equations_of_le` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/ChartFields.lean:62` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.AngularData.HasSurfaceFrame.brackets` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/SurfaceAtlas.lean:53` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_d29a13c8a1ef | scope: statement | verdict: pass | campaign/reviews/GE-S2-frame-statement.md
