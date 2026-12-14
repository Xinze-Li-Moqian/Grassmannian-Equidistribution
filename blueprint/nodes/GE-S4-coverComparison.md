---
id: GE-S4-coverComparison
kind: step
status: statement-frozen
source: none
package: currents
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.coverComparison
lean_module: GrassmannianYangyang.Frozen.Paper.CoverComparison
lean_fingerprint: n1:000000000d229b04
---

# GE-S4-coverComparison: Uniform comparison of lifted metrics on the universal cover

## Statement

Let the base be a compact smooth surface, h a fixed smooth Riemannian metric, and K a compact family in the chart C∞ topology of smooth Riemannian metrics. On its common universal cover give each metric its pullback. There exists λ ≥ 1 such that for every g in K and all lifted points x and y, λ⁻¹ d_h(x,y) ≤ d_g(x,y) ≤ λ d_h(x,y). The same λ also bounds the pointwise norms in both directions.

## Conventions

All length distances are intrinsic to the common cover, and the pointwise norms use the same tangent bundle.

## Proof

To be written by the currents lead. Internal proof child of GE-S4-track Steps 1–2 (paper/sections/04-currents.tex:65–71 and 78–85): it lets tracking obtain all its quasigeodesic inequalities from the frozen minimization result.

## Lean correspondence

The candidate quantifies over a compact set in the scoped chart smooth topology. It constructs the two pullback bundle structures on the same universal cover and compares their intrinsic extended path distances. The norm inequality uses each pulled-back inner product on the same tangent vector.

## Open issues

None.

## Review log
- 2026-12-13 | reviewer: ctx_6270689aa859 | scope: statement | verdict: pass | campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md
