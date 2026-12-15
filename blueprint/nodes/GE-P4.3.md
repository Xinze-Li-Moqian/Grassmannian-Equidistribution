---
id: GE-P4.3
kind: proposition
status: audited
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · overleaf/sections/04-currents.tex:67-81 · paper/sections/04-currents.tex:249-263 · paper/sections/04-currents.tex:265-371"
package: angular
statement_inputs: [GE-D4-intersection, GE-D4-push, GE-D4-L, GE-D4-mass, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-reverse, GE-D1-region, GE-D4-chi, GE-D4-current]
proof_inputs: [GE-S4-first, GE-S4-max, GE-S4-crofton, GE-D1-angle, GE-D1-orbit, GE-D4-curve, GE-D4-length]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.angularRigidity
lean_module: GrassmannianYangyang.Frozen.Paper.AngularRigidity
lean_fingerprint: n1:00000000e72ba411
provider_target: GrassmannianYangyang.Provider.angularRigidity
provider_module: GrassmannianYangyang.Provider.Paper.AngularRigidity
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-P4.3: Proposition 4.3 · Angular bound and rigidity

## Statement

Let $g$ have no conjugate points. Suppose $\nu$ is a finite measure
on $S_gM$ invariant under the flow and reversal, with
$\pi_*\nu=dA_g$. Write $d\nu=dA_g(x)\,d\nu_x(\theta)$, where
$\nu_x$ is a probability. Then
$$
 \begin{aligned}
 i(\mathcal C_g(\nu),\mathcal C_g(\nu))
 &\le\int_M\iint|\sin(\theta-\phi)|\,
      d\nu_x(\theta)\,d\nu_x(\phi)\,dA_g(x)\\
 &\le\frac{2}{\pi}A_g .
 \end{aligned}
$$
If $\mathcal C_g(\nu)=C_g$, then $\nu=\mathcal{L}_{g}$.

## Conventions

Choose one Borel probability disintegration over unnormalized dA_g. Any two choices agree off a single null set by uniqueness on a countable generating algebra in finitely many bundle charts. Apply this also to reversal, which fixes the base.

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md), [GE-D4-push](GE-D4-push.md), [GE-D4-L](GE-D4-L.md), [GE-D4-mass](GE-D4-mass.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. Fix the metric `g` with `NoConjugatePoints g`, `χ : surfaceEuler B M < 0`, the auxiliary hyperbolic disk covering `(h, o, e, p, hp, deck, boundary, action)`, the Borel linked-pair fundamental domain `D`, the flow- and reversal-invariant finite measure `ν` on `S := UnitSphere g` projecting to `A₀ := (area g : Measure M)`, and its endpoint current `α`. (1) For any Markov fibre disintegration `κ` of `ν` over `A₀`, combine `GE-S4-first` (`GrassmannianYangyang.angularLowerBound`) and `GE-S4-max` (`GrassmannianYangyang.angularMaximum`) to obtain `(currentIntersection action).2 D α α ≤ ENNReal.ofReal J ≤ ENNReal.ofReal (2 / Real.pi * ((area g).mass : ℝ))`. (2) Construct a canonical Markov fibre disintegration `κ := ((ν : Measure S).map (fun z ↦ (pBase z, z))).condKernel` on the standard Borel bundle `S` using Mathlib's `Measure.disintegrate` (`Measure.instIsMarkovKernelCondKernel`). (3) Under `liouvilleCurrent g p hp α.val`, `GE-S4-crofton` (`GrassmannianYangyang.crofton`) evaluates `((currentIntersection action).2 D α α).toReal = (2 / Real.pi) * ((area g).mass : ℝ) > 0`, which rules out `⊤`, forces `J = (2 / Real.pi) * A₀.real univ` for the Step 2 kernel `κ`, and yields `ν = unnormalizedLiouville g` from the equality clause of `GE-S4-max` (`GrassmannianYangyang.angularMaximum`). This expands `paper/sections/04-currents.tex:249-371`.

### Step 1: Double inequality `(currentIntersection action).2 D α α ≤ ENNReal.ofReal J` and `J ≤ (2 / π) A_g`

Justification: Fix any Markov kernel `κ : Kernel M S` (`IsMarkovKernel κ`) satisfying `A₀.bind κ = (ν : Measure S)` and `∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, pBase z = x`, and put `J := ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂A₀`.
- Applying `GrassmannianYangyang.angularLowerBound` (`GE-S4-first`, v2) directly to `(g, h, χ, hg, o, ν, hr, hi, hm, κ, hk, hd, hf, e, p, hp, ..., deck, boundary, action, ..., α, hα, D)` yields `(currentIntersection action).2 D α α ≤ ENNReal.ofReal J`.
- Applying the second conjunct of `GrassmannianYangyang.angularMaximum` (`GE-S4-max`) to `(g, χ, hg, (ν : Measure S), κ, inferInstance, hr, hi, hm, hk, hd, hf)` yields `J ≤ 2 / Real.pi * A₀.real univ`.
- By definition of `Measure.real` and `FiniteMeasure.mass` (`(area g : Measure M) univ = ((area g).mass : ℝ≥0∞)`), `A₀.real univ = ((area g).mass : ℝ)` (`ENNReal.coe_toReal`), so `J ≤ 2 / Real.pi * ((area g).mass : ℝ)`.

### Step 2: Existence of a Markov fibre disintegration `κ` of `ν` over `A₀`

Justification: Since `M` is compact, `T2Space`, and `SecondCountableTopology` (and connected, hence nonempty), `S = UnitSphere g` is compact, `T2Space`, second countable (`SmoothMetric.sphereBorel`, `SmoothMetric.sphereSecondCountable`, `SmoothMetric.sphereMetrizable`), hence a `PolishSpace` and `StandardBorelSpace` (`SmoothMetric.sphereStandardBorel`); moreover `S` is `Nonempty` because `finrank ℝ B = 2` supplies a unit tangent vector over `o : M`. Define the finite pushforward measure `ρ : Measure (M × S) := (ν : Measure S).map (fun z ↦ (pBase z, z))`. Since `pBase` is continuous (hence measurable), `ρ` is finite (`IsFiniteMeasure ρ`), with first marginal `ρ.fst = (ν : Measure S).map pBase = A₀` (`Measure.fst_map_prodMk`, `hm`) and second marginal `ρ.snd = (ν : Measure S)` (`Measure.snd_map_prodMk`).

Set `κ : Kernel M S := ρ.condKernel`. By `MeasureTheory.Measure.instIsMarkovKernelCondKernel`, `IsMarkovKernel κ`. By `Measure.disintegrate`, `A₀ ⊗ₘ κ = ρ.fst ⊗ₘ ρ.condKernel = ρ`. Evaluating the second marginal (`Measure.snd_compProd` or evaluating both sides on `univ ×ˢ E` via `Measure.compProd_apply` and `Measure.bind_apply`) yields `A₀.bind κ = ρ.snd = (ν : Measure S)`. For fibre concentration, the graph `G := {(x, z) : M × S | pBase z = x}` is closed (continuity of `pBase` and `T2Space M`), hence `MeasurableSet Gᶜ`, and `(A₀ ⊗ₘ κ) Gᶜ = ρ Gᶜ = (ν : Measure S) ((fun z ↦ (pBase z, z)) ⁻¹' Gᶜ) = (ν : Measure S) ∅ = 0`. Expanding `(A₀ ⊗ₘ κ) Gᶜ = ∫⁻ x, κ x {z | pBase z ≠ x} ∂A₀` (`Measure.compProd_apply`) and applying `lintegral_eq_zero_iff` gives `∀ᵐ x ∂A₀, κ x {z | pBase z ≠ x} = 0`, i.e., `∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, pBase z = x`.

### Step 3: Rigidity `liouvilleCurrent g p hp α.val → ν = unnormalizedLiouville g`

Justification: Assume `hC : liouvilleCurrent g p hp α.val`. Applying the first conjunct of `GrassmannianYangyang.crofton` (`GE-S4-crofton`) to `(g, h, hg, o, e, p, hp, ..., deck, boundary, action, ..., D, α, hC)` gives
`((currentIntersection action).2 D α α).toReal = (2 / Real.pi) * ((area g).mass : ℝ)`.
Since `M` is a compact connected smooth 2-manifold, `0 < ((area g).mass : ℝ)` (`SmoothMetric.area_ne_zero` together with `NNReal.coe_nonneg`), hence `0 < (2 / Real.pi) * ((area g).mass : ℝ)`. Because `ENNReal.toReal ⊤ = 0`, positivity of `((currentIntersection action).2 D α α).toReal` forces `(currentIntersection action).2 D α α ≠ ⊤`, so `ENNReal.ofReal_toReal` yields
`(currentIntersection action).2 D α α = ENNReal.ofReal ((2 / Real.pi) * ((area g).mass : ℝ))`.

Let `κ : Kernel M S` be the Markov fibre disintegration of `ν` constructed in Step 2, and put `J := ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂A₀`. Step 1 gives
`ENNReal.ofReal ((2 / Real.pi) * ((area g).mass : ℝ)) ≤ ENNReal.ofReal J` and `J ≤ (2 / Real.pi) * ((area g).mass : ℝ)`.
Since `0 ≤ Real.sqrt (1 - dot z w ^ 2)` everywhere, `0 ≤ J` (`integral_nonneg`), so `ENNReal.ofReal_le_ofReal_iff` gives `(2 / Real.pi) * ((area g).mass : ℝ) ≤ J`. By `le_antisymm` and `A₀.real univ = ((area g).mass : ℝ)`, we obtain `J = 2 / Real.pi * A₀.real univ`. Applying the fourth conjunct of `GrassmannianYangyang.angularMaximum` (`GE-S4-max`) to `(ν, κ)` then yields `(ν : Measure S) = (unnormalizedLiouville g : Measure S)`, whence `ν = unnormalizedLiouville g` by `FiniteMeasure.toMeasure_injective`.

## Lean correspondence

Frozen target `GrassmannianYangyang.angularRigidity` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/AngularRigidity.lean` (fingerprint `n1:00000000e72ba411`), formalizing Proposition 4.3 (`paper/sections/04-currents.tex:249-263`, `eq:angular-bound`). Provider `GrassmannianYangyang.Provider.angularRigidity` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/AngularRigidity.lean` (`layer: paper`) implements Proposition 4.3 by assembling `GE-S4-first` (`GrassmannianYangyang.angularLowerBound`), `GE-S4-max` (`GrassmannianYangyang.angularMaximum`), and `GE-S4-crofton` (`GrassmannianYangyang.crofton`) together with Mathlib's `Measure.condKernel` disintegration.

Original proof ingredients in `formalization/GrassmannianEquidistribution/Paper/Section04/Proposition_4_3/AreaBound.lean` are reference source only (rewrite-not-link rule).

## Open issues

- [filled] Existence of a Markov fibre disintegration `κ` for the rigidity conjunct (which does not take `κ` as an argument, matching consumer `GE-S5-limit`) is obtained directly from Mathlib's `Measure.condKernel` on the compact metrizable standard Borel bundle `UnitSphere g`, without adding `GE-S2-disint` to `proof_inputs`.
- [filled] Finiteness `(currentIntersection action).2 D α α ≠ ⊤` in the rigidity case follows directly from `((currentIntersection action).2 D α α).toReal = (2 / Real.pi) * ((area g).mass : ℝ) > 0` (`GE-S4-crofton` + `SmoothMetric.area_ne_zero`).

## Review log
- 2026-12-13 | reviewer: ctx_014c138374af | scope: statement | verdict: pass | campaign/reviews/angular-statement-v4.md
- 2026-12-13 | reviewer: ctx_2b1739e0002f | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v4.md
- 2026-12-14 | reviewer: ctx_1913bffabea6 | scope: acceptance | verdict: pass | campaign/reviews/angular-p43-acceptance-v1.md
