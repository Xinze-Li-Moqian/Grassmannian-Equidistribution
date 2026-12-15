---
id: GE-X-morse-FourPoint
kind: lemma
status: statement-frozen
source: "Gromov_Hyperbolicity.thy, hyperb_quad_ineq and Gromov_hyperbolic_subsetI2"
package: literature
statement_inputs: [GE-X-morse-Hyperbolic]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.productBound_iff_fourPoint
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.FourPoint
lean_fingerprint: n1:0000000092c51169
---

# GE-X-morse-FourPoint: Equivalent four-point sum inequality

## Statement

Gromov_Hyperbolicity.thy, hyperb_quad_ineq and Gromov_hyperbolic_subsetI2. Equivalent sum inequality with additive 2δ. [AFP Gromov_Hyperbolicity.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Gromov_Hyperbolicity.thy#L187).

```lean
theorem productBound_iff_fourPoint {X : Type*} [MetricSpace X] (δ : ℝ)
    (hδ : 0 ≤ δ) :
    ProductBound X δ ↔ ∀ x y z w : X,
      dist x z + dist y w ≤ max (dist x y + dist z w) (dist x w + dist y z) + 2 * δ
```

## Conventions

The product predicate includes nonnegativity. The raw sum inequality carries additive 2δ.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 55 Lean lines. Planned dependencies are [Hyperbolic](GE-X-morse-Hyperbolic.md).

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_14a975911418 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave2-review.md
