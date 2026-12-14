module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Frozen.Paper.ClassMinimizer
import GrassmannianYangyang.Frozen.Paper.SameTrace
import Mathlib.Geometry.Manifold.LocalDiffeomorph

/-!
# Provider for `GE-S5-match`: Trace determines the marked geodesic

Rewrites and adapts the normal-chart velocity comparison and uniqueness argument of
`lem:nondegenerate` (`paper/sections/05-selection.tex:41-60`) directly on top of
`GE-S5-exist` (`GrassmannianYangyang.classMinimizer`) and `GE-S5-shrink`
(`GrassmannianYangyang.sameTrace`), without importing `Paper.Section05.*`.
-/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

section MatchClassHelpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem traversal_periodic (g : SmoothMetric B M) (β : MarkedOrbit g) :
    Function.Periodic (g.traversal β) 1 := by
  intro u
  change g.base (g.flow ((u + 1) * β.period) β.point) = g.base (g.flow (u * β.period) β.point)
  rw [add_mul, one_mul, g.flow.map_add, β.apply_period]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem exists_time_in_period (g : SmoothMetric B M) (γ β : MarkedOrbit g)
    (hrange : range (g.traversal γ) = range (g.traversal β)) (t : ℝ) :
    ∃ s ∈ Icc (0 : ℝ) β.period,
      g.base (g.flow s β.point) = g.base (g.flow t γ.point) := by
  have hmem : g.traversal γ (t / γ.period) ∈ range (g.traversal β) :=
    hrange ▸ ⟨t / γ.period, rfl⟩
  obtain ⟨u, hu⟩ := hmem
  have hper : g.traversal β (Int.fract u) = g.traversal β u := by
    have h1 := (traversal_periodic g β).int_mul ⌊u⌋ (Int.fract u)
    simpa [mul_one, Int.fract_add_floor] using h1.symm
  refine ⟨Int.fract u * β.period,
    ⟨mul_nonneg (Int.fract_nonneg u) β.period_pos.le,
     mul_le_of_le_one_left β.period_pos.le (Int.fract_lt_one u).le⟩, ?_⟩
  change g.traversal β (Int.fract u) = g.base (g.flow t γ.point)
  rw [hper, hu]
  change g.base (g.flow (t / γ.period * γ.period) γ.point) = g.base (g.flow t γ.point)
  rw [div_mul_cancel₀ t γ.period_pos.ne']

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem eq_or_reversal_of_meet (g : SmoothMetric B M) (p q : UnitSphere g)
    (h : baseProjection g p = baseProjection g q)
    {a b : ℕ → ℝ} (ha : Tendsto a atTop (𝓝 0)) (hb : Tendsto b atTop (𝓝 0))
    (hn : ∀ n, a n ≠ 0)
    (he : ∀ n, baseProjection g (geodesicFlow g (a n) p) =
      baseProjection g (geodesicFlow g (b n) q)) :
    q = p ∨ q = reversal g p := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨⟨x, v⟩, hv⟩ := p
  obtain ⟨⟨y, w⟩, hw⟩ := q
  change x = y at h
  subst y
  change ‖v‖ = 1 at hv
  change ‖w‖ = 1 at hw
  have he' (n : ℕ) : riemannianExp IB M x (a n • v) = riemannianExp IB M x (b n • w) := by
    rw [riemannianExp_smul, riemannianExp_smul]
    exact (g.geodesic_unit ⟨⟨x, v⟩, hv⟩ (a n)).trans
      ((he n).trans (g.geodesic_unit ⟨⟨x, w⟩, hw⟩ (b n)).symm)
  have hd := isLocalDiffeomorphAt_riemannianExp_zero (I := IB) x
  have h₀ := hd.localInverse.open_target.eventually_mem hd.localInverse_mem_target
  have hv' : Tendsto (fun n ↦ a n • v) atTop (𝓝 0) := by
    simpa using ha.smul (tendsto_const_nhds (x := v))
  have hw' : Tendsto (fun n ↦ b n • w) atTop (𝓝 0) := by
    simpa using hb.smul (tendsto_const_nhds (x := w))
  obtain ⟨n, hnv, hnw⟩ := ((hv'.eventually h₀).and (hw'.eventually h₀)).exists
  have hs : a n • v = b n • w := by
    rw [← hd.localInverse_left_inv hnv, ← hd.localInverse_left_inv hnw, he']
  have hab := congrArg norm hs
  simp only [norm_smul, hv, hw, mul_one, Real.norm_eq_abs] at hab
  rcases abs_eq_abs.mp hab with h₁ | h₁
  · rw [← h₁] at hs
    have hvw : v = w := smul_right_injective _ (hn n) hs
    subst hvw
    exact Or.inl rfl
  · have hvw : w = -v := smul_right_injective _ (hn n) (by
      change a n • w = a n • (-v)
      rw [smul_neg, hs, h₁, neg_smul])
    subst hvw
    exact Or.inr rfl

end MatchClassHelpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M) {o : M} (δ : FundamentalGroup M o)

/-- Provider proof of `GE-S5-match` (`GrassmannianYangyang.matchClass`). -/
theorem matchClass
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) (hd : δ ≠ 1) :
    ∃ γ : MarkedOrbit g, g.represents δ γ ∧
      ∀ β : MarkedOrbit g, Represents g δ β → γ.period = β.period ∧ ∃ s : ℝ,
        geodesicFlow g s β.point = γ.point ∨
        geodesicFlow g s β.point = reversal g γ.point := by
  obtain ⟨γ, hγ, _⟩ := GrassmannianYangyang.classMinimizer g δ hd
  refine ⟨γ, hγ, fun β hβ ↦ ?_⟩
  obtain ⟨hperiod, hrange⟩ :=
    GrassmannianYangyang.sameTrace g δ hg hd γ β (Or.inl hγ) hβ
  refine ⟨hperiod, ?_⟩
  let a : ℕ → ℝ := fun n ↦ γ.period / ((n : ℝ) + 2)
  have ha : Tendsto a atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds)
  have ha_ne : ∀ n, a n ≠ 0 := fun n ↦ div_ne_zero γ.period_pos.ne' (by positivity)
  choose t ht he using fun n ↦ exists_time_in_period g γ β hrange (a n)
  obtain ⟨s, _, φ, hφ, hs⟩ := isCompact_Icc.tendsto_subseq ht
  have hc : Continuous (fun r : ℝ ↦ baseProjection g (geodesicFlow g r γ.point)) := by fun_prop
  have hd_cont : Continuous (fun r : ℝ ↦ baseProjection g (geodesicFlow g r β.point)) := by
    fun_prop
  have h₀ : baseProjection g γ.point = baseProjection g (geodesicFlow g s β.point) := by
    have hlim_γ := (hc.tendsto 0).comp (ha.comp hφ.tendsto_atTop)
    simp only [geodesicFlow, Flow.map_zero_apply] at hlim_γ
    exact tendsto_nhds_unique hlim_γ
      (((hd_cont.tendsto s).comp hs).congr' (Eventually.of_forall fun n ↦ he (φ n)))
  refine ⟨s, eq_or_reversal_of_meet g γ.point (geodesicFlow g s β.point) h₀
    (ha.comp hφ.tendsto_atTop) (b := fun n ↦ t (φ n) - s) ?_ (fun n ↦ ha_ne (φ n)) ?_⟩
  · simpa using hs.sub_const s
  · intro n
    change g.base (g.flow (a (φ n)) γ.point) =
      g.base (g.flow (t (φ n) - s) (g.flow s β.point))
    rw [← g.flow.map_add, sub_add_cancel]
    exact (he (φ n)).symm

end GrassmannianYangyang.Provider
