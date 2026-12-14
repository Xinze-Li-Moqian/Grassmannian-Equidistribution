module

public import GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Paper.OrbitContinuation
public import GrassmannianYangyang.Frozen.Paper.LiftedAxis
public import GrassmannianYangyang.Frozen.Paper.WeakContinuity
import TauCeti.Geometry.Manifold.Topology

/-!
# Persistence in weak orbital neighborhoods (`GE-S5-move`)

Proves `GrassmannianYangyang.Provider.orbitPersistence` from the frozen continuation
(`GE-S5-continue`), lifted-axis (`GE-S5-axis`), and joint radial-flow continuity
(`GE-S2-cont`) theorems.
-/

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private lemma radial_comp
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (k g r : SmoothMetric B M) (z : UnitSphere k) :
    radial g r (radial k g z) = radial k r z := by
  let c := (Real.sqrt (g.inner z.val.proj z.val.snd z.val.snd))⁻¹
  have hc : 0 < c := inv_pos.mpr (Real.sqrt_pos.mpr (g.pos _ _ (k.unit_ne_zero z)))
  apply Subtype.ext
  apply TotalSpace.mk_inj.mpr
  change (Real.sqrt (r.inner z.val.proj (c • z.val.snd) (c • z.val.snd)))⁻¹ • (c • z.val.snd) =
    (Real.sqrt (r.inner z.val.proj z.val.snd z.val.snd))⁻¹ • z.val.snd
  rw [r.fiber_square_smul, Real.sqrt_mul (sq_nonneg c), Real.sqrt_sq hc.le, mul_inv,
    smul_smul, mul_right_comm, inv_mul_cancel₀ hc.ne', one_mul]

private lemma radial_symm_cancel
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (k r : SmoothMetric B M) (z : UnitSphere k) :
    radial r k (radial k r z) = z :=
  k.radialMap_inverse r z

private lemma loopLength_const
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (x : M) :
    g.loopLength (fun _ : ℝ ↦ x) = 0 := by
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨g.toRiemannianMetric⟩
  change Manifold.pathELength 𝓘(ℝ, B) (fun _ : ℝ ↦ x) 0 1 = 0
  rw [Manifold.pathELength_eq_lintegral_mfderiv_Icc]
  simp

private lemma continuous_intervalIntegral_zero_one
    {X : Type*} [TopologicalSpace X] {f : X × ℝ → ℝ} (hf : Continuous f) :
    Continuous (fun x : X ↦ ∫ s in (0 : ℝ)..1, f (x, s)) := by
  rw [continuous_iff_continuousAt]
  intro x₀
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  let W : Set (X × ℝ) := {p | |f p - f (x₀, p.2)| < ε / 2}
  have hW_open : IsOpen W :=
    isOpen_lt (continuous_abs.comp (hf.sub (hf.comp (continuous_const.prodMk continuous_snd))))
      continuous_const
  have hW_sub : ({x₀} : Set X) ×ˢ Icc (0 : ℝ) 1 ⊆ W := by
    rintro ⟨x, s⟩ ⟨hx, _⟩
    simp only [mem_singleton_iff] at hx
    subst hx
    simpa [W] using half_pos hε
  obtain ⟨U, V, hU_open, _, hx₀U, hIccV, hUV⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_Icc hW_open hW_sub
  filter_upwards [hU_open.mem_nhds (singleton_subset_iff.mp hx₀U)] with x hxU
  have hfx : IntervalIntegrable (fun s ↦ f (x, s)) volume 0 1 :=
    (hf.comp (continuous_const.prodMk continuous_id)).intervalIntegrable 0 1
  have hfx₀ : IntervalIntegrable (fun s ↦ f (x₀, s)) volume 0 1 :=
    (hf.comp (continuous_const.prodMk continuous_id)).intervalIntegrable 0 1
  have habs_int : IntervalIntegrable (fun s ↦ |f (x, s) - f (x₀, s)|) volume 0 1 :=
    (continuous_abs.comp
      ((hf.comp (continuous_const.prodMk continuous_id)).sub
        (hf.comp (continuous_const.prodMk continuous_id)))).intervalIntegrable 0 1
  rw [Real.dist_eq, ← intervalIntegral.integral_sub hfx hfx₀]
  have h1 : |∫ s in (0 : ℝ)..1, (f (x, s) - f (x₀, s))| ≤
      ∫ s in (0 : ℝ)..1, |f (x, s) - f (x₀, s)| :=
    intervalIntegral.abs_integral_le_integral_abs zero_le_one
  have h2 : ∫ s in (0 : ℝ)..1, |f (x, s) - f (x₀, s)| ≤ ∫ _ in (0 : ℝ)..1, (ε / 2) := by
    refine intervalIntegral.integral_mono_on zero_le_one habs_int intervalIntegrable_const ?_
    intro s hs
    exact le_of_lt (hUV ⟨hxU, hIccV hs⟩)
  have h3 : (∫ _ in (0 : ℝ)..1, (ε / 2)) = ε / 2 := by simp
  linarith

private lemma integral_referenceOrbit_eq
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M]
    (r k : SmoothMetric B M) (γ : MarkedOrbit k)
    (F : BoundedContinuousFunction (UnitSphere r) ℝ) :
    ∫ z, F z ∂(referenceOrbit r k γ : Measure (UnitSphere r)) =
      ((∫ s in (0 : ℝ)..1, F (radial k r (geodesicFlow k (s * γ.period) γ.point))) +
        ∫ s in (0 : ℝ)..1,
          F (reversal r (radial k r (geodesicFlow k (s * γ.period) γ.point)))) / 2 := by
  have hmap : ∫ z, F z ∂(referenceOrbit r k γ : Measure (UnitSphere r)) =
      ∫ w, F (radial k r w) ∂(symmetrizedOrbit (reversal k) γ : Measure (UnitSphere k)) :=
    GrassmannianEquidistribution.integral_map_probability (symmetrizedOrbit (reversal k) γ)
      (k.radial r).toContinuousMap F.toContinuousMap
  rw [hmap]
  let H : C(UnitSphere k, ℝ) := F.toContinuousMap.comp (k.radial r).toContinuousMap
  have hsym := GrassmannianEquidistribution.integral_symmetrizedOrbit (reversal k) γ H
  simp only [H, ContinuousMap.comp_apply, BoundedContinuousFunction.coe_toContinuousMap,
    Homeomorph.coe_toContinuousMap] at hsym
  rw [hsym]
  have hrev : ∀ t : ℝ,
      radial k r (reversal k (geodesicFlow k t γ.point)) =
        reversal r (radial k r (geodesicFlow k t γ.point)) :=
    fun t ↦ k.radial_reverse r (geodesicFlow k t γ.point)
  simp_rw [hrev]
  have hT : γ.period ≠ 0 := γ.period_pos.ne'
  have hc1 : (∫ s in (0 : ℝ)..1, F (radial k r (geodesicFlow k (s * γ.period) γ.point))) =
      γ.period⁻¹ * ∫ t in (0 : ℝ)..γ.period, F (radial k r (geodesicFlow k t γ.point)) := by
    simpa [zero_mul, one_mul, smul_eq_mul] using
      intervalIntegral.integral_comp_mul_right (a := (0 : ℝ)) (b := (1 : ℝ))
        (fun t ↦ F (radial k r (geodesicFlow k t γ.point))) hT
  have hc2 : (∫ s in (0 : ℝ)..1,
        F (reversal r (radial k r (geodesicFlow k (s * γ.period) γ.point)))) =
      γ.period⁻¹ * ∫ t in (0 : ℝ)..γ.period,
        F (reversal r (radial k r (geodesicFlow k t γ.point))) := by
    simpa [zero_mul, one_mul, smul_eq_mul] using
      intervalIntegral.integral_comp_mul_right (a := (0 : ℝ)) (b := (1 : ℝ))
        (fun t ↦ F (reversal r (radial k r (geodesicFlow k t γ.point)))) hT
  rw [hc1, hc2, ← mul_add, inv_mul_eq_div, div_div, mul_comm γ.period 2]

private lemma nontrivial_monodromy_of_markedOrbit
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (a : MarkedOrbit g) :
    ∃ δ : FundamentalGroup M a.point.val.proj, δ ≠ 1 ∧ g.represents δ a := by
  let o : M := a.point.val.proj
  have : LocallyPathConnectedSpace M := (𝓘(ℝ, B)).locallyPathConnectedSpace_of_chartedSpace M
  have : SemilocallySimplyConnectedSpace M := (𝓘(ℝ, B)).semilocallySimplyConnectedSpace M
  have : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  have hq := UniversalCover.isQuotientCoveringMap (x₀ := o)
  have hloop_cont : Continuous (fun t : unitInterval ↦ g.traversal a t.val) := by
    unfold GrassmannianEquidistribution.SmoothMetric.traversal
    exact g.base.continuous.comp
      (g.flow.continuous (continuous_subtypeVal.mul continuous_const) continuous_const)
  have hloop_closed :
      g.traversal a (1 : unitInterval).val = g.traversal a (0 : unitInterval).val := by
    simp [GrassmannianEquidistribution.SmoothMetric.traversal, a.apply_period]
  obtain ⟨δ, hδ⟩ := GrassmannianEquidistribution.HasMonodromy.exists_of_loop hq
    hloop_cont hloop_closed
  refine ⟨δ, ?_, hδ⟩
  intro h1
  have hAxis := GrassmannianYangyang.liftedAxis g δ hg a
  obtain ⟨c, hc⟩ := hAxis.1 hδ
  have hmin := (hAxis.2.2 c hc).2 1
  simp only [Nat.cast_one, one_mul] at hmin
  have hconst_pc1 :
      IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (UniversalCover.proj ∘ fun _ : ℝ ↦ c 0) 0 1 :=
    IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one contMDiff_const.contMDiffOn
  have hle : ENNReal.ofReal a.period ≤
      g.loopLength (fun _ : ℝ ↦ UniversalCover.proj (c 0)) := by
    rw [← hmin]
    refine iInf_le_of_le (fun _ : ℝ ↦ c 0) ?_
    refine iInf_le_of_le ⟨continuous_const, rfl, by simp [h1], hconst_pc1⟩ ?_
    rfl
  rw [loopLength_const, nonpos_iff_eq_zero, ENNReal.ofReal_eq_zero] at hle
  exact not_le_of_gt a.period_pos hle

private lemma continuous_referenceOrbit_of_family
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (r : SmoothMetric B M) (V : Set (SmoothMetric B M))
    (b : ∀ k : V, MarkedOrbit k.val)
    (hb_per : Continuous (fun k : V ↦ (b k).period))
    (hb_pt : Continuous (fun k : V ↦ radial k.val r (b k).point)) :
    Continuous (fun k : V ↦ referenceOrbit r k.val (b k)) := by
  let Z : V × ℝ → UnitSphere r :=
    fun p ↦ radial p.1.val r (geodesicFlow p.1.val (p.2 * (b p.1).period) (b p.1).point)
  have hZ_cont : Continuous Z := by
    have hflow := (GrassmannianYangyang.weakContinuityMeasures r).2.2.2.1
    have hf : Continuous
        (fun p : V × ℝ ↦ ((p.1.val, p.2 * (b p.1).period, radial p.1.val r (b p.1).point) :
          SmoothMetric B M × ℝ × UnitSphere r)) :=
      (continuous_subtypeVal.comp continuous_fst).prodMk
        ((continuous_snd.mul (hb_per.comp continuous_fst)).prodMk (hb_pt.comp continuous_fst))
    have hcomp := hflow.comp hf
    have hZ_eq : Z = (fun q : SmoothMetric B M × ℝ × UnitSphere r ↦
        radial q.1 r (geodesicFlow q.1 q.2.1 (radial r q.1 q.2.2))) ∘
          (fun p : V × ℝ ↦ (p.1.val, p.2 * (b p.1).period, radial p.1.val r (b p.1).point)) := by
      funext p
      dsimp only [Z, Function.comp_apply]
      rw [radial_symm_cancel]
    rwa [hZ_eq]
  rw [continuous_iff_continuousAt]
  intro k₀
  rw [ContinuousAt, ProbabilityMeasure.tendsto_iff_forall_integral_tendsto]
  intro F
  have hInt : (fun k : V ↦ ∫ z, F z ∂(referenceOrbit r k.val (b k) : Measure (UnitSphere r))) =
      fun k : V ↦ ((∫ s in (0 : ℝ)..1, F (Z (k, s))) +
        ∫ s in (0 : ℝ)..1, F (reversal r (Z (k, s)))) / 2 :=
    funext fun k ↦ integral_referenceOrbit_eq r k.val (b k) F
  rw [hInt, integral_referenceOrbit_eq]
  have hc1 : Continuous (fun k : V ↦ ∫ s in (0 : ℝ)..1, F (Z (k, s))) :=
    continuous_intervalIntegral_zero_one (F.continuous.comp hZ_cont)
  have hc2 : Continuous (fun k : V ↦ ∫ s in (0 : ℝ)..1, F (reversal r (Z (k, s)))) :=
    continuous_intervalIntegral_zero_one
      ((F.continuous.comp (reversal r).continuous).comp hZ_cont)
  exact ((hc1.add hc2).div_const 2).continuousAt (x := k₀)

/-- Provider proof for `GE-S5-move` (`GrassmannianYangyang.orbitPersistence`). -/
theorem orbitPersistence
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (r : SmoothMetric B M) :
    ∀ g : interior {g : SmoothMetric B M | NoConjugatePoints g},
      ∀ a : MarkedOrbit g.val, ∀ U : Set (ProbabilityMeasure (UnitSphere r)),
        U ∈ 𝓝 (referenceOrbit r g.val a) →
          ∀ᶠ h : interior {k : SmoothMetric B M | NoConjugatePoints k} in 𝓝 g,
            ∃ b : MarkedOrbit h.val, referenceOrbit r h.val b ∈ U := by
  intro g a U hU
  have : Nonempty M := ⟨a.point.val.proj⟩
  obtain ⟨δ, hδ_ne, hδ⟩ := nontrivial_monodromy_of_markedOrbit g.val (interior_subset g.property) a
  obtain ⟨V, hV_open, hgV, _, b, _, hbg, _, hb_per, hb_pt, _⟩ :=
    GrassmannianYangyang.orbitContinuation g.val g.property δ hδ_ne a (Or.inl hδ)
  have hy_cont : Continuous (fun k : V ↦ radial k.val r (b k).point) := by
    have hEq : (fun k : V ↦ radial k.val r (b k).point) =
        fun k : V ↦ radial g.val r (radial k.val g.val (b k).point) :=
      funext fun k ↦ (radial_comp k.val g.val r (b k).point).symm
    rw [hEq]
    exact (radial g.val r).continuous.comp hb_pt
  have hlaw_cont := continuous_referenceOrbit_of_family r V b hb_per hy_cont
  let gV : V := ⟨g.val, hgV⟩
  have hbg_eq : b gV = a := hbg gV rfl
  have hU_pre : {k : V | referenceOrbit r k.val (b k) ∈ U} ∈ 𝓝 gV :=
    hlaw_cont.continuousAt (by simpa only [gV, hbg_eq] using hU)
  rw [mem_nhds_iff] at hU_pre
  obtain ⟨W, hW_sub, hW_open, hgW⟩ := hU_pre
  rw [isOpen_induced_iff] at hW_open
  obtain ⟨W₀, hW₀_open, hW₀_eq⟩ := hW_open
  have hW_open' : IsOpen (W₀ ∩ V) := hW₀_open.inter hV_open
  have hg_in : g.val ∈ W₀ ∩ V := ⟨by simpa [← hW₀_eq] using hgW, hgV⟩
  let O := interior {k : SmoothMetric B M | NoConjugatePoints k}
  filter_upwards [(hW_open'.preimage continuous_subtypeVal).mem_nhds hg_in] with h hh
  exact ⟨b ⟨h.val, hh.2⟩, hW_sub (by simpa [← hW₀_eq] using hh.1)⟩

end GrassmannianYangyang.Provider
