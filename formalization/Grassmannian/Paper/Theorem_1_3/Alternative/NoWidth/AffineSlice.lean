module

public import Mathlib.Analysis.Calculus.ContDiff.RCLike
public import Grassmannian.Dynamics.Contact.Band.Basic
public import Grassmannian.Dynamics.Flow.DiscreteDrift
public import Grassmannian.MeasureTheory.Disintegration.Submersion
public import Grassmannian.MeasureTheory.Probability.Borel
public import TauCeti.Geometry.Manifold.VectorBundle.UnitSection
public import Mathlib.Geometry.Manifold.SmoothApprox
public import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
public import Mathlib.Analysis.SpecialFunctions.Integrals.Basic

/-!
# Projecting an action-angle band

The full band projects by a submersion. Its compact subbands therefore
project to bounded densities with respect to Riemannian area. Affine slice
means identify the central slice with the average of the band.
-/

open Bundle Filter MeasureTheory Module Set TopologicalSpace TauCeti
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric
    ENNReal NNReal

@[expose] public noncomputable section

namespace Grassmannian.NoWidth

open DiscreteDrift (phaseLaw)

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

section Area
attribute [local instance] extChartAtMeasurableSpaceE extChartAtBorelSpaceE

omit [T2Space M] [SecondCountableTopology M] [ConnectedSpace M] in
private theorem chart_bound (g : SmoothMetric B M) (z : M) :
    ∃ V ∈ 𝓝 z, ∃ C : ℝ≥0, ∀ S : Set M, MeasurableSet S →
      MeasurableSet ((extChartAt IB z) '' (S ∩ V)) ∧
      (finBasis ℝ B).addHaar ((extChartAt IB z) '' (S ∩ V)) ≤
        (C : ℝ≥0∞) * g.area.toMeasure S := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let := g.continuous_metric
  let ρ := chartVolumeDensity (I := IB) z
  have hz := FiberBundle.mem_baseSet_trivializationAt' (E := TangentSpace IB) (F := B) z
  have hpos : 0 < ρ z := chartVolumeDensity_pos z hz
  have hc : ContinuousAt ρ z :=
    (contMDiffOn_chartVolumeDensity (I := IB) (n := ∞) z).continuousOn.continuousAt
       ((trivializationAt B (TangentSpace IB) z).open_baseSet.mem_nhds hz)
  have hw : ∀ᶠ x in 𝓝 z, ρ z / 2 < ρ x := hc.eventually_const_lt (half_lt_self hpos)
  obtain ⟨V, hV, ho, hv⟩ :=
    mem_nhds_iff.mp (inter_mem (chart_source_mem_nhds B z) hw)
  let a : ℝ≥0 := ⟨ρ z / 2, (half_pos hpos).le⟩
  have ha : a ≠ 0 := ne_of_gt (show (0 : ℝ) < ↑a from half_pos hpos)
  refine ⟨V, ho.mem_nhds hv, a⁻¹, fun S hS ↦ ?_⟩
  have hs : S ∩ V ⊆ (chartAt B z).source := fun x hx ↦ (hV hx.2).1
  have hs' : S ∩ V ⊆ (extChartAt IB z).source := by rwa [extChartAt_source]
  have hm := (hS.inter ho.measurableSet).image_extChartAt z hs'
  refine ⟨hm, ?_⟩
  have low : (a : ℝ≥0∞) * (finBasis ℝ B).addHaar ((extChartAt IB z) '' (S ∩ V)) ≤
      g.area.toMeasure S := by
    refine le_trans ?_ (measure_mono (μ := g.area.toMeasure) (inter_subset_left (s := S) (t := V)))
    change _ ≤ riemannianVolume IB M (S ∩ V)
    rw [riemannianVolume_apply_eq_setLIntegral_of_subset hs (hS.inter ho.measurableSet),
      ← setLIntegral_const]
    apply setLIntegral_mono' hm
    rintro _ ⟨x, hx, rfl⟩
    rw [(extChartAt IB z).left_inv (hs' hx), ← ENNReal.ofReal_coe_nnreal]
    exact ENNReal.ofReal_le_ofReal (hV hx.2).2.le
  have hh := mul_le_mul_right low (↑a⁻¹ : ℝ≥0∞)
  rwa [← mul_assoc, ← ENNReal.coe_mul, inv_mul_cancel₀ ha, ENNReal.coe_one, one_mul] at hh

end Area

section Chart

variable {g : SmoothMetric B M} {F : Space → g.Sphere}

omit [CompactSpace M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M] in
/-- A unit section through the marked vector, composed with the inverse
chart, is a local right inverse of the projection of the band. -/
theorem LocalChart.base_section (h : LocalChart g F) :
    ∃ r : M → Space, ContMDiffAt IB 𝓘(ℝ,Space) ∞ r (g.base (F 0)) ∧
      r (g.base (F 0)) = 0 ∧ ∀ᶠ z in 𝓝 (g.base (F 0)), g.base (F (r z)) = z := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨-, b, hb, hbF, hFb⟩ := h
  obtain ⟨u, hu, hu₀, V, hV, hx, hv⟩ :=
    TauCeti.VectorBundle.exists_contMDiff_section_eq_and_norm_eq_one IB B
       (E := fun x : M ↦ TangentSpace IB x) (v := (F 0).val.snd) (F 0).property
  let σ : M → TM := fun y ↦ TotalSpace.mk' B y (u y)
  have hσ : σ (g.base (F 0)) = (F 0).val := by
    change TotalSpace.mk' B (F 0).val.proj (u (F 0).val.proj) = (F 0).val
    rw [hu₀]
  refine ⟨b ∘ σ, hb.comp_of_eq (hu _) hσ, ?_, ?_⟩
  · rw [Function.comp_apply, hσ]
    exact hbF.self_of_nhds
  have ht : Tendsto σ (𝓝 (g.base (F 0))) (𝓝 (F 0).val) := by
    rw [← hσ]; exact hu.continuous.continuousAt
  rw [show 𝓝 (F 0) = comap Subtype.val (𝓝 (F 0).val) from nhds_subtype {v : TM | ‖v.snd‖ = 1} (F 0)] at hFb
  obtain ⟨W, hW, hw⟩ := hFb
  filter_upwards [hV.mem_nhds hx, ht hW] with y hy hy'
  let v : g.Sphere := ⟨σ y, hv y hy⟩
  have he : F (b (σ y)) = v := hw (a := v) hy'
  rw [Function.comp_apply, he]
  rfl

omit [CompactSpace M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M] [T2Space M] [FiniteDimensional ℝ B] in
theorem LocalChart.base_smooth (h : LocalChart g F) :
    ContMDiffAt 𝓘(ℝ,Space) IB ∞ (g.base ∘ F) 0 := by
  exact (Bundle.contMDiffAt_proj (TangentSpace IB)).comp 0 h.1

omit [CompactSpace M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M] [T2Space M] [FiniteDimensional ℝ B] in
private theorem strict_submersion {q : Space → M} {p : Space}
    (hq : ContMDiffAt 𝓘(ℝ,Space) IB ∞ q p)
    {r : M → Space} (hr : ContMDiffAt IB 𝓘(ℝ,Space) ∞ r (q p))
    (hrp : r (q p) = p) (hrq : ∀ᶠ z in 𝓝 (q p), q (r z) = z) :
    ∃ A : Space →L[ℝ] B, HasStrictFDerivAt (extChartAt IB (q p) ∘ q) A p ∧
      Function.Surjective A := by
  let e := extChartAt IB (q p)
  have hq' := contMDiffAt_iff_contDiffAt.mp ((contMDiffAt_extChartAt (I := IB)).comp p hq)
  have he : e (q p) ∈ e.target := e.map_source (mem_extChartAt_source _)
  have hei : ContMDiffAt 𝓘(ℝ,B) IB ∞ e.symm (e (q p)) :=
    (contMDiffOn_extChartAt_symm (I := IB) (x := q p)).contMDiffAt
      ((isOpen_extChartAt_target (I := IB) _).mem_nhds he)
  have he₀ : e.symm (e (q p)) = q p := e.left_inv (mem_extChartAt_source _)
  have hr' := contMDiffAt_iff_contDiffAt.mp (hr.comp_of_eq hei he₀)
  have heq : (e ∘ q) ∘ (r ∘ e.symm) =ᶠ[𝓝 (e (q p))] id := by
    have hh : Tendsto e.symm (𝓝 (e (q p))) (𝓝 (q p)) := by
      simpa only [he₀] using hei.continuousAt.tendsto
    filter_upwards [hh.eventually hrq, (isOpen_extChartAt_target (I := IB) _).mem_nhds he]
      with y hy hy'
    exact (congrArg e hy).trans (e.right_inv hy')
  have hsq := hq'.hasStrictFDerivAt_fderiv (by simp)
  have hsr := (hr'.differentiableAt (by simp)).hasFDerivAt
  refine ⟨_, hsq, fun v ↦ ⟨fderiv ℝ (r ∘ e.symm) (e (q p)) v, ?_⟩⟩
  have hq₂ : HasFDerivAt (e ∘ q) (fderiv ℝ (e ∘ q) p) ((r ∘ e.symm) (e (q p))) := by
    rw [Function.comp_apply, he₀, hrp]; exact hsq.hasFDerivAt
  have hchain := hq₂.comp (e (q p)) hsr
  have hh := hchain.unique ((hasFDerivAt_id _).congr_of_eventuallyEq heq)
  exact DFunLike.congr_fun hh v

end Chart

section Band
variable {g : SmoothMetric B M} (b : Band g)

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    [ConnectedSpace M]

/-- Continuity on each slice follows from the local lifted charts. -/
theorem Band.base_slice_continuous {i : ℝ} (hi : |i| < b.r) :
    Continuous (fun x ↦ g.base (b.F (x,i))) := by
  have ho : IsOpenMap wrap :=
    QuotientAddGroup.isOpenMap_coe.prodMap QuotientAddGroup.isOpenMap_coe
  have hc : Continuous wrap := DiscreteDrift.continuous_cover
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  let T := fun u ↦ x + wrap u
  have ht : map T (𝓝 (0 : Plane)) = 𝓝 x := by
    have hm := ((isOpenMap_add_left x).comp ho).map_nhds_eq
      (x := (0 : Plane)) (continuous_const.add hc).continuousAt
    simpa only [Function.comp_def, T, show wrap 0 = 0 from rfl, add_zero] using hm
  rw [ContinuousAt, ← ht, tendsto_map'_iff]
  have hh := (b.chart i hi x).base_smooth.continuousAt.comp
    (f := fun u : Plane ↦ (u, (0 : ℝ))) (x := (0 : Plane))
    (continuous_id.prodMk continuous_const).continuousAt
  simpa only [ContinuousAt, Function.comp_def, T, shift, add_zero,
    show wrap 0 = 0 from rfl] using hh

def lifted (p : Space) : M := g.base (b.F (wrap p.1,p.2))

private theorem lifted_translate (p v : Space) :
    lifted b (p + v) = g.base (b.F (shift (wrap p.1) p.2 v)) := by
  rfl

private theorem lifted_chart {p : Space} (hp : |p.2| < b.r) :
    ContMDiffAt 𝓘(ℝ,Space) IB ∞ (lifted b) p ∧
    ∃ A : Space →L[ℝ] B,
      HasStrictFDerivAt (extChartAt IB (lifted b p) ∘ lifted b) A p ∧
      Function.Surjective A := by
  let F := b.F ∘ shift (wrap p.1) p.2
  have hF : LocalChart g F := b.chart p.2 hp _
  have hz : g.base (F 0) = lifted b p := by
    simpa only [F, Function.comp_apply, add_zero] using (lifted_translate b p 0).symm
  have hq : ContMDiffAt 𝓘(ℝ, Space) IB ∞ (lifted b) p := by
    have hh := hF.base_smooth.comp_of_eq
      (f := fun x : Space ↦ x - p) (x := p)
      (contMDiffAt_iff_contDiffAt.mpr (contDiffAt_id.sub contDiffAt_const)) (sub_self p)
    refine hh.congr_of_eventuallyEq (Eventually.of_forall fun x ↦ ?_)
    change lifted b x = g.base (b.F (shift (wrap p.1) p.2 (x-p)))
    rw [← lifted_translate, add_sub_cancel]
  obtain ⟨r, hr, hzero, hrr⟩ := hF.base_section
  rw [hz] at hr hzero hrr
  refine ⟨hq, strict_submersion hq (r := fun z ↦ p + r z) ?_ ?_ ?_⟩
  · exact contMDiffAt_const.add hr
  · rw [hzero, add_zero]
  · filter_upwards [hrr] with z h
    rw [lifted_translate]
    exact h

end Band

private def closedBox (δ : ℝ) : Set Space :=
  (Icc (0 : ℝ) 1 ×ˢ Icc (0 : ℝ) 1) ×ˢ Icc (-δ) δ

private theorem closedBox_compact (δ : ℝ) : IsCompact (closedBox δ) :=
  (isCompact_Icc.prod isCompact_Icc).prod isCompact_Icc

variable {g : SmoothMetric B M} (b : Band g) {δ : ℝ}

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem lifted_cont (hd : δ < b.r) : ∀ p ∈ closedBox δ, ContinuousAt (lifted b) p :=
  fun _p hp ↦ (lifted_chart b ((abs_le.mpr hp.2).trans_lt hd)).1.continuousAt

omit [SecondCountableTopology M] [ConnectedSpace M] in
private theorem lifted_bound (hd : δ < b.r) :
    ∃ C : ℝ≥0, ∀ S : Set M, MeasurableSet S →
      volume (lifted b ⁻¹' S ∩ closedBox δ) ≤ (C : ℝ≥0∞) * g.area.toMeasure S := by
  let : MeasurableSpace B := borel B
  have : BorelSpace B := ⟨rfl⟩
  have : (volume : Measure Space).IsAddHaarMeasure := by
    rw [Measure.volume_eq_prod, Measure.volume_eq_prod ℝ ℝ]; infer_instance
  exact Submersion.compact_bound (volume : Measure Space) (finBasis ℝ B).addHaar g.area.toMeasure
    (closedBox_compact δ) (lifted_cont b hd) (fun z ↦ extChartAt IB z) (chart_bound g)
    (fun _p hp ↦ (lifted_chart b ((abs_le.mpr hp.2).trans_lt hd)).2)

section Affine
omit [ConnectedSpace M] in
private theorem smooth_ext {μ ν : Measure M} [IsFiniteMeasure μ] [IsFiniteMeasure ν]
    (h : ∀ f : Tests, (∫ x, f x ∂μ) = ∫ x, f x ∂ν) : μ = ν := by
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro ψ
  apply eq_of_forall_dist_le
  intro ε hε
  let m := μ.real univ + ν.real univ
  have hm : 0 ≤ m := add_nonneg measureReal_nonneg measureReal_nonneg
  let δ := ε / (m + 1)
  have hd : 0 < δ := div_pos hε (by positivity)
  obtain ⟨u, hu, -⟩ := ψ.continuous.exists_contMDiff_approx IB ⊤ continuous_const (fun _ ↦ hd)
  let f : Tests := ⟨u, u.contMDiff.of_le (by simp)⟩
  have he (σ : Measure M) [IsFiniteMeasure σ] :
      dist (∫ x, ψ x ∂σ) (∫ x, f x ∂σ) ≤ δ * σ.real univ := by
    have h₁ : Integrable (fun z ↦ ψ z) σ :=
      ψ.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have h₂ : Integrable (fun z ↦ f z) σ :=
      f.contMDiff.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    rw [dist_eq_norm, ← integral_sub h₁ h₂]
    exact norm_integral_le_of_norm_le_const (ae_of_all _ fun x ↦ by
      rw [← dist_eq_norm, dist_comm]; exact (hu x).le)
  have hm' : δ * m ≤ ε := by
    calc
      _ ≤ δ * (m + 1) := mul_le_mul_of_nonneg_left (by linarith) hd.le
      _ = ε := div_mul_cancel₀ ε (by positivity)
  have hν := he ν
  rw [← h f] at hν
  refine (dist_triangle_right _ _ _).trans ((add_le_add (he μ) hν).trans ?_)
  rw [← mul_add]; exact hm'

def tile := (Ioc (0 : ℝ) 1 ×ˢ Ioc (0 : ℝ) 1)
def liftBox (δ : ℝ) := tile ×ˢ Ioc (-δ) δ

private theorem tile_haar : MeasurePreserving wrap (volume.restrict tile) phaseLaw := by
  have h : MeasurePreserving (fun t : ℝ ↦ (t : AddCircle (1 : ℝ)))
      (volume.restrict (Ioc 0 1)) (@AddCircle.haarAddCircle (1 : ℝ) _) := by
    have hm := AddCircle.measurePreserving_mk (1 : ℝ) 0
    rw [zero_add, AddCircle.volume_eq_smul_haarAddCircle, ENNReal.ofReal_one, one_smul] at hm
    exact hm
  rw [tile, Measure.volume_eq_prod, ← Measure.prod_restrict]
  exact h.prod h

private theorem box_meas (δ : ℝ) : MeasurableSet (liftBox δ) :=
  (measurableSet_Ioc.prod measurableSet_Ioc).prod measurableSet_Ioc

private theorem box_subset (δ : ℝ) : liftBox δ ⊆ closedBox δ :=
  Set.prod_mono (Set.prod_mono Ioc_subset_Icc_self Ioc_subset_Icc_self) Ioc_subset_Icc_self

private instance (δ : ℝ) : IsFiniteMeasure (volume.restrict (liftBox δ)) := by
  constructor
  rw [Measure.restrict_apply_univ]
  exact (measure_mono (box_subset δ)).trans_lt (closedBox_compact δ).measure_lt_top

omit [ConnectedSpace M] [SecondCountableTopology M] in
private theorem lift_meas (hd : δ < b.r) :
    AEMeasurable (lifted b) (volume.restrict (liftBox δ)) :=
  (show ContinuousOn (lifted b) (liftBox δ) from
    fun x hx ↦ (lifted_cont b hd x (box_subset δ hx)).continuousWithinAt).aemeasurable (box_meas δ)

omit [ConnectedSpace M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
private theorem lift_integral (hd : δ < b.r) (hδ : 0 < δ) {f : M → ℝ} (hf : Continuous f)
    {a c : ℝ} (ha : ∀ i ∈ Icc (-δ) δ,
      (∫ x, f (g.base (b.F (x,i))) ∂phaseLaw) = a + i * c) :
    (∫ p in liftBox δ, f (lifted b p)) = 2 * δ * (∫ x, f (g.base (b.F (x,0))) ∂phaseLaw) := by
  have hi : IntegrableOn (fun p ↦ f (lifted b p)) (liftBox δ) volume := by
    have hc : ContinuousOn (fun p ↦ f (lifted b p)) (closedBox δ) :=
      fun p hp ↦ (hf.continuousAt.comp (lifted_cont b hd p hp)).continuousWithinAt
    exact (hc.integrableOn_compact (closedBox_compact δ)).mono_set (box_subset δ)
  have hv : volume.restrict (liftBox δ) =
      (volume.restrict tile).prod (volume.restrict (Ioc (-δ) δ)) := by
    rw [Measure.prod_restrict, ← Measure.volume_eq_prod]; rfl
  rw [IntegrableOn, hv] at hi
  rw [hv, integral_prod_symm _ hi, ha 0 ⟨neg_nonpos.mpr hδ.le, hδ.le⟩, zero_mul, add_zero]
  have hs : -δ ≤ δ := neg_le_self hδ.le
  calc
    _ = ∫ i in Ioc (-δ) δ, a + i * c := by
      apply setIntegral_congr_fun measurableSet_Ioc
      intro i hi
      have hi' := Ioc_subset_Icc_self hi
      have hfc : Continuous (fun x ↦ f (g.base (b.F (x,i)))) :=
        hf.comp (b.base_slice_continuous ((abs_le.mpr hi').trans_lt hd))
      have hm := hfc.aestronglyMeasurable (μ := (volume.restrict tile).map wrap)
      have hchange := integral_map tile_haar.measurable.aemeasurable hm
      rw [tile_haar.map_eq] at hchange
      exact hchange.symm.trans (ha _ hi')
    _ = 2 * δ * a := by
      rw [← intervalIntegral.integral_of_le hs, intervalIntegral.integral_add
        intervalIntegrable_const ((show Continuous (fun i : ℝ ↦ i * c) from continuous_id.mul continuous_const).intervalIntegrable _ _),
        intervalIntegral.integral_const, intervalIntegral.integral_mul_const, integral_id, smul_eq_mul]
      ring

omit [ConnectedSpace M] in
/-- The exact central-slice identity. The left side counts every sheet of a
lifted fundamental box, with no global injectivity assumption. -/
theorem Band.integrated_slice (hδ : 0 < δ) (hd : δ < b.r)
    (ha : ∀ f : Tests, ∃ a c : ℝ, ∀ i ∈ Icc (-δ) δ,
      (∫ x, f (g.base (b.F (x,i))) ∂phaseLaw) = a + i * c) :
    (volume.restrict (liftBox δ)).map (lifted b) =
      (2 * δ).toNNReal • phaseLaw.map (fun x ↦ g.base (b.F (x,0))) := by
  have h0 : |(0 : ℝ)| < b.r := by simpa only [abs_zero] using b.pos
  apply smooth_ext (B := B)
  intro f
  obtain ⟨a, c, hf⟩ := ha f
  have hc := f.contMDiff.continuous
  rw [integral_map (lift_meas b hd) hc.aestronglyMeasurable,
    integral_smul_nnreal_measure, integral_map (b.base_slice_continuous h0).aemeasurable
    hc.aestronglyMeasurable, NNReal.smul_def, Real.coe_toNNReal _ (by positivity), smul_eq_mul]
  exact lift_integral b hd hδ hc hf

/-- The two-dimensional Haar measure of the central torus projects to an
absolutely continuous measure of essentially bounded density. -/
theorem Band.center_density (hδ : 0 < δ) (hd : δ < b.r)
    (ha : ∀ f : Tests, ∃ a c : ℝ, ∀ i ∈ Icc (-δ) δ,
      (∫ x, f (g.base (b.F (x,i))) ∂phaseLaw) = a + i * c) :
    ∃ C : ℝ≥0, phaseLaw.map (fun x ↦ g.base (b.F (x,0))) ≤
      (C : ℝ≥0∞) • g.areaProbability.toMeasure := by
  obtain ⟨C, hC⟩ := lifted_bound b hd
  let d := (2 * δ).toNNReal
  have hpos : d ≠ 0 := ne_of_gt (Real.toNNReal_pos.mpr (by positivity))
  have hmass : g.area.mass ≠ 0 := g.area.mass_ne_zero_iff.mpr g.area_ne_zero
  have hbd : (volume.restrict (liftBox δ)).map (lifted b) ≤ C • g.area.toMeasure := by
    apply Measure.le_iff.mpr
    intro S hS
    rw [Measure.map_apply_of_aemeasurable (lift_meas b hd) hS,
       Measure.restrict_apply₀' (box_meas δ).nullMeasurableSet, smul_apply, ENNReal.smul_def,
       smul_eq_mul]
    exact (measure_mono (Set.inter_subset_inter_right _ (box_subset δ))).trans (hC S hS)
  rw [b.integrated_slice hδ hd ha] at hbd
  have hm : ∀ μ ν : Measure M, μ ≤ ν → d⁻¹ • μ ≤ d⁻¹ • ν := by
    intro μ ν h S
    rw [smul_apply, smul_apply, ENNReal.smul_def, ENNReal.smul_def, smul_eq_mul, smul_eq_mul]
    exact mul_le_mul_right (h S) _
  have hh := hm _ _ hbd
  rw [smul_smul, show d⁻¹ * (2*δ).toNNReal = 1 from inv_mul_cancel₀ hpos, one_smul, smul_smul] at hh
  refine ⟨d⁻¹ * C * g.area.mass, ?_⟩
  rw [SmoothMetric.areaProbability, FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
    Measure.coe_nnreal_smul, smul_smul, mul_assoc, mul_inv_cancel₀ hmass, mul_one]
  exact hh

end Affine

end Grassmannian.NoWidth
