---
id: GE-X-morse-ReplacementLower
kind: lemma
status: statement-frozen
source: "Isometries.thy, quasi_geodesic_made_lipschitz (2910–3150)"
package: literature
statement_inputs: [GE-X-morse-Quasi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.replacementLower
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReplacementLower
lean_fingerprint: n1:00000000a0616828
---

# GE-X-morse-ReplacementLower: Lower quasi-geodesic bound for the interpolant

## Statement

Isometries.thy, quasi_geodesic_made_lipschitz (2910–3150). Lower bound with 4C, using two 3h/5 tests on separated cells. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2910). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem replacementLower {X : Type*} [MetricSpace X] {a b L C : ℝ}
    {f g : ℝ → X} (hf : QuasiGeodesicOn a b L C f) (hC : 0 < C)
    {n : ℕ} {p : ℕ → ℝ} (hn : 0 < n) (hp₀ : p 0 = a) (hpn : p n = b)
    (hwidth : ∀ i : ℕ, i < n → C / L ≤ p (i+1) - p i ∧ p (i+1) - p i ≤ 3 * (C/L) / 2)
    (hknots : ∀ i : ℕ, i ≤ n → g (p i) = f (p i))
    (hcells : ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i+1)) →
      t ∈ Icc (p i) (p (i+1)) →
      dist (g s) (g t) = dist (f (p i)) (f (p (i+1))) / (p (i+1) - p i) * |s-t|)
    (hearly : ∀ i : ℕ, i+2 < n → p (i+1) - p i = C/L)
    (hlip : LipschitzOnWith (Real.toNNReal (2*L)) g (Icc a b)) :
    ∀ s t : ℝ, s ∈ Icc a b → t ∈ Icc a b → |s-t|/L - 4*C ≤ dist (g s) (g t)
```

## Conventions

The earlier of two separated cells has width exactly C/λ. The threshold in both cells is 3C/(5λ). The conclusion includes parameters on cell boundaries and either order.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 185 Lean lines. Planned dependencies are [ReplacementMesh](GE-X-morse-ReplacementMesh.md), [ReplacementInterpolation](GE-X-morse-ReplacementInterpolation.md), [Quasi](GE-X-morse-Quasi.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
