---
id: GE-S1-pullback
kind: step
status: statement-specified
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

Given h_j→g, z_j→z, DΦ_j(z)=z_j and Φ_j→id, the metrics g_j=Φ_j* h_j converge to g. If z_j is periodic of period T_j at h_j then z is unit and periodic of that period at g_j.

## Conventions

These are auxiliary steps for the Overleaf closing corollary. Convergence of metrics and diffeomorphisms is smooth, and marked vectors converge in TM. A marked period is any positive return time.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-sphere](GE-D1-sphere.md).

## Proof

Outline. Discard the finite initial segment excluded by the jet construction and reindex all three sequences together. Here DΦ_j is the total tangent map, so equality to z_j includes the base point. First use pullback to obtain unit length at z. Then apply the exact isometry identity at each individual T_j and cancel the injective tangent map. There is no limit passage in the flow time (audit/CLOSING_LEMMA.md:56–86).

The pullback uses at most k+1 derivatives of Φ_j for each order k. The isometry carries the marked velocity exactly to z_j and intertwines the flows for all times.

Use [GE-S1-jet](GE-S1-jet.md) for this implication. The detailed argument is located at audit/CLOSING_LEMMA.md:77-86.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.return_pullback` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Pullback.lean:47` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.close_at_fixed_metric` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Pullback.lean:68` at `836d63c`.

## Open issues



## Review log
