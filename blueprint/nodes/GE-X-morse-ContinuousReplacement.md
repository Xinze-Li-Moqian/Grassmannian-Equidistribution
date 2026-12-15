---
id: GE-X-morse-ContinuousReplacement
kind: lemma
status: statement-frozen
source: "Isometries.thy, quasi_geodesic_made_lipschitz"
package: literature
statement_inputs: [GE-X-morse-Geodesic, GE-X-morse-Quasi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.continuousReplacement
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ContinuousReplacement
lean_fingerprint: n1:000000008fae08e1
---

# GE-X-morse-ContinuousReplacement: Lipschitz replacement with additive constant 4C

## Statement

Isometries.thy, quasi_geodesic_made_lipschitz. Includes C=0, short parameter interval, endpoints, and all constants needed in the sequel. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2324). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem continuousReplacement {X : Type*} [MetricSpace X] (hX : HasSegments X)
    {a b L C : ℝ} {f : ℝ → X} (hf : QuasiGeodesicOn a b L C f)
    (hsep : 2*C ≤ dist (f a) (f b)) :
    ∃ g : ℝ → X, ContinuousOn g (Icc a b) ∧ g a = f a ∧ g b = f b ∧
      (∀ t : ℝ, t ∈ Icc a b → dist (f t) (g t) ≤ 4*C) ∧
      QuasiGeodesicOn a b L (4*C) g ∧ LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b) ∧
      Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2*C
```

## Conventions

The conclusion with image loss 2C is separate from the pointwise loss 4C. At C=0 take g=f. The endpoint separation assumption is exactly 2C≤d(f(a),f(b)).

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 115 Lean lines. Planned dependencies are [Quasi](GE-X-morse-Quasi.md), [ReplacementMesh](GE-X-morse-ReplacementMesh.md), [ReplacementInterpolation](GE-X-morse-ReplacementInterpolation.md), [ReplacementUpper](GE-X-morse-ReplacementUpper.md), [ReplacementLower](GE-X-morse-ReplacementLower.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
