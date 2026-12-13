---
id: GE-S1-pullback
kind: step
status: scaffold
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:77-86"
package: closing
statement_inputs: [GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S1-jet]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S1-pullback: Pullback preserves the marked return

## Statement

Pullback by a smooth near-identity diffeomorphism realizing the mark preserves the return time, makes the original vector unit and preserves convergence of the metrics.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Use [GE-S1-jet](GE-S1-jet.md) for this implication. The detailed argument is located at audit/CLOSING_LEMMA.md:77-86.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.return_pullback` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Pullback.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.close_at_fixed_metric` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Pullback.lean:68` at `836d63c`.

## Open issues



## Review log
