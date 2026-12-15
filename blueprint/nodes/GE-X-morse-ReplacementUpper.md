---
id: GE-X-morse-ReplacementUpper
kind: lemma
status: statement-frozen
source: "Isometries.thy, quasi_geodesic_made_lipschitz (2680–2909)"
package: literature
statement_inputs: [GE-X-morse-Quasi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.replacementUpper
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReplacementUpper
lean_fingerprint: n1:00000000c4052d11
---

# GE-X-morse-ReplacementUpper: Upper, Lipschitz, and image bounds for the interpolant

## Statement

Isometries.thy, quasi_geodesic_made_lipschitz (2680–2909). Global 2λ Lipschitz bound, upper quasi-geodesic bound, and image loss 2C. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2680). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem replacementUpper {X : Type*} [MetricSpace X] {a b L C : ℝ}
    {f g : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hC : 0 < C)
    {n : ℕ} {p : ℕ → ℝ} (hn : 0 < n) (hp₀ : p 0 = a) (hpn : p n = b)
    (hwidth : ∀ i : ℕ, i < n → C / L ≤ p (i+1) - p i ∧ p (i+1) - p i ≤ 3 * (C/L) / 2)
    (hknots : ∀ i : ℕ, i ≤ n → g (p i) = f (p i))
    (hcells : ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i+1)) →
      t ∈ Icc (p i) (p (i+1)) →
      dist (g s) (g t) = dist (f (p i)) (f (p (i+1))) / (p (i+1) - p i) * |s-t|) :
    LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b) ∧
      (∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → dist (g s) (g t) ≤ L * |s-t| + 3*C) ∧
      (∀ t : ℝ, t ∈ Icc a b → dist (f t) (g t) ≤ 4*C) ∧
      Metric.hausdorffDist (f '' Icc a b) (g '' Icc a b) ≤ 2*C
```

## Conventions

Bounds concern the full positive mesh. The image estimate uses a nearest knot as witness in both directions. For a shorter parameter interval the one-cell case is proved in ContinuousReplacement.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 180 Lean lines. Planned dependencies are [ReplacementMesh](GE-X-morse-ReplacementMesh.md), [ReplacementInterpolation](GE-X-morse-ReplacementInterpolation.md), [Quasi](GE-X-morse-Quasi.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
