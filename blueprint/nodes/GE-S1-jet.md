---
id: GE-S1-jet
kind: step
status: statement-frozen
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:55-75"
package: closing
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.realizeTangentJet
lean_module: GrassmannianYangyang.Frozen.Paper.RealizeTangentJet
lean_fingerprint: n1:000000004eb918db
---

# GE-S1-jet: Realize nearby marked tangent data

## Statement

Given nonzero (x,v) and nearby tangent vectors converging to it, realize the tail by tangent maps at (x,v) of diffeomorphisms tending smoothly to the identity, supported in a single chart.

For any z_j→z=(x,v), v≠0, one obtains DΦ_j(z)=z_j for all sufficiently large j and Φ_j=id outside a common compact subset of the chart.

## Conventions

These are auxiliary steps for the Overleaf closing corollary. Convergence of metrics and diffeomorphisms is smooth, and marked vectors converge in TM. A marked period is any positive return time.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Write the vectors as (0,b),(a_j,b_j). Choose λ(b)=1 and a smooth compact cutoff ρ equal to one near zero. Add ρ(y)(a_j+λ(y)(b_j−b)) to y. All derivative errors tend to zero. A first derivative error below one gives a global inverse by contraction, and the maps extend by identity.

The source argument is located at audit/CLOSING_LEMMA.md:55-75.

## Lean correspondence

The cited motion theorem omits the common compact support in a single chart required here. Retain that support from the cutoff construction.

- Adapt `GrassmannianEquidistribution.exists_smooth_tangent_motion` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Diffeomorph/TangentMotion.lean:61` at `836d63c`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_f507c956cec4 | scope: statement | verdict: pass | campaign/reviews/closing-helpers-statement-v1.md
