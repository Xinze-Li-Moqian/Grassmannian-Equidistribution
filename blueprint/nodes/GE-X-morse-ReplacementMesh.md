---
id: GE-X-morse-ReplacementMesh
kind: lemma
status: statement-frozen
source: "Isometries.thy, quasi_geodesic_made_lipschitz (2529–2642)"
package: literature
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.Hyperbolic.existsReplacementMesh
lean_module: GrassmannianYangyang.Frozen.Hyperbolic.ReplacementMesh
lean_fingerprint: n1:00000000cb9e745d
---

# GE-X-morse-ReplacementMesh: Parameter mesh for Lipschitz replacement

## Statement

Isometries.thy, quasi_geodesic_made_lipschitz (2529–2642). Fixed-width early cells, followed by two equal tail cells. [AFP Isometries.thy](https://github.com/isabelle-prover/mirror-afp-devel/blob/master/thys/Gromov_Hyperbolicity/Isometries.thy#L2529). [Gouëzel–Shchur, arXiv 1810.04579](https://arxiv.org/abs/1810.04579).

```lean
theorem existsReplacementMesh (a b h : ℝ) (hh : 0 < h) (hab : a + 2*h < b) :
    ∃ n : ℕ, ∃ p : ℕ → ℝ, 0 < n ∧ p 0 = a ∧ p n = b ∧
      (∀ i : ℕ, i < n → h ≤ p (i+1) - p i ∧ p (i+1) - p i ≤ 3*h/2) ∧
      ∀ i : ℕ, i+2 < n → p (i+1) - p i = h
```

## Conventions

Early cells have width exactly h. The two equal final widths are at least h and at most 3h/2; both are included in the positive width bound. Only indices through n are used.

## Proof

Outline. The detailed proof expansion follows the statement freeze.

## Lean correspondence

The candidate declaration occupies its own frozen statement module. Estimated implementation is 135 Lean lines.

## Open issues

- [note] Independent statement review and canonical publication are pending.

## Review log

- 2026-12-14 | reviewer: ctx_95a81ff11068 | scope: statement | verdict: pass | campaign/reviews/lead-10-morse-mesh-statement-review.md
