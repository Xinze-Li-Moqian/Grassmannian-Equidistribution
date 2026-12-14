---
id: GE-S5-normalize
kind: step
status: audited
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:200-202"
package: selection
statement_inputs: [GE-D1-sym, GE-D1-liouville, GE-D4-mass, GE-D2-ref, GE-D1-metric, GE-D1-orbit, GE-D1-sphere, GE-D2-radial, GE-D1-reverse, GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.normalizeWeightedOrbits
lean_module: GrassmannianYangyang.Frozen.Paper.NormalizeWeightedOrbits
lean_fingerprint: n1:000000006c90add4
provider_target: GrassmannianYangyang.Provider.normalizeWeightedOrbits
provider_module: GrassmannianYangyang.Provider.Paper.NormalizeWeightedOrbits
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-normalize: Remove the positive weights

## Statement

Divide by the mass converging to A_g>0. The factors wₙℓₙ cancel and the individual symmetrized probabilities converge on every fixed reference bundle.

For the same marked γ_m and h_m, η_{γ_m}=ν_m/ν_m(Y) ⇀ m_g.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D4-mass](GE-D4-mass.md), [GE-D2-ref](GE-D2-ref.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Rewrite both the radially transported weighted orbital measures $\nu_n$ and the radially transported unnormalized Liouville limit $L = (\mathrm{unnormalizedLiouville}\, g)_*(R_{g, r})$ as positive scalar multiples of probability measures on the fixed reference sphere $Y = S_r M$, using `FiniteMeasure.map_smul` and the definition of `referenceOrbit` and `unnormalizedLiouville`. Because `area g` is nonzero on the nonempty compact surface $M$, the limit $L$ has strictly positive mass $A_g > 0$, so `FiniteMeasure.tendsto_normalize_of_tendsto` gives weak convergence of the normalized probability measures $(\nu_n).\mathrm{normalize} \to L.\mathrm{normalize}$. Cancelling the strictly positive scalar factors $w_n (a_n).\mathrm{period}$ and $A_g$ on each side yields $\mathrm{referenceOrbit}\, r\, (h_n)\, (a_n) \to (\mathrm{liouville}\, g).\mathrm{map}(R_{g, r})$. The source argument is located at `paper/sections/05-selection.tex:200-202`.

### Step 1: Rewrite each transported weighted measure as a positive multiple of `referenceOrbit`

For each $n \in \mathbb{N}$, set $c_n := \mathrm{Real.toNNReal}(w_n \cdot (a_n).\mathrm{period}) \in \mathbb{R}_{\ge 0}$ and
$$
 \nu_n := \bigl(c_n \cdot (\mathrm{symmetrizedOrbit}(\iota_{h_n}, a_n)).\mathrm{toFiniteMeasure}\bigr).\mathrm{map}(R_{h_n, r}) \in \mathrm{FiniteMeasure}(S_r M).
$$
Then $c_n \neq 0$ and $\nu_n = c_n \cdot (\mathrm{referenceOrbit}\, r\, (h_n)\, (a_n)).\mathrm{toFiniteMeasure}$.

Justification: Fix $n \in \mathbb{N}$. Since $w_n > 0$ (`hw n`) and $(a_n).\mathrm{period} > 0$ (`(a n).period_pos`), their product $w_n \cdot (a_n).\mathrm{period}$ is strictly positive, so $c_n = \mathrm{Real.toNNReal}(w_n \cdot (a_n).\mathrm{period}) > 0$ and hence $c_n \neq 0$. Because `radial (h n) r : UnitSphere (h n) ≃ₜ UnitSphere r` is a homeomorphism, it is continuous and therefore measurable (`AEMeasurable`). By `FiniteMeasure.map_smul`, pushing $c_n \cdot \mu$ forward equals $c_n \cdot (\mu.\mathrm{map}(R_{h_n, r}))$. Moreover, for any probability measure $\mu$ and measurable map $f$, $(\mu.\mathrm{toFiniteMeasure}).\mathrm{map}\, f = (\mu.\mathrm{map}\, f).\mathrm{toFiniteMeasure}$ (since both have underlying measure $(\mu : \mathrm{Measure}\;\_).\mathrm{map}\, f$). By definition of [GE-D2-ref](GE-D2-ref.md), `referenceOrbit r (h n) (a n) = (symmetrizedOrbit (reversal (h n)) (a n)).map (radial (h n) r)`, giving $\nu_n = c_n \cdot (\mathrm{referenceOrbit}\, r\, (h_n)\, (a_n)).\mathrm{toFiniteMeasure}$.

### Step 2: Rewrite the limit $L$ as a nonzero multiple of the radial Liouville probability

Set $A_g := (\mathrm{area}\, g).\mathrm{mass} \in \mathbb{R}_{\ge 0}$ and $L := (\mathrm{unnormalizedLiouville}\, g).\mathrm{map}(R_{g, r}) \in \mathrm{FiniteMeasure}(S_r M)$. Then $A_g \neq 0$, $L = A_g \cdot ((\mathrm{liouville}\, g).\mathrm{map}(R_{g, r})).\mathrm{toFiniteMeasure}$, and $L \neq 0$.

Justification: By [GE-D4-mass](GE-D4-mass.md), `unnormalizedLiouville g = (area g).mass • (liouville g).toFiniteMeasure`. Applying `FiniteMeasure.map_smul` and the `toFiniteMeasure` pushforward identity along the continuous homeomorphism `radial g r` yields $L = A_g \cdot ((\mathrm{liouville}\, g).\mathrm{map}(R_{g, r})).\mathrm{toFiniteMeasure}$. Because `[Nonempty M]`, full support of Riemannian area (`SmoothMetric.area_ne_zero`) gives `area g ≠ 0`, hence $A_g = (\mathrm{area}\, g).\mathrm{mass} \neq 0$ (`FiniteMeasure.mass_ne_zero_iff`). Since any probability measure has total mass $1$, $L.\mathrm{mass} = A_g \cdot 1 = A_g \neq 0$, so $L \neq 0$.

### Step 3: Verify nonemptiness of $S_r M$ and scalar cancellation for `FiniteMeasure.normalize`

The reference unit sphere `UnitSphere r` is nonempty, and for every $c \in \mathbb{R}_{\ge 0}$ with $c \neq 0$ and every $\mu \in \mathrm{ProbabilityMeasure}(S_r M)$,
$$
 (c \cdot \mu.\mathrm{toFiniteMeasure}).\mathrm{normalize} = \mu.
$$

Justification: Because `liouville r` is a probability measure on `UnitSphere r` (`[Nonempty M]`), `MeasureTheory.nonempty_of_isProbabilityMeasure` yields `Nonempty (UnitSphere r)`, providing the instance needed by `FiniteMeasure.normalize`. For any $c \neq 0$ and $\mu \in \mathrm{ProbabilityMeasure}(S_r M)$, the finite measure $\sigma := c \cdot \mu.\mathrm{toFiniteMeasure}$ has mass $\sigma.\mathrm{mass} = c \cdot 1 = c \neq 0$, so $\sigma \neq 0$. By `FiniteMeasure.toMeasure_normalize_eq_of_ne_zero`, the underlying measure of $\sigma.\mathrm{normalize}$ is
$$
 (\sigma.\mathrm{mass})^{-1} \cdot (\sigma : \mathrm{Measure}\;S_r M) = c^{-1} \cdot (c \cdot (\mu : \mathrm{Measure}\;S_r M)) = (\mu : \mathrm{Measure}\;S_r M),
$$
using $c \neq 0$ in `ℝ≥0` (and coercion to `ℝ≥0∞`). By `ProbabilityMeasure.toMeasure_injective`, $\sigma.\mathrm{normalize} = \mu$.

### Step 4: Pass weak convergence through `FiniteMeasure.normalize`

In $\mathrm{ProbabilityMeasure}(S_r M)$,
$$
 (\nu_n).\mathrm{normalize} \longrightarrow L.\mathrm{normalize} \qquad \text{as } n \to \infty.
$$

Justification: Hypothesis `hl` asserts `Tendsto ν atTop (𝓝 L)` in `FiniteMeasure (UnitSphere r)`, and Step 2 established $L \neq 0$. Applying `FiniteMeasure.tendsto_normalize_of_tendsto hl hL_ne_zero` (with `Nonempty (UnitSphere r)` from Step 3) directly gives weak convergence of the normalized probability measures $(\nu_n).\mathrm{normalize} \to L.\mathrm{normalize}$.

### Step 5: Cancel the positive weights to conclude probability convergence

We have
$$
 \mathrm{referenceOrbit}\, r\, (h_n)\, (a_n) \longrightarrow (\mathrm{liouville}\, g).\mathrm{map}(R_{g, r})
$$
in $\mathrm{ProbabilityMeasure}(S_r M)$ as $n \to \infty$.

Justification: By Step 1 ($c_n \neq 0$) and Step 3, $(\nu_n).\mathrm{normalize} = \mathrm{referenceOrbit}\, r\, (h_n)\, (a_n)$ for every $n \in \mathbb{N}$. By Step 2 ($A_g \neq 0$) and Step 3, $L.\mathrm{normalize} = (\mathrm{liouville}\, g).\mathrm{map}(R_{g, r})$. Substituting both equalities into Step 4 yields the exact conclusion of `GrassmannianYangyang.normalizeWeightedOrbits`.

## Lean correspondence

Frozen declaration `GrassmannianYangyang.normalizeWeightedOrbits` in `GrassmannianYangyang.Frozen.Paper.NormalizeWeightedOrbits` linked to unconditional provider `GrassmannianYangyang.Provider.normalizeWeightedOrbits` in `GrassmannianYangyang.Provider.Paper.NormalizeWeightedOrbits` (`layer: paper`), using `FiniteMeasure.tendsto_normalize_of_tendsto`, `FiniteMeasure.map_smul`, and `SmoothMetric.area_ne_zero`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_04c5ad818c23 | scope: statement | verdict: pass | campaign/reviews/selection-normalize-statement-v1.md
- 2026-12-13 | reviewer: ctx_ae3be21d5d2a | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v2.md
- 2026-12-13 | reviewer: ctx_805befdbf969 | scope: acceptance | verdict: fail | campaign/reviews/selection-acceptance-v1.md
- 2026-12-14 | reviewer: ctx_e6230009b995 | scope: acceptance | verdict: pass | campaign/reviews/selection-normalize-acceptance-v2.md
