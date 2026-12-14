---
id: GE-S5-exist
kind: step
status: audited
source: "§5 lem:nondegenerate (overleaf/sections/05-selection.tex:12) · paper/sections/05-selection.tex:33-39"
package: geodesics
statement_inputs: [GE-D5-class, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-base, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: generalized
ml: []
lean_target: GrassmannianYangyang.classMinimizer
lean_module: GrassmannianYangyang.Frozen.Paper.ClassMinimizer
lean_fingerprint: n1:00000000f0d24a00
provider_target: GrassmannianYangyang.Provider.classMinimizer
provider_module: GrassmannianYangyang.Provider.Paper.ClassMinimizer
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-exist: Existence in a nontrivial class

## Statement

Every nontrivial class at a compact connected metric has a closed geodesic representative. A shortest deck displacement yields a minimizing segment with no corner at the seam.

Equivalently, the infimum of lengths in each such class is attained by a nonconstant smooth closed geodesic.

## Conventions

Write N for the metrics without conjugate points and O=int N in the smooth topology. For a unit orbit, T>0 means its marked period and T₀ its least positive period. The return acts on a two-dimensional transverse section.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Equip `M` with `g.toRiemannianMetric` and `UniversalCover o` with the pullback Riemannian metric `TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) (UniversalCover o)`. Show that every deck displacement `dist x (δ • x)` is realized by a projected unit-speed geodesic loop of monodromy `δ`, minimize the travel time `T` over the compact set of unit tangent vectors and bounded times realizing monodromy `δ`, bound all piecewise-`C¹` competitors below by `T` via `exists_displacement_le_length`, and rule out a corner at the seam on `UniversalCover o` via `dist_riemannianExp_lt_norm_add_norm` to obtain a smooth `MarkedOrbit g`. See paper/sections/05-selection.tex:33–39.

### Step 1: Universal cover completeness and realization of every deck displacement

Justification: From `IsManifold 𝓘(ℝ, B) ∞ M` and `ConnectedSpace M`, `M` is locally path-connected (`ModelWithCorners.locallyPathConnectedSpace_of_chartedSpace`), semilocally simply connected (`ModelWithCorners.semilocallySimplyConnectedSpace`), and path-connected (`pathConnectedSpace_iff_connectedSpace`). Equip `M` with `RiemannianBundle` from `g.toRiemannianMetric` (`g.continuous_metric`), and equip `UniversalCover o` (locally compact by `Manifold.locallyCompact_of_finiteDimensional`) with `TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) (UniversalCover o)`. Let `q := UniversalCover.proj (x₀ := o)`; then `hq : IsQuotientCoveringMap q (FundamentalGroup M o)` (`UniversalCover.isQuotientCoveringMap`) and `hi : IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q` (`UniversalCover.isLocalRiemannianIsometry_proj`). For any `x : UniversalCover o`, compactness of `M` gives `isGeodesicallyCompleteAt_of_compactSpace (I := 𝓘(ℝ, B)) (q x)`, so `hi.isGeodesicallyCompleteAt_of_isCoveringMap hq.isCoveringMap` gives geodesic completeness at `x`, hence `expDomain 𝓘(ℝ, B) (UniversalCover o) x = univ` (`expDomain_eq_univ_iff`) and `Continuous (riemannianExp 𝓘(ℝ, B) (UniversalCover o) x)` (`continuousOn_riemannianExp`). Since `δ ≠ 1` and `hq.isCancelSMul` holds, `x ≠ δ • x`, so `dist x (δ • x) > 0`. By `exists_riemannianExp_eq_and_norm_eq_dist`, there exists `v : TangentSpace 𝓘(ℝ, B) x` with `riemannianExp 𝓘(ℝ, B) (UniversalCover o) x v = δ • x` and `‖v‖ = dist x (δ • x) > 0`. Set `u := ‖v‖⁻¹ • v` (so `‖u‖ = 1`) and `z : g.Sphere` with `z.val = TotalSpace.mk' B (q x) (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) q x u)` (unit norm by `hi.norm_mfderiv`). The continuous lift `l : C(unitInterval, UniversalCover o)` given by `l t = riemannianExp 𝓘(ℝ, B) (UniversalCover o) x ((t.val * ‖v‖) • u)` satisfies `q (l t) = g.base (g.flow (t.val * dist x (δ • x)) z)` (by `hi.riemannianExp_mfderiv`, `riemannianExp_smul`, and `UnitTangent.velocity_lift`) and `l 1 = δ • x = δ • l 0` (`riemannianExp_zero`), witnessing `HasMonodromy q δ (fun t ↦ g.base (g.flow (t.val * dist x (δ • x)) z))`.

### Step 2: Compact minimization of the return time over all deck displacements

Justification: Pick `a : UniversalCover o` from `hq.surjective o` and set `R := dist a (δ • a) ≥ 0`. Define `f : unitInterval → g.Sphere × ℝ → M` by `f t p := g.base (g.flow (t.val * p.2) p.1)`. Since `g.base` is continuous and `g.flow` is jointly continuous (`Flow.continuous`), `Function.uncurry f` is continuous. Set `S := (univ ×ˢ Icc (0 : ℝ) R) ∩ {p | HasMonodromy q δ (fun t ↦ f t p)}`. Because `g.Sphere` is compact (`g.sphere_compact`), `univ ×ˢ Icc (0 : ℝ) R` is compact (`isCompact_univ.prod isCompact_Icc`), and `{p | HasMonodromy q δ (fun t ↦ f t p)}` is closed (`HasMonodromy.isClosed hq hf δ`), so `S` is compact (`IsCompact.inter_right`). Step 1 at `a` gives `z_a : g.Sphere` with `(z_a, R) ∈ S`, so `S` is nonempty. By `IsCompact.exists_isMinOn` for `continuous_snd`, there exists `(z, T) ∈ S` minimizing `T` on `S`, with `0 ≤ T ≤ R` and `hm : HasMonodromy q δ (fun t ↦ g.base (g.flow (t.val * T) z))`. If `T = 0`, then `t ↦ g.base (g.flow (t.val * 0) z)` is constant (`Flow.map_zero_apply`), contradicting `HasMonodromy.ne_const hq hd`; hence `0 < T`. For every `x : UniversalCover o`, either `dist x (δ • x) ≤ R`, in which case Step 1 yields `(u, dist x (δ • x)) ∈ S` and minimality gives `T ≤ dist x (δ • x)`, or `R ≤ dist x (δ • x)`, in which case `T ≤ R ≤ dist x (δ • x)`. Thus `∀ x : UniversalCover o, T ≤ dist x (δ • x)`.

### Step 3: Lower bound on all piecewise-`C¹` competitors in the marked class

Justification: Let `c : ℝ → M` satisfy `hc : IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1` and `hmc : HasMonodromy q δ (fun t ↦ c t.val)`. By `GrassmannianEquidistribution.exists_displacement_le_length hi hc hmc`, there exists `x : UniversalCover o` such that `edist x (δ • x) ≤ Manifold.pathELength 𝓘(ℝ, B) c 0 1 = g.loopLength c`. By Step 2, `T ≤ dist x (δ • x)`, so `ENNReal.ofReal T ≤ ENNReal.ofReal (dist x (δ • x)) = edist x (δ • x) ≤ g.loopLength c` (`ENNReal.ofReal_le_ofReal`, `edist_dist`).

### Step 4: Corner removal on `UniversalCover o` and construction of `γ : MarkedOrbit g`

Justification: Unpack `hm` to a continuous lift `l : C(unitInterval, UniversalCover o)` with `q ∘ l = fun t ↦ g.base (g.flow (t.val * T) z)` and `l 1 = δ • l 0`, and put `x := l 0`. Evaluating at `0` and `1` with `hq.map_smul` gives `q x = z.val.proj` and `q x = (g.flow T z).val.proj`. For any unit vector `u₀ : g.Sphere` with `q x = u₀.val.proj`, surjectivity (`hi.mfderiv_surjective`) and isometry (`hi.norm_mfderiv`) of `mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) q x` yield a unit vector `v₀ : TangentSpace 𝓘(ℝ, B) x` such that `q (riemannianExp 𝓘(ℝ, B) (UniversalCover o) x (t • v₀)) = g.base (g.flow t u₀)` for all `t : ℝ` (`hi.riemannianExp_mfderiv`, `riemannianExp_smul`, `UnitTangent.velocity_lift`). Apply this to `z` and `g.flow T z` to obtain unit vectors `v, w : TangentSpace 𝓘(ℝ, B) x` and continuous geodesics `α t := riemannianExp 𝓘(ℝ, B) (UniversalCover o) x (t • v)` and `β t := riemannianExp 𝓘(ℝ, B) (UniversalCover o) x (t • w)`. By `IsCoveringMap.eq_of_comp_eq` on `unitInterval` (agreeing at `0` since `α 0 = x = l 0`), `α (t.val * T) = l t` for all `t`, so `α T = l 1 = δ • x = δ • β 0`. Using `IsQuotientCoveringMap.toContinuousConstSMul`, `hq.map_smul`, and `Flow.map_add`, both `t ↦ α (t + T)` and `t ↦ δ • β t` are continuous lifts of `t ↦ g.base (g.flow (t + T) z)` agreeing at `0`, so `IsCoveringMap.eq_of_comp_eq` on `ℝ` gives `α (t + T) = δ • β t` for all `t : ℝ`. Set `s := T / 2 > 0`; then `‖s • v‖ = s`, `‖(-s) • w‖ = s`, and `α s = α (-s + T) = δ • β (-s)`. Step 2 and `dist_comm` give `T ≤ dist (β (-s)) (δ • β (-s)) = dist (α s) (β (-s))`. If `¬ SameRay ℝ (s • v) (-((-s) • w))`, then `TauCeti.Manifold.dist_riemannianExp_lt_norm_add_norm` (with `expDomain = univ` from Step 1) yields `dist (α s) (β (-s)) < ‖s • v‖ + ‖(-s) • w‖ = s + s = T`, a contradiction. Hence `SameRay ℝ (s • v) (-((-s) • w))`. Since `‖s • v‖ = s = ‖-((-s) • w)‖`, `SameRay.eq_of_norm_eq` gives `s • v = s • w`, and `smul_right_injective` (with `s ≠ 0`) gives `v = w`, so `α = β`. For every `t : ℝ`, `g.geodesic z.val (t + T) = g.base (g.flow (t + T) z) = q (α (t + T)) = q (δ • β t) = q (α t) = g.geodesic z.val t` (`g.geodesic_unit`), proving `Function.Periodic (g.geodesic z.val) T` and hence `g.flow T z = z` (`g.periodic_iff_return`). Bundling `γ : MarkedOrbit g := ⟨z, T, hT, hret, g.exists_flow_ne z⟩` gives `g.represents δ γ` (directly from `hm` and the definition of `g.traversal`) and the competitor lower bound from Step 3.

## Lean correspondence

Frozen target `GrassmannianYangyang.classMinimizer` in `formalization_Yangyang/GrassmannianYangyang/Frozen/Paper/ClassMinimizer.lean` (fingerprint `n1:00000000f0d24a00`). Native provider `GrassmannianYangyang.Provider.classMinimizer` is implemented in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ClassMinimizer.lean` (`layer: paper`), adapting the displacement-minimization and corner-removal argument natively from pinned `TauCeti`, `GrassmannianEquidistribution.Topology.Covering.Loop`, `GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.LengthLift`, and `GrassmannianEquidistribution.Paper.Definitions` APIs without importing `Section05`.

## Open issues

- [note] The paper uses compactness of loops. The library realizes a shortest displacement instead.

## Review log
- 2026-12-13 | reviewer: ctx_859bf9102eea | scope: statement | verdict: pass | campaign/reviews/geodesics-four-statement-v1.md
- 2026-12-14 | reviewer: ctx_629253493e38 | scope: expansion | verdict: pass | campaign/reviews/geodesics-exist-expansion-v1.md
- 2026-12-14 | reviewer: ctx_c87c152a1345 | scope: acceptance | verdict: pass | campaign/reviews/geodesics-exist-acceptance-v1.md
