---
id: GE-S6-average
kind: step
status: statement-specified
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:29-34"
package: conclusion
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: routine
variant: source
ml: []
lean_target: GrassmannianYangyang.weightedLimit
lean_module: GrassmannianYangyang.Frozen.Paper.WeightedLimit
lean_fingerprint: n1:000000006726809a
---

# GE-S6-average: Positive weighted averages preserve limits

## Statement

For real sequences ℓ,a with all ℓⱼ>0, divergent partial sums of ℓ and aⱼ→L, the ratio Σ_{j=0}^nℓⱼaⱼ / Σ_{j=0}^nℓⱼ tends to L.

## Conventions

Both sums start at zero. Divergence uses range n, the ratio uses the nonempty range (n+1). Positivity makes each denominator positive.

## Proof

Outline. Apply the positive-weight little-o summation argument to ℓⱼ(aⱼ−L). Divergence kills the finite initial contribution. Divide by the same nonzero sum and add L.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

Frozen candidate `GrassmannianYangyang.weightedLimit` in
`GrassmannianYangyang.Frozen.Paper.WeightedLimit`, with `open Filter` and
`open scoped Topology`.

```lean
theorem weightedLimit {ℓ a : ℕ → ℝ} {L : ℝ}
    (hpos : ∀ j : ℕ, 0 < ℓ j)
    (hdiv : Tendsto (fun n : ℕ ↦ ∑ j ∈ Finset.range n, ℓ j) atTop atTop)
    (ha : Tendsto a atTop (𝓝 L)) :
    Tendsto (fun n : ℕ ↦ (∑ j ∈ Finset.range (n + 1), ℓ j * a j) /
      (∑ j ∈ Finset.range (n + 1), ℓ j)) atTop (𝓝 L)
```

- Import `GrassmannianEquidistribution.tendsto_weighted_averages` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:27` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_e8516d19bcfd | scope: statement | verdict: pass | campaign/reviews/pilot-GE-S6-average-statement-review.md
