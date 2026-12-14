---
id: GE-S6-average
kind: step
status: accepted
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
provider_target: GrassmannianYangyang.Provider.weightedLimit
provider_module: GrassmannianYangyang.Provider.Paper.WeightedLimit
layer: paper
audited_by: 20261213T2340Z-9b63d6d6
---

# GE-S6-average: Positive weighted averages preserve limits

## Statement

For real sequences ℓ,a with all ℓⱼ>0, divergent partial sums of ℓ and aⱼ→L, the ratio Σ_{j=0}^nℓⱼaⱼ / Σ_{j=0}^nℓⱼ tends to L.

## Conventions

Both sums start at zero. Divergence uses range n, the ratio uses the nonempty range (n+1). Positivity makes each denominator positive.

## Proof

Outline. Center the terms at L, estimate the centered weighted sum relative
to the total weight, then shift the index to the nonempty range in the claim.

### Step 1: The centered weighted terms are little-o of the weights

Justification: Put eⱼ = ℓⱼ(aⱼ−L). Each ℓⱼ is positive, so eⱼ/ℓⱼ = aⱼ−L
for every j. This quotient tends to zero by aⱼ → L.

### Step 2: The centered partial sums divided by the total weight tend to zero

Justification: Write Sₙ = Σ_{j<n} ℓⱼ and Eₙ = Σ_{j<n} eⱼ. For ε > 0,
choose J so that |eⱼ| ≤ (ε/2)ℓⱼ for j ≥ J. If n ≥ max(J, 1), then
Sₙ > 0 and |Eₙ|/Sₙ ≤ C/Sₙ + ε/2, where C = Σ_{j<J} |eⱼ| is fixed.
Since Sₙ → +∞, the first term is eventually less than ε/2. This is the
little-o summation step used by the existing implementation, with
nonnegative weights and divergent totals.

### Step 3: The nonempty weighted averages tend to L

Justification: Apply the limit from Step 2 at n+1. The shift n ↦ n+1
tends to infinity, and Sₙ₊₁ > 0 since its first summand is positive.
Expanding Eₙ₊₁ gives Σ_{j≤n} ℓⱼaⱼ − L Sₙ₊₁. Dividing by Sₙ₊₁ and
adding L yields the stated ratio. The existing strict-library theorem
establishes this conclusion with exactly the same three hypotheses and
the same ranges.

## Lean correspondence

Frozen declaration `GrassmannianYangyang.weightedLimit` in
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

The paper-layer provider `GrassmannianYangyang.Provider.weightedLimit` applies
`GrassmannianEquidistribution.tendsto_weighted_averages` with strict positivity,
divergence and convergence in that order. The defining upstream module,
`GrassmannianEquidistribution.Paper.Section06.WeightedAverages.Proof`, contains the
three steps above at formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:27–43.
The frozen declaration applies the provider to its three explicit hypotheses.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_e8516d19bcfd | scope: statement | verdict: pass | campaign/reviews/pilot-GE-S6-average-statement-review.md
- 2026-12-13 | reviewer: ctx_e9d0dea4e57a | scope: acceptance | verdict: pass | campaign/reviews/GE-S6-average-acceptance.md
