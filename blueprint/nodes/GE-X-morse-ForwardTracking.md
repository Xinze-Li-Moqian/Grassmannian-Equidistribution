---
id: GE-X-morse-ForwardTracking
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Main and final 91η estimate"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentMap, GE-X-morse-Quasi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.continuousForwardTracking
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ForwardTracking
lean_fingerprint: n1:00000000a79ff3b7
---

# GE-X-morse-ForwardTracking: Continuous path-to-segment bound with coefficient 91

## Statement

Morse_Gromov_Theorem.thy, Morse_Gromov_theorem_aux1, local Main and final 91η estimate. Use induction with length quantum η/(4λ), then the explicit exponential bound. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L1193). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem continuousForwardTracking {X : Type*} [MetricSpace X] {δ η a b L C z : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η)
    {f c : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hcont : ContinuousOn f (Icc a b))
    (hc : SegmentMap c (f a) (f b)) (hz : z ∈ Icc a b) :
    Metric.infDist (f z) (c '' Icc 0 (dist (f a) (f b))) ≤ L ^ 2 * (11 * C / 2 + 91 * η)
```

## Conventions

The specified original segment is the image of c, and the real number η is strictly greater than δ. The coefficient on η is exactly 91.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 200 Lean lines. Planned dependencies are [FrameExists](GE-X-morse-FrameExists.md), [PotentialGain](GE-X-morse-PotentialGain.md), [Potential](GE-X-morse-Potential.md), [TriangleSide](GE-X-morse-TriangleSide.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
