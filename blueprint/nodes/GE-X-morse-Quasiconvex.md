---
id: GE-X-morse-Quasiconvex
kind: definition
status: audited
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
layer: library
lean_fingerprint: n1:00000000a2b92236:00000000e75d6ead
audited_by: 20261215T0519Z-ddfa5701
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

IsQuasiconvex requires a nonnegative bound and a [segment](GE-X-morse-SegmentBetween.md) between each pair of points in the set whose points lie within that bound of the set.

```lean consumer-uses
open Set GrassmannianYangyang.Hyperbolic
example {X : Type*} [MetricSpace X] {K : ℝ} {G : Set X}
    (h : IsQuasiconvex K G) : 0 ≤ K := h.1
```

## Open issues

- [note] The statement review and Lean consumer checks passed.

## Review log

- 2026-12-14 | reviewer: ctx_a7e4307ee4ca | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-statements-wave3-review.md
