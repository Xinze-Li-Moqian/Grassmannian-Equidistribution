---
id: GE-S1-jet
kind: step
status: scaffold
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:55-75"
package: closing
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S1-jet: Realize nearby marked tangent data

## Statement

Given nonzero (x,v) and nearby tangent vectors converging to it, realize the tail by tangent maps at (x,v) of diffeomorphisms tending smoothly to the identity, supported in a single chart.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. The source argument is located at audit/CLOSING_LEMMA.md:55-75. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.exists_smooth_tangent_motion` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Diffeomorph/TangentMotion.lean:61` at `836d63c`.

## Open issues



## Review log
