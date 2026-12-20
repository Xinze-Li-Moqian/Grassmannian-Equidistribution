module

public import Grassmannian.Geometry.Surface.CircleAction
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Grassmannian.Analysis.Fourier.FiberAverage
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.SmoothDensity

/-!
# Liouville density in a smooth angular chart

The normalized measure is the product of normalized area and angular Haar
probability in the local frame. The branch can be centred at any angle.
The branch calculation follows the angular integral in `Analysis/Fourier`,
with smooth frames throughout.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Real Set TauCeti
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surface.AngularFrame

open Microlocal UnitTangent

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  (c : AngularFrame o ∞) (e : (B × ℝ) ≃L[ℝ] E)

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)

private def baseSet : Set B :=
  (chartAt B c.center).target ∩ (chartAt B c.center).symm ⁻¹' c.U

private theorem open_baseSet : IsOpen c.baseSet :=
  (chartAt B c.center).symm.continuousOn.isOpen_inter_preimage
    (chartAt B c.center).open_target c.isOpen

private theorem pair_mem {x : B} {t : ℝ} :
    e (x, t) ∈ c.target e ↔ x ∈ c.baseSet ∧ t ∈ Ioo (c.δ - π/2) (c.δ + π/2) := by
  simp only [target, mem_ofPred_eq, baseCoord_apply, angleCoord_apply, baseSet, mem_Ioo]
  constructor
  · rintro ⟨h, k, a, b⟩
    exact ⟨⟨h, k⟩, by linarith, by linarith⟩
  · rintro ⟨⟨h, k⟩, a, b⟩
    exact ⟨h, k, by linarith, by linarith⟩

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [Fact (finrank ℝ B = 2)]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]

private theorem angular_integral {x : B} (hx : x ∈ c.baseSet)
    {F : SM → ℂ} (hf : Continuous F) (hs : tsupport F ⊆ c.source) :
    (∫ z, F z ∂(angularLaw (I := IB) (M := M) ((chartAt B c.center).symm x) : Measure SM)) =
      (2 * π)⁻¹ • ∫ t in Ioo (c.δ - π/2) (c.δ + π/2), F ((c.chart e).symm (e (x, t))) := by
  -- Undo the central rotation even when angle zero is outside the branch.
  let z : SM := turn o (-c.δ : ℝ) ((c.chart e).symm (e (x, c.δ)))
  have hcenter : e (x, c.δ) ∈ c.target e :=
    (c.pair_mem e).2 ⟨hx, by linarith [pi_pos], by linarith [pi_pos]⟩
  have hval (t : ℝ) : (turn o t z).val = c.decode e (e (x, t)) := by
    dsimp only [z]
    rw [← turn_add, ← AddCircle.coe_add, turn_coe,
      show (c.chart e).symm (e (x,c.δ)) = (⟨_, c.decode_unit e hcenter⟩ : SM) from
        Subtype.ext (c.chart_symm_val e hcenter), ← c.decode_rotate e hcenter]
    congr 1
    apply e.symm.injective
    rw [map_add, map_smul, e.symm_apply_apply, e.symm_apply_apply]
    ext <;> simp
  have hp : z.val.proj = (chartAt B c.center).symm x := by
    have h := hval 0
    rw [AddCircle.coe_zero, turn_zero] at h
    rw [h]
    simp [decode]
  have hturn : Continuous (fun t : Θ ↦ turn o t z) :=
    (continuous_turn o).comp (continuous_id.prodMk continuous_const)
  rw [← hp, ← map_turn_haar o z, integral_map hturn.measurable.aemeasurable
    hf.aestronglyMeasurable, AddCircle.integral_haarAddCircle,
    ← AddCircle.integral_preimage (2 * π) (c.δ - π/2)]
  congr 1
  have sub : Ioo (c.δ - π/2) (c.δ + π/2) ⊆ Ioc (c.δ - π/2) (c.δ - π/2 + 2*π) :=
    fun t h ↦ ⟨h.1, by linarith [h.2, pi_pos]⟩
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero measurableSet_Ioc sub]
  · apply setIntegral_congr_fun measurableSet_Ioo
    intro t ht
    have hw := (c.pair_mem e).2 ⟨hx, ht⟩
    exact congrArg F (Subtype.ext ((hval t).trans (c.chart_symm_val e hw).symm))
  · rintro t ⟨ht, hn⟩
    apply image_eq_zero_of_notMem_tsupport
    intro h
    have hsrc : turn o (t : Θ) z ∈ c.source := hs h
    have hc := hsrc.2
    rw [hval t] at hc
    have heq : c.decode e (e (x, t)) =
        TotalSpace.mk' B ((chartAt B c.center).symm x)
          (direction c.s ((chartAt B c.center).symm x) t) := by
      unfold decode
      exact congrArg₂ (fun y s ↦ TotalSpace.mk' B ((chartAt B c.center).symm y)
        (direction c.s ((chartAt B c.center).symm y) s))
        (baseCoord_apply e x t) (angleCoord_apply e x t)
    rw [heq] at hc
    change 0 < inner ℝ (direction c.s ((chartAt B c.center).symm x) c.δ)
      (direction c.s ((chartAt B c.center).symm x) t) at hc
    rw [(inner_direction (c.ortho _ hx.2) c.δ t).1] at hc
    have hl : c.δ + π/2 ≤ t := le_of_not_gt fun h' ↦ hn ⟨ht.1, h'⟩
    exact hc.not_ge (cos_nonpos_of_pi_div_two_le_of_le (by linarith) (by linarith [ht.2]))

variable [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)]
  [BorelSpace (UnitTangent 𝓘(ℝ, B) M)] in
private theorem integrable_chart_weight {F : SM → ℂ} (hf : Continuous F) (hk : HasCompactSupport F)
    (hs : tsupport F ⊆ c.source) {ρ : E → ℝ} (hr : ContinuousOn ρ (c.target e)) :
    IntegrableOn (fun w ↦ (ρ w : ℂ) * F ((c.chart e).symm w)) (c.target e) := by
  let a := c.chart e
  have ha : ContinuousOn (fun w ↦ (ρ w : ℂ) * F (a.symm w)) (c.target e) :=
    hr.ofReal.mul (hf.comp_continuousOn a.continuousOn_symm)
  have hc : IsCompact (a '' tsupport F) := hk.image_of_continuousOn (a.continuousOn.mono hs)
  have hi := (ha.mono (show a '' tsupport F ⊆ c.target e from
    image_subset_iff.mpr fun _ hx ↦ a.map_source (hs hx))).integrableOn_compact (μ := volume) hc
  apply IntegrableOn.of_inter_support (c.open_target e).measurableSet
  apply hi.mono_set
  rintro w ⟨hw, hn⟩
  refine ⟨a.symm w, subset_tsupport F ?_, a.right_inv hw⟩
  exact right_ne_zero_of_mul (show (ρ w : ℂ) * F (a.symm w) ≠ 0 from hn)

private theorem weighted_integral [MeasurableSpace B] [BorelSpace B]
    (he : MeasurePreserving e volume volume)
    {F : SM → ℂ} (hf : Continuous F) (hk : HasCompactSupport F)
    (hs : tsupport F ⊆ c.source) {ρ : B → ℝ} (hr : ContinuousOn ρ c.baseSet) :
    (∫ x in c.baseSet, (ρ x : ℂ) *
      ∫ z, F z ∂(angularLaw (I := IB) (M := M) ((chartAt B c.center).symm x) : Measure SM)) =
    ∫ w in c.target e, (↑(ρ (baseCoord e w) * (2 * π)⁻¹) : ℂ) * F ((c.chart e).symm w) := by
  let D (w : E) := ρ (baseCoord e w) * (2 * π)⁻¹
  let G (w : E) := (D w : ℂ) * F ((c.chart e).symm w)
  have hd : ContinuousOn D (c.target e) := (hr.comp (baseCoord e).continuous.continuousOn
    (show MapsTo (baseCoord e) (c.target e) c.baseSet from fun _ hw ↦ ⟨hw.1, hw.2.1⟩)).mul continuousOn_const
  have ht : e ⁻¹' (c.target e) = c.baseSet ×ˢ Ioo (c.δ - π/2) (c.δ + π/2) :=
    Set.ext fun _ ↦ c.pair_mem e
  have hm := e.toHomeomorph.measurableEmbedding
  have hi : IntegrableOn (G ∘ e) (e ⁻¹' (c.target e)) volume :=
    (he.integrableOn_comp_preimage hm).mpr (c.integrable_chart_weight e hf hk hs hd)
  rw [Measure.volume_eq_prod, ht] at hi
  rw [← he.setIntegral_preimage_emb hm G, Measure.volume_eq_prod, ht,
    setIntegral_prod (fun x ↦ G (e x)) hi]
  apply setIntegral_congr_fun c.open_baseSet.measurableSet
  intro x hx
  simp only [c.angular_integral e hx hf hs, G, D, baseCoord_apply, Complex.ofReal_mul, mul_assoc,
    integral_const_mul, Complex.real_smul]

end Grassmannian.Surface.AngularFrame

namespace Grassmannian.Surfaces

open Grassmannian.Surface Grassmannian.Microlocal

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)

/-- The density of normalized Liouville probability in smooth angular coordinates
is smooth and strictly positive. -/
theorem smooth_liouville_chart [MeasurableSpace B] [BorelSpace B] :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ c : AngularFrame o ∞, ∃ ρ : E → ℝ, ContDiffOn ℝ ∞ ρ (c.target L) ∧
      (∀ w ∈ c.target L, 0 < ρ w) ∧
      (((liouville g).toMeasure).restrict c.source).map (c.chart L) =
        (volume.restrict (c.target L)).withDensity (fun w ↦ ENNReal.ofReal (ρ w)) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : MeasurableSpace (Grassmannian.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  let : BorelSpace (Grassmannian.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  intro c
  have harea : HasSmoothPositiveDensity B (area g).toMeasure := by
    have := g.continuous_metric
    exact hasSmoothPositiveDensity_riemannianVolume
  obtain ⟨ρ, hr, hp, hi⟩ := hasSmoothPositiveDensity_iff.mp harea (chartAt B c.center)
    (IsManifold.chart_mem_maximalAtlas c.center)
  let A := (g.area : Measure M).real univ
  have hA : 0 < A := by
    have := g.area_open_pos
    exact ENNReal.toReal_pos (isOpen_univ.measure_ne_zero _ univ_nonempty) (measure_ne_top _ _)
  let density (w : E) := A⁻¹ * (ρ (baseCoord L w) * (2 * π)⁻¹)
  have hbase : MapsTo (baseCoord L) (c.target L) (chartAt B c.center).target :=
    fun _ hw ↦ hw.1
  have hD : ContDiffOn ℝ ∞ density (c.target L) :=
    contDiffOn_const.mul ((hr.comp (baseCoord L).contDiff.contDiffOn hbase).mul contDiffOn_const)
  have hpD (w : E) (hw : w ∈ c.target L) : 0 < density w := by
    have := hp _ hw.1
    unfold density
    positivity
  refine ⟨density, hD, hpD, ?_⟩
  apply TauCeti.map_restrict_source_eq_withDensity_of_forall_integral_eq
    (e := c.chart L) hD.continuousOn (fun w hw ↦ (hpD w hw).le)
  intro F hf hk hs
  let H (x : M) := ∫ z, F z ∂(g.angular x : Measure g.Sphere)
  have hH : tsupport H ⊆ c.U := by
    intro x hx
    obtain ⟨z, hz, rfl⟩ := Grassmannian.SmoothMetric.tsupport_angular_integral g F hx
    exact (hs hz).1
  rw [Grassmannian.SmoothMetric.liouville_complex_integral g hf,
    hi H (Grassmannian.SmoothMetric.continuous_angular_integral g hf)
      (HasCompactSupport.of_compactSpace _) (hH.trans c.sub)]
  rw [setIntegral_eq_of_subset_of_forall_sdiff_eq_zero
    (chartAt B c.center).open_target.measurableSet (show c.baseSet ⊆ _ from inter_subset_left)]
  · have he : MeasurePreserving L volume volume := WithLp.volume_preserving_toLp _ _
    have hb := c.weighted_integral L he hf hk hs (hr.continuousOn.mono inter_subset_left)
    erw [hb]
    rw [← integral_smul]
    apply setIntegral_congr_fun (c.open_target L).measurableSet
    intro w _
    simp only [density, A, Complex.ofReal_mul, Complex.real_smul, mul_assoc]
  · rintro x ⟨hx, hn⟩
    rw [image_eq_zero_of_notMem_tsupport (fun h ↦ hn ⟨hx, hH h⟩), mul_zero]

end Grassmannian.Surfaces
