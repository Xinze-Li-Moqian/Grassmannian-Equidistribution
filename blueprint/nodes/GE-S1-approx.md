---
id: GE-S1-approx
kind: step
status: statement-specified
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:48-54"
package: closing
statement_inputs: [GE-D1-flow, GE-D1-sphere, GE-D2-radial]
proof_inputs: [GE-S3-baire]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S1-approx: Approximation by periodic marks

## Statement

If metrics with dense periodic directions are dense, approximate any unit vector at g by periodic marks for nearby smooth metrics converging to g in the smooth topology.

More precisely for every g and z∈S_gM there exist h_j→g, z_j∈S_{h_j}M with z_j→z and T_j>0 with φ^{h_j}_{T_j}z_j=z_j.

## Conventions

These are auxiliary steps for the Overleaf closing corollary. Convergence of metrics and diffeomorphisms is smooth, and marked vectors converge in TM. A marked period is any positive return time.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-sphere](GE-D1-sphere.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Choose dense-periodic metrics in shrinking neighborhoods and take marks within 1/j of the radial image of z in an auxiliary distance on TM.

Use [GE-S3-baire](GE-S3-baire.md) for this implication. The detailed argument is located at audit/CLOSING_LEMMA.md:48-54.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.exists_normalization` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Rescaling.lean:31` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.dense_periodic_rescale` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Rescaling.lean:51` at `836d63c`.
- Adapt `GrassmannianEquidistribution.closing_of_dense_periodic_metrics` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Proof.lean:29` at `836d63c`.

## Open issues



## Review log
