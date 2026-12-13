---
id: GE-S2-square
kind: step
status: scaffold
source: "§2 lem:positive-jacobi (overleaf/sections/02-preliminaries.tex:100) · overleaf/sections/02-preliminaries.tex:100-107 · paper/sections/02-preliminaries.tex:62-69"
package: jacobi
statement_inputs: [GE-D2-index]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-square: Positive solution identity

## Statement

For positive C² j solving j″+Kj=0 and compactly supported smooth b, expand b=j(b/j), integrate the total derivative of jj′(b/j)² and obtain I(b,b)=∫j²((b/j)′)².

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md).

## Proof

Outline. The source argument is located at paper/sections/02-preliminaries.tex:62-69. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.index_eq_of_positive_jacobi` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean:42` at `836d63c`.

## Open issues



## Review log
