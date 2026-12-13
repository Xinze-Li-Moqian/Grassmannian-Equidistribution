---
id: GE-D2-index
kind: definition
status: statement-specified
source: "§2 eq:index (overleaf/sections/02-preliminaries.tex:82) · overleaf/sections/02-preliminaries.tex:70-88 · paper/sections/02-preliminaries.tex:40-55"
package: jacobi
statement_inputs: [GE-D1-flow, GE-D1-base, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.normalIndex
lean_module: GrassmannianYangyang.Frozen.Paper.NormalIndex
---

# GE-D2-index: Compact index variation

## Statement

For every complete unit geodesic γ and real b ∈ C_c^∞(ℝ), define Iγ(b,b) = ∫ℝ ((b′(t))² − K_g(γ(t))b(t)²) dt. A negative variation means ∃ b in this space with Iγ(b,b) < 0.

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-base](GE-D1-base.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.SmoothMetric.negativeIndex` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:33` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.normalIndex` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean:30` at `836d63c`.

## Open issues



## Review log
