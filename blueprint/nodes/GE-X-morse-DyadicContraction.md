---
id: GE-X-morse-DyadicContraction
kind: lemma
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting, local Main"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic, GE-X-morse-Geodesic, GE-X-morse-SegmentBetween, GE-X-morse-Projection]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.dyadicContraction
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.DyadicContraction
lean_fingerprint: n1:000000006d6d6ff2
---

# GE-X-morse-DyadicContraction: Projection contraction for dyadic chains

## Statement

Morse_Gromov_Theorem.thy, geodesic_projection_exp_contracting, local Main. Control projection endpoints of a chain with 2^k links. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L629).

```lean
theorem dyadicContraction {X : Type*} [MetricSpace X] {δ η C : ℝ}
    (hδ : ProductBound X δ) (hX : HasSegments X) (hη : δ < η) (hC : 0 ≤ C)
    {G : Set X} {g₀ g₁ : X} (hG : SegmentBetween G g₀ g₁)
    (k : ℕ) (g p : ℕ → X)
    (hp : ∀ i : ℕ, i ≤ 2 ^ k → IsProjection G (g i) (p i))
    (hfar : ∀ i : ℕ, i ≤ 2 ^ k → 5 * η * (k : ℝ) + 15 * η / 2 + C / 2 ≤ dist (p i) (g i))
    (hstep : ∀ i : ℕ, i < 2 ^ k → dist (g i) (g (i + 1)) ≤ 10 * η + C) :
    dist (p 0) (p (2 ^ k)) ≤ 5 * δ
```

## Conventions

There are exactly 2^k links, so the indexed points range from 0 through 2^k inclusive. The term 5ηk occurs in real arithmetic.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 130 Lean lines. Planned dependencies are [RadialContraction](GE-X-morse-RadialContraction.md), [ProjectionBounds](GE-X-morse-ProjectionBounds.md), [QuasiconvexThickening](GE-X-morse-QuasiconvexThickening.md), [Geodesic](GE-X-morse-Geodesic.md), [ThickProjection](GE-X-morse-ThickProjection.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
