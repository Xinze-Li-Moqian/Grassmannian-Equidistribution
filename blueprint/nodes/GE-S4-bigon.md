---
id: GE-S4-bigon
kind: step
status: audited
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:266-272"
package: angular
statement_inputs: [GE-D1-region, GE-D1-flow, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D4-chi]
proof_inputs: [GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.uniqueCrossing
lean_module: GrassmannianYangyang.Frozen.Paper.UniqueCrossing
lean_fingerprint: n1:00000000f74043b0
provider_target: GrassmannianYangyang.Provider.uniqueCrossing
provider_module: GrassmannianYangyang.Provider.Paper.UniqueCrossing
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-bigon: Uniqueness of a short crossing

## Statement

For 0<s<inj_g(M)/3 two forward s-segments have at most one transverse crossing by the normal-ball bigon argument. It determines the pair of lifts up to common deck action.

The assertion concerns interior transverse crossings of the two parametrized segments and excludes coincident tangential pieces.

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-region](GE-D1-region.md).

## Proof

Outline. The frozen statement `GrassmannianYangyang.uniqueCrossing` encodes radial injectivity up to radius `r > 3 s` directly in `Short s` (`0 < s ∧ ∃ r > 3 s, ∀ z w, p z = p w → ∀ a b ∈ Ioo 0 r, p (Φ a z) = p (Φ b w) → z = w ∧ a = b`) and quantifies over an arbitrary simply connected covering `q : X → M`. We prove all four clauses directly from `Short s`, flow group/reversibility laws, compact-to-Hausdorff embedding, and covering-map lifting on the contractible interval `Icc 0 s`: (1) shift the initial vector backward by `s` so `[0, s]` maps into `[s, 2s] ⊂ (0, r)` to show `segment v` is an embedding; (2) recenter and reverse at one transverse crossing `(a, b)` to rule out any second meeting `(c, d)` on `[0, s]²`; (3) construct a unique pointed deck homeomorphism `e : X ≃ₜ X` mapping any fiber point `x` to any `y` with `q x = q y`; (4) lift both segments from a common fiber point above the crossing and deduce uniqueness up to `e`.

### Step 1: Each closed forward segment of length `s` is a topological embedding

Justification: Fix `v : S`, `Short s` with witness `r > 3 s`, and `segment v (t : Icc 0 s) := p (Φ t.val v)`. Continuity of `segment v` follows from `Flow.continuous` and continuity of `baseProjection g`. To prove injectivity, suppose `t, u ∈ Icc 0 s` satisfy `p (Φ t v) = p (Φ u v)`. Set `v₀ := Φ (-s) v`. By `Flow.map_add`, `Φ (t + s) v₀ = Φ t v` and `Φ (u + s) v₀ = Φ u v`, so `p (Φ (t + s) v₀) = p (Φ (u + s) v₀)`. Since `0 < s < r / 3` and `0 ≤ t, u ≤ s`, both `t + s` and `u + s` lie in `[s, 2s] ⊂ (0, r)`. Applying `Short s` with `z = w = v₀` (`p v₀ = p v₀`) gives `t + s = u + s`, hence `t = u`. Because `Icc (0 : ℝ) s` is compact (`isCompact_Icc`) and `M` is `T2Space`, `Continuous.isClosedEmbedding` yields `Topology.IsEmbedding (segment v)`.

### Step 2: Two short segments have at most one interior transverse crossing

Justification: Let `(a, b) ∈ hits s z w` and `(c, d) ∈ hits s z w`, so `a, b, c, d ∈ Ioo 0 s`, `p (Φ a z) = p (Φ b w)`, `p (Φ c z) = p (Φ d w)`, and `0 < sine (Φ a z) (Φ b w)`. If `c = a`, then `p (Φ d w) = p (Φ a z) = p (Φ b w)`, so Step 1 applied to `segment w` gives `d = b`. Symmetrically, if `d = b`, Step 1 applied to `segment z` gives `c = a`. Suppose for contradiction that `c ≠ a` and `d ≠ b`. Let `u₀ := Φ a z` and `v₀ := Φ b w`, which share basepoint `p u₀ = p v₀`. Define oriented states `u₁ := if a < c then u₀ else reversal g u₀` and `v₁ := if b < d then v₀ else reversal g v₀`, and positive elapsed times `τ₁ := |c - a|` and `τ₂ := |d - b|`. Since `a, b, c, d ∈ Ioo 0 s`, we have `0 < τ₁ < s < r` and `0 < τ₂ < s < r`, so `τ₁, τ₂ ∈ Ioo 0 r`. Using `SmoothMetric.base_reverse`, `p u₁ = p u₀ = p v₀ = p v₁`. Using `Flow.map_add` and `SmoothMetric.flow_reverse` (`Φ t (reversal g u) = reversal g (Φ (-t) u)`), we have `p (Φ τ₁ u₁) = p (Φ c z)` and `p (Φ τ₂ v₁) = p (Φ d w)`, hence `p (Φ τ₁ u₁) = p (Φ τ₂ v₁)`. By `Short s`, `u₁ = v₁` and `τ₁ = τ₂`. Since `SmoothMetric.reverse_involutive` shows `u₀ = ±v₀` (either `u₀ = v₀` or `u₀ = reversal g v₀`), the fibre vector of `u₀` equals `±` the fibre vector of `v₀`. Because `u₀, v₀ ∈ UnitSphere g` have unit norm, `dot u₀ v₀ = ±1`, hence `1 - dot u₀ v₀ ^ 2 = 0` and `sine u₀ v₀ = √0 = 0`, contradicting `0 < sine (Φ a z) (Φ b w)`. Thus `(hits s z w).Subsingleton`.

### Step 3: Pointed deck homeomorphisms on any simply connected covering `q : X → M`

Justification: Let `X` be `SimplyConnectedSpace`, `q : X → M` with `IsCoveringMap q`, and `x, y : X` satisfy `q x = q y`. Since `M` is a manifold modeled on the real inner-product space `B`, `ChartedSpace.locallyPathConnectedSpace` gives `LocallyPathConnectedSpace M`. Because `IsCoveringMap.isLocalHomeomorph` makes `q` a local homeomorphism, `IsLocalHomeomorph.locallyPathConnectedSpace` gives `LocallyPathConnectedSpace X`. Applying `IsCoveringMap.existsUnique_continuousMap_lifts` to `f := ⟨q, q_cont⟩ : C(X, M)` at basepoint `x` with target `y` (`q y = q x`) yields a unique continuous `e : C(X, X)` with `e x = y` and `q ∘ e = q`. Similarly, lifting `f` at `y` with target `x` yields a unique continuous `e' : C(X, X)` with `e' y = x` and `q ∘ e' = q`. Since `X` is connected (`SimplyConnectedSpace` implies `PathConnectedSpace` hence `PreconnectedSpace`), `q ∘ (e' ∘ e) = q = q ∘ id` and `(e' ∘ e) x = x`, `IsCoveringMap.eq_of_comp_eq` gives `e' ∘ e = id`, and symmetrically `e ∘ e' = id`. Thus `e` defines a homeomorphism `E : X ≃ₜ X` with `q ∘ E = q` and `E x = y`. Any other `E₁ : X ≃ₜ X` with `q ∘ E₁ = q` and `E₁ x = y` agrees with `E` by `IsCoveringMap.eq_of_comp_eq`.

### Step 4: Existence and uniqueness of intersecting lifts modulo one common deck homeomorphism

Justification: Let `a, b : Icc (0 : ℝ) s` with `(a.val, b.val) ∈ hits s z w`, so `segment z a = segment w b`. By `Function.Surjective q`, choose `x₀ : X` with `q x₀ = segment z a = segment w b`. Since `Icc (0 : ℝ) s` is convex and nonempty (containing `a`), `Convex.contractibleSpace` makes `Icc (0 : ℝ) s` contractible (hence `SimplyConnectedSpace`) and `Convex.locallyPathConnectedSpace` gives `LocallyPathConnectedSpace`. Applying `IsCoveringMap.existsUnique_continuousMap_lifts` to `segment z` at `a` with target `x₀` gives continuous `c : Icc 0 s → X` with `c a = x₀` and `q ∘ c = segment z`; applying it to `segment w` at `b` with target `x₀` gives continuous `d : Icc 0 s → X` with `d b = x₀` and `q ∘ d = segment w`. Thus `c a = x₀ = d b`, so `lifts c d` holds. Now let `c', d' : Icc 0 s → X` satisfy `lifts c' d'`. Set `x' := c' a = d' b`. Then `q x' = q (c' a) = segment z a = q x₀`. Step 3 yields a unique homeomorphism `e : X ≃ₜ X` with `q ∘ e = q` and `e x₀ = x'`. Since `q ∘ (e ∘ c) = q ∘ c = segment z = q ∘ c'` and `(e ∘ c) a = e x₀ = x' = c' a`, `IsCoveringMap.eq_of_comp_eq` on the preconnected domain `Icc 0 s` yields `e ∘ c = c'`, and symmetrically `e ∘ d = d'`. Conversely, any `e₁ : X ≃ₜ X` with `q ∘ e₁ = q`, `e₁ ∘ c = c'`, and `e₁ ∘ d = d'` satisfies `e₁ x₀ = e₁ (c a) = c' a = x'`, hence `e₁ = e` by uniqueness in Step 3.

## Lean correspondence

Frozen target `GrassmannianYangyang.uniqueCrossing` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/UniqueCrossing.lean` (fingerprint `n1:00000000f74043b0`). Planned provider: `GrassmannianYangyang.Provider.uniqueCrossing` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/UniqueCrossing.lean` (`layer: paper`), using pinned Mathlib/TauCeti covering-map and flow APIs (`campaign/worker-reports/angular-prep-bigon-jac.md`).

## Open issues

- [note] The frozen statement `GrassmannianYangyang.uniqueCrossing` encodes radial injectivity up to `r > 3s` directly in `Short s` and quantifies over an arbitrary topological simply connected covering `q : X → M` (without Riemannian structure on `X`), so Steps 1–4 prove `uniqueCrossing` directly from `Short s` and covering-map lifting without invoking `GE-S4-min`.



## Review log
- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: fail | campaign/reviews/angular-statement-v1.md
- 2026-12-13 | reviewer: ctx_5850d6ea4704 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v2.md
- 2026-12-13 | reviewer: ctx_703328e9863c | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v1.md
- 2026-12-13 | reviewer: ctx_7328e0897388 | scope: acceptance | verdict: pass | campaign/reviews/angular-acceptance-v1.md
