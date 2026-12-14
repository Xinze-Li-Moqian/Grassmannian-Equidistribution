module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Polar
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import GrassmannianYangyang.Library.Angular.TangentFrames
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv
public import Mathlib.MeasureTheory.Function.AEEqOfLIntegral
public import Mathlib.MeasureTheory.Group.Measure
public import Mathlib.MeasureTheory.Measure.Haar.OfBasis
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Prod
public import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Volume
import GrassmannianEquidistribution.Paper.Definitions.Measures.Transport
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongMap.Regularity

/-!
# Local chart-angle formula for the unnormalized Liouville measure

Orientation-free local coordinate representation of `unnormalizedLiouville g` on a
chart domain carrying a smooth local orthonormal frame and a polar-angle half-chart,
together with smoothness of the local polar readout, covering-sheet lift equality,
base Gram-density comparison, crossing-section construction, and stationarity of
continuous flow-box pullback densities.
-/

@[expose] public noncomputable section

open Bundle Classical Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold RealInnerProductSpace Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open GrassmannianEquidistribution.Surface
open GrassmannianYangyang.Library.Angular

namespace GrassmannianYangyang.Library.Measures

universe u v

/-- The mass factor in the unnormalized Liouville law removes the normalization of
area and leaves the conditional angular probability unchanged. -/
theorem unnormalized_liouville_bind
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M] (g : SmoothMetric B M) :
    (unnormalizedLiouville g : Measure (UnitSphere g)) =
      (g.area : Measure M).bind (fun x ↦ (g.angular x : Measure (UnitSphere g))) := by
  let K (x : M) := (g.angular x : Measure (UnitSphere g))
  have hK : Measurable K := GrassmannianEquidistribution.measurable_conditional_law g.angular
  have harea : (g.area : Measure M) =
      (g.area.mass : ℝ≥0∞) • (g.areaProbability : Measure M) :=
    congrArg FiniteMeasure.toMeasure g.area.self_eq_mass_smul_normalize
  change (g.area.mass : ℝ≥0∞) • (g.areaProbability : Measure M).bind K = (g.area : Measure M).bind K
  ext S hS
  rw [smul_apply, Measure.bind_apply hS hK.aemeasurable,
    Measure.bind_apply hS hK.aemeasurable, harea, lintegral_smul_measure]

/-- Restricting the Liouville law to sphere vectors over a measurable base set
restricts only its area measure. -/
theorem unnormalized_liouville_restrict_base
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) {W : Set M} (hW : MeasurableSet W) :
    (unnormalizedLiouville g : Measure (UnitSphere g)).restrict (g.base ⁻¹' W) =
      ((g.area : Measure M).restrict W).bind (fun x ↦ (g.angular x : Measure (UnitSphere g))) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  let _ : BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  let K (x : M) := (g.angular x : Measure (UnitSphere g))
  have hK : Measurable K := GrassmannianEquidistribution.measurable_conditional_law g.angular
  have hbase (x : M) {V : Set M} (hV : MeasurableSet V) :
      K x (g.base ⁻¹' V) = Measure.dirac x V := by
    rw [← Measure.map_apply g.base.continuous.measurable hV]
    exact congrArg (fun μ : Measure M ↦ μ V)
      (GrassmannianEquidistribution.UnitTangent.angularLaw_projection (I := 𝓘(ℝ, B)) x)
  rw [unnormalized_liouville_bind]
  ext S hS
  rw [Measure.restrict_apply hS, Measure.bind_apply (hS.inter (g.base.continuous.measurable hW))
    hK.aemeasurable, Measure.bind_apply hS hK.aemeasurable, ← lintegral_indicator hW]
  apply lintegral_congr
  intro x
  by_cases hx : x ∈ W
  · rw [indicator_of_mem hx]
    apply measure_inter_conull
    rw [← preimage_compl, hbase x hW.compl]
    simp [Measure.dirac_apply, hx]
  · rw [indicator_of_notMem hx]
    have hzero : K x (g.base ⁻¹' W) = 0 := by
      rw [hbase x hW]
      simp [Measure.dirac_apply, hx]
    exact nonpos_iff_eq_zero.mp ((measure_mono inter_subset_right).trans_eq hzero)

/-- The normalized angular probability is Lebesgue measure divided by the full
period on any fundamental interval of the angle circle. -/
theorem normalized_circle_lintegral {T : ℝ} [Fact (0 < T)]
    {f : AddCircle T → ℝ≥0∞} (hf : Measurable f) (a : ℝ) :
    (∫⁻ θ, f θ ∂AddCircle.haarAddCircle) =
      (ENNReal.ofReal T)⁻¹ * ∫⁻ t in Ioc a (a + T), f (t : AddCircle T) := by
  have hT : 0 < T := Fact.out
  have hscale : AddCircle.haarAddCircle =
      (ENNReal.ofReal T)⁻¹ • (volume : Measure (AddCircle T)) := by
    rw [AddCircle.volume_eq_smul_haarAddCircle, smul_smul,
      ENNReal.inv_mul_cancel (by positivity) ENNReal.ofReal_ne_top, one_smul]
  rw [hscale, lintegral_smul_measure, (AddCircle.measurePreserving_mk T a).lintegral_comp hf]
  rfl

/-- In any orthonormal frame at the base point, the angular law is the pushforward
of normalized Lebesgue measure on a full angle interval. -/
theorem framed_angular_lintegral
    {B : Type u} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type v}
    [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [RiemannianBundle (fun p : M ↦ TangentSpace 𝓘(ℝ, B) p)]
    [MeasurableSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M)]
    [BorelSpace (GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M)]
    (p : OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) ℂ)
    {f : GrassmannianEquidistribution.UnitTangent 𝓘(ℝ, B) M → ℝ≥0∞} (hf : Measurable f) (a : ℝ) :
    (∫⁻ z, f z ∂(GrassmannianEquidistribution.UnitTangent.angularLaw
        (I := 𝓘(ℝ, B)) p.proj : Measure _)) =
      (ENNReal.ofReal (2 * Real.pi))⁻¹ * ∫⁻ t in Ioc a (a + 2 * Real.pi),
        f (GrassmannianEquidistribution.UnitTangent.framedDirection p
          (t : AddCircle (2 * Real.pi))) := by
  let _ : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
  rw [GrassmannianEquidistribution.UnitTangent.angularLaw_eq p]
  let d := GrassmannianEquidistribution.UnitTangent.framedDirection p
  have hd : Measurable d :=
    (GrassmannianEquidistribution.UnitTangent.continuous_framedDirection_at p).measurable
  change (∫⁻ z, f z ∂(AddCircle.haarAddCircle.map d)) = _
  rw [lintegral_map hf hd]
  exact normalized_circle_lintegral (hf.comp hd) a

/-- In a base chart, the unnormalized Liouville integral is a chart-area integral
of a normalized angular integral in the chosen orthonormal frame. -/
theorem framed_chart_liouville_lintegral
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) {W : Set M} (hW : MeasurableSet W) {o : M}
    (hsource : W ⊆ (chartAt B o).source) {f : UnitSphere g → ℝ≥0∞} (hf : Measurable f) (a : ℝ) :
    letI : MeasurableSpace B := borel B
    letI : BorelSpace B := ⟨rfl⟩
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    ∀ p : M → OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) ℂ,
      (∀ x ∈ W, (p x).proj = x) →
      (∫⁻ z in g.base ⁻¹' W, f z ∂(unnormalizedLiouville g : Measure (UnitSphere g))) =
        ∫⁻ y in (extChartAt 𝓘(ℝ, B) o) '' W,
          ENNReal.ofReal (chartVolumeDensity (I := 𝓘(ℝ, B)) o ((extChartAt 𝓘(ℝ, B) o).symm y)) *
            ((ENNReal.ofReal (2 * Real.pi))⁻¹ * ∫⁻ t in Ioc a (a + 2 * Real.pi),
              f (GrassmannianEquidistribution.UnitTangent.framedDirection
                (p ((extChartAt 𝓘(ℝ, B) o).symm y)) (t : AddCircle (2 * Real.pi))))
              ∂(Module.finBasis ℝ B).addHaar := by
  let I := 𝓘(ℝ, B)
  let _ : MeasurableSpace B := borel B
  let _ : BorelSpace B := ⟨rfl⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent I M) := g.sphereMeasurable
  let _ : BorelSpace (GrassmannianEquidistribution.UnitTangent I M) := g.sphereBorel
  intro p hp
  let K (x : M) := (g.angular x : Measure (UnitSphere g))
  have hK : Measurable K := GrassmannianEquidistribution.measurable_conditional_law g.angular
  let angularIntegral (x : M) := (ENNReal.ofReal (2 * Real.pi))⁻¹ *
    ∫⁻ t in Ioc a (a + 2 * Real.pi),
      f (GrassmannianEquidistribution.UnitTangent.framedDirection (p x)
        (t : AddCircle (2 * Real.pi)))
  calc
    (∫⁻ z in g.base ⁻¹' W, f z ∂(unnormalizedLiouville g : Measure (UnitSphere g))) =
        ∫⁻ x in W, ∫⁻ z, f z ∂K x ∂(g.area : Measure M) := by
      rw [unnormalized_liouville_restrict_base g hW]
      exact Measure.lintegral_bind hK.aemeasurable hf.aemeasurable
    _ = ∫⁻ x in W, angularIntegral x ∂(g.area : Measure M) := by
      apply setLIntegral_congr_fun hW
      intro x hx
      have h : K x = (GrassmannianEquidistribution.UnitTangent.angularLaw (I := I) (p x).proj :
          Measure (UnitSphere g)) := by rw [hp x hx]; rfl
      change (∫⁻ z, f z ∂K x) = angularIntegral x
      rw [h]
      exact framed_angular_lintegral (p x) hf a
    _ = _ := by
      change (∫⁻ x in W, angularIntegral x ∂riemannianVolume I M) = _
      exact setLIntegral_riemannianVolume_of_subset (I := I) hsource hW angularIntegral

/-- Cosine on `(-π, π]` is strictly positive only on `(-π/2, π/2)`. -/
private lemma mem_Ioo_pi_div_two_of_cos_pos {r : ℝ} (hr : r ∈ Ioc (-Real.pi) Real.pi)
    (hcos : 0 < Real.cos r) : r ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) := by
  constructor
  · by_contra hle
    push Not at hle
    have hc : Real.cos (-r) ≤ 0 :=
      Real.cos_nonpos_of_pi_div_two_le_of_le (by linarith) (by linarith [hr.1])
    rw [Real.cos_neg] at hc
    linarith
  · by_contra hle
    push Not at hle
    have hc : Real.cos r ≤ 0 :=
      Real.cos_nonpos_of_pi_div_two_le_of_le hle (by linarith [hr.2])
    linarith

/-- Build an `OrthonormalFrameBundle` section from an orthonormal local frame `s` on `U` so that
`framedDirection (p x) ↑t` realizes `direction s x t`. -/
private lemma polar_frame_bundle_of_orthonormal
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) {U : Set M}
    (s : Fin 2 → Π x : M, TangentSpace 𝓘(ℝ, B) x) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    (∀ x ∈ U, Orthonormal ℝ (fun i ↦ s i x)) →
    ∃ p : M → OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) ℂ,
      (∀ x ∈ U, (p x).proj = x) ∧
      ∀ x ∈ U, ∀ t : ℝ,
        (GrassmannianEquidistribution.UnitTangent.framedDirection (p x)
          (t : AddCircle (2 * Real.pi))).val = TotalSpace.mk' B x (direction s x t) := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  intro horth
  let p : M → OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace I x) ℂ := fun x ↦
    if hx : x ∈ U then
      let ho := horth x hx
      let he : Fintype.card (Fin 2) = finrank ℝ (TangentSpace I x) :=
        (Fintype.card_fin _).trans (Fact.out : finrank ℝ B = 2).symm
      let e := OrthonormalBasis.mk ho (ho.linearIndependent.span_eq_top_of_card_eq_finrank he).ge
      ⟨x, Complex.isometryOfOrthonormal e⟩
    else ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩
  refine ⟨p, fun x hx ↦ by simp [p, hx], fun x hx t ↦ ?_⟩
  have hpx : p x = ⟨x, Complex.isometryOfOrthonormal
      (OrthonormalBasis.mk (horth x hx)
        (((horth x hx).linearIndependent.span_eq_top_of_card_eq_finrank
          ((Fintype.card_fin _).trans (Fact.out : finrank ℝ B = 2).symm))).ge)⟩ := by
    simp [p, hx]
  rw [hpx]
  apply TotalSpace.mk_inj.mpr
  change Complex.isometryOfOrthonormal _ (GrassmannianEquidistribution.angularVector
    (t : AddCircle (2 * Real.pi))) = _
  rw [Complex.isometryOfOrthonormal_apply, GrassmannianEquidistribution.angularVector_coe]
  simp [direction, Complex.exp_mul_I, Complex.cos_ofReal_re, Complex.sin_ofReal_re]

/-- Characterization of membership in `read '' T` via `framedDirection` on `(δ - π, δ + π]`. -/
private lemma polar_framedDirection_mem_iff
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) {o : M} {U : Set M} (hsource : U ⊆ (chartAt B o).source)
    (s : Fin 2 → Π x : M, TangentSpace 𝓘(ℝ, B) x) (hs : IsLocalFrameOn 𝓘(ℝ, B) B ∞ s U) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    (∀ x ∈ U, Orthonormal ℝ (fun i ↦ s i x)) →
    ∀ (p : M → OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) ℂ),
      (∀ x ∈ U, ∀ t : ℝ,
        (GrassmannianEquidistribution.UnitTangent.framedDirection (p x)
          (t : AddCircle (2 * Real.pi))).val = TotalSpace.mk' B x (direction s x t)) →
      ∀ (δ : ℝ) (T : Set (UnitSphere g)),
        (∀ z ∈ T, z.val.proj ∈ U ∧ 0 < inner ℝ (direction s z.val.proj δ) z.val.snd) →
        ∀ y ∈ extChartAt 𝓘(ℝ, B) o '' U, ∀ t : ℝ,
          (t ∈ Ioc (δ - Real.pi) (δ - Real.pi + 2 * Real.pi) ∧
            GrassmannianEquidistribution.UnitTangent.framedDirection
              (p ((extChartAt 𝓘(ℝ, B) o).symm y)) (t : AddCircle (2 * Real.pi)) ∈ T) ↔
          (y, t) ∈ (fun z : UnitSphere g ↦
            (extChartAt 𝓘(ℝ, B) o z.val.proj, polarAngle s z.val.proj δ z.val.snd)) '' T := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  intro horth p hp_dir δ T hTsub
  rintro y ⟨x, hxU, rfl⟩ t
  have hinv : (extChartAt I o).symm (extChartAt I o x) = x :=
    (extChartAt I o).left_inv (by simpa [extChartAt_source] using hsource hxU)
  rw [hinv]
  constructor
  · rintro ⟨htI, hmem⟩
    set z := GrassmannianEquidistribution.UnitTangent.framedDirection (p x)
      (t : AddCircle (2 * Real.pi))
    have hzval : z.val = TotalSpace.mk' B x (direction s x t) := hp_dir x hxU t
    have hpos : 0 < inner ℝ (direction s x δ) (direction s x t) := by
      have h1 := (hTsub z hmem).2; rw [hzval] at h1; exact h1
    rw [(inner_direction (horth x hxU) δ t).1] at hpos
    have ht_half : t - δ ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) :=
      mem_Ioo_pi_div_two_of_cos_pos ⟨by linarith [htI.1], by linarith [htI.2]⟩ hpos
    refine ⟨z, hmem, Prod.ext ?_ ?_⟩
    · change extChartAt I o z.val.proj = extChartAt I o x; rw [hzval]
    · change polarAngle s z.val.proj δ z.val.snd = t
      rw [hzval]; exact polarAngle_direction (horth x hxU) ht_half
  · rintro ⟨z, hzT, hrz⟩
    have hzU : z.val.proj ∈ U := (hTsub z hzT).1
    have hxz : z.val.proj = x :=
      (extChartAt I o).injOn (by simpa [extChartAt_source] using hsource hzU)
        (by simpa [extChartAt_source] using hsource hxU) (congrArg Prod.fst hrz)
    have ht_eq : polarAngle s z.val.proj δ z.val.snd = t := congrArg Prod.snd hrz
    have ht_half : t - δ ∈ Ioo (-(Real.pi / 2)) (Real.pi / 2) := by
      rw [← ht_eq]; exact polarAngle_mem s z.val.proj δ z.val.snd
    refine ⟨⟨by linarith [ht_half.1, Real.pi_pos], by linarith [ht_half.2, Real.pi_pos]⟩, ?_⟩
    have hz_eq : GrassmannianEquidistribution.UnitTangent.framedDirection (p x)
        (t : AddCircle (2 * Real.pi)) = z := by
      apply Subtype.ext
      rw [hp_dir x hxU t]
      cases z with | mk zv zp =>
      cases zv with | mk zx zt =>
      dsimp only at hxz ht_eq hTsub ⊢
      subst hxz
      apply TotalSpace.mk_inj.mpr
      rw [← ht_eq]
      exact direction_polarAngle hs hxU (horth zx hxU) zp (hTsub ⟨⟨zx, zt⟩, zp⟩ hzT).2
    rw [hz_eq]
    exact hzT

private lemma setLIntegral_mul_fiber_indicator_eq_prod
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {ν : Measure β} [SFinite μ] [SFinite ν]
    {A : Set α} (hA : MeasurableSet A) {S : Set (α × β)} (hS : MeasurableSet S)
    (hSsub : S ⊆ A ×ˢ univ) {ρ : α → ℝ≥0∞} (hρ_meas : Measurable (A.indicator ρ))
    (hρ_fin : ∀ y ∈ A, ρ y ≠ ⊤) :
    ∫⁻ y in A, ρ y * ∫⁻ t, S.indicator (fun _ ↦ (1 : ℝ≥0∞)) (y, t) ∂ν ∂μ =
      ∫⁻ q in S, ρ q.1 ∂(μ.prod ν) := by
  calc
    ∫⁻ y in A, ρ y * ∫⁻ t, S.indicator (fun _ ↦ (1 : ℝ≥0∞)) (y, t) ∂ν ∂μ
      = ∫⁻ y, (∫⁻ t, S.indicator (fun q ↦ A.indicator ρ q.1) (y, t) ∂ν) ∂μ := by
        rw [← lintegral_indicator hA]
        refine lintegral_congr fun y ↦ ?_
        by_cases hy : y ∈ A
        · rw [indicator_of_mem hy, ← lintegral_const_mul' (ρ y) _ (hρ_fin y hy)]
          refine lintegral_congr fun t ↦ ?_
          by_cases h : (y, t) ∈ S
          · rw [indicator_of_mem h, indicator_of_mem h, indicator_of_mem hy, mul_one]
          · rw [indicator_of_notMem h, indicator_of_notMem h, mul_zero]
        · rw [indicator_of_notMem hy]
          symm
          refine (lintegral_eq_zero_iff
            (((hρ_meas.comp measurable_fst).indicator hS).comp
              (measurable_const.prodMk measurable_id))).mpr (Eventually.of_forall fun t ↦ ?_)
          exact indicator_of_notMem (fun hm ↦ hy (hSsub hm).1) _
    _ = ∫⁻ q, S.indicator (fun q ↦ A.indicator ρ q.1) q ∂(μ.prod ν) :=
      (lintegral_prod _ ((hρ_meas.comp measurable_fst).indicator hS).aemeasurable).symm
    _ = ∫⁻ q in S, ρ q.1 ∂(μ.prod ν) := by
      rw [lintegral_indicator hS]
      exact setLIntegral_congr_fun hS fun q hq ↦ indicator_of_mem (hSsub hq).1 ρ

/-- On a local orthonormal frame and polar half-chart, the unnormalized Liouville measure
of any Borel subset equals the chart-angle integral of `chartVolumeDensity / (2π)`. -/
theorem local_liouville_polar_apply
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) {o : M} {U : Set M} (hU : IsOpen U)
    (hsource : U ⊆ (chartAt B o).source)
    (s : Fin 2 → Π x : M, TangentSpace 𝓘(ℝ, B) x) (hs : IsLocalFrameOn 𝓘(ℝ, B) B ∞ s U) :
    letI : MeasurableSpace B := borel B
    letI : BorelSpace B := ⟨rfl⟩
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    (∀ x ∈ U, Orthonormal ℝ (fun i ↦ s i x)) →
    ∀ (δ : ℝ) (T : Set (UnitSphere g)),
      MeasurableSet T →
      (∀ z ∈ T, z.val.proj ∈ U ∧ 0 < inner ℝ (direction s z.val.proj δ) z.val.snd) →
      let read : UnitSphere g → B × ℝ :=
        fun z ↦ (extChartAt 𝓘(ℝ, B) o z.val.proj, polarAngle s z.val.proj δ z.val.snd)
      MeasurableSet (read '' T) →
      (unnormalizedLiouville g : Measure (UnitSphere g)) T =
        ∫⁻ q in read '' T,
          ENNReal.ofReal
            (chartVolumeDensity (I := 𝓘(ℝ, B)) o ((extChartAt 𝓘(ℝ, B) o).symm q.1) /
              (2 * Real.pi))
          ∂((Module.finBasis ℝ B).addHaar.prod (volume : Measure ℝ)) := by
  let I := 𝓘(ℝ, B)
  let _ : MeasurableSpace B := borel B
  let _ : BorelSpace B := ⟨rfl⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MeasurableSpace (GrassmannianEquidistribution.UnitTangent I M) := g.sphereMeasurable
  let _ : BorelSpace (GrassmannianEquidistribution.UnitTangent I M) := g.sphereBorel
  intro horth δ T hT hTsub read hreadT
  obtain ⟨p, hp_proj, hp_dir⟩ := polar_frame_bundle_of_orthonormal g s horth
  have hpair_iff := polar_framedDirection_mem_iff g hsource s hs horth p hp_dir δ T hTsub
  have hμT : (unnormalizedLiouville g : Measure (UnitSphere g)) T =
      ∫⁻ z in g.base ⁻¹' U, T.indicator (fun _ ↦ (1 : ℝ≥0∞)) z
        ∂(unnormalizedLiouville g : Measure (UnitSphere g)) := by
    rw [lintegral_indicator hT, setLIntegral_one, Measure.restrict_apply hT,
      inter_eq_left.mpr fun z hz ↦ (hTsub z hz).1]
  rw [hμT, framed_chart_liouville_lintegral g hU.measurableSet hsource
    (measurable_const.indicator hT) (δ - Real.pi) p hp_proj]
  have hUimg_meas : MeasurableSet (extChartAt I o '' U) := by
    have h1 : U ∩ (extChartAt I o).source = U :=
      inter_eq_left.mpr (by simpa [extChartAt_source] using hsource)
    simpa only [h1, inter_comm] using hU.measurableSet_image_extChartAt_source_inter (I := I) o
  have hread_sub : read '' T ⊆ (extChartAt I o '' U) ×ˢ univ := by
    rintro _ ⟨z, hzT, rfl⟩; exact ⟨⟨z.val.proj, (hTsub z hzT).1, rfl⟩, trivial⟩
  let ρ : B → ℝ≥0∞ := fun y ↦
    ENNReal.ofReal (chartVolumeDensity (I := I) o ((extChartAt I o).symm y) / (2 * Real.pi))
  have hρ_meas : Measurable ((extChartAt I o '' U).indicator ρ) := by
    have hsub_tgt : extChartAt I o '' U ⊆ (extChartAt I o).target := by
      rintro _ ⟨x, hxU, rfl⟩
      exact (extChartAt I o).map_source (by simpa [extChartAt_source] using hsource hxU)
    have hcont : ContinuousOn ρ (extChartAt I o '' U) :=
      ENNReal.continuous_ofReal.comp_continuousOn
        (((continuousOn_chartVolumeDensity_extChartAt_symm (I := I) o).mono hsub_tgt).div_const _)
    exact show Measurable ((extChartAt I o '' U).piecewise ρ 0) from
      hcont.measurable_piecewise continuousOn_const hUimg_meas
  rw [← setLIntegral_mul_fiber_indicator_eq_prod hUimg_meas hreadT hread_sub hρ_meas
    (fun _ _ ↦ ENNReal.ofReal_ne_top)]
  refine setLIntegral_congr_fun hUimg_meas fun y hy ↦ ?_
  rw [← mul_assoc, ← ENNReal.ofReal_inv_of_pos (by positivity : (0 : ℝ) < 2 * Real.pi),
    ← ENNReal.ofReal_mul (chartVolumeDensity_nonneg _ _), ← div_eq_mul_inv]
  congr 1
  rw [← lintegral_indicator measurableSet_Ioc]
  refine lintegral_congr fun t ↦ ?_
  by_cases h : (y, t) ∈ read '' T
  · have h' := (hpair_iff y hy t).mpr h
    rw [indicator_of_mem h'.1, indicator_of_mem h'.2, indicator_of_mem h]
  · have h' := mt (hpair_iff y hy t).mp h
    rw [indicator_of_notMem h]
    by_cases ht : t ∈ Ioc (δ - Real.pi) (δ - Real.pi + 2 * Real.pi)
    · rw [indicator_of_mem ht, indicator_of_notMem fun hm ↦ h' ⟨ht, hm⟩]
    · rw [indicator_of_notMem ht]

/-- The component along a smooth local section is smooth on the total space of
the tangent bundle. -/
theorem contMDiffAt_metric_component
    {B : Type u} [NormedAddCommGroup B] [NormedSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    {z : TangentBundle 𝓘(ℝ, B) M} {v : ∀ x : M, TangentSpace 𝓘(ℝ, B) x}
    (hv : ContMDiffAt 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent ∞
      (fun x ↦ TotalSpace.mk' B x (v x)) z.proj) :
    ContMDiffAt (𝓘(ℝ, B)).tangent 𝓘(ℝ) ∞ (fun w ↦ inner ℝ (v w.proj) w.snd) z :=
  ContMDiffAt.inner_bundle (E := fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
    (b := fun w : TangentBundle 𝓘(ℝ, B) M ↦ w.proj)
    (v := fun w ↦ v w.proj) (w := fun w ↦ w.snd)
    (hv.comp z (Bundle.contMDiffAt_proj _)) contMDiffAt_id

/-- The base and angular reading of a tangent vector is smooth on a local
angular half-chart, with no choice of global orientation. -/
theorem contMDiffAt_local_polar_read
    {B : Type u} [NormedAddCommGroup B] [NormedSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    {U : Set M} (hU : IsOpen U) {o : M} (hsource : U ⊆ (chartAt B o).source)
    {s : Fin 2 → ∀ x : M, TangentSpace 𝓘(ℝ, B) x} (hs : IsLocalFrameOn 𝓘(ℝ, B) B ∞ s U)
    {δ : ℝ} {z : TangentBundle 𝓘(ℝ, B) M} (hz : z.proj ∈ U)
    (hpos : 0 < inner ℝ (direction s z.proj δ) z.snd) :
    ContMDiffAt (𝓘(ℝ, B)).tangent 𝓘(ℝ, B × ℝ) ∞
      (fun w ↦ (chartAt B o w.proj, polarAngle s w.proj δ w.snd)) z := by
  let I := 𝓘(ℝ, B)
  have hd := contMDiffAt_metric_component (z := z) (v := fun x ↦ direction s x δ)
    (((hs.contMDiffAt hU hz 0).const_smul_section (a := Real.cos δ)).add_section
      ((hs.contMDiffAt hU hz 1).const_smul_section (a := Real.sin δ)))
  have hn := contMDiffAt_metric_component (z := z) (v := fun x ↦ normal s x δ)
    (((hs.contMDiffAt hU hz 0).const_smul_section (a := -Real.sin δ)).add_section
      ((hs.contMDiffAt hU hz 1).const_smul_section (a := Real.cos δ)))
  have hθ : ContMDiffAt I.tangent 𝓘(ℝ) ∞ (fun w ↦ polarAngle s w.proj δ w.snd) z :=
    contMDiffAt_const.add
      ((Real.contDiff_arctan.contDiffAt.contMDiffAt).comp _ (hn.div₀ hd hpos.ne'))
  have hc : ContMDiffAt I I ∞ (chartAt B o) z.proj :=
    contMDiffOn_chart.contMDiffAt ((chartAt B o).open_source.mem_nhds (hsource hz))
  exact (hc.comp _ (Bundle.contMDiffAt_proj _)).prodMk_space hθ

/-- Continuous densities on an open set are determined there by their integrals
on all measurable subsets. -/
theorem continuous_density_eqOn {X : Type*} [TopologicalSpace X] [MeasurableSpace X]
    [BorelSpace X] (μ : Measure X) [SigmaFinite μ] [μ.IsOpenPosMeasure]
    {U : Set X} (hU : IsOpen U) {f g : X → ℝ≥0∞}
    (hf : Measurable f) (hg : Measurable g) (hfc : ContinuousOn f U) (hgc : ContinuousOn g U)
    (h : ∀ A : Set X, MeasurableSet A → A ⊆ U →
      (∫⁻ x in A, f x ∂μ) = ∫⁻ x in A, g x ∂μ) : EqOn f g U := by
  apply Measure.eqOn_open_of_ae_eq (μ := μ) _ hU hfc hgc
  refine ae_eq_of_forall_setLIntegral_eq_of_sigmaFinite hf hg fun A hA _ ↦ ?_
  rw [Measure.restrict_restrict hA]
  exact h (A ∩ U) (hA.inter hU.measurableSet) inter_subset_right

/-- An invariant phase measure makes the continuous density of a crossing flow
box constant along its time coordinate. -/
theorem flow_box_density_stationary {Z : Type*} [TopologicalSpace Z] [MeasurableSpace Z]
    [BorelSpace Z] (Φ : Flow ℝ Z) (ν : Measure Z)
    (hΦ : ∀ t : ℝ, MeasurePreserving (Φ t) ν ν)
    {U : Set ((ℝ × ℝ) × ℝ)} (hU : IsOpen U)
    (ψ : ((ℝ × ℝ) × ℝ) → Z) (f : ((ℝ × ℝ) × ℝ) → ℝ≥0∞)
    (hf : Measurable f) (hfc : ContinuousOn f U)
    (hψ : ∀ (v : (ℝ × ℝ) × ℝ) (u : ℝ),
      v ∈ U → v + (0, u) ∈ U → ψ (v + (0, u)) = Φ u (ψ v))
    (hvol : ∀ A : Set ((ℝ × ℝ) × ℝ), MeasurableSet A → A ⊆ U →
      ν (ψ '' A) = ∫⁻ v in A, f v) :
    ∀ (x : ℝ × ℝ) (u : ℝ), (x, 0) ∈ U → (x, u) ∈ U → f (x, u) = f (x, 0) := by
  intro x u hzero hu
  let T := MeasurableEquiv.addRight ((0, u) : (ℝ × ℝ) × ℝ)
  have hT : Continuous T := continuous_id.add continuous_const
  have hTU (v : (ℝ × ℝ) × ℝ) : T v = v + (0, u) := rfl
  have hTzero : T (x, 0) = (x, u) := by simp [hTU]
  let V := U ∩ T ⁻¹' U
  have hV : IsOpen V := hU.inter (hU.preimage hT)
  have heq : EqOn (f ∘ T) f V := by
    refine continuous_density_eqOn volume hV (hf.comp T.measurable) hf ?_ ?_ ?_
    · exact hfc.comp hT.continuousOn (fun _ h ↦ h.2)
    · exact hfc.mono inter_subset_left
    intro A hA hsub
    have hT' : MeasurePreserving T volume volume := by
      let _ : (volume : Measure ((ℝ × ℝ) × ℝ)).IsAddRightInvariant := by
        rw [Measure.volume_eq_prod, Measure.volume_eq_prod ℝ ℝ]
        infer_instance
      exact measurePreserving_add_right volume (0, u)
    have hTA : T '' A ⊆ U := by
      rintro _ ⟨v, hv, rfl⟩
      exact (hsub hv).2
    have himage : ψ '' (T '' A) = Φ u '' (ψ '' A) := by
      rw [← image_comp, ← image_comp]
      apply image_congr
      intro v hv
      exact hψ v u (hsub hv).1 (hsub hv).2
    have hνimage (S : Set Z) : ν (Φ u '' S) = ν S := by
      have hEmb : MeasurableEmbedding (Φ u) :=
        (Φ.toHomeomorph u).toMeasurableEquiv.measurableEmbedding
      calc
        ν (Φ u '' S) = (ν.map (Φ u)) (Φ u '' S) := by rw [(hΦ u).map_eq]
        _ = ν S := by
          rw [hEmb.map_apply ν, Set.preimage_image_eq _ hEmb.injective]
    calc
      (∫⁻ v in A, (f ∘ T) v) = ∫⁻ v in T '' A, f v :=
        hT'.setLIntegral_comp_emb T.measurableEmbedding f A
      _ = ν (ψ '' (T '' A)) := (hvol _ (T.measurableSet_image.mpr hA) hTA).symm
      _ = ν (ψ '' A) := by rw [himage, hνimage]
      _ = ∫⁻ v in A, f v := hvol _ hA (hsub.trans inter_subset_left)
  have hv : (x, 0) ∈ V := ⟨hzero, show T (x, 0) ∈ U by rw [hTzero]; exact hu⟩
  have := heq hv
  simpa only [Function.comp_apply, hTzero] using this

/-- The Gram density of a linear map `ℝ × ℝ →L[ℝ] T_x M` in the standard basis `finTwoProd`
equals its coordinate absolute determinant times `chartVolumeDensity`. -/
theorem sqrt_det_gram_finTwoProd_eq_abs_det_mul_chartVolumeDensity
    {B : Type u} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    {α x : M} (hx : x ∈ (chartAt B α).source)
    (D : (ℝ × ℝ) →L[ℝ] TangentSpace 𝓘(ℝ, B) x) :
    let eB : (ℝ × ℝ) ≃L[ℝ] B :=
      ((Module.Basis.finTwoProd ℝ).equiv
        ((Module.finBasis ℝ B).reindex (finCongr Fact.out)) (Equiv.refl _)).toContinuousLinearEquiv
    Real.sqrt (Matrix.gram ℝ (fun i : Fin 2 ↦ D (Module.Basis.finTwoProd ℝ i))).det =
      |(eB.symm.toContinuousLinearMap ∘L
          mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (extChartAt 𝓘(ℝ, B) α) x ∘L D).det| *
        chartVolumeDensity (I := 𝓘(ℝ, B)) α x := by
  let I := 𝓘(ℝ, B)
  let σ : Fin (finrank ℝ B) ≃ Fin 2 := finCongr Fact.out
  let b : Module.Basis (Fin 2) ℝ (ℝ × ℝ) := Module.Basis.finTwoProd ℝ
  let eB : (ℝ × ℝ) ≃L[ℝ] B :=
    (b.equiv ((Module.finBasis ℝ B).reindex σ) (Equiv.refl _)).toContinuousLinearEquiv
  have hC : b.map eB.toLinearEquiv = (Module.finBasis ℝ B).reindex σ := by ext i; simp [eB]
  have hα : x ∈ (trivializationAt B (TangentSpace I) α).baseSet := by
    simpa only [TangentBundle.trivializationAt_baseSet] using hx
  let bα := (trivializationAt B (TangentSpace I) α).basisAt (b.map eB.toLinearEquiv) hα
  let L := eB.symm.toContinuousLinearMap ∘L mfderiv I 𝓘(ℝ, B) (extChartAt I α) x ∘L D
  have hmat : LinearMap.toMatrix b bα D.toLinearMap = LinearMap.toMatrix b b L.toLinearMap := by
    ext i j
    simp only [LinearMap.toMatrix_apply, bα, Trivialization.basisAt, Module.Basis.map_repr,
      LinearEquiv.trans_apply, LinearEquiv.symm_symm, Trivialization.linearEquivAt_apply]
    rw [← Trivialization.continuousLinearMapAt_apply_of_mem (R := ℝ) _ hα,
      TangentBundle.continuousLinearMapAt_trivializationAt hx]
    change (b.repr (eB.symm (mfderiv I 𝓘(ℝ, B) (extChartAt I α) x (D (b j))))) i =
      (b.repr ((eB.symm.toContinuousLinearMap ∘L
        (mfderiv I 𝓘(ℝ, B) (extChartAt I α) x : TangentSpace I x →L[ℝ] B) ∘L D) (b j))) i
    simp only [ContinuousLinearMap.comp_apply, ContinuousLinearEquiv.coe_coe]; rfl
  have hbα : bα = (trivializationAt B (TangentSpace I) α).basisAt
      ((Module.finBasis ℝ B).reindex σ) hα :=
    congrArg (fun c ↦ (trivializationAt B (TangentSpace I) α).basisAt c hα) hC
  have htarget : (LinearMap.BilinForm.toMatrix bα (innerₗ (TangentSpace I x))).det =
      (Riemannian.Tensor.chartGramMatrix (I := I) α x).det := by
    have hgram : LinearMap.BilinForm.toMatrix bα (innerₗ (TangentSpace I x)) =
        Matrix.gram ℝ bα := by
      ext i j; simp only [LinearMap.BilinForm.toMatrix_apply, innerₗ_apply_apply, Matrix.gram_apply]
    rw [hgram, hbα, Riemannian.Tensor.gram_basisAt_finBasis_reindex,
      Matrix.det_submatrix_equiv_self]
  have hgram : Matrix.gram ℝ (fun i ↦ D (b i)) = LinearMap.BilinForm.toMatrix b
      (LinearMap.BilinForm.comp (innerₗ (TangentSpace I x)) D.toLinearMap D.toLinearMap) := by
    ext i j; simp [Matrix.gram_apply, LinearMap.BilinForm.toMatrix_apply]
  have hdet : (Matrix.gram ℝ (fun i ↦ D (b i))).det =
      L.det ^ 2 * (Riemannian.Tensor.chartGramMatrix (I := I) α x).det := by
    rw [hgram, LinearMap.BilinForm.toMatrix_comp bα b, hmat]
    simp only [Matrix.det_mul, Matrix.det_transpose, htarget, LinearMap.det_toMatrix,
      ContinuousLinearMap.det]; ring
  rw [hdet, Real.sqrt_mul (sq_nonneg _), Real.sqrt_sq_eq_abs, chartVolumeDensity_def]

/-- On an injective open covering sheet `W`, the lifted measure `ν` agrees with
`unnormalizedLiouville g` on the second-coordinate image of any Borel subset over `W`. -/
theorem sheet_lift_measure_eq
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
    {ν : Measure {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2}}
    (hLift : (endpointCurrent g p hp).1 (unnormalizedLiouville g) (ν.map Subtype.val))
    {W : Set (Metric.ball (0 : ℂ) 1)} (hW_open : IsOpen W) (hW_inj : InjOn p W)
    {S : Set {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2}}
    (hSW : ∀ z ∈ S, z.val.1 ∈ W)
    (hT_meas : MeasurableSet ((fun z : {z : Metric.ball (0 : ℂ) 1 × UnitSphere g //
        p z.1 = baseProjection g z.2} ↦ z.val.2) '' S)) :
    ν S = (unnormalizedLiouville g : Measure (UnitSphere g))
      ((fun z : {z : Metric.ball (0 : ℂ) 1 × UnitSphere g //
        p z.1 = baseProjection g z.2} ↦ z.val.2) '' S) := by
  let π₂ : {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2} →
      UnitSphere g := fun z ↦ z.val.2
  set T : Set (UnitSphere g) := π₂ '' S
  have hT_sub : T ⊆ baseProjection g ⁻¹' (p '' W) := by
    rintro _ ⟨z, hzS, rfl⟩; exact ⟨z.val.1, hSW z hzS, z.property⟩
  have hpre : Subtype.val ⁻¹' ((W ×ˢ univ) ∩ Prod.snd ⁻¹' T) = S := by
    ext z; constructor
    · rintro ⟨⟨hzW, -⟩, ⟨z', hz'S, hzz'⟩⟩
      have hp_eq : p z.val.1 = p z'.val.1 := by
        rw [z.property, z'.property]; exact congrArg (baseProjection g) hzz'.symm
      have hzeq : z = z' := Subtype.ext (Prod.ext (hW_inj hzW (hSW z' hz'S) hp_eq) hzz'.symm)
      rw [hzeq]; exact hz'S
    · intro hzS; exact ⟨⟨hSW z hzS, trivial⟩, ⟨z, hzS, rfl⟩⟩
  have hsheet := congrArg (fun μ : Measure (UnitSphere g) ↦ μ T) (hLift.2 W hW_open hW_inj)
  have hpre_meas : MeasurableSet ((W ×ˢ (univ : Set (UnitSphere g))) ∩ Prod.snd ⁻¹' T) :=
    (hW_open.measurableSet.prod MeasurableSet.univ).inter (measurable_snd hT_meas)
  rw [Measure.map_apply measurable_snd hT_meas, Measure.restrict_apply (measurable_snd hT_meas),
    Measure.restrict_apply hT_meas, inter_eq_left.mpr hT_sub,
    inter_comm (Prod.snd ⁻¹' T) (W ×ˢ univ),
    Measure.map_apply measurable_subtypeVal hpre_meas, hpre] at hsheet
  exact hsheet

/-- Equality of `lbDot` with `g.inner` when both vectors are presented via `TotalSpace.mk`. -/
theorem lbDot_eq_inner_of_mk
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) {z w : UnitSphere g} {x : M}
    {u n : TangentSpace 𝓘(ℝ, B) x} (hz : z.val = ⟨x, u⟩) (hw : w.val = ⟨x, n⟩) :
    lbDot g z w = g.inner x u n := by
  cases z with | mk zv zp =>
  cases w with | mk wv wp =>
  cases zv with | mk zx zt =>
  cases wv with | mk wx wt =>
  dsimp only at hz hw
  have hzx : zx = x := congrArg TotalSpace.proj hz
  have hwx : wx = x := congrArg TotalSpace.proj hw
  subst hzx; subst hwx
  have hzt : zt = u := TotalSpace.mk_inj.mp hz
  have hwt : wt = n := TotalSpace.mk_inj.mp hw
  subst hzt; subst hwt
  unfold lbDot; simp only [↓reduceDIte]

/-- Preimage of a Borel set under a function continuous on an open set, intersected with that open
set, is Borel. -/
theorem measurableSet_inter_preimage_of_continuousOn {X Y : Type*}
    [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {U : Set X} (hU : IsOpen U) {f : X → Y} (hf : ContinuousOn f U)
    {D : Set Y} (hD : MeasurableSet D) : MeasurableSet (U ∩ f ⁻¹' D) := by
  have heq : U ∩ f ⁻¹' D = Subtype.val '' ((fun x : U ↦ f x.val) ⁻¹' D) := by
    ext x; constructor
    · rintro ⟨hxU, hxD⟩; exact ⟨⟨x, hxU⟩, hxD, rfl⟩
    · rintro ⟨⟨x, hxU⟩, hxD, rfl⟩; exact ⟨hxU, hxD⟩
  rw [heq]
  exact (MeasurableEmbedding.subtypeVal hU.measurableSet).measurableSet_image.mpr
    (hf.domRestrict.measurable hD)

/-- The constant unit vector field `s ↦ ⟨s, 1⟩` on `ℝ` is smooth into `TangentBundle 𝓘(ℝ) ℝ`. -/
theorem contMDiff_real_unit_tangent :
    ContMDiff 𝓘(ℝ) (𝓘(ℝ)).tangent ∞
      (fun s : ℝ ↦ (TotalSpace.mk' ℝ s (1 : ℝ) : TangentBundle 𝓘(ℝ) ℝ)) := by
  rw [contMDiff_iff]
  refine ⟨?_, fun x y ↦ ?_⟩
  · let htriv := trivializationAt ℝ (TangentSpace 𝓘(ℝ)) (0 : ℝ)
    have hcont : Continuous (fun s : ℝ ↦ (s, (1 : ℝ))) := continuous_id.prodMk continuous_const
    have hmem : ∀ s : ℝ, (TotalSpace.mk' ℝ s (1 : ℝ) : TangentBundle 𝓘(ℝ) ℝ) ∈ htriv.source :=
      fun _ ↦ trivial
    have happ : ∀ s : ℝ, htriv (TotalSpace.mk' ℝ s (1 : ℝ) : TangentBundle 𝓘(ℝ) ℝ) = (s, (1 : ℝ)) :=
      fun s ↦ by simp [htriv]; rfl
    have heq : (fun s : ℝ ↦ (TotalSpace.mk' ℝ s (1 : ℝ) : TangentBundle 𝓘(ℝ) ℝ)) =
        htriv.toOpenPartialHomeomorph.symm ∘ (fun s : ℝ ↦ (s, (1 : ℝ))) := by
      funext s
      change (TotalSpace.mk' ℝ s (1 : ℝ) : TangentBundle 𝓘(ℝ) ℝ) =
        htriv.toOpenPartialHomeomorph.symm (s, (1 : ℝ))
      rw [← happ s]; exact (htriv.left_inv (hmem s)).symm
    rw [heq]
    exact htriv.toOpenPartialHomeomorph.continuousOn_symm.comp_continuous hcont
      (fun s ↦ by rw [← happ s]; exact htriv.map_source (hmem s))
  · have hfun : (extChartAt (𝓘(ℝ)).tangent y ∘
        (fun s : ℝ ↦ (TotalSpace.mk' ℝ s (1 : ℝ) : TangentBundle 𝓘(ℝ) ℝ)) ∘
        (extChartAt 𝓘(ℝ) x).symm) = fun t : ℝ ↦ (t, (1 : ℝ)) := by
      funext t
      let ty := trivializationAt ℝ (TangentSpace 𝓘(ℝ)) y.proj
      change ty (TotalSpace.mk' ℝ t (1 : ℝ) : TangentBundle 𝓘(ℝ) ℝ) = (t, (1 : ℝ))
      simp [ty]; rfl
    rw [hfun]
    exact (contDiff_id.prodMk contDiff_const).contDiffOn

/-- Construct the crossing phase section `σ : (ℝ × ℝ) → P` from the arc and orthonormal frame
`(tangent, normal)` on `(a, b)`, extended arbitrarily off `(a, b)`. -/
theorem build_crossing_section
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M))
    {a b : ℝ} (hab : a < b)
    (arc : C(ℝ, Metric.ball (0 : ℂ) 1)) (tangent normal : ℝ → UnitSphere g)
    (hTN : ∀ s ∈ Ioo a b,
      (tangent s).val = tangentMap 𝓘(ℝ) 𝓘(ℝ, B) (p ∘ arc) ⟨s, 1⟩ ∧
      ∃ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
        (tangent s).val = ⟨p (arc s), u⟩ ∧ (normal s).val = ⟨p (arc s), n⟩ ∧
          g.inner (p (arc s)) u n = 0) :
    ∃ σ : (ℝ × ℝ) →
        {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2},
      (∀ s ∈ Ioo a b, ∀ θ : ℝ,
        (σ (s, θ)).val.1 = arc s ∧
        ∀ u n : TangentSpace 𝓘(ℝ, B) (p (arc s)),
          (tangent s).val = ⟨p (arc s), u⟩ →
          (normal s).val = ⟨p (arc s), n⟩ →
          (σ (s, θ)).val.2.val = ⟨p (arc s), Real.cos θ • u + Real.sin θ • n⟩) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let P := {z : Metric.ball (0 : ℂ) 1 × UnitSphere g // p z.1 = baseProjection g z.2}
  let mkPhase : ∀ s ∈ Ioo a b, ∀ θ : ℝ, P := fun s hs θ ↦ by
    have hex := (hTN s hs).2
    let u := hex.choose
    let n := hex.choose_spec.choose
    have hspec := hex.choose_spec.choose_spec
    have hu_norm : ‖u‖ = 1 := by
      have h1 := (tangent s).property; change ‖(tangent s).val.snd‖ = 1 at h1
      rw [hspec.1] at h1; exact h1
    have hn_norm : ‖n‖ = 1 := by
      have h1 := (normal s).property; change ‖(normal s).val.snd‖ = 1 at h1
      rw [hspec.2.1] at h1; exact h1
    have horth : ⟪u, n⟫ = 0 := hspec.2.2
    have hunit : ‖Real.cos θ • u + Real.sin θ • n‖ = 1 := by
      have hsq : ‖Real.cos θ • u + Real.sin θ • n‖ ^ 2 = 1 := by
        rw [norm_add_sq_real, norm_smul, norm_smul, hu_norm, hn_norm, mul_one, mul_one,
          real_inner_smul_left, real_inner_smul_right, horth, mul_zero, mul_zero, mul_zero,
          add_zero, Real.norm_eq_abs, Real.norm_eq_abs, sq_abs, sq_abs, Real.cos_sq_add_sin_sq]
      nlinarith [norm_nonneg (Real.cos θ • u + Real.sin θ • n)]
    exact ⟨(arc s, ⟨TotalSpace.mk' B (p (arc s)) (Real.cos θ • u + Real.sin θ • n), hunit⟩), rfl⟩
  have hmid : (a + b) / 2 ∈ Ioo a b := ⟨by linarith, by linarith⟩
  refine ⟨fun q ↦ if hq : q.1 ∈ Ioo a b then mkPhase q.1 hq q.2
      else mkPhase ((a + b) / 2) hmid (Real.pi / 2), fun s hs θ ↦ ?_⟩
  dsimp only
  rw [dite_eq_left_of_eq_true (eq_true hs)]
  refine ⟨rfl, fun u n hu hn ↦ ?_⟩
  dsimp only [mkPhase]
  have hspec := (hTN s hs).2.choose_spec.choose_spec
  have hu' : (hTN s hs).2.choose = u := TotalSpace.mk_inj.mp (hspec.1.symm.trans hu)
  have hn' : (hTN s hs).2.choose_spec.choose = n := TotalSpace.mk_inj.mp (hspec.2.1.symm.trans hn)
  congr 1
  exact congrArg₂ (· + ·) (congrArg (Real.cos θ • ·) hu') (congrArg (Real.sin θ • ·) hn')

end GrassmannianYangyang.Library.Measures
