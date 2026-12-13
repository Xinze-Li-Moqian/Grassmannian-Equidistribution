---
id: GE-S2-square
kind: step
status: statement-frozen
source: "§2 lem:positive-jacobi (overleaf/sections/02-preliminaries.tex:100) · overleaf/sections/02-preliminaries.tex:100-107 · paper/sections/02-preliminaries.tex:62-69"
package: jacobi
statement_inputs: [GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.normalIndex_eq_of_positive_jacobi
lean_module: GrassmannianYangyang.Frozen.Paper.PositiveJacobiIndex
lean_fingerprint: n1:0000000099b361b2
---

# GE-S2-square: Positive solution identity

## Statement

For positive C² j solving j″+Kj=0 and compactly supported smooth b, expand b=j(b/j), integrate the total derivative of jj′(b/j)² and obtain I(b,b)=∫j²((b/j)′)².

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Set u=b/j, compactly supported since j>0. Subtract j²(u′)² from the integrand. The remainder (j′²−Kj²)u²+2jj′uu′ equals (jj′u²)′ by the ODE, with zero boundary contribution.

The source argument is located at paper/sections/02-preliminaries.tex:62-69. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.index_eq_of_positive_jacobi` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean:42` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_757a333626db | scope: statement | verdict: pass | campaign/reviews/jacobi-index-children-statements.md
