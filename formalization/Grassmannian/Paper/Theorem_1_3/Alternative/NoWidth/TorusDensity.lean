module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.TorusRank
public import Grassmannian.MeasureTheory.Probability.Borel
public import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Volume
public import Mathlib.MeasureTheory.Function.Jacobian
public import Mathlib.Analysis.Fourier.AddCircle
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
public import Mathlib.MeasureTheory.Measure.Haar.Unique
public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.FDeriv
public import Mathlib.Geometry.Manifold.MFDeriv.NormedSpace

@[expose] public noncomputable section

open Bundle Filter Set Module TauCeti MeasureTheory TopologicalSpace
open scoped ContDiff Manifold Topology NNReal ENNReal

namespace Grassmannian.Surfaces.Alternative.Torus

local notation "P" => ℝ × ℝ
local notation "IP" => 𝓘(ℝ, P)
local notation "Θ" => AddCircle (1 : ℝ) × AddCircle (1 : ℝ)

/-- The law of two independent flat angles, of total mass one. -/
def angleLaw : Measure Θ :=
  (@AddCircle.haarAddCircle (1 : ℝ) _).prod (@AddCircle.haarAddCircle (1 : ℝ) _)

local instance : (volume : Measure P).IsAddHaarMeasure := by
  rw [Measure.volume_eq_prod ℝ ℝ]
  infer_instance

def angleChart (θ : Θ) (y : P) : Θ := θ + ((y.1 : AddCircle (1 : ℝ)), (y.2 : AddCircle (1 : ℝ)))

theorem continuous_angleChart (θ : Θ) : Continuous (angleChart θ) := by
  exact continuous_const.add ((AddCircle.continuous_mk' (1 : ℝ)).comp continuous_fst |>.prodMk
    ((AddCircle.continuous_mk' (1 : ℝ)).comp continuous_snd))

/-- In angle coordinates the normalized Haar law is the pushforward of
ordinary area on a fundamental square centered at the chosen angle. -/
private theorem angleChart_preserving (θ : Θ) :
    ∃ D ∈ 𝓝 (0 : P), MeasurePreserving (angleChart θ) (volume.restrict D) angleLaw := by
  let I := Ioc (-1/2 : ℝ) (-1/2 + 1)
  have hI : I ∈ 𝓝 (0 : ℝ) := Ioc_mem_nhds (by norm_num) (by norm_num)
  refine ⟨I ×ˢ I, prod_mem_nhds hI hI, ?_⟩
  let H := @AddCircle.haarAddCircle (1 : ℝ) _
  have hm : MeasurePreserving ((↑) : ℝ → AddCircle (1 : ℝ)) (volume.restrict I) H := by
    have he : (volume : Measure (AddCircle (1 : ℝ))) = H := by
      rw [AddCircle.volume_eq_smul_haarAddCircle, ENNReal.ofReal_one, one_smul]
    rw [← he]
    exact AddCircle.measurePreserving_mk 1 (-1/2)
  have hp := ((measurePreserving_add_left H θ.1).comp hm).prod
    ((measurePreserving_add_left H θ.2).comp hm)
  rw [Measure.prod_restrict, ← Measure.volume_eq_prod] at hp
  exact hp

/-- An arbitrarily large fixed multiplicative factor is dominated by the
contraction of area on a sufficiently small compact set at a singular
point. No injectivity assumption on the map is made. -/
theorem singular_shrink {f : P → P} (hf : ContDiffAt ℝ 1 f 0)
    (hcrit : ¬ Function.Injective (fderiv ℝ f 0)) (K : ℝ≥0)
    {U : Set P} (hU : U ∈ 𝓝 0) :
    ∃ s : Set P, IsCompact s ∧ s ⊆ U ∧ (K : ℝ≥0∞) * volume (f '' s) < volume s := by
  let A := fderiv ℝ f 0
  have hd : A.det = 0 := by
    by_contra h
    have hunit : IsUnit (LinearMap.det A.toLinearMap) := isUnit_iff_ne_zero.mpr h
    exact hcrit (LinearMap.ker_eq_bot.mp ((LinearMap.isUnit_iff_ker_eq_bot _).mp
      ((LinearMap.isUnit_iff_isUnit_det _).mpr hunit)))
  let m : ℝ≥0 := (K + 1)⁻¹
  have hm : 0 < m := inv_pos.mpr (by positivity)
  have hless : K * m < 1 := by
    rw [show m = (K + 1)⁻¹ from rfl, ← div_eq_mul_inv, div_lt_one (by positivity)]
    exact lt_add_one _
  have hdet : ENNReal.ofReal |A.det| < m := by
    simpa only [hd, abs_zero, ENNReal.ofReal_zero] using ENNReal.coe_pos.mpr hm
  obtain ⟨δ, hδ, hpos⟩ := ((addHaar_image_le_mul_of_det_lt volume A hdet).and
    self_mem_nhdsWithin).exists
  have hs : HasStrictFDerivAt f A 0 :=
    hf.hasStrictFDerivAt (hf.differentiableAt (by simp)).hasFDerivAt (by simp)
  obtain ⟨V, hV, happ⟩ := hs.approximates_deriv_on_nhds (Or.inr (show 0 < δ from hpos))
  obtain ⟨r, hr, hrsub⟩ := Metric.nhds_basis_closedBall.mem_iff.mp (inter_mem hU hV)
  let s := Metric.closedBall (0 : P) r
  have hK : IsCompact s := isCompact_closedBall _ _
  have hp : 0 < volume s := volume.measure_pos_of_mem_nhds (Metric.closedBall_mem_nhds _ hr)
  refine ⟨s, hK, hrsub.trans inter_subset_left, ?_⟩
  calc
    (K : ℝ≥0∞) * volume (f '' s)
      ≤ K * ((m : ℝ≥0∞) * volume s) :=
          mul_le_mul_right (hδ s f (happ.mono_set (hrsub.trans inter_subset_right))) _
    _ < volume s := by
      have h := ENNReal.mul_lt_mul_right hp.ne' hK.measure_ne_top (ENNReal.coe_lt_coe.mpr hless)
      simpa only [ENNReal.coe_mul, ENNReal.coe_one, mul_one, one_mul, mul_assoc, mul_comm, mul_left_comm] using h

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]

local notation "IB" => 𝓘(ℝ, B)

omit [FiniteDimensional ℝ B] in
/-- A linear identification with the angle plane changes a Haar measure
by a fixed finite factor, with no normalization condition on the basis. -/
private theorem haar_chart_factor [MeasurableSpace B] [BorelSpace B]
    (e : B ≃L[ℝ] P) (μ : Measure B) [μ.IsAddHaarMeasure] :
    ∃ k : ℝ≥0, ∀ s : Set B, IsCompact s → μ s = (k : ℝ≥0∞) * volume (e '' s) := by
  let k := Measure.addHaarScalarFactor (μ.map e) volume
  have he : μ.map e = (k : ℝ≥0∞) • (volume : Measure P) := by
    rw [Measure.coe_nnreal_smul]
    exact Measure.isAddLeftInvariant_eq_smul _ _
  refine ⟨k, fun s hs ↦ ?_⟩
  have h := DFunLike.congr_fun he (e '' s)
  rw [Measure.map_apply e.continuous.measurable (hs.image e.continuous).measurableSet,
    Set.preimage_image_eq _ e.injective, smul_apply, smul_eq_mul] at h
  exact h

/-- A local upper bound for the normalized Riemannian area in arbitrary
linear coordinates on the preferred chart. -/
theorem chart_area_bound (g : SmoothMetric B M) (p : M) (e : B ≃L[ℝ] P) :
    ∃ (K : ℝ≥0) (W : Set M), W ∈ 𝓝 p ∧
      ∀ s : Set M, s ⊆ W → IsCompact s →
        g.areaProbability.toMeasure s ≤ (K : ℝ≥0∞) * volume ((e ∘ extChartAt IB p) '' s) := by
  let _ : MeasurableSpace B := borel B
  let _ : BorelSpace B := ⟨rfl⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let c := extChartAt IB p
  let μ := (Module.finBasis ℝ B).addHaar
  let ρ := fun y ↦ chartVolumeDensity (I := IB) p (c.symm y)
  let L := (ρ (c p) + 1).toNNReal
  let m := g.area.mass⁻¹
  obtain ⟨k, hk⟩ := haar_chart_factor e μ
  have hd : ContinuousAt ρ (c p) :=
    (continuousOn_chartVolumeDensity_extChartAt_symm (I := IB) p).continuousAt
      (extChartAt_target_mem_nhds p)
  have hc : ContinuousAt c p := (contMDiffAt_extChartAt (I := IB) (n := 1)).continuousAt
  let W := (chartAt B p).source ∩ {y | ρ (c y) < ρ (c p) + 1}
  have hw : W ∈ 𝓝 p := inter_mem ((chartAt B p).open_source.mem_nhds (mem_chart_source B p))
    ((hd.comp hc).eventually (gt_mem_nhds (lt_add_one _)))
  refine ⟨m * L * k, W, hw, ?_⟩
  intro s hsub hcomp
  have hs : s ⊆ (chartAt B p).source := hsub.trans inter_subset_left
  have hcs : IsCompact (c '' s) :=
    hcomp.image_of_continuousOn ((continuousOn_extChartAt (I := IB) p).mono
      (by simpa only [extChartAt_source] using hs))
  have hmeas : (g.area : Measure M) s ≤ (L : ℝ≥0∞) * μ (c '' s) := by
    change riemannianVolume IB M s ≤ _
    rw [riemannianVolume_apply_eq_setLIntegral_of_subset hs hcomp.measurableSet,
      ← setLIntegral_const]
    refine setLIntegral_mono measurable_const ?_
    rintro _ ⟨x, hx, rfl⟩
    exact ENNReal.ofReal_le_ofReal (show ρ (c x) ≤ ρ (c p) + 1 from (hsub hx).2.le)
  rw [SmoothMetric.areaProbability, FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
    ← Measure.coe_nnreal_smul, smul_apply, smul_eq_mul]
  calc
    (m : ℝ≥0∞) * (g.area : Measure M) s ≤ m * ((L : ℝ≥0∞) * μ (c '' s)) :=
      mul_le_mul_right hmeas _
    _ = _ := by
      rw [hk _ hcs, Set.image_comp]
      simp only [c, ENNReal.coe_mul, mul_assoc]

omit [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M] in
theorem continuous_of_angleChart {Q : Θ → M}
    (h : ∀ θ, ContinuousAt (Q ∘ angleChart θ) 0) : Continuous Q := by
  refine continuous_iff_continuousAt.mpr fun θ ↦ ?_
  have he : angleChart θ 0 = θ := by simp [angleChart]
  have hq : IsOpenMap ((↑) : ℝ → AddCircle (1 : ℝ)) := QuotientAddGroup.isOpenMap_coe
  have ho : IsOpenMap (angleChart θ) := (isOpenMap_add_left θ).comp (hq.prodMap hq)
  have hu : ContinuousAt Q (angleChart θ 0) := by
    intro S hS
    apply ho.nhds_le 0
    exact (h θ).preimage_mem_nhds hS
  rwa [he] at hu

variable [Fact (finrank ℝ B = 2)]

/-- A compact witness for failure of any proposed density bound. Its
image can be taken inside any prescribed neighborhood of the critical
value. Only C¹ regularity at the chosen angle is used. -/
theorem critical_compact_witness (g : SmoothMetric B M) (Q : Θ → M) (hQ : Continuous Q)
    (θ : Θ) (hc : ContMDiffAt IP IB 1 (Q ∘ angleChart θ) 0)
    (hcrit : ¬ Function.Injective (mfderiv IP IB (Q ∘ angleChart θ) 0))
    (C : ℝ≥0) {V : Set M} (hV : V ∈ 𝓝 (Q θ)) :
    ∃ S : Set M, IsCompact S ∧ S ⊆ V ∧
      (C : ℝ≥0∞) * g.areaProbability.toMeasure S < Measure.map Q angleLaw S := by
  let F := Q ∘ angleChart θ
  have hF : Continuous F := hQ.comp (continuous_angleChart θ)
  have he : F 0 = Q θ := by change Q (θ + wrap 0) = Q θ; rw [wrap_zero, add_zero]
  have hdim : finrank ℝ B = finrank ℝ P := by
    rw [Fact.out (p := finrank ℝ B = 2), Module.finrank_prod]
    simp
  let e := ContinuousLinearEquiv.ofFinrankEq hdim
  let χ := extChartAt IB (F 0)
  let f := (e ∘ χ) ∘ F
  have hd : ContDiffAt ℝ 1 (χ ∘ F) 0 :=
    ((contMDiffAt_extChartAt (I := IB) (x := F 0) (n := 1)).comp 0 hc).contDiffAt
  have hf : ContDiffAt ℝ 1 f 0 := e.contDiff.contDiffAt.comp 0 hd
  have hn : ¬ Function.Injective (fderiv ℝ f 0) := by
    intro hi
    have h := (chart_injective_iff (hc.mdifferentiableAt (by simp))).not.mp hcrit
    apply h
    have hi' : Function.Injective (fderiv ℝ (e ∘ (χ ∘ F)) 0) := hi
    rw [fderiv_comp 0 e.differentiableAt (hd.differentiableAt (by simp))] at hi'
    exact Function.Injective.of_comp hi'
  obtain ⟨K, W, hW, harea⟩ := chart_area_bound g (F 0) e
  obtain ⟨D, hD, hvol⟩ := angleChart_preserving θ
  have hVU : W ∩ V ∈ 𝓝 (F 0) := inter_mem hW (by rw [he]; exact hV)
  obtain ⟨s, hs, hsub, hsmall⟩ := singular_shrink hf hn (C * K)
    (inter_mem hD (hF.continuousAt.preimage_mem_nhds hVU))
  let S := F '' s
  have hcomp : IsCompact S := hs.image hF
  have hsub' : S ⊆ W ∩ V := image_subset_iff.mpr (hsub.trans inter_subset_right)
  refine ⟨S, hcomp, hsub'.trans inter_subset_right, ?_⟩
  have hle : volume s ≤ Measure.map Q angleLaw S := by
    rw [Measure.map_apply hQ.measurable hcomp.measurableSet,
      ← hvol.measure_preimage (hcomp.measurableSet.preimage hQ.measurable).nullMeasurableSet,
      Measure.restrict_apply (hvol.measurable (hcomp.measurableSet.preimage hQ.measurable))]
    exact measure_mono (fun y hy ↦ ⟨⟨y, hy, rfl⟩, (hsub hy).1⟩)
  refine lt_of_lt_of_le (lt_of_le_of_lt
    (mul_le_mul_right (harea S (hsub'.trans inter_subset_left) hcomp) (C : ℝ≥0∞)) ?_) hle
  rw [← mul_assoc, ← ENNReal.coe_mul, show S = F '' s from rfl, ← Set.image_comp]
  exact hsmall

/-- A bounded density would forbid every critical point of a smooth
two-dimensional torus projection. -/
theorem no_bounded_density_at (g : SmoothMetric B M) (Q : Θ → M) (hQ : Continuous Q)
    (θ : Θ) (hc : ContMDiffAt IP IB 1 (Q ∘ angleChart θ) 0)
    (hcrit : ¬ Function.Injective (mfderiv IP IB (Q ∘ angleChart θ) 0)) :
    ¬ ∃ C : ℝ≥0, Measure.map Q angleLaw ≤ (C : ℝ≥0∞) • g.areaProbability.toMeasure := by
  rintro ⟨C, hC⟩
  obtain ⟨S, _, _, hS⟩ := critical_compact_witness g Q hQ θ hc hcrit C univ_mem
  exact hS.not_ge (hC S)

end Grassmannian.Surfaces.Alternative.Torus
