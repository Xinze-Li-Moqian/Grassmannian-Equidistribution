---
id: GE-S3-factor
kind: step
status: audited
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:181-193"
package: analytic
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.zeroGerm
lean_module: GrassmannianYangyang.Frozen.Paper.ZeroGerm
provider_target: GrassmannianYangyang.Provider.zeroGerm
provider_module: GrassmannianYangyang.Provider.Paper.ZeroGerm
layer: paper
lean_fingerprint: n1:00000000acb4f919
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-factor: Analytic germ vanishes at accumulating crossings

## Statement

An analytic function vanishing on y=0 and on arcs crossing that axis transversely at distinct points tending to zero has zero germ. Divide by the least power of y and apply one-variable uniqueness to the remaining restriction.

For a complex-valued real-analytic germ at zero in ℝ², vanishing along y=0 and along arcs transverse at distinct (x_n,0)→0 implies the germ is zero.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

Work in a real-analytic section with possibly complex values.

## Proof

Outline. Use paper/sections/03-conjugate-points.tex:181–193. Rewrite `GrassmannianEquidistribution.analytic_constant_at_graph` at graph function w=0 and constant c=0, with its straight-axis step `GrassmannianEquidistribution.analytic_constant_at_crossings` specialized below.

### Step 1: Read the accumulation hypothesis on the straight graph

Justification: The map x↦(x,0) carries punctured neighborhoods toward the punctured origin in the plane. Hence every sufficiently small neighborhood of the origin contains a nonzero graph point (x,0) in the closure of the off-axis zero set, exactly the frequent graph hypothesis for w=0. Conversely on this graph a nonzero point has x≠0. We therefore work with the supplied frequently condition in x. Transverse zero arcs would imply the closure condition because the transverse coordinate has nonzero derivative at the crossing. The proof uses only the closure assertion.

### Step 2: Divide by the first possible power of y

Justification: Suppose the germ is nonzero. Choose a small rectangle around zero where the real-analytic expansion converges absolutely, and group the monomials as ∑_{j≥0}Aⱼ(x)yʲ with complex coefficients. Vanishing on the axis near zero gives A₀=0 as a germ. Choose the least m with Aₘ a nonzero germ. Such m exists because otherwise every Taylor coefficient would vanish. On a smaller rectangle the finitely many lower terms vanish identically. Removing the common yᵐ from the power series leaves a convergent analytic series B there, with f(x,y)=yᵐB(x,y) and B(x,0)=Aₘ(x). Absolute convergence on smaller polydisks justifies this regrouping and division even at y=0.

### Step 3: Use closure before one-variable uniqueness

Justification: For every crossing point inside the rectangle each neighborhood still meets the off-axis zeros inside that rectangle, by openness. At those zeros division gives B=0. Continuity therefore gives B(x,0)=0 at each such crossing. Restricting the frequently hypothesis to this neighborhood supplies nonzero zeros of Aₘ arbitrarily close to zero. A nonzero complex-valued real-analytic germ in one real variable has a least nonzero Taylor coefficient. Factoring its power of x leaves a continuous function nonzero at zero and therefore nearby, contradicting these punctured zeros. Thus f vanishes on a neighborhood of the origin, as required.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

Provider implementation: `GrassmannianYangyang.Provider.zeroGerm` in `GrassmannianYangyang.Provider.Paper.ZeroGerm` follows Steps 1–3 directly without importing `formalization/`: on a small analytic rectangle around `(0, 0)` where `f (x, 0) = 0`, if some vertical derivative `iteratedDeriv k (fun y ↦ f (x, y)) 0` fails to vanish identically along the axis we select the least such order `m = n + 1` via `Nat.find`, factor `f (x, y) = y^(n+1) • B (x, y)` via Taylor's integral remainder with `B` continuous at `(x, 0)` and `B (x, 0) = ((n + 1)! )⁻¹ • ∂_y^{n+1} f (x, 0)` (Step 2), divide out `y^(n+1)` on off-axis zeros and pass to closure to obtain `∂_y^{n+1} f (x, 0) = 0` frequently as `x → 0` (`x ≠ 0`), contradicting `AnalyticOnNhd.eqOn_zero_of_preconnected_of_frequently_eq_zero` (Step 3), and conclude `f = 0` on the rectangle via `natCast_le_analyticOrderAt_iff_iteratedDeriv_eq_zero`.

- Import `GrassmannianEquidistribution.analytic_constant_at_crossings` from `formalization/GrassmannianEquidistribution/Analysis/Analytic/TransverseZeros.lean:112` at `836d63c`.
- Import `GrassmannianEquidistribution.analytic_constant_at_graph` from `formalization/GrassmannianEquidistribution/Analysis/Analytic/GraphCrossings.lean:16` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
- 2026-12-14 | reviewer: ctx_caea3dee4e50 | scope: expansion | verdict: pass | campaign/reviews/analytic-factor-expansion-v1.md
- 2026-12-14 | reviewer: ctx_9778ffe9fec1 | scope: acceptance | verdict: pass | campaign/reviews/lead2-factor-acceptance-v1.md
