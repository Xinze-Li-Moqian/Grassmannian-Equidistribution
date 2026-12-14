---
id: GE-S1-approx
kind: step
status: statement-frozen
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:48-54"
package: closing
statement_inputs: [GE-D1-flow, GE-D1-sphere, GE-D2-radial, GE-D1-metric]
proof_inputs: [GE-S3-baire]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.approximatePeriodicMarks
lean_module: GrassmannianYangyang.Frozen.Paper.ApproximatePeriodicMarks
lean_fingerprint: n1:000000001a79a971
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

Outline. Fix g and z=(x,v) first. Choose h_j from the dense locus in a decreasing countable smooth neighborhood basis of g. In TM the points r_j=(x,v/√(h_j(v,v))) tend to z by evaluation continuity and g(v,v)=1. The open ball of radius 1/j for j≥1 about r_j in a compatible TM metric cuts out a nonempty relatively open set in S_{h_j}M. Choose a periodic z_j there with any positive period T_j. The triangle inequality gives z_j→z in TM even though the fibres vary. No uniform period bound is required (audit/CLOSING_LEMMA.md:49–54).

Choose dense-periodic metrics in shrinking neighborhoods and take marks within 1/j of the radial image of z in an auxiliary distance on TM.

Use [GE-S3-baire](GE-S3-baire.md) for this implication. The detailed argument is located at audit/CLOSING_LEMMA.md:48-54.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.exists_normalization` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Rescaling.lean:31` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.dense_periodic_rescale` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Rescaling.lean:51` at `836d63c`.
- Adapt `GrassmannianEquidistribution.closing_of_dense_periodic_metrics` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Proof.lean:29` at `836d63c`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_f507c956cec4 | scope: statement | verdict: pass | campaign/reviews/closing-helpers-statement-v1.md
