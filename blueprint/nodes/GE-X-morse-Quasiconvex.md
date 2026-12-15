---
id: GE-X-morse-Quasiconvex
kind: definition
status: statement-frozen
source: "Morse_Gromov_Theorem.thy, quasiconvex"
package: literature
statement_inputs: [GE-X-morse-SegmentBetween]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.IsQuasiconvex
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.Quasiconvex
lean_fingerprint: n1:00000000a2b92236:00000000e75d6ead
---

# GE-X-morse-Quasiconvex: Quasiconvex subsets

## Statement

Morse_Gromov_Theorem.thy, quasiconvex. At least one suitable segment for each pair. [AFP Morse_Gromov_Theorem.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Morse_Gromov_Theorem.thy#L22).

```lean
def IsQuasiconvex {X : Type*} [MetricSpace X] (K : ℝ) (G : Set X) : Prop :=
  0 ≤ K ∧ ∀ x y : X, x ∈ G → y ∈ G →
    ∃ H : Set X, SegmentBetween H x y ∧ ∀ z : X, z ∈ H → Metric.infDist z G ≤ K
```

## Conventions

For each pair in G at least one witness segment stays within infimum distance K of G. This convention permits G to be a single geodesic segment with K=0.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

Proposed declaration in the GrassmannianYangyang.Hyperbolic namespace. The displayed Lean statement is a draft pending freeze eligibility and elaboration. Estimated implementation is 12 Lean lines. Planned dependencies are [SegmentBetween](GE-X-morse-SegmentBetween.md).

```lean consumer-uses
open Set GrassmannianYangyang.Hyperbolic
example {X : Type*} [MetricSpace X] {K : ℝ} {G : Set X}
    (h : IsQuasiconvex K G) : 0 ≤ K := h.1
```

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
