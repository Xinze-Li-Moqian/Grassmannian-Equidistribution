module

public import GrassmannianYangyang.Frozen.Paper.Represents
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.ConformalFamily
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Frozen.Paper.MinimizingPeriod
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.Conformal
import Mathlib.Geometry.Manifold.PartitionOfUnity
import TauCeti.Geometry.Manifold.Riemannian.ArcLength
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Length

/-!
# Provider for `GE-S5-shrink`: Coincidence of traces

Rewrites and adapts the trace-coincidence argument of `lem:nondegenerate` for
unoriented free homotopy classes (`Represents`), applying `GE-L5.1`
(`GrassmannianYangyang.minimizingPeriod`) directly without importing or wrapping
`Paper.Section05.Lemma_5_2.*` or `Paper.Section05.Lemma_5_1.Proof`.
-/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology TauCeti
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution (HasMonodromy metricSprayFlow_eq metricSpray_rescale)
open GrassmannianEquidistribution.SmoothMetric

section SameTraceHelpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem traversal_contMDiff (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    ContMDiff 𝓘(ℝ) IB 2 (g.traversal γ) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  exact (contMDiffOn_univ.mp
    (GrassmannianEquidistribution.UnitTangent.geodesic γ.point).isGeodesicCurveOn.contMDiffOn).comp
    (contDiff_id.mul contDiff_const).contMDiff

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem loopLength_eq_integral (g : SmoothMetric B M) {c : ℝ → M}
    (hc : ContMDiff 𝓘(ℝ) IB 1 c) :
    g.loopLength c = ENNReal.ofReal (∫ t in (0 : ℝ)..1,
      Real.sqrt (g.inner (c t) (curveVelocity IB c t) (curveVelocity IB c t))) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  change Manifold.pathELength IB c 0 1 = _
  rw [hc.contMDiffOn.pathELength_eq_ofReal_integral_norm_curveVelocityWithin (subset_univ _)]
  simp only [curveVelocityWithin_univ]
  rfl

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem traversal_speed_sq (g : SmoothMetric B M) (γ : MarkedOrbit g) (t : ℝ) :
    g.inner (g.traversal γ t) (curveVelocity IB (g.traversal γ) t)
      (curveVelocity IB (g.traversal γ) t) = γ.period ^ 2 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let v := γ.period • γ.point.val.snd
  have ht : g.traversal γ = maximalGeodesic IB M γ.point.val.proj v := by
    funext s
    rw [traversal_eq, mul_comm s]
    exact (g.geodesic_smul γ.point.val γ.period s).symm
  have hu := (isGeodesicallyCompleteAt_of_compactSpace (I := IB)
    γ.point.val.proj).geodesicInterval_eq_univ v
  change inner ℝ (curveVelocity IB (g.traversal γ) t) (curveVelocity IB (g.traversal γ) t) = _
  rw [real_inner_self_eq_norm_sq, ht, norm_curveVelocity_maximalGeodesic
    (p := γ.point.val.proj) (v := v) (hu.symm ▸ mem_univ _)]
  simp [v, norm_smul, γ.point.property, Real.norm_of_nonneg γ.period_pos.le]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem conformal_traversal_length_aux (g : SmoothMetric B M) (u : Tests)
    (γ : MarkedOrbit g) :
    (g.conformal u).loopLength (g.traversal γ) =
      ENNReal.ofReal (γ.period * ∫ t in (0 : ℝ)..1, Real.exp (u (g.traversal γ t))) := by
  rw [loopLength_eq_integral _ ((traversal_contMDiff g γ).of_le (by norm_num)),
    ← intervalIntegral.integral_const_mul]
  congr 1
  apply intervalIntegral.integral_congr
  intro t _
  dsimp only
  rw [conformal_inner, traversal_speed_sq, two_mul, Real.exp_add, ← sq,
    Real.sqrt_mul (by positivity), Real.sqrt_sq (Real.exp_pos _).le,
    Real.sqrt_sq γ.period_pos.le, mul_comm]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem conformal_rev_traversal_length_aux (g : SmoothMetric B M) (u : Tests)
    (γ : MarkedOrbit g) :
    (g.conformal u).loopLength (fun s ↦ g.traversal γ (1 - s)) =
      ENNReal.ofReal (γ.period * ∫ t in (0 : ℝ)..1, Real.exp (u (g.traversal γ t))) := by
  have hrev : ContMDiff 𝓘(ℝ) IB 1 (fun s : ℝ ↦ g.traversal γ (1 - s)) :=
    ((traversal_contMDiff g γ).of_le (by norm_num)).comp
      (contDiff_const.sub contDiff_id).contMDiff
  rw [loopLength_eq_integral _ hrev]
  have hint : ∫ t in (0 : ℝ)..1,
      Real.sqrt ((g.conformal u).inner (g.traversal γ (1 - t))
        (curveVelocity IB (fun s ↦ g.traversal γ (1 - s)) t)
        (curveVelocity IB (fun s ↦ g.traversal γ (1 - s)) t)) =
      ∫ t in (0 : ℝ)..1, γ.period * Real.exp (u (g.traversal γ (1 - t))) := by
    apply intervalIntegral.integral_congr
    intro t _
    dsimp only
    have hv : curveVelocity IB (fun s ↦ g.traversal γ (1 - s)) t =
        -curveVelocity IB (g.traversal γ) (1 - t) :=
      curveVelocity_comp_const_sub (I := IB) (g.traversal γ) 1 t
    rw [hv, conformal_inner]
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    set v := curveVelocity IB (g.traversal γ) (1 - t)
    have hneg : g.inner (g.traversal γ (1 - t)) (-v) (-v) =
        g.inner (g.traversal γ (1 - t)) v v := by
      change inner ℝ (-v) (-v) = inner ℝ v v
      exact inner_neg_neg v v
    rw [hneg, traversal_speed_sq, two_mul, Real.exp_add, ← sq,
      Real.sqrt_mul (by positivity), Real.sqrt_sq (Real.exp_pos _).le,
      Real.sqrt_sq γ.period_pos.le, mul_comm]
  rw [hint, intervalIntegral.integral_const_mul]
  congr 2
  have hsub := intervalIntegral.integral_comp_sub_left
    (fun s ↦ Real.exp (u (g.traversal γ s))) (1 : ℝ) (a := (0 : ℝ)) (b := 1)
  simpa using hsub

private theorem hasMonodromy_rev {X Y G : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Group G] [MulAction G X] {q : X → Y} {ε : G} {c : ℝ → Y}
    (h : HasMonodromy q ε (fun t ↦ c t.val)) :
    HasMonodromy q ε⁻¹ (fun t ↦ c (1 - t.val)) := by
  obtain ⟨l, hl, h1⟩ := h
  refine ⟨⟨fun t ↦ l (unitInterval.symm t), l.continuous.comp unitInterval.continuous_symm⟩, ?_, ?_⟩
  · ext t
    simpa [unitInterval.symm] using congrFun hl (unitInterval.symm t)
  · change l (unitInterval.symm 1) = ε⁻¹ • l (unitInterval.symm 0)
    simp [h1]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem exists_aligned_competitor (g : SmoothMetric B M) {o : M}
    {δ ε : FundamentalGroup M o} (hε : ε = δ ∨ ε = δ⁻¹) {γ : MarkedOrbit g}
    (hγ : Represents g δ γ) :
    ∃ c : ℝ → M,
      IsPiecewiseContMDiffOn IB 1 c 0 1 ∧
      HasMonodromy (UniversalCover.proj (x₀ := o)) ε (fun t ↦ c t.val) ∧
      ∀ u : Tests, (g.conformal u).loopLength c =
        ENNReal.ofReal (γ.period * ∫ t in (0 : ℝ)..1, Real.exp (u (g.traversal γ t))) := by
  have horient : g.represents ε γ ∨ g.represents ε⁻¹ γ := by
    rcases hε with rfl | rfl
    · exact hγ
    · simpa using hγ.symm
  rcases horient with hsame | hopp
  · refine ⟨g.traversal γ,
      IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one
        ((traversal_contMDiff g γ).of_le (by norm_num)).contMDiffOn,
      hsame, fun u ↦ conformal_traversal_length_aux g u γ⟩
  · have hrev_smooth : ContMDiff 𝓘(ℝ) IB 1 (fun s : ℝ ↦ g.traversal γ (1 - s)) :=
      ((traversal_contMDiff g γ).of_le (by norm_num)).comp
        (contDiff_const.sub contDiff_id).contMDiff
    refine ⟨fun s ↦ g.traversal γ (1 - s),
      IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one hrev_smooth.contMDiffOn,
      by simpa using hasMonodromy_rev hopp,
      fun u ↦ conformal_rev_traversal_length_aux g u γ⟩

private theorem period_le_of_represents_unoriented (g : SmoothMetric B M) {o : M}
    {δ : FundamentalGroup M o} (hg : NoConjugatePoints g) {γ β : MarkedOrbit g}
    (hγ : Represents g δ γ) (hβ : Represents g δ β) :
    γ.period ≤ β.period := by
  rcases hγ with hγd | hγi
  · obtain ⟨c, hcpw, hcm, hclen⟩ := exists_aligned_competitor g (Or.inl rfl) hβ
    have hle := GrassmannianYangyang.minimizingPeriod g δ hg γ hγd c ⟨hcpw, hcm⟩
    have h0 := hclen 0
    simp only [conformal_zero, ContMDiffMap.coe_zero, Pi.zero_apply, Real.exp_zero,
      intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_one] at h0
    rw [h0] at hle
    exact (ENNReal.ofReal_le_ofReal_iff β.period_pos.le).mp hle
  · obtain ⟨c, hcpw, hcm, hclen⟩ := exists_aligned_competitor g (Or.inr rfl) hβ
    have hle := GrassmannianYangyang.minimizingPeriod g δ⁻¹ hg γ hγi c ⟨hcpw, hcm⟩
    have h0 := hclen 0
    simp only [conformal_zero, ContMDiffMap.coe_zero, Pi.zero_apply, Real.exp_zero,
      intervalIntegral.integral_const, sub_zero, smul_eq_mul, mul_one] at h0
    rw [h0] at hle
    exact (ENNReal.ofReal_le_ofReal_iff β.period_pos.le).mp hle

private theorem same_period_unoriented (g : SmoothMetric B M) {o : M}
    {δ : FundamentalGroup M o} (hg : NoConjugatePoints g) {γ β : MarkedOrbit g}
    (hγ : Represents g δ γ) (hβ : Represents g δ β) :
    γ.period = β.period :=
  le_antisymm (period_le_of_represents_unoriented g hg hγ hβ)
    (period_le_of_represents_unoriented g hg hβ hγ)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem range_traversal_eq_orbit_image (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    range (g.traversal γ) = g.base '' g.flow.orbit γ.point := by
  ext x
  constructor
  · rintro ⟨s, rfl⟩
    exact ⟨_, ⟨s * γ.period, rfl⟩, rfl⟩
  · rintro ⟨_, ⟨t, rfl⟩, rfl⟩
    exact ⟨t / γ.period, by rw [traversal, div_mul_cancel₀ _ γ.period_pos.ne']; rfl⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem mem_range_traversal_iff_Icc (g : SmoothMetric B M) (γ : MarkedOrbit g) (x : M) :
    x ∈ range (g.traversal γ) ↔ ∃ t ∈ Icc (0 : ℝ) 1, g.traversal γ t = x := by
  constructor
  · rintro ⟨s, rfl⟩
    obtain ⟨t, ht, he⟩ := γ.periodic.exists_mem_Ico₀ γ.period_pos (s * γ.period)
    refine ⟨t / γ.period, ⟨div_nonneg ht.1 γ.period_pos.le,
      (div_le_one γ.period_pos).mpr ht.2.le⟩, ?_⟩
    rw [traversal, div_mul_cancel₀ _ γ.period_pos.ne']
    exact congrArg g.base he.symm
  · rintro ⟨t, _, rfl⟩
    exact ⟨t, rfl⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem isClosed_range_traversal (g : SmoothMetric B M) (β : MarkedOrbit g) :
    IsClosed (range (g.traversal β)) := by
  rw [range_traversal_eq_orbit_image, ← β.range_circleMap]
  exact ((isCompact_range β.continuous_circleMap).image g.base.continuous).isClosed

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem conformal_same_orbit_aux (g : SmoothMetric B M) (β : MarkedOrbit g) (u : Tests)
    (h0 : ∀ t, u (g.base (g.flow t β.point)) = 0)
    (h1 : ∀ t, HasMFDerivAt IB 𝓘(ℝ) u (g.base (g.flow t β.point)) 0) :
    ∃ a : MarkedOrbit (g.conformal u), a.period = β.period ∧
      a.point.val = β.point.val ∧
      ∀ t, ((g.conformal u).flow t a.point).val = (g.flow t β.point).val := by
  let h := g.conformal u
  have hz : u (g.base β.point) = 0 := by simpa using h0 0
  let z : h.Sphere := ⟨β.point.val, (h.unit_iff _).mpr (by
    change u β.point.val.proj = 0 at hz
    simp [h, conformal_inner, hz, g.unit_inner])⟩
  have he (t : ℝ) : (h.flow t z).val = (g.flow t β.point).val := by
    apply metricSprayFlow_eq (g := g) (h := h) (z := β.point.val)
    intro s
    apply metricSpray_rescale
    · change Real.exp (2 * u (g.base (g.flow s β.point))) = 1
      simp [h0]
    · have hd : ContMDiff 𝓘(ℝ) 𝓘(ℝ) ∞ (fun x : ℝ ↦ Real.exp (2 * x)) :=
        Real.contDiff_exp.comp_contMDiff (contMDiff_const.mul contMDiff_id)
      exact (((hd.mdifferentiable (by simp) _).hasMFDerivAt.comp _ (h1 s))).congr_mfderiv
        (by ext; simp; rfl)
  have hr : h.flow β.period z = z := by
    apply Subtype.ext
    rw [he, β.apply_period]
  exact ⟨⟨z, β.period, β.period_pos, hr, h.exists_flow_ne z⟩, rfl, rfl, he⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem conformal_integral_lt_one (g : SmoothMetric B M) (γ : MarkedOrbit g) (u : Tests)
    (hn : ∀ y, u y ≤ 0) {x : M} (hx : x ∈ range (g.traversal γ)) (hu : u x < 0) :
    ∫ s in (0 : ℝ)..1, Real.exp (u (g.traversal γ s)) < 1 := by
  obtain ⟨t, ht, rfl⟩ := (mem_range_traversal_iff_Icc g γ x).mp hx
  have h := intervalIntegral.integral_lt_integral_of_continuousOn_of_le_of_exists_lt
    (f := fun s ↦ Real.exp (u (g.traversal γ s))) (g := fun _ ↦ (1 : ℝ)) zero_lt_one
    ((u.contMDiff.continuous.comp (traversal_contMDiff g γ).continuous).rexp.continuousOn)
    continuousOn_const (fun _ _ ↦ Real.exp_le_one_iff.mpr (hn _))
    ⟨t, ht, Real.exp_lt_one_iff.mpr hu⟩
  simpa only [intervalIntegral.integral_const, sub_zero, one_smul] using h

private theorem trace_subset_unoriented (g : SmoothMetric B M) {o : M}
    {δ : FundamentalGroup M o}
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    {γ β : MarkedOrbit g} (hγ : Represents g δ γ) (hβ : Represents g δ β) :
    range (g.traversal γ) ⊆ range (g.traversal β) := by
  intro x hx
  by_contra hn
  obtain ⟨f, hf, hx', hf'⟩ := exists_contMDiffMap_zero_one_nhds_of_isClosed (n := ⊤) IB
    (isClosed_range_traversal g β) (isClosed_singleton (x := x)) (disjoint_singleton_right.mpr hn)
  have hx1 : f x = 1 := (hx'.filter_mono (nhds_le_nhdsSet (mem_singleton x))).self_of_nhds
  have hO : ∀ᶠ s in 𝓝 (0 : ℝ), NoConjugatePoints (g.conformal (s • f)) := by
    apply (g.continuous_conformal_ray f).continuousAt.eventually
      (show ∀ᶠ h in 𝓝 (g.conformal ((0 : ℝ) • f)), NoConjugatePoints h from ?_)
    rw [zero_smul, conformal_zero]
    exact mem_interior_iff_mem_nhds.mp hg
  obtain ⟨s, hs, hs'⟩ := (eventually_mem_nhdsWithin.and
    (hO.filter_mono (nhdsWithin_le_nhds (s := Iio 0)))).exists
  have hf0 (t : ℝ) : ∀ᶠ y in 𝓝 (g.base (g.flow t β.point)), (s • f : Tests) y = 0 := by
    have hmem : g.base (g.flow t β.point) ∈ range (g.traversal β) := by
      rw [range_traversal_eq_orbit_image]
      exact ⟨_, ⟨t, rfl⟩, rfl⟩
    filter_upwards [hf.filter_mono (nhds_le_nhdsSet hmem)] with y hy
    change s * f y = 0
    rw [hy, mul_zero]
  obtain ⟨a, ha, _, he⟩ := conformal_same_orbit_aux g β (s • f)
    (fun t ↦ (hf0 t).self_of_nhds)
    (fun t ↦ (hasMFDerivAt_const (0 : ℝ) _).congr_of_eventuallyEq (hf0 t))
  have htrav : (g.conformal (s • f)).traversal a = g.traversal β := by
    funext t
    rw [traversal, traversal, ha]
    exact congrArg Bundle.TotalSpace.proj (he _)
  have hε_exists : ∃ ε : FundamentalGroup M o, (ε = δ ∨ ε = δ⁻¹) ∧
      (g.conformal (s • f)).represents ε a := by
    rcases hβ with hβd | hβi
    · exact ⟨δ, Or.inl rfl, by rwa [represents, htrav]⟩
    · exact ⟨δ⁻¹, Or.inr rfl, by rwa [represents, htrav]⟩
  obtain ⟨ε, hε, ha_rep⟩ := hε_exists
  obtain ⟨c, hcpw, hcm, hclen⟩ := exists_aligned_competitor g hε hγ
  have hle := GrassmannianYangyang.minimizingPeriod (g.conformal (s • f)) ε hs' a ha_rep c
    ⟨hcpw, hcm⟩
  rw [ha, same_period_unoriented g (interior_subset hg) hβ hγ, hclen (s • f)] at hle
  have hint := conformal_integral_lt_one g γ (s • f)
    (fun y ↦ mul_nonpos_of_nonpos_of_nonneg (le_of_lt hs) (hf' y).1) hx
    (show s * f x < 0 by rwa [hx1, mul_one])
  have hlt : ENNReal.ofReal (γ.period * ∫ t in (0 : ℝ)..1, Real.exp ((s • f) (g.traversal γ t))) <
      ENNReal.ofReal γ.period :=
    (ENNReal.ofReal_lt_ofReal_iff γ.period_pos).mpr (mul_lt_of_lt_one_right γ.period_pos hint)
  exact hlt.not_ge hle

end SameTraceHelpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M) {o : M} (δ : FundamentalGroup M o)

/-- Provider for `GE-S5-shrink`: equality of marked periods and base traces for
unoriented representatives in the smooth interior of metrics without conjugate points. -/
theorem sameTrace
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) (hd : δ ≠ 1)
    (γ β : MarkedOrbit g) (ha : Represents g δ γ) (hb : Represents g δ β) :
    γ.period = β.period ∧ range (g.traversal γ) = range (g.traversal β) := by
  let _ := hd
  exact ⟨same_period_unoriented g (interior_subset hg) ha hb,
    Subset.antisymm (trace_subset_unoriented g hg ha hb) (trace_subset_unoriented g hg hb ha)⟩

end GrassmannianYangyang.Provider
