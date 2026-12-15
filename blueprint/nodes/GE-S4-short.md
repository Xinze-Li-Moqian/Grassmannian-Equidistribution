---
id: GE-S4-short
kind: step
status: audited
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:274-286"
package: angular
statement_inputs: [GE-D4-intersection, GE-D4-push, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D1-flow, GE-D1-reverse, GE-D1-region, GE-D4-chi, GE-D4-current]
proof_inputs: [GE-S4-bigon, GE-S4-actual, GE-S4-lift, GE-S4-linked]
owner: unassigned
interface_version: 2
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.shortIdentity
lean_module: GrassmannianYangyang.Frozen.Paper.ShortIdentity
lean_fingerprint: n1:0000000054f6bfc9
provider_target: GrassmannianYangyang.Provider.shortIdentity
provider_module: GrassmannianYangyang.Provider.Paper.ShortIdentity
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S4-short: Short-crossing mass

## Statement

For ν as in Proposition 4.3 the ordered interior crossing mass P_s is s²i(C_g(ν),C_g(ν)). Each time window has length s, the four orientation weights sum to one and endpoints are null.

With P_s the ν⊗ν mass of ordered initial pairs giving an interior transverse crossing, P_s=s²i(𝒞_g(ν),𝒞_g(ν)).

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md), [GE-D4-push](GE-D4-push.md).

## Proof

Outline. Fix `Short s` (`0 < s`), the auxiliary hyperbolic disk covering `(e, p, hp, deck, boundary, action)`, the endpoint current `α` with `(endpointCurrent g p hp).2.2 ν α.val`, and the linked-pair fundamental domain `D`. (1) Construct a Borel section `W ⊆ disk` of `p` from a countable cover by open injective sheets (`IsCoveringMap.isOpenMap`), extract the transverse law `τ`, measurable `initial`, and `ends` from `endpointCurrent`, verify lift compatibility via `GE-S4-lift`, and apply `GE-S4-actual` (`GrassmannianYangyang.actualCrossingIntersection`) to identify `(currentIntersection action).2 D α α = (τ.prod τ) crossings`. (2) Define the continuous lifted flow on the incidence space `Inc := {(y, z) : disk × S | p y = pBase z}` and the Borel lifted short-crossing set `L_W ⊆ Inc ×ˢ Inc` whose crossing point lies in `W`; use `GE-S4-linked` (`GrassmannianYangyang.linkedCrossingCriterion`) and Tonelli on `(τ.prod τ) × (volume.prod volume)` to prove `(lift.prod lift) L_W = ENNReal.ofReal (s ^ 2) * (τ.prod τ) crossings`. (3) Use `GE-S4-bigon` (`GrassmannianYangyang.uniqueCrossing`) and unique path lifting (`IsCoveringMap.eq_of_comp_eq`) to prove that the base projection `Π ((y₁, z₁), (y₂, z₂)) := (z₁, z₂)` maps `L_W` bijectively onto `{q : S × S | (hits s q.1 q.2).Nonempty}`, and sum the `lifted` open-sheet identities over a countable Borel partition of `disk × disk` into injective sheets to prove `(lift.prod lift) L_W = (ν.prod ν) {q | (hits s q.1 q.2).Nonempty} = crossing`. (4) Combine Steps 1–3. This expands `paper/sections/04-currents.tex:274-286`.

### Step 1: Build a Borel section `W` of `p` and apply `GE-S4-actual` and `GE-S4-lift`

Justification: Unfolding `(endpointCurrent g p hp).2.2 ν α.val` supplies a sigma-finite measure `τ : Measure C(ℝ, disk)` and measurable `ends : C(ℝ, disk) → E` with `(endpointCurrent g p hp).2.1 ν τ`, `∀ᵐ c ∂τ, hasEnds c (ends c)`, and `τ.map ends = α.val`. Unfolding `(endpointCurrent g p hp).2.1 ν τ` further supplies `SigmaFinite τ`, measurable `initial : C(ℝ, disk) → S`, the full-`τ` lifted-geodesic and earliest-closest-point property, and `lifted ν lift` for `lift := (τ.prod (volume : Measure ℝ)).map Ψ`, where `Ψ (c, t) := (c t, Φ t (initial c))`. Restricting `deck δ : closedDisk ≃ₜ closedDisk` to `disk` (valid since `(deck δ ⟨(e x).val, _⟩).val = (e (δ • x)).val ∈ disk` and `e` is surjective onto `disk`) gives `deck_disk : FundamentalGroup M o →* (disk ≃ₜ disk)` with `deck_disk δ (e x) = e (δ • x)`. Applying `GrassmannianYangyang.transverseDisintegration` (`GE-S4-lift`) to `(g, hg, o, e, p, hp, deck_disk)` supplies its first two conjuncts for `isLine`:
1. **Injectivity**: `∀ c : paths, isLine c → ∀ t : ℝ, c t = c 0 → t = 0`. Applying this to any time-shifted line `t ↦ c (t₀ + t)` (an `isLine` with initial vector `Φ t₀ z`) yields `Function.Injective c` for every `c` with `isLine c`.
2. **Compact-set time bound**: `∀ K : Set disk, IsCompact K → ∃ bound : ℝ, ∀ c : paths, isLine c → c 0 ∈ K → ∀ t : ℝ, c t ∈ K → |t| ≤ bound`.

To construct a Borel section `W ⊆ disk` of `p`: every `y : disk` lies in an evenly covered open sheet `U_y ⊆ disk` with `IsOpen U_y` and `InjOn p U_y` (from `(hp (p y)).isEvenlyCovered`). Since `disk` has `SecondCountableTopology`, extract a countable open cover `(V k)_{k : ℕ}` of `disk` with `IsOpen (V k)` and `InjOn p (V k)`. By `IsCoveringMap.isOpenMap`, each `p '' V k` is open in `M`, so `p ⁻¹' (p '' V k)` is open (hence Borel) in `disk`. Set `W_k := V k \ ⋃ j < k, p ⁻¹' (p '' V j)` and `W := ⋃ k : ℕ, W_k`. Then `MeasurableSet W`. Because `p (e x) = UniversalCover.proj x` and `UniversalCover.proj` is surjective on connected `M`, `p` is surjective; for each `x : M`, letting `k` be the least index (`Nat.find`) with `x ∈ p '' V k`, the unique `z ∈ V k` with `p z = x` lies in `W_k ⊆ W`, and no `z' ∈ W_m` with `m ≠ k` can satisfy `p z' = x` (by minimality of `k` for `m < k`, and by definition of `W_m` for `m > k`). Thus `∀ x : M, ∃! z : disk, z ∈ W ∧ p z = x`. Applying `GrassmannianYangyang.actualCrossingIntersection` (`GE-S4-actual`) to `(g, h, hg, o, e, p, hp, deck, boundary, action, D, W, α, α, ν, ν, τ, τ, ends, ends)` yields `MeasurableSet crossings` and `(currentIntersection action).2 D α α = (τ.prod τ) crossings`, where
`crossings = {q : paths × paths | isLine q.1 ∧ isLine q.2 ∧ hasEnds q.1 (ends q.1) ∧ hasEnds q.2 (ends q.2) ∧ (ends q.1, ends q.2) ∈ linked ∧ ∃ t₁ t₂ : ℝ, q.1 t₁ = q.2 t₂ ∧ q.1 t₁ ∈ W}`.

### Step 2: Evaluate `(lift.prod lift) L_W` via `GE-S4-linked` and Tonelli

Justification: Define the closed incidence subspace `Inc := {(y, z) : disk × S | p y = pBase z}` (closed because `p` and `pBase` are continuous and `M` is `T2Space`, hence a `PolishSpace` and `StandardBorelSpace`). For every `(y, z) ∈ Inc`, there is a unique continuous lifted geodesic `γ_{y,z} : ℝ → disk` with `γ_{y,z} 0 = y` and `∀ t : ℝ, p (γ_{y,z} t) = pBase (Φ t z)` (obtained by lifting `t ↦ pBase (Φ t z)` along the covering `UniversalCover.proj` starting at `e.symm y` and composing with `e`, with uniqueness from `IsCoveringMap.eq_of_comp_eq` on connected `ℝ`). On an evenly covered open neighborhood of `p y`, for sufficiently small `|t|` (uniformly in compact `S`), `γ_{y,z} t` is the local sheet inverse applied to `pBase (Φ t z)`, which is jointly continuous in `(y, z, t)`; iterating the semigroup identity `γ_{y,z} (t₁ + t₂) = γ_{γ_{y,z} t₁, Φ t₁ z} t₂` over finitely many small steps gives joint continuity of `(y, z, t) ↦ γ_{y,z} t` on `Inc × ℝ`.

Define the lifted short-crossing set with crossing point in `W`:
`L_W := {((y₁, z₁), (y₂, z₂)) ∈ Inc ×ˢ Inc | ∃ u ∈ Ioo 0 s ×ˢ Ioo 0 s, γ_{y₁,z₁} u.1 = γ_{y₂,z₂} u.2 ∧ γ_{y₁,z₁} u.1 ∈ W ∧ 0 < sine (Φ u.1 z₁) (Φ u.2 z₂)}`.
Consider the Borel incidence graph `G := {(((y₁, z₁), (y₂, z₂)), u) ∈ (Inc ×ˢ Inc) × (Ioo 0 s ×ˢ Ioo 0 s) | γ_{y₁,z₁} u.1 = γ_{y₂,z₂} u.2 ∧ γ_{y₁,z₁} u.1 ∈ W ∧ 0 < sine (Φ u.1 z₁) (Φ u.2 z₂)}` (Borel because `(y, z, u) ↦ γ_{y,z} u` is continuous, `W` is Borel, and `sine` is Borel). Whenever `(((y₁, z₁), (y₂, z₂)), u) ∈ G`, projecting via `p` gives `u ∈ hits s z₁ z₂`; by `GrassmannianYangyang.uniqueCrossing` (`GE-S4-bigon`), `(hits s z₁ z₂).Subsingleton`, so `Prod.fst : G → Inc ×ˢ Inc` is injective on `G`. Since `(Inc ×ˢ Inc) × (Ioo 0 s ×ˢ Ioo 0 s)` and `(disk × S) × (disk × S)` are `StandardBorelSpace`, `MeasurableSet.image_of_continuousOn_injOn` yields `MeasurableSet L_W`.

Next verify `SigmaFinite lift`: each `V k ×ˢ univ` has `lift (V k ×ˢ univ) = ν (pBase ⁻¹' (p '' V k)) ≤ ν univ < ⊤` by the open-sheet identity of `lifted ν lift`, and `⋃ k, V k ×ˢ univ = univ`. Since `ℝ` is locally compact and second countable and `disk` is second countable, `C(ℝ, disk)` with the compact-open topology is second countable, so `borel (paths × ℝ)` agrees with the product σ-algebra `borel paths ⊗ borel ℝ`; joint continuity of evaluation `C(ℝ, disk) × ℝ → disk`, continuity of `Φ`, and measurability of `initial` therefore make `Ψ : paths × ℝ → disk × S` measurable. Since `τ` and `volume` are `SigmaFinite`, `Measure.map_prod_map` and `Measure.map_apply` give
`(lift.prod lift) L_W = ((τ.prod volume).prod (τ.prod volume)) ((Prod.map Ψ Ψ) ⁻¹' L_W)`.
Swapping the middle coordinates to `((paths × paths) × (ℝ × ℝ))` preserves the product measure `(τ.prod τ).prod (volume.prod volume)`, so `Measure.prod_apply` gives
`(lift.prod lift) L_W = ∫⁻ q : paths × paths, (volume.prod volume) {t : ℝ × ℝ | (Ψ (q.1, t.1), Ψ (q.2, t.2)) ∈ L_W} ∂(τ.prod τ)`.

Let `good := {c : paths | (∀ t : ℝ, p (c t) = pBase (Φ t (initial c))) ∧ hasEnds c (ends c)}`. Then `goodᶜ` is `τ`-null, so `(good ×ˢ good)ᶜ` is `(τ.prod τ)`-null. Note also that for any `c ∈ good`, the hypothesis `∀ x, p (e x) = UniversalCover.proj x` gives `UniversalCover.proj (e.symm (c t)) = p (e (e.symm (c t))) = p (c t) = pBase (Φ t (initial c))`, matching the `isLift` predicate of `GrassmannianYangyang.linkedCrossingCriterion`. Fix `(c₁, c₂) ∈ good ×ˢ good`. By uniqueness of path lifting, `γ_{cᵢ tᵢ, Φ tᵢ (initial cᵢ)} u = cᵢ (tᵢ + u)` for all `tᵢ, u : ℝ`. Thus `(Ψ (c₁, t₁), Ψ (c₂, t₂)) ∈ L_W` iff there exist `u₁, u₂ ∈ Ioo 0 s` with `c₁ (t₁ + u₁) = c₂ (t₂ + u₂) ∈ W` and `0 < sine (Φ (t₁ + u₁) (initial c₁)) (Φ (t₂ + u₂) (initial c₂))`.
- If such `u₁, u₂` exist, put `s₁ := t₁ + u₁`, `s₂ := t₂ + u₂`, `P := c₁ s₁ = c₂ s₂`, `v₁ := Φ s₁ (initial c₁)`, and `v₂ := Φ s₂ (initial c₂)`, so `0 < sine v₁ v₂`. We prove `range c₁ ≠ range c₂` using the injectivity and compact-set time bound from `GE-S4-lift` (Step 1) together with `Short s`: suppose for contradiction `range c₁ = range c₂`. Set `c̃₁ t := c₁ (s₁ + t)` and `c̃₂ t := c₂ (s₂ + t)`; both satisfy `isLine` (with initial vectors `v₁`, `v₂`), `c̃₁ 0 = c̃₂ 0 = P`, and `range c̃₁ = range c̃₂`. From `Short s`, obtain `r > 3 * s > 0` such that `∀ z w : S, pBase z = pBase w → ∀ a ∈ Ioo 0 r, ∀ b ∈ Ioo 0 r, pBase (Φ a z) = pBase (Φ b w) → z = w ∧ a = b`. Let `K := c̃₂ '' Icc 0 1`, which is compact (`isCompact_Icc.image`) and contains `c̃₁ 0 = P`. By the compact-set time bound of `GE-S4-lift`, choose `B ≥ 0` such that `∀ t : ℝ, c̃₁ t ∈ K → |t| ≤ B`. Take `u_n := min (r / 2) (1 / (n + 1 : ℝ)) ∈ Ioo 0 (min r 1)` (`u_n → 0`); for each `n`, `c̃₂ u_n ∈ K ∩ range c̃₁`, so pick `t_n : ℝ` with `c̃₁ t_n = c̃₂ u_n` and `|t_n| ≤ B`. By compactness of `Icc (-B) B`, extract a convergent subsequence `t_{n_k} → t_*`; continuity gives `c̃₁ t_* = c̃₂ 0 = c̃₁ 0`, so injectivity of `c̃₁` (`GE-S4-lift`) forces `t_* = 0`. Moreover `t_{n_k} ≠ 0` (otherwise `c̃₂ u_{n_k} = c̃₁ 0 = c̃₂ 0`, contradicting injectivity of `c̃₂` since `u_{n_k} > 0`). Choosing `k` with `0 < |t_{n_k}| < r` and projecting `c̃₁ t_{n_k} = c̃₂ u_{n_k}` by `p` yields `pBase (Φ t_{n_k} v₁) = pBase (Φ u_{n_k} v₂)` with `pBase v₁ = p P = pBase v₂` and `u_{n_k} ∈ Ioo 0 r`: if `t_{n_k} > 0`, `Short s` gives `v₁ = v₂`, forcing `dot v₁ v₂ = 1` and `sine v₁ v₂ = 0`; if `t_{n_k} < 0`, then `-t_{n_k} ∈ Ioo 0 r` and `pBase (Φ (-t_{n_k}) (reversal g v₁)) = pBase (Φ t_{n_k} v₁) = pBase (Φ u_{n_k} v₂)` (since reversing a unit tangent vector reverses its unit-speed geodesic parameter and fixes its basepoint), so `Short s` gives `reversal g v₁ = v₂`, forcing `dot v₁ v₂ = -1` and `sine v₁ v₂ = 0`. Both contradict `0 < sine v₁ v₂`, establishing `range c₁ ≠ range c₂`. Applying `GrassmannianYangyang.linkedCrossingCriterion` (`GE-S4-linked`) to `c₁, c₂` now yields `(ends c₁, ends c₂) ∈ linked` (so `(c₁, c₂) ∈ crossings`) and uniqueness of `(s₁, s₂)` in `{r : ℝ × ℝ | c₁ r.1 = c₂ r.2}`, forcing `(t₁, t₂) ∈ Ioo (s₁ - s) s₁ ×ˢ Ioo (s₂ - s) s₂`.
- Conversely, if `(c₁, c₂) ∈ crossings`, then `(ends c₁, ends c₂) ∈ linked` forces `range c₁ ≠ range c₂` (same range implies `ends c₁ = ends c₂`, where the linking determinant product vanishes), and `c₁ s₁ = c₂ s₂ ∈ W` for some `(s₁, s₂)`. By `GrassmannianYangyang.linkedCrossingCriterion` (`GE-S4-linked`), `(s₁, s₂)` is unique and `Φ s₁ (initial c₁)` is neither equal nor opposite to `Φ s₂ (initial c₂)`; for unit vectors in the same fibre `T_{p (c₁ s₁)} M`, the Cauchy–Schwarz equality case implies `|dot| < 1`, hence `0 < sine (Φ s₁ (initial c₁)) (Φ s₂ (initial c₂))`. Therefore every `(t₁, t₂) ∈ Ioo (s₁ - s) s₁ ×ˢ Ioo (s₂ - s) s₂` satisfies `(Ψ (c₁, t₁), Ψ (c₂, t₂)) ∈ L_W` via `uᵢ := sᵢ - tᵢ ∈ Ioo 0 s`.

Hence for every `(c₁, c₂) ∈ good ×ˢ good`: if `(c₁, c₂) ∈ crossings` with unique crossing `(s₁, s₂)`, the time fibre is `Ioo (s₁ - s) s₁ ×ˢ Ioo (s₂ - s) s₂`, whose `(volume.prod volume)` measure is `ENNReal.ofReal s * ENNReal.ofReal s = ENNReal.ofReal (s ^ 2)` (`Real.volume_Ioo`, `ENNReal.ofReal_mul`); otherwise the fibre is `∅` of measure `0`. Integrating over `τ.prod τ` yields
`(lift.prod lift) L_W = ENNReal.ofReal (s ^ 2) * (τ.prod τ) crossings = ENNReal.ofReal (s ^ 2) * (currentIntersection action).2 D α α`.

### Step 3: Project `L_W` bijectively onto `{q : S × S | (hits s q.1 q.2).Nonempty}` via `GE-S4-bigon`

Justification: Define the continuous projection `Π : (disk × S) × (disk × S) → S × S := fun q ↦ (q.1.2, q.2.2)` and `H := {q : S × S | (hits s q.1 q.2).Nonempty}`. We show `Π` restricts to a bijection from `L_W` onto `H`:
- **Image in `H`**: For any `((y₁, z₁), (y₂, z₂)) ∈ L_W`, the witness `u ∈ Ioo 0 s ×ˢ Ioo 0 s` satisfies `pBase (Φ u.1 z₁) = p (γ_{y₁,z₁} u.1) = p (γ_{y₂,z₂} u.2) = pBase (Φ u.2 z₂)` and `0 < sine (Φ u.1 z₁) (Φ u.2 z₂)`, so `u ∈ hits s z₁ z₂`, hence `(z₁, z₂) ∈ H`.
- **Injectivity on `L_W`**: Suppose `((y₁, z₁), (y₂, z₂))` and `((y₁', z₁), (y₂', z₂))` both lie in `L_W` with crossing parameters `u, u' ∈ hits s z₁ z₂`. By `GrassmannianYangyang.uniqueCrossing` (`GE-S4-bigon`), `(hits s z₁ z₂).Subsingleton`, so `u = u'`. Then `γ_{y₁,z₁} u.1 ∈ W` and `γ_{y₁',z₁} u.1 ∈ W` have the same `p`-image `pBase (Φ u.1 z₁)`, so the uniqueness of the section `W` gives `γ_{y₁,z₁} u.1 = γ_{y₁',z₁} u.1`. Since `γ_{y₁,z₁}` and `γ_{y₁',z₁}` are two continuous lifts under `p` of `t ↦ pBase (Φ t z₁)` agreeing at `t = u.1`, `IsCoveringMap.eq_of_comp_eq` on connected `ℝ` gives `y₁ = γ_{y₁,z₁} 0 = γ_{y₁',z₁} 0 = y₁'`, and symmetrically `y₂ = y₂'`.
- **Surjectivity onto `H`**: Given `(z₁, z₂) ∈ H`, choose `u ∈ hits s z₁ z₂` and let `w ∈ W` be the unique point with `p w = pBase (Φ u.1 z₁) = pBase (Φ u.2 z₂)`. Lift `t ↦ pBase (Φ (u.1 + t) z₁)` and `t ↦ pBase (Φ (u.2 + t) z₂)` starting at `w` (`t = 0`) to continuous paths `c₁, c₂ : ℝ → disk`, and set `y₁ := c₁ (-u.1)` and `y₂ := c₂ (-u.2)`. By uniqueness of path lifting, `γ_{yᵢ,zᵢ} t = cᵢ (t - u.i)`, so `γ_{y₁,z₁} u.1 = w = γ_{y₂,z₂} u.2 ∈ W` and `((y₁, z₁), (y₂, z₂)) ∈ L_W` with `Π`-image `(z₁, z₂)`.

Now disjointify the open sheet cover `(V k)_{k : ℕ}` from Step 1 into Borel pieces `B k := V k \ ⋃ j < k, V j`, so `P (j, k) := (B j ×ˢ univ) ×ˢ (B k ×ˢ univ)` (`(j, k) : ℕ × ℕ`) is a countable pairwise-disjoint Borel partition of `(disk × S) × (disk × S)` with `B j ⊆ V j` and `B k ⊆ V k`. Set `A (j, k) := L_W ∩ P (j, k)`. For each `(j, k)`:
- `A (j, k)` is Borel and `Π` is continuous and injective on `A (j, k)`, so `MeasurableSet (Π '' A (j, k))` by `MeasurableSet.image_of_continuousOn_injOn`.
- Because `InjOn p (V j)` and `InjOn p (V k)`, `Π` is injective on `((V j ×ˢ univ) ×ˢ (V k ×ˢ univ)) ∩ (Inc ×ˢ Inc)`, so `Π ⁻¹' (Π '' A (j, k)) ∩ ((V j ×ˢ univ) ×ˢ (V k ×ˢ univ)) ∩ (Inc ×ˢ Inc) = A (j, k)`.
- By the open-sheet identity of `lifted ν lift` on `V j` and `V k` together with `Measure.map_prod_map`, `((lift.prod lift).restrict ((V j ×ˢ univ) ×ˢ (V k ×ˢ univ))).map Π = ((ν : Measure S).prod (ν : Measure S)).restrict ((pBase ⁻¹' (p '' V j)) ×ˢ (pBase ⁻¹' (p '' V k)))`. Since `lift` is concentrated on `Inc` (`∀ᵐ y ∂lift, p y.1 = pBase y.2`), `lift.prod lift` is concentrated on `Inc ×ˢ Inc`; evaluating both sides on `Π '' A (j, k)` (which is contained in `(pBase ⁻¹' (p '' V j)) ×ˢ (pBase ⁻¹' (p '' V k))`) yields `(lift.prod lift) (A (j, k)) = ((ν : Measure S).prod (ν : Measure S)) (Π '' A (j, k))`.

Because `Π` is injective on `L_W` and the `A (j, k)` partition `L_W`, the Borel sets `Π '' A (j, k)` are pairwise disjoint with union `Π '' L_W = H`. Applying `measure_iUnion` to both measures gives
`(lift.prod lift) L_W = ∑' jk : ℕ × ℕ, (lift.prod lift) (A jk) = ∑' jk : ℕ × ℕ, ((ν : Measure S).prod (ν : Measure S)) (Π '' A jk) = ((ν : Measure S).prod (ν : Measure S)) H = crossing`.

### Step 4: Conclude `crossing = ENNReal.ofReal (s ^ 2) * (currentIntersection action).2 D α α`

Justification: Combining Step 2 and Step 3 immediately gives
`crossing = (lift.prod lift) L_W = ENNReal.ofReal (s ^ 2) * (currentIntersection action).2 D α α`.

## Lean correspondence

Frozen target v2 (`a105`) `GrassmannianYangyang.shortIdentity` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ShortIdentity.lean` (fingerprint `n1:0000000054f6bfc9`), using the canonical `currents` auxiliary hyperbolic disk covering `(h, o, e, p, hp, deck, boundary, action)` matching `GE-S4-actual`, `GE-S4-lift`, `GE-S4-linked`, and `GE-S4-crofton`, together with verbatim `dot`, `sine`, `Short`, `hits` from `UniqueCrossing.lean` (`GE-S4-bigon`). Provider `GrassmannianYangyang.Provider.shortIdentity` is implemented in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ShortIdentity.lean` (`layer: paper`, commit `57b4b301a4a2ed541b41f9d4858fc09afe6c583a`, sha256 `9255b206b638b58b726a32b1faab723553737869fc652773c30d7f294263652a`), assembling `GE-S4-bigon`, `GE-S4-actual`, `GE-S4-lift`, and `GE-S4-linked` with zero `sorry`s in the provider (`sorryAx` solely from the three statement-frozen `currents` proof inputs).

## Open issues

- [filled] Borel measurability of the lifted short-crossing set `L_W`, its sheetwise projections `Π '' A (j, k)`, and the downstairs crossing event `{q | (hits s q.1 q.2).Nonempty}` is established directly via Lusin–Suslin (`MeasurableSet.image_of_continuousOn_injOn`) using the uniqueness of short crossings from `GE-S4-bigon` (`(hits s z₁ z₂).Subsingleton`).
- [filled] Both orientations of each unoriented line are already encoded inside the oriented transverse measure `τ` of `endpointCurrent` (`τ.map ends = α.val`), so the Tonelli fibre integral over `(Ioo (s₁ - s) s₁) ×ˢ (Ioo (s₂ - s) s₂)` directly produces `ENNReal.ofReal (s ^ 2) * (τ.prod τ) crossings` without a separate factor of `1/4` or `4`.



## Review log
- 2026-12-13 | reviewer: ctx_c3792182e845 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v3.md
- 2026-12-13 | reviewer: ctx_014c138374af | scope: statement | verdict: pass | campaign/reviews/angular-statement-v4.md
- 2026-12-13 | reviewer: ctx_2b1739e0002f | scope: expansion | verdict: fail | campaign/reviews/angular-expansion-v4.md
- 2026-12-13 | reviewer: ctx_1f448955c689 | scope: expansion | verdict: pass | campaign/reviews/angular-expansion-v5.md
- 2026-12-14 | reviewer: ctx_aa6c3ba623d5 | scope: acceptance | verdict: pass | campaign/reviews/angular-acceptance-v2.md
