---
id: GE-S2-covector
kind: step
status: scaffold
source: "§2 lem:jacobi-transport (overleaf/sections/02-preliminaries.tex:120) · overleaf/sections/02-preliminaries.tex:120-129 · paper/sections/02-preliminaries.tex:78-87"
package: jacobi
statement_inputs: [GE-D1-flow, GE-D2-index]
proof_inputs: [GE-S2-frame]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-covector: Transported covectors

## Statement

Pairing the inverse-transpose transport with W differentiates to the pairing with [X,W]. For W=V obtain the normal equation and simultaneous nonvanishing for nonzero covectors annihilating X.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-flow](GE-D1-flow.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Use [GE-S2-frame](GE-S2-frame.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:78-87.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.OrbitCharts.jacobi` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean:93` at `836d63c`.

## Open issues



## Review log
