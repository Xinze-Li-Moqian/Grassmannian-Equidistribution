---
id: GE-S2-covector
kind: step
status: statement-frozen
source: "§2 lem:jacobi-transport (overleaf/sections/02-preliminaries.tex:120) · overleaf/sections/02-preliminaries.tex:120-129 · paper/sections/02-preliminaries.tex:78-87"
package: jacobi
statement_inputs: [GE-D1-flow, GE-D2-index, GE-D1-angle, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-frame]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.covectorTransport
lean_module: GrassmannianYangyang.Frozen.Paper.CovectorTransport
lean_fingerprint: n1:000000000676142e
---

# GE-S2-covector: Transported covectors

## Statement

For every z ∈ S_gM, ξ ∈ T*_z(S_gM), smooth field W and real t, put z_t=φ_t z and ξ_t=ξ ∘ (D_z φ_t)⁻¹. Then d/dt ξ_t(W(z_t))=ξ_t([X,W](z_t)). Thus j(t)=ξ_t(V(z_t)) satisfies j′=−ξ_t(H(z_t)), j″=−K_g(πz_t)j, and (j,j′) never vanishes if ξ ≠ 0 and ξ(X(z))=0.

## Conventions

Assume M oriented. On S_gM write X for the geodesic generator, V=∂θ for positive rotation in an oriented orthonormal frame, H=[V,X] and [A,B]f=A(Bf)−B(Af). Time ranges over ℝ.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-flow](GE-D1-flow.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Factor the flow at t+s through z_t. The derivative at s=0 of the pulled-back field is its Lie derivative. Apply this first to V then to H. The pairing with X is constant, so simultaneous zeros would force ξ_t to vanish on a basis, impossible by invertibility.

Use [GE-S2-frame](GE-S2-frame.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:78-87.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Microlocal.OrbitCharts.jacobi` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean:93` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_8de5ed8c76db | scope: statement | verdict: pass | campaign/reviews/jacobi-remaining-theorem-statements.md
