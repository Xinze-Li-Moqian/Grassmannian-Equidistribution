---
id: GE-X-morse-ReplacementInterpolation
kind: lemma
status: statement-frozen
source: "Isometries.thy, quasi_geodesic_made_lipschitz (2381–2394, 2643–2696)"
package: literature
statement_inputs: [GE-X-morse-Geodesic]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.existsReplacementInterpolation
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReplacementInterpolation
lean_fingerprint: n1:00000000cd010cd0
---

# GE-X-morse-ReplacementInterpolation: Constant-speed interpolation between mesh points

## Statement

Isometries.thy, quasi_geodesic_made_lipschitz (2381–2394, 2643–2696). Affine-speed interpolation on adjacent cells with agreed endpoints. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2643). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem existsReplacementInterpolation {X : Type*} [MetricSpace X] (hX : HasSegments X)
    (f : ℝ → X) (n : ℕ) (p : ℕ → ℝ) (hn : 0 < n)
    (hp : ∀ i : ℕ, i < n → 0 < p (i+1) - p i) :
    ∃ g : ℝ → X, (∀ i : ℕ, i ≤ n → g (p i) = f (p i)) ∧
      ∀ i : ℕ, i < n → ∀ s t : ℝ, s ∈ Icc (p i) (p (i+1)) →
        t ∈ Icc (p i) (p (i+1)) →
        dist (g s) (g t) = dist (f (p i)) (f (p (i+1))) / (p (i+1) - p i) * |s-t|
```

## Conventions

The domain mesh is supplied, with strictly positive cell widths. Equal image endpoints give a constant interpolant on that cell. The total map agrees with the original at each knot.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 155 Lean lines. Planned dependencies are [Geodesic](GE-X-morse-Geodesic.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
