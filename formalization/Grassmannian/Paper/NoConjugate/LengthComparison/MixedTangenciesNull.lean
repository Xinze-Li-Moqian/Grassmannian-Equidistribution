module

public import Grassmannian.Geometry.Riemannian.Reference
public import Grassmannian.Geometry.GeodesicCurrents.CurrentIntersection
public import Grassmannian.Geometry.GeodesicCurrents.LiouvilleCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import Grassmannian.Geometry.GeodesicCurrents.DiskCrosscut
import Grassmannian.Paper.NoConjugate.Currents.UniformHyperbolicTracking
import Grassmannian.Geometry.GeodesicFlow.Geodesic
import Grassmannian.Geometry.GeodesicFlow.FamilyFlow
import Grassmannian.Geometry.Liouville.LiouvilleChart
import Mathlib.Topology.MetricSpace.HausdorffDimension
import TauCeti.Geometry.Manifold.ContMDiff.Sqrt
import TauCeti.Geometry.Manifold.VectorBundle.GramSchmidt
import TauCeti.MeasureTheory.Measure.Haar.OfBasis

/-!
# Mixed-metric meetings and tangencies (`GE-S4-tangent`)

The disk crosscut argument gives a meeting for linked endpoints.
No transverse coordinate at the meeting is needed here.
-/

public noncomputable section

open Bundle Filter Function Manifold MeasureTheory Metric Module Set TauCeti
open Grassmannian.Surface Grassmannian.Surfaces.Measures
open TauCeti.Manifold
open scoped ContDiff ENNReal Manifold NNReal TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- In a constant metric family the lower tracking bound separates all distinct
parameters of a lifted source geodesic. -/
private theorem tracked_source_injective
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g k : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(k.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (c : C(ℝ, disk)) (v : UnitSphere g),
        (∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)) → Injective c := by
  dsimp only
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  intro e p hp hdist c v hc
  obtain ⟨scale, _, hscale, _, _, htrack⟩ := uniformHyperbolicTracking o k g (fun _ ↦ g)
    hg (fun _ ↦ hg) tendsto_const_nhds e hdist
  have hproj (t : ℝ) : UniversalCover.proj (e.symm (c t)) =
      baseProjection g (geodesicFlow g t v) := by
    rw [← hp, e.apply_symm_apply, hc]
  have hlower := (htrack g (mem_insert _ _) v c hproj).1
  intro s t hst
  have hb := (hlower s t).1
  rw [hst] at hb
  simp only [sub_self, norm_zero, zero_div, Real.arsinh_zero, mul_zero] at hb
  have hnonpos := (div_le_iff₀ (zero_lt_one.trans_le hscale)).mp hb
  rw [zero_mul] at hnonpos
  have hzero : |t - s| = 0 := le_antisymm hnonpos (abs_nonneg _)
  exact (sub_eq_zero.mp (abs_eq_zero.mp hzero)).symm

/-- In coordinates a differentiable parametrization from a space of smaller
dimension has zero mass for any additive Haar measure. -/
private theorem addHaar_image_eq_zero_of_finrank_lt
    {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
    [MeasurableSpace F] [BorelSpace F] (μ : Measure F) [μ.IsAddHaarMeasure]
    {f : E → F} {S : Set E} (hf : DifferentiableOn ℝ f S)
    (hfin : finrank ℝ E < finrank ℝ F) : μ (f '' S) = 0 := by
  let b := Module.finBasis ℝ F
  let b' := Pi.basisFun ℝ (Fin (finrank ℝ F))
  let e := (b.equiv b' (Equiv.refl _)).toContinuousLinearEquiv
  have he : MeasurePreserving e b.addHaar volume := by
    have hm := Module.Basis.measurePreserving_equiv b b' (Equiv.refl _)
    rw [show b'.addHaar = volume from Module.Basis.addHaar_basisFun _] at hm
    exact hm
  have hdim : dimH ((e ∘ f) '' S) < (finrank ℝ F : ℝ≥0∞) := calc
    dimH ((e ∘ f) '' S) ≤ dimH S :=
      (e.differentiable.comp_differentiableOn hf).dimH_image_le
    _ ≤ dimH (univ : Set E) := dimH_mono (subset_univ S)
    _ < (finrank ℝ F : ℝ≥0∞) := by
      rw [Real.dimH_univ_eq_finrank E]
      exact_mod_cast hfin
  have hnull : (volume : Measure (Fin (finrank ℝ F) → ℝ)) ((e ∘ f) '' S) = 0 := by
    rw [← hausdorffMeasure_pi_real, Fintype.card_fin]
    exact hausdorffMeasure_of_dimH_lt (d := (finrank ℝ F : ℝ≥0)) (by simpa using hdim)
  have hb : b.addHaar (f '' S) = 0 := by
    have hemb : MeasurableEmbedding e := e.toHomeomorph.toMeasurableEquiv.measurableEmbedding
    rw [image_comp, ← he.map_eq, hemb.map_apply, Set.preimage_image_eq _ e.injective] at hnull
    exact hnull
  exact Measure.absolutelyContinuous_isAddHaarMeasure μ b.addHaar hb

/-- The projected geodesic path determines the initial unit vector by its
velocity at time zero. -/
private theorem mixed_initial_eq_of_projected_paths
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) {v w : UnitSphere g}
    (h : ∀ t : ℝ, baseProjection g (geodesicFlow g t v) =
      baseProjection g (geodesicFlow g t w)) : v = w := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have hcurve : g.geodesic v.val = g.geodesic w.val := funext fun t ↦ by
    rw [g.geodesic_unit, g.geodesic_unit]
    exact h t
  have hvel (z : UnitSphere g) : z.val =
      TotalSpace.mk' B (g.geodesic z.val 0) (curveVelocity 𝓘(ℝ, B) (g.geodesic z.val) 0) := by
    have he := Grassmannian.UnitTangent.velocity_lift z 0
    change (geodesicFlow g 0 z).val = _ at he
    rwa [(geodesicFlow g).map_zero_apply] at he
  apply Subtype.ext
  rw [hvel v, hvel w, hcurve]

/-- Replacing the initial-vector witness of a transverse representative with
any specified initial vector for the same paths leaves the phase lift unchanged. -/
private theorem mixed_sheet_lift_of_initial
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (h : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p) :
    let paths := C(ℝ, Metric.ball (0 : ℂ) 1)
    letI : MeasurableSpace paths := borel paths
    ∀ (τ : Measure paths) (initial : paths → UnitSphere h),
      (endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ →
      (∀ᵐ d ∂τ, ∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (initial d))) →
      (endpointCurrent h p hp).1 (unnormalizedLiouville h)
        ((τ.prod (volume : Measure ℝ)).map (fun q ↦
          (q.1 q.2, geodesicFlow h q.2 (initial q.1)))) := by
  dsimp only
  let _ : MeasurableSpace C(ℝ, Metric.ball (0 : ℂ) 1) := borel _
  intro τ initial ⟨_, other, _, hother, hsheet⟩ hlift
  have heq : initial =ᵐ[τ] other := by
    filter_upwards [hlift, hother] with d hd ho
    apply mixed_initial_eq_of_projected_paths h
    intro t
    exact (hd t).symm.trans (ho t).1
  have heval : (fun q : C(ℝ, Metric.ball (0 : ℂ) 1) × ℝ ↦
      (q.1 q.2, geodesicFlow h q.2 (initial q.1))) =ᵐ[τ.prod (volume : Measure ℝ)]
      (fun q ↦ (q.1 q.2, geodesicFlow h q.2 (other q.1))) := by
    filter_upwards [Measure.quasiMeasurePreserving_fst.ae heq] with q hq
    rw [hq]
  rw [Measure.map_congr heval]
  exact hsheet

/-- Every parameter admits a compact neighborhood whose smooth two-parameter
phase image is Liouville-null in a local polar chart. -/
private theorem compact_neighborhood_null_phase_image
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (F : ℝ × ℝ → UnitSphere g)
    (hF : ContMDiff 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ∞ (fun s ↦ (F s).val))
    (q : ℝ × ℝ) : ∃ K : Set (ℝ × ℝ), K ∈ 𝓝 q ∧ IsCompact K ∧
      (unnormalizedLiouville g : Measure (UnitSphere g)) (F '' K) = 0 := by
  let I := 𝓘(ℝ, B)
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MeasurableSpace B := borel B
  let _ : BorelSpace B := ⟨rfl⟩
  have hcont : Continuous F := Continuous.subtype_mk hF.continuous _
  let x := (F q).val.proj
  obtain ⟨U₁, hU₁, hx₁, e₁, hframe₁, horth₁⟩ :=
    TauCeti.exists_isLocalFrameOn_orthonormal (I := I) (n := ∞) (F := B)
      (V := fun y : M ↦ TangentSpace I y) x
  let idx : Fin 2 ≃ Fin (finrank ℝ B) := (finCongr Fact.out).symm
  let U := U₁ ∩ (chartAt B x).source
  have hU : IsOpen U := hU₁.inter (chartAt B x).open_source
  have hx : x ∈ U := ⟨hx₁, mem_chart_source B x⟩
  let e : Fin 2 → Π y : M, TangentSpace I y := fun j y ↦ e₁ (idx j) y
  have horth (y : M) (hy : y ∈ U) : Orthonormal ℝ (fun j ↦ e j y) :=
    (horth₁ y hy.1).comp idx idx.injective
  have hframe : IsLocalFrameOn I B ∞ e U := by
    refine ⟨fun hy ↦ (horth _ hy).linearIndependent, fun {y} hy ↦ ?_, fun j y hy ↦ ?_⟩
    · have hr : range (fun j : Fin 2 ↦ e j y) = range (fun j ↦ e₁ j y) := by
        ext z
        constructor
        · rintro ⟨j, rfl⟩
          exact ⟨idx j, rfl⟩
        · rintro ⟨j, rfl⟩
          exact ⟨idx.symm j, by simp [e]⟩
      rw [hr]
      exact hframe₁.generating hy.1
    · exact (hframe₁.contMDiffOn (idx j) y hy.1).mono inter_subset_left
  obtain ⟨δ, hδ⟩ := exists_direction hframe hx (horth x hx) (F q).property
  let pos (z : UnitSphere g) := inner ℝ (direction e z.val.proj δ) z.val.snd
  have hpos : 0 < pos (F q) := by
    change 0 < inner ℝ (direction e x δ) (F q).val.snd
    rw [hδ, real_inner_self_eq_norm_sq, (F q).property]
    norm_num
  have hposCont : ContinuousAt pos (F q) := by
    have hsection := ((hframe.contMDiffAt hU hx 0).const_smul_section
      (a := Real.cos δ)).add_section ((hframe.contMDiffAt hU hx 1).const_smul_section
      (a := Real.sin δ))
    exact (contMDiffAt_metric_component (z := (F q).val)
      (v := fun y ↦ direction e y δ) hsection).continuousAt.comp
        continuous_subtypeVal.continuousAt
  have hnear : {s | (F s).val.proj ∈ U ∧ 0 < pos (F s)} ∈ 𝓝 q :=
    inter_mem (((baseProjection g).continuous.comp hcont).continuousAt.preimage_mem_nhds
      (hU.mem_nhds hx)) ((hposCont.comp hcont.continuousAt).preimage_mem_nhds
        (isOpen_Ioi.mem_nhds hpos))
  obtain ⟨r, hr, hrsub⟩ := Metric.mem_nhds_iff.mp hnear
  let K := closedBall q (r / 2)
  have hK : IsCompact K := isCompact_closedBall _ _
  have hpatch (s : ℝ × ℝ) (hs : s ∈ K) : (F s).val.proj ∈ U ∧ 0 < pos (F s) :=
    hrsub (closedBall_subset_ball (by linarith) hs)
  let read (z : UnitSphere g) := (extChartAt I x z.val.proj, polarAngle e z.val.proj δ z.val.snd)
  have hread_smooth : ContDiffOn ℝ ∞ (read ∘ F) K := by
    intro s hs
    have hread := contMDiffAt_local_polar_read hU (o := x) inter_subset_right hframe
      (hpatch s hs).1 (hpatch s hs).2
    exact (contMDiffAt_iff_contDiffAt.mp (hread.comp s (hF s))).contDiffWithinAt
  have hread_image : MeasurableSet (read '' (F '' K)) := by
    rw [← image_comp]
    exact (hK.image_of_continuousOn hread_smooth.continuousOn).measurableSet
  refine ⟨K, closedBall_mem_nhds _ (by positivity), hK, ?_⟩
  rw [local_liouville_polar_apply g hU inter_subset_right e hframe horth δ (F '' K)
    (hK.image hcont).measurableSet (fun _ ⟨s, hs, he⟩ ↦ he ▸ hpatch s hs) hread_image]
  have hnull : ((Module.finBasis ℝ B).addHaar.prod (volume : Measure ℝ))
      (read '' (F '' K)) = 0 := by
    rw [← image_comp]
    exact addHaar_image_eq_zero_of_finrank_lt _ (hread_smooth.differentiableOn (by simp))
      (by simp [Module.finrank_prod, Fact.out (p := finrank ℝ B = 2)])
  rw [Measure.restrict_eq_zero.mpr hnull, lintegral_zero_measure]

/-- Smooth two-parameter phase families are Borel and Liouville-null. -/
private theorem smooth_phase_range_null
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M] (g : SmoothMetric B M)
    (F : ℝ × ℝ → UnitSphere g)
    (hF : ContMDiff 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ∞ (fun s ↦ (F s).val)) :
    MeasurableSet (range F) ∧ (unnormalizedLiouville g : Measure (UnitSphere g)) (range F) = 0 := by
  have hcont : Continuous F := Continuous.subtype_mk hF.continuous _
  choose K hK hcompact hnull using compact_neighborhood_null_phase_image g F hF
  obtain ⟨s, hs, hcover⟩ := TopologicalSpace.countable_cover_nhds hK
  rw [← image_univ, ← hcover, image_iUnion₂]
  exact ⟨MeasurableSet.biUnion hs (fun x _ ↦ (hcompact x |>.image hcont).measurableSet),
    (measure_biUnion_null_iff hs).mpr (fun x _ ↦ hnull x)⟩

/-- The measurable inverse image of a downstairs null set has zero mass for
a measure satisfying the local sheet identity. -/
private theorem mixed_sheet_preimage_null
    {D M Z : Type*} [TopologicalSpace D] [TopologicalSpace M] [SecondCountableTopology D]
    [MeasurableSpace D] [BorelSpace D] [MeasurableSpace Z]
    (p : C(D, M)) (hp : IsCoveringMap p) (b : Z → M) (ν : Measure Z) (ρ : Measure (D × Z))
    (hρ : ∀ W : Set D, IsOpen W → InjOn p W →
      (ρ.restrict (W ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' W)))
    {S : Set Z} (hS : MeasurableSet S) (hν : ν S = 0) : ρ (Prod.snd ⁻¹' S) = 0 := by
  choose W hW hx hpinj using hp.isLocalHomeomorph.isLocallyInjective
  obtain ⟨s, hs, hcover⟩ := TopologicalSpace.countable_cover_nhds
    (fun x ↦ (hW x).mem_nhds (hx x))
  have hpieces : Prod.snd ⁻¹' S = ⋃ x ∈ s, W x ×ˢ S := by
    ext q
    constructor
    · intro hq
      have hq₁ : q.1 ∈ ⋃ x ∈ s, W x := hcover.symm ▸ mem_univ _
      obtain ⟨x, hx', hWq⟩ := mem_iUnion₂.mp hq₁
      exact mem_iUnion₂.mpr ⟨x, hx', hWq, hq⟩
    · intro hq
      obtain ⟨_, _, _, hq₂⟩ := mem_iUnion₂.mp hq
      exact hq₂
  rw [hpieces]
  apply (measure_biUnion_null_iff hs).mpr
  intro x _
  have heq : Prod.snd ⁻¹' S ∩ (W x ×ˢ univ) = W x ×ˢ S := by
    ext q
    simp [and_comm]
  have hsheet := congrArg (fun μ : Measure Z ↦ μ S) (hρ (W x) (hW x) (hpinj x))
  rw [Measure.map_apply measurable_snd hS, Measure.restrict_apply (measurable_snd hS), heq,
    Measure.restrict_apply hS] at hsheet
  exact hsheet.trans (measure_mono_null inter_subset_left hν)

section TangentFamilies

open Grassmannian Grassmannian.SmoothMetric

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

/-- Normalization in the target metric is smooth on the nonzero source velocity
curve. The derivative of the metric evaluation is taken in the ambient bundle. -/
private theorem mixed_smooth_radial_orbit (g h : SmoothMetric B M) (v : UnitSphere g) :
    ContMDiff 𝓘(ℝ) (IB).tangent ∞
      (fun s : ℝ ↦ (radial g h (geodesicFlow g s v)).val) := by
  have hinner : ∀ s : ℝ, ContMDiffAt 𝓘(ℝ) 𝓘(ℝ) ∞
      (fun t : ℝ ↦ h.inner (geodesicFlow g t v).val.proj (geodesicFlow g t v).val.snd
        (geodesicFlow g t v).val.snd) s := by
    intro s
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    have hflow := (UnitTangent.smooth_sprayFlow (I := IB) (M := M)).comp
      (contMDiff_id.prodMk (contMDiff_const (c := v.val)))
    exact (isSmoothMetricFamilyOn_const h univ).contMDiffAt_inner_comp
      (b := fun t : ℝ ↦ (geodesicFlow g t v).val.proj)
      (v := fun t : ℝ ↦ (geodesicFlow g t v).val.snd)
      (w := fun t : ℝ ↦ (geodesicFlow g t v).val.snd) le_rfl
      (contMDiffAt_const (c := (0 : ℝ))) (Eventually.of_forall fun _ ↦ mem_univ _)
      (hflow s) (hflow s)
  intro s
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hflow := (Grassmannian.UnitTangent.smooth_sprayFlow (I := IB) (M := M)).comp
    (contMDiff_id.prodMk (contMDiff_const (c := v.val)))
  have hp := h.pos _ _ (g.unit_ne_zero (geodesicFlow g s v))
  exact (((hinner s).sqrt hp.ne').inv₀ (Real.sqrt_pos.mpr hp).ne').smul_totalSpace (hflow s)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
/-- The reversal of a smooth sphere-valued curve is smooth as a tangent-bundle curve. -/
private theorem mixed_smooth_reverse (g : SmoothMetric B M) (F : ℝ → UnitSphere g)
    (hF : ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ (F t).val)) :
    ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ (reversal g (F t)).val) := by
  change ContMDiff 𝓘(ℝ) (IB).tangent ∞
    (fun t ↦ (⟨(F t).val.proj, -(F t).val.snd⟩ : TangentBundle IB M))
  simpa only [neg_one_smul] using
    (contMDiff_const (c := (-1 : ℝ))).smul_totalSpace hF

/-- Saturating a smooth family of unit vectors by the geodesic flow is a
smooth two-parameter map into the ambient tangent bundle. -/
private theorem mixed_smooth_saturation (g : SmoothMetric B M) (F : ℝ → UnitSphere g)
    (hF : ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ (F t).val)) :
    ContMDiff 𝓘(ℝ, ℝ × ℝ) (IB).tangent ∞
      (fun q : ℝ × ℝ ↦ (geodesicFlow g q.1 (F q.2)).val) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hs := (Grassmannian.UnitTangent.smooth_sprayFlow (I := IB) (M := M)).comp
    (contMDiff_fst.prodMk (hF.comp contMDiff_snd))
  rw [← modelWithCornersSelf_prod, chartedSpaceSelf_prod] at hs
  exact hs

end TangentFamilies

/-- Tangencies force the entire downstairs target orbit to remain in the null
union of the two flow-saturated tangent families. -/
private theorem mixed_tangent_lines_null
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g h : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M)) (hp : IsCoveringMap p)
    (c : C(ℝ, Metric.ball (0 : ℂ) 1)) (v : UnitSphere g) :
    let paths := C(ℝ, Metric.ball (0 : ℂ) 1)
    letI : MeasurableSpace paths := borel paths
    ∀ (τ : Measure paths) (initial : paths → UnitSphere h), Measurable initial →
      (endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ →
      (∀ᵐ d ∂τ, ∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (initial d))) →
      τ {d | (∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (initial d))) ∧
        ∃ s t : ℝ, c s = d t ∧
          (radial g h (geodesicFlow g s v) = geodesicFlow h t (initial d) ∨
            radial g h (geodesicFlow g s v) = reversal h (geodesicFlow h t (initial d)))} = 0 := by
  dsimp only
  let paths := C(ℝ, Metric.ball (0 : ℂ) 1)
  let _ : MeasurableSpace paths := borel paths
  have _ : BorelSpace paths := ⟨rfl⟩
  intro τ initial hi hτ hlift
  let T : Set paths := {d | (∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t (initial d))) ∧
    ∃ s t : ℝ, c s = d t ∧
      (radial g h (geodesicFlow g s v) = geodesicFlow h t (initial d) ∨
        radial g h (geodesicFlow g s v) = reversal h (geodesicFlow h t (initial d)))}
  change τ T = 0
  let plus (s : ℝ) := radial g h (geodesicFlow g s v)
  let minus (s : ℝ) := reversal h (plus s)
  let positiveFamily (q : ℝ × ℝ) := geodesicFlow h q.1 (plus q.2)
  let negativeFamily (q : ℝ × ℝ) := geodesicFlow h q.1 (minus q.2)
  have hplus := mixed_smooth_radial_orbit g h v
  obtain ⟨hmPlus, hnPlus⟩ := smooth_phase_range_null h positiveFamily
    (mixed_smooth_saturation h plus hplus)
  obtain ⟨hmMinus, hnMinus⟩ := smooth_phase_range_null h negativeFamily
    (mixed_smooth_saturation h minus (mixed_smooth_reverse h plus hplus))
  let S := range positiveFamily ∪ range negativeFamily
  have hmS : MeasurableSet S := hmPlus.union hmMinus
  have hnS : (unnormalizedLiouville h : Measure (UnitSphere h)) S = 0 :=
    measure_union_null hnPlus hnMinus
  let phase (q : paths × ℝ) := (q.1 q.2, geodesicFlow h q.2 (initial q.1))
  have hphase : Measurable phase :=
    (continuous_fst.eval continuous_snd).measurable.prodMk
      ((geodesicFlow h).cont'.measurable.comp (measurable_snd.prodMk (hi.comp measurable_fst)))
  have hsheet := mixed_sheet_lift_of_initial h p hp τ initial hτ hlift
  have hzero := mixed_sheet_preimage_null p hp (baseProjection h)
    (unnormalizedLiouville h : Measure (UnitSphere h)) ((τ.prod (volume : Measure ℝ)).map phase)
    hsheet.2 hmS hnS
  rw [Measure.map_apply hphase (measurable_snd hmS)] at hzero
  have hsub : T ×ˢ Icc (0 : ℝ) 1 ⊆ phase ⁻¹' (Prod.snd ⁻¹' S) := by
    rintro ⟨d, u⟩ ⟨⟨_, s, t, _, ht⟩, _⟩
    change geodesicFlow h u (initial d) ∈ S
    have hshift : geodesicFlow h (u - t) (geodesicFlow h t (initial d)) =
        geodesicFlow h u (initial d) := by
      rw [← Flow.map_add, sub_add_cancel]
    rcases ht with hp | hm
    · exact Or.inl ⟨(u - t, s), congrArg (geodesicFlow h (u - t)) hp |>.trans hshift⟩
    · have he : minus s = geodesicFlow h t (initial d) :=
        (congrArg (reversal h) hm).trans (h.reverse_involutive _)
      exact Or.inr ⟨(u - t, s), (congrArg (geodesicFlow h (u - t)) he).trans hshift⟩
  simpa only [Measure.prod_prod, Real.volume_Icc, sub_zero, ENNReal.ofReal_one, mul_one]
    using measure_mono_null hsub hzero

private theorem mixed_ae_notMem_of_null {A : Type*} [MeasurableSpace A]
    {μ : Measure A} {S : Set A} (h : μ S = 0) : ∀ᵐ x ∂μ, x ∉ S := by
  rw [MeasureTheory.ae_iff, show {x | ¬ x ∉ S} = S by ext x; simp]
  exact h

/-- Linked mixed-metric lines meet, and tangent target lines have zero
Liouville transverse mass. -/
theorem mixedTangenciesNull
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h k : SmoothMetric B M) (hg : NoConjugatePoints g) (_hh : NoConjugatePoints h) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(k.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    let paths := C(ℝ, disk)
    letI : MeasurableSpace paths := borel paths
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
        (action : FundamentalGroup M o →* (E ≃ₜ E)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        let isLiftG : paths → UnitSphere g → Prop := fun c v ↦
          ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)
        let isLiftH : paths → UnitSphere h → Prop := fun d w ↦
          ∀ t : ℝ, p (d t) = baseProjection h (geodesicFlow h t w)
        let hasEnds : paths → E → Prop := fun c x ↦ ∃ a b : ℂ,
          Tendsto (fun t ↦ (c t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b) ∧ (a + b, a * b) = x.val
        let linked : Set (E × E) := (currentIntersection action).1
        ∀ (c : paths) (v : UnitSphere g) (x : E), isLiftG c v → hasEnds c x →
          (∀ (d : paths) (w : UnitSphere h) (y : E), isLiftH d w → hasEnds d y →
            (x, y) ∈ linked → ∃ s t : ℝ, c s = d t) ∧
          ∀ (C : Measure E) (τ : Measure paths) (ends : paths → E) (initial : paths → UnitSphere h),
            liouvilleCurrent h p hp C → (endpointCurrent h p hp).2.1 (unnormalizedLiouville h) τ →
            Measurable ends → (∀ᵐ d ∂τ, hasEnds d (ends d)) → τ.map ends = C →
            Measurable initial → (∀ᵐ d ∂τ, isLiftH d (initial d)) →
            let tangent : UnitSphere h → ℝ → ℝ → Prop := fun w s t ↦
              radial g h (geodesicFlow g s v) = geodesicFlow h t w ∨
                radial g h (geodesicFlow g s v) = reversal h (geodesicFlow h t w)
            let tangentLines : Set paths := {d | isLiftH d (initial d) ∧
              ∃ s t : ℝ, c s = d t ∧ tangent (initial d) s t}
            τ tangentLines = 0 ∧
              (∀ᵐ d ∂τ, (x, ends d) ∈ linked →
                ∃ s t : ℝ, c s = d t ∧ ¬tangent (initial d) s t) :=
  by
    dsimp only
    let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    intro e p hp he hdisk deck boundary action _ _ _ c v x hc hx
    let _ : Nonempty M := ⟨o⟩
    let _ : MeasurableSpace C(ℝ, Metric.ball (0 : ℂ) 1) := borel _
    have hinj := tracked_source_injective g k hg o e p he hdisk c v hc
    obtain ⟨a, b, ha, hb, hab⟩ := hx
    have hmeet (d : C(ℝ, Metric.ball (0 : ℂ) 1)) (y : Measures.EndpointPair)
        (hy : ∃ a b : ℂ, Tendsto (fun t ↦ (d t).val) atBot (𝓝 a) ∧
          Tendsto (fun t ↦ (d t).val) atTop (𝓝 b) ∧ (a + b, a * b) = y.val)
        (hlink : (x, y) ∈ (currentIntersection action).1) : ∃ s t : ℝ, c s = d t := by
      obtain ⟨x', y', hx', hy', hxy⟩ := hy
      exact DiskCrosscut.meeting_of_linked action c d hinj ha hb hx' hy' hab hxy hlink
    refine ⟨fun d _ y _ hy hlink ↦ hmeet d y hy hlink, ?_⟩
    intro C τ ends initial _ hτ _ hends _ hi hlift
    have hnull := mixed_tangent_lines_null g h p hp c v τ initial hi hτ hlift
    refine ⟨hnull, ?_⟩
    have hnot := mixed_ae_notMem_of_null hnull
    filter_upwards [hlift, hends, hnot] with d hd hE hN hlink
    obtain ⟨s, t, hst⟩ := hmeet d (ends d) hE hlink
    exact ⟨s, t, hst, fun ht ↦ hN ⟨hd, s, t, hst, ht⟩⟩

end Grassmannian.Surfaces
