---
id: GE-X-morse-GeodesicTracking
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-Quasi, GE-X-morse-SegmentMap]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.geodesicMorseTracking
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.GeodesicTracking
lean_fingerprint: n1:000000004b6a39c8
---

# GE-X-morse-GeodesicTracking: Quantitative Morse tracking in geodesic spaces

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem. Apply the continuous result and handle endpoint separation ≤2C directly. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L2471). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem geodesicMorseTracking {X : Type*} [MetricSpace X] {δ a b L C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hc : SegmentMap c (f a) (f b)) :
    Metric.hausdorffDist (f '' Icc a b) (c '' Icc 0 (dist (f a) (f b))) ≤ 92 * L^2 * (C+δ)
```

## Conventions

The input map is arbitrary with the interval-local quasi-geodesic bounds. Ambient geodesicity is the only additional assumption compared with the original paper theorem.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 120 Lean lines. Planned dependencies are [ContinuousReplacement](GE-X-morse-ContinuousReplacement.md), [ContinuousTracking](GE-X-morse-ContinuousTracking.md), [SegmentMap](GE-X-morse-SegmentMap.md), [Hyperbolic](GE-X-morse-Hyperbolic.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
