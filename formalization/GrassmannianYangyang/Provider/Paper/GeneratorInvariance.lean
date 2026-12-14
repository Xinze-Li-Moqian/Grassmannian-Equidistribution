module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import TauCeti.Dynamics.Flow.Conjugacy
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianEquidistribution.Dynamics.Flow.Generator
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MetricDependence
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Geometry.Manifold.Algebra.LieGroup
import Mathlib.Geometry.Manifold.BumpFunction
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
import Mathlib.Geometry.Manifold.VectorBundle.Riemannian
import Mathlib.Topology.ContinuousMap.StoneWeierstrass
import TauCeti.Geometry.Manifold.VectorBundle.Scalar

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

section GeneratorHelpers

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TB" => TangentBundle 𝓘(ℝ, B) M

omit [FiniteDimensional ℝ B] in
private theorem contMDiff_inner_diag (h : SmoothMetric B M) :
    ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞
      (fun u : TB ↦ h.inner u.proj u.snd u.snd) := by
  intro u
  have hv : ContMDiffAt (IB).tangent ((IB).prod 𝓘(ℝ, B)) ∞
      (fun w : TB ↦ (w : TotalSpace B (TangentSpace IB))) u := contMDiffAt_id
  have hb : ContMDiffAt (IB).tangent IB ∞ (fun w : TB ↦ w.proj) u :=
    (contMDiffAt_totalSpace_iff.mp hv).1
  have hpair : ContMDiffAt (IB).tangent ((IB).prod 𝓘(ℝ, ℝ)) ∞
      (fun w : TB ↦
        TotalSpace.mk' ℝ (E := Bundle.Trivial M ℝ) w.proj (h.inner w.proj w.snd w.snd)) u :=
    ContMDiffWithinAt.clm_bundle_apply₂ (F₁ := B) (F₂ := B)
      (h.contMDiff.contMDiffAt.comp u hb) hv hv
  exact (contMDiffAt_totalSpace_iff.mp hpair).2

private def radialExtension (a b : SmoothMetric B M) (u : TB) : TB :=
  ⟨u.proj,
    (Real.sqrt (b.inner u.proj u.snd u.snd +
      (a.inner u.proj u.snd u.snd - 1) ^ 2))⁻¹ • u.snd⟩

omit [FiniteDimensional ℝ B] in
private theorem radialExtension_denom_pos (a b : SmoothMetric B M) (u : TB) :
    0 < b.inner u.proj u.snd u.snd + (a.inner u.proj u.snd u.snd - 1) ^ 2 := by
  by_cases h0 : u.snd = 0
  · simp [h0]
  · have hb : 0 < b.inner u.proj u.snd u.snd := b.pos u.proj u.snd h0
    positivity

omit [FiniteDimensional ℝ B] in
private theorem contMDiff_radialExtension (a b : SmoothMetric B M) :
    ContMDiff (IB).tangent (IB).tangent ∞ (radialExtension a b) := by
  have ha := contMDiff_inner_diag a
  have hb := contMDiff_inner_diag b
  have hden : ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞
      (fun u : TB ↦ b.inner u.proj u.snd u.snd + (a.inner u.proj u.snd u.snd - 1) ^ 2) :=
    hb.add ((ha.sub contMDiff_const).pow 2)
  have hsqrt : ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞
      (fun u : TB ↦
        Real.sqrt (b.inner u.proj u.snd u.snd + (a.inner u.proj u.snd u.snd - 1) ^ 2)) := by
    intro u
    exact ((Real.contDiffAt_sqrt (radialExtension_denom_pos a b u).ne').contMDiffAt).comp u (hden u)
  have hinv : ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞
      (fun u : TB ↦
        (Real.sqrt (b.inner u.proj u.snd u.snd + (a.inner u.proj u.snd u.snd - 1) ^ 2))⁻¹) :=
    hsqrt.inv₀ fun u ↦ (Real.sqrt_pos.mpr (radialExtension_denom_pos a b u)).ne'
  exact hinv.smul_totalSpace (contMDiff_id : ContMDiff (IB).tangent ((IB).prod 𝓘(ℝ, B)) ∞ id)

private theorem radialExtension_eq_radial (a b : SmoothMetric B M) (z : UnitSphere a) :
    radialExtension a b z.val = (radial a b z).val := by
  have h1 : a.inner z.val.proj z.val.snd z.val.snd = 1 := a.unit_inner z
  change (⟨z.val.proj, _⟩ : TB) = b.normalizeVector z.val
  simp only [GrassmannianEquidistribution.SmoothMetric.normalizeVector, h1, sub_self, sq,
    mul_zero, add_zero]

omit [FiniteDimensional ℝ B] in
private theorem continuous_deriv_zero_of_contMDiff
    {H : TB × ℝ → ℝ}
    (hH : ContMDiff ((IB).tangent.prod 𝓘(ℝ, ℝ)) 𝓘(ℝ, ℝ) ∞ H) :
    Continuous (fun u : TB ↦ deriv (fun s : ℝ ↦ H (u, s)) 0) := by
  rw [continuous_iff_continuousAt]
  intro u₀
  let e := extChartAt (IB).tangent u₀
  have hcd : ContDiffAt ℝ ∞ (fun p : (B × B) × ℝ ↦ H (e.symm p.1, p.2)) (e u₀, 0) := by
    have hm := (contMDiffAt_iff.mp (hH (u₀, 0))).2
    simpa only [e, extChartAt_prod, PartialEquiv.prod_symm, PartialEquiv.prod_coe,
      extChartAt_model_space_eq_id, PartialEquiv.refl_symm, PartialEquiv.refl_coe, id_eq,
      ModelWithCorners.range_prod, modelWithCornersSelf_coe, Set.range_id,
      Set.univ_prod_univ, Function.id_comp, Function.comp_def, contDiffWithinAt_univ] using hm
  have hfd : ContinuousAt
      (fderiv ℝ (fun q : (B × B) × ℝ ↦ H (e.symm q.1, q.2))) (e u₀, 0) :=
    (hcd.fderiv_right (m := 0) (by simp)).continuousAt
  have hval : ContinuousAt
      (fun p : (B × B) × ℝ ↦
        fderiv ℝ (fun q : (B × B) × ℝ ↦ H (e.symm q.1, q.2)) p ((0 : B × B), (1 : ℝ)))
      (e u₀, 0) :=
    (ContinuousLinearMap.apply ℝ ℝ ((0 : B × B), (1 : ℝ))).continuous.continuousAt.comp hfd
  have hderiv_p : ContinuousAt
      (fun p : (B × B) × ℝ ↦ deriv (fun s : ℝ ↦ H (e.symm p.1, s)) p.2) (e u₀, 0) := by
    refine hval.congr ?_
    filter_upwards [(hcd.of_le (m := (1 : ℕ∞)) (by simp)).eventually (by simp)] with p hp
    have h1 : HasDerivAt (fun s : ℝ ↦ (p.1, s)) ((0 : B × B), (1 : ℝ)) p.2 :=
      (hasDerivAt_const p.2 p.1).prodMk (hasDerivAt_id p.2)
    have h2 : HasDerivAt (fun s : ℝ ↦ H (e.symm p.1, s))
        (fderiv ℝ (fun q : (B × B) × ℝ ↦ H (e.symm q.1, q.2)) p
          ((0 : B × B), (1 : ℝ))) p.2 := by
      simpa only [Function.comp_def] using
        (hp.differentiableAt (by simp)).hasFDerivAt.comp_hasDerivAt p.2 h1
    exact h2.deriv.symm
  have hd : ContinuousAt (fun y : B × B ↦ deriv (fun s : ℝ ↦ H (e.symm y, s)) 0) (e u₀) :=
    hderiv_p.comp (f := fun y : B × B ↦ (y, (0 : ℝ)))
      (continuousAt_id.prodMk continuousAt_const)
  have hcomp : ContinuousAt (fun u : TB ↦ deriv (fun s : ℝ ↦ H (e.symm (e u), s)) 0) u₀ :=
    hd.comp (continuousAt_extChartAt (I := (IB).tangent) u₀)
  refine hcomp.congr ?_
  filter_upwards [extChartAt_source_mem_nhds (I := (IB).tangent) u₀] with u hu
  simp only [e, PartialEquiv.left_inv _ hu]

omit [FiniteDimensional ℝ B] in
private theorem ambient_hasDerivAt_zero_of_contMDiff
    {H : TB × ℝ → ℝ}
    (hH : ContMDiff ((IB).tangent.prod 𝓘(ℝ, ℝ)) 𝓘(ℝ, ℝ) ∞ H) (u : TB) :
    HasDerivAt (fun s : ℝ ↦ H (u, s)) (deriv (fun s : ℝ ↦ H (u, s)) 0) 0 := by
  have hs : ContMDiff 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) ∞ (fun s : ℝ ↦ H (u, s)) :=
    hH.comp (contMDiff_const.prodMk contMDiff_id)
  exact ((contMDiff_iff_contDiff.mp hs).differentiable (by simp) 0).hasDerivAt

private theorem contMDiff_sprayFlow_eval [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) {F : TB → ℝ} (hF : ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ F) :
    ContMDiff ((IB).tangent.prod 𝓘(ℝ, ℝ)) 𝓘(ℝ, ℝ) ∞
      (fun p : TB × ℝ ↦ F (GrassmannianEquidistribution.metricSprayFlow g p.2 p.1)) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hsp : ContMDiff (𝓘(ℝ, ℝ).prod (IB).tangent) (IB).tangent ∞
      (fun p : ℝ × TB ↦ GrassmannianEquidistribution.metricSprayFlow g p.1 p.2) :=
    GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow
  exact hF.comp (hsp.comp (contMDiff_snd.prodMk contMDiff_fst))

private theorem metricSprayFlow_unitSphere_val [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (t : ℝ) (z : UnitSphere g) :
    (geodesicFlow g t z).val = GrassmannianEquidistribution.metricSprayFlow g t z.val := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  exact GrassmannianEquidistribution.UnitTangent.flow_val t z

variable [CompactSpace M] [T2Space M] [SecondCountableTopology M]

private def ambientSmoothSubalgebra (h : SmoothMetric B M) :
    Subalgebra ℝ C(UnitSphere h, ℝ) where
  carrier := {f : C(UnitSphere h, ℝ) |
    ∃ F : TB → ℝ,
      ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ F ∧ ∀ z : UnitSphere h, f z = F z.val}
  mul_mem' := by
    rintro _ _ ⟨F, hF, rfl_F⟩ ⟨G, hG, rfl_G⟩
    exact ⟨fun u ↦ F u * G u, hF.mul hG, fun z ↦ by simp [rfl_F, rfl_G]⟩
  add_mem' := by
    rintro _ _ ⟨F, hF, rfl_F⟩ ⟨G, hG, rfl_G⟩
    exact ⟨fun u ↦ F u + G u, hF.add hG, fun z ↦ by simp [rfl_F, rfl_G]⟩
  algebraMap_mem' r := ⟨fun _ ↦ r, contMDiff_const, fun _ ↦ rfl⟩

omit [CompactSpace M] [SecondCountableTopology M] in
private theorem ambientSmoothSubalgebra_separatesPoints (h : SmoothMetric B M) :
    (ambientSmoothSubalgebra h).SeparatesPoints := by
  intro z₁ z₂ hne
  have hval : z₁.val ≠ z₂.val := fun he ↦ hne (Subtype.ext he)
  have hmem : ({z₂.val}ᶜ : Set TB) ∈ 𝓝 z₁.val := isOpen_compl_singleton.mem_nhds hval
  obtain ⟨b, -, hb⟩ :=
    (SmoothBumpFunction.nhds_basis_tsupport (I := (IB).tangent) z₁.val).mem_iff.mp hmem
  have h2 : b z₂.val = 0 := by
    by_contra hnz
    exact hb (subset_tsupport (b : TB → ℝ) hnz) rfl
  refine ⟨fun z : UnitSphere h ↦ b z.val,
    ⟨⟨fun z : UnitSphere h ↦ b z.val, b.continuous.comp continuous_subtypeVal⟩,
      ⟨b, b.contMDiff, fun _ ↦ rfl⟩, rfl⟩, ?_⟩
  simp [h2]

private theorem finiteMeasure_eq_of_forall_ambient_smooth
    (h : SmoothMetric B M) (μ₁ μ₂ : FiniteMeasure (UnitSphere h))
    (heq : ∀ (F : TB → ℝ), ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ F →
      ∫ z : UnitSphere h, F z.val ∂(μ₁ : Measure (UnitSphere h)) =
        ∫ z : UnitSphere h, F z.val ∂(μ₂ : Measure (UnitSphere h))) :
    μ₁ = μ₂ := by
  apply FiniteMeasure.ext_of_forall_integral_eq
  intro f
  apply eq_of_forall_dist_le
  intro ε hε
  let M_mass : ℝ :=
    (μ₁ : Measure (UnitSphere h)).real univ + (μ₂ : Measure (UnitSphere h)).real univ + 1
  have hM : 0 < M_mass := by positivity
  obtain ⟨g, hg⟩ := ContinuousMap.exists_mem_subalgebra_near_continuousMap_of_separatesPoints
    (ambientSmoothSubalgebra h) (ambientSmoothSubalgebra_separatesPoints h) f.toContinuousMap
    (ε / M_mass) (div_pos hε hM)
  obtain ⟨F, hF, hFg⟩ := g.2
  have hgi :
      ∫ z : UnitSphere h, (g : C(UnitSphere h, ℝ)) z ∂(μ₁ : Measure (UnitSphere h)) =
      ∫ z : UnitSphere h, (g : C(UnitSphere h, ℝ)) z ∂(μ₂ : Measure (UnitSphere h)) := by
    simp_rw [hFg]
    exact heq F hF
  have hbound : ∀ (ν : FiniteMeasure (UnitSphere h)),
      ‖∫ z : UnitSphere h, f z ∂(ν : Measure (UnitSphere h)) -
          ∫ z : UnitSphere h, (g : C(UnitSphere h, ℝ)) z ∂(ν : Measure (UnitSphere h))‖ ≤
        (ε / M_mass) * (ν : Measure (UnitSphere h)).real univ := by
    intro ν
    have hf_int : Integrable (fun z : UnitSphere h ↦ f z) (ν : Measure (UnitSphere h)) :=
      f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have hg_int : Integrable (fun z : UnitSphere h ↦ (g : C(UnitSphere h, ℝ)) z)
        (ν : Measure (UnitSphere h)) :=
      g.1.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    rw [← integral_sub hf_int hg_int]
    apply norm_integral_le_of_norm_le_const
    filter_upwards with z
    have hdist : ‖(g : C(UnitSphere h, ℝ)) z - f z‖ ≤ ε / M_mass := by
      have := ContinuousMap.norm_coe_le_norm ((g : C(UnitSphere h, ℝ)) - f.toContinuousMap) z
      exact this.trans hg.le
    simpa only [norm_sub_rev] using hdist
  have htri : dist (∫ z : UnitSphere h, f z ∂(μ₁ : Measure (UnitSphere h)))
      (∫ z : UnitSphere h, f z ∂(μ₂ : Measure (UnitSphere h))) ≤
      (ε / M_mass) * ((μ₁ : Measure (UnitSphere h)).real univ +
        (μ₂ : Measure (UnitSphere h)).real univ) := by
    rw [Real.dist_eq]
    calc |∫ z, f z ∂(μ₁ : Measure (UnitSphere h)) -
            ∫ z, f z ∂(μ₂ : Measure (UnitSphere h))|
        = |(∫ z, f z ∂(μ₁ : Measure (UnitSphere h)) -
              ∫ z, (g : C(UnitSphere h, ℝ)) z ∂(μ₁ : Measure (UnitSphere h))) -
            (∫ z, f z ∂(μ₂ : Measure (UnitSphere h)) -
              ∫ z, (g : C(UnitSphere h, ℝ)) z ∂(μ₂ : Measure (UnitSphere h)))| := by
          rw [hgi]; ring_nf
      _ ≤ ‖∫ z, f z ∂(μ₁ : Measure (UnitSphere h)) -
              ∫ z, (g : C(UnitSphere h, ℝ)) z ∂(μ₁ : Measure (UnitSphere h))‖ +
          ‖∫ z, f z ∂(μ₂ : Measure (UnitSphere h)) -
              ∫ z, (g : C(UnitSphere h, ℝ)) z ∂(μ₂ : Measure (UnitSphere h))‖ := by
          simpa only [Real.norm_eq_abs] using abs_sub _ _
      _ ≤ (ε / M_mass) * (μ₁ : Measure (UnitSphere h)).real univ +
          (ε / M_mass) * (μ₂ : Measure (UnitSphere h)).real univ :=
          add_le_add (hbound μ₁) (hbound μ₂)
      _ = _ := by ring
  have hle : (μ₁ : Measure (UnitSphere h)).real univ +
      (μ₂ : Measure (UnitSphere h)).real univ ≤ M_mass := by
    dsimp only [M_mass]; linarith
  calc dist _ _ ≤ (ε / M_mass) * ((μ₁ : Measure (UnitSphere h)).real univ +
        (μ₂ : Measure (UnitSphere h)).real univ) := htri
    _ ≤ (ε / M_mass) * M_mass := mul_le_mul_of_nonneg_left hle (div_pos hε hM).le
    _ = ε := div_mul_cancel₀ ε hM.ne'

private theorem flowInvariant_of_ambient_stationarity
    (h : SmoothMetric B M) (φ : Flow ℝ (UnitSphere h))
    (hdata : ∀ (F : TB → ℝ), ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ F →
      Continuous (fun z : UnitSphere h ↦ deriv (fun s : ℝ ↦ F (φ s z).val) 0) ∧
      (∀ z : UnitSphere h, HasDerivAt (fun s : ℝ ↦ F (φ s z).val)
        (deriv (fun s : ℝ ↦ F (φ s z).val) 0) 0) ∧
      (∀ t : ℝ, ∃ Ft : TB → ℝ, ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ Ft ∧
        ∀ z : UnitSphere h, Ft z.val = F (φ t z).val))
    (ν : FiniteMeasure (UnitSphere h))
    (hzero : ∀ (F : TB → ℝ), ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ F →
      ∫ z : UnitSphere h, deriv (fun s : ℝ ↦ F (φ s z).val) 0
        ∂(ν : Measure (UnitSphere h)) = 0) :
    ∀ (t : ℝ), ν.map (φ t) = ν := by
  intro t
  apply finiteMeasure_eq_of_forall_ambient_smooth h
  intro F hF
  obtain ⟨hDcont, hDderiv, htrans⟩ := hdata F hF
  let D : UnitSphere h → ℝ := fun z ↦ deriv (fun s : ℝ ↦ F (φ s z).val) 0
  let Φ : ℝ → UnitSphere h → ℝ := fun s z ↦ F (φ s z).val
  have hΦcont : ∀ s : ℝ, Continuous (Φ s) :=
    fun s ↦ hF.continuous.comp (continuous_subtypeVal.comp (φ.continuous_toFun s))
  obtain ⟨C, hC⟩ := isCompact_univ.exists_bound_of_continuousOn hDcont.continuousOn
  have hdiff_orbit : ∀ (s : ℝ) (z : UnitSphere h),
      HasDerivAt (fun u : ℝ ↦ Φ u z) (D (φ s z)) s := by
    intro s z
    have hshift : (fun u : ℝ ↦ Φ u z) = (fun u : ℝ ↦ F (φ (u - s) (φ s z)).val) := by
      funext u; simp [Φ, ← φ.map_add, sub_add_cancel]
    rw [hshift]
    simpa [Function.comp_def] using
      (hDderiv (φ s z)).scomp_of_eq s ((hasDerivAt_id' s).sub_const s) (sub_self s).symm
  have hderiv_int : ∀ s : ℝ,
      HasDerivAt (fun u : ℝ ↦ ∫ z : UnitSphere h, Φ u z ∂(ν : Measure (UnitSphere h)))
        (∫ z : UnitSphere h, D (φ s z) ∂(ν : Measure (UnitSphere h))) s := by
    intro s
    exact (hasDerivAt_integral_of_dominated_loc_of_deriv_le
      (F := Φ) (F' := fun u z ↦ D (φ u z)) (μ := (ν : Measure (UnitSphere h))) (x₀ := s)
      (bound := fun _ ↦ C) univ_mem
      (Eventually.of_forall fun u ↦ (hΦcont u).aestronglyMeasurable)
      ((hΦcont s).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      (hDcont.comp (φ.continuous_toFun s)).aestronglyMeasurable
      (Eventually.of_forall fun z u _ ↦ hC (φ u z) (mem_univ _))
      (integrable_const C)
      (Eventually.of_forall fun z u _ ↦ hdiff_orbit u z)).2
  have hderiv_zero : ∀ s : ℝ,
      deriv (fun u : ℝ ↦
        ∫ z : UnitSphere h, Φ u z ∂(ν : Measure (UnitSphere h))) s = 0 := by
    intro s
    rw [(hderiv_int s).deriv]
    obtain ⟨Fs, hFs, hFseq⟩ := htrans s
    have heq_D : ∀ z : UnitSphere h, D (φ s z) = deriv (fun u : ℝ ↦ Fs (φ u z).val) 0 := by
      intro z
      have hfn : (fun u : ℝ ↦ Fs (φ u z).val) = (fun u : ℝ ↦ F (φ u (φ s z)).val) := by
        funext u
        rw [hFseq (φ u z), ← φ.map_add, add_comm, φ.map_add]
      rw [hfn]
    simp_rw [heq_D]
    exact hzero Fs hFs
  have hconst :=
    is_const_of_deriv_eq_zero (fun s ↦ (hderiv_int s).differentiableAt) hderiv_zero t 0
  have hmap : ∫ z : UnitSphere h, F z.val
        ∂((ν.map (φ t) : FiniteMeasure (UnitSphere h)) : Measure (UnitSphere h)) =
      ∫ z : UnitSphere h, Φ t z ∂(ν : Measure (UnitSphere h)) := by
    rw [FiniteMeasure.toMeasure_map,
      integral_map (f := fun z : UnitSphere h ↦ F z.val)
        (φ.continuous_toFun t).measurable.aemeasurable
        (hF.continuous.comp continuous_subtypeVal).aestronglyMeasurable]
  rw [hmap, hconst]
  simp [Φ]

omit [SecondCountableTopology M] in
private theorem nativeFlow_ambient_data (g : SmoothMetric B M) (F : TB → ℝ)
    (hF : ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ F) :
    Continuous (fun z : UnitSphere g ↦ deriv (fun s : ℝ ↦ F (geodesicFlow g s z).val) 0) ∧
    (∀ z : UnitSphere g, HasDerivAt (fun s : ℝ ↦ F (geodesicFlow g s z).val)
      (deriv (fun s : ℝ ↦ F (geodesicFlow g s z).val) 0) 0) ∧
    (∀ t : ℝ, ∃ Ft : TB → ℝ, ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ Ft ∧
      ∀ z : UnitSphere g, Ft z.val = F (geodesicFlow g t z).val) := by
  have hH := contMDiff_sprayFlow_eval g hF
  have hEq : ∀ (z : UnitSphere g),
      (fun s : ℝ ↦ F (geodesicFlow g s z).val) =
        (fun s : ℝ ↦ F (GrassmannianEquidistribution.metricSprayFlow g s z.val)) :=
    fun z ↦ funext fun s ↦ congrArg F (metricSprayFlow_unitSphere_val g s z)
  refine ⟨?_, ?_, ?_⟩
  · simp_rw [hEq]
    exact (continuous_deriv_zero_of_contMDiff hH).comp continuous_subtypeVal
  · intro z
    simp_rw [hEq]
    exact ambient_hasDerivAt_zero_of_contMDiff hH z.val
  · intro t
    refine ⟨fun u ↦ F (GrassmannianEquidistribution.metricSprayFlow g t u),
      hH.comp (contMDiff_id.prodMk contMDiff_const),
      fun z ↦ congrArg F (metricSprayFlow_unitSphere_val g t z).symm⟩

omit [SecondCountableTopology M] in
private theorem conjFlow_ambient_data (r g : SmoothMetric B M) (F : TB → ℝ)
    (hF : ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ F) :
    Continuous (fun z : UnitSphere r ↦
      deriv (fun s : ℝ ↦ F ((radial g r).conjFlow (geodesicFlow g) s z).val) 0) ∧
    (∀ z : UnitSphere r, HasDerivAt
      (fun s : ℝ ↦ F ((radial g r).conjFlow (geodesicFlow g) s z).val)
      (deriv (fun s : ℝ ↦ F ((radial g r).conjFlow (geodesicFlow g) s z).val) 0) 0) ∧
    (∀ t : ℝ, ∃ Ft : TB → ℝ, ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ Ft ∧
      ∀ z : UnitSphere r, Ft z.val = F ((radial g r).conjFlow (geodesicFlow g) t z).val) := by
  let Fgr : TB → ℝ := fun u ↦ F (radialExtension g r u)
  have hFgr : ContMDiff (IB).tangent 𝓘(ℝ, ℝ) ∞ Fgr :=
    hF.comp (contMDiff_radialExtension g r)
  have hH0 := contMDiff_sprayFlow_eval g hFgr
  have hH : ContMDiff ((IB).tangent.prod 𝓘(ℝ, ℝ)) 𝓘(ℝ, ℝ) ∞
      (fun p : TB × ℝ ↦
        Fgr (GrassmannianEquidistribution.metricSprayFlow g p.2 (radialExtension r g p.1))) :=
    hH0.comp ((contMDiff_radialExtension r g).comp contMDiff_fst |>.prodMk contMDiff_snd)
  have hEq : ∀ (z : UnitSphere r) (s : ℝ),
      F ((radial g r).conjFlow (geodesicFlow g) s z).val =
        Fgr (GrassmannianEquidistribution.metricSprayFlow g s (radialExtension r g z.val)) := by
    intro z s
    rw [Homeomorph.conjFlow_apply]
    change F (radial g r (geodesicFlow g s (radial r g z))).val = _
    rw [← radialExtension_eq_radial g r, metricSprayFlow_unitSphere_val,
      ← radialExtension_eq_radial r g]
  refine ⟨?_, ?_, ?_⟩
  · simp_rw [hEq]
    exact (continuous_deriv_zero_of_contMDiff hH).comp continuous_subtypeVal
  · intro z
    simp_rw [hEq]
    exact ambient_hasDerivAt_zero_of_contMDiff hH z.val
  · intro t
    refine ⟨fun u ↦
        Fgr (GrassmannianEquidistribution.metricSprayFlow g t (radialExtension r g u)),
      hH.comp (contMDiff_id.prodMk contMDiff_const),
      fun z ↦ (hEq z t).symm⟩

private theorem integral_eq_zero_of_uniform_limit (r : SmoothMetric B M)
    {ν : ℕ → FiniteMeasure (UnitSphere r)} {ν₀ : FiniteMeasure (UnitSphere r)}
    (hν : Tendsto ν atTop (𝓝 ν₀))
    {A : ℕ → UnitSphere r → ℝ} {D : C(UnitSphere r, ℝ)}
    (hzero : ∀ n : ℕ, Integrable (A n) (ν n : Measure (UnitSphere r)) ∧
      ∫ z : UnitSphere r, A n z ∂(ν n : Measure (UnitSphere r)) = 0)
    (hunif : TendstoUniformly A D atTop) :
    ∫ z : UnitSphere r, D z ∂(ν₀ : Measure (UnitSphere r)) = 0 := by
  have hlimD :
      Tendsto (fun n : ℕ ↦ ∫ z : UnitSphere r, D z ∂(ν n : Measure (UnitSphere r)))
      atTop (𝓝 (∫ z : UnitSphere r, D z ∂(ν₀ : Measure (UnitSphere r)))) :=
    ((FiniteMeasure.continuous_integral_continuousMap D).tendsto ν₀).comp hν
  have hlim0 :
      Tendsto (fun n : ℕ ↦ ∫ z : UnitSphere r, D z ∂(ν n : Measure (UnitSphere r)))
      atTop (𝓝 (0 : ℝ)) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    let K : ℝ := (ν₀.mass : ℝ) + 1
    have hK : 0 < K := by positivity
    have hmass_ev : ∀ᶠ n : ℕ in atTop, ((ν n : Measure (UnitSphere r)).real univ) ≤ K := by
      have hmt : Tendsto (fun n : ℕ ↦ ((ν n).mass : ℝ)) atTop (𝓝 (ν₀.mass : ℝ)) :=
        (NNReal.continuous_coe.tendsto ν₀.mass).comp hν.mass
      filter_upwards [hmt.eventually (gt_mem_nhds (lt_add_one (ν₀.mass : ℝ)))] with n hn
      have hreal : (ν n : Measure (UnitSphere r)).real univ = ((ν n).mass : ℝ) := by
        rw [Measure.real, ← FiniteMeasure.ennreal_mass, ENNReal.coe_toReal]
      rw [hreal]
      exact hn.le
    have hunif_ev := (Metric.tendstoUniformly_iff.mp hunif) (ε / (2 * K))
      (div_pos hε (by positivity))
    obtain ⟨N, hN⟩ := (hmass_ev.and hunif_ev).exists_forall_of_atTop
    refine ⟨N, fun n hn ↦ ?_⟩
    obtain ⟨hmass_n, hdist_n⟩ := hN n hn
    obtain ⟨hAint, hAzero⟩ := hzero n
    have hDint : Integrable (fun z : UnitSphere r ↦ D z) (ν n : Measure (UnitSphere r)) :=
      D.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have hsub : ∫ z : UnitSphere r, D z ∂(ν n : Measure (UnitSphere r)) =
        ∫ z : UnitSphere r, (D z - A n z) ∂(ν n : Measure (UnitSphere r)) := by
      rw [integral_sub hDint hAint, hAzero, sub_zero]
    rw [Real.dist_eq, sub_zero, ← Real.norm_eq_abs, hsub]
    have hle := norm_integral_le_of_norm_le_const (μ := (ν n : Measure (UnitSphere r)))
      (C := ε / (2 * K)) (Eventually.of_forall fun z ↦ by
        have hz := hdist_n z
        rw [Real.dist_eq, ← Real.norm_eq_abs] at hz
        exact hz.le)
    calc ‖∫ z, (D z - A n z) ∂(ν n : Measure (UnitSphere r))‖
        ≤ (ε / (2 * K)) * (ν n : Measure (UnitSphere r)).real univ := hle
      _ ≤ (ε / (2 * K)) * K := mul_le_mul_of_nonneg_left hmass_n (div_pos hε (by positivity)).le
      _ = ε / 2 := by field_simp
      _ < ε := half_lt_self hε
  exact tendsto_nhds_unique hlimD hlim0

end GeneratorHelpers

/-- Provider for `GE-S2-generator`, proving both directions of the infinitesimal
invariance equivalence on `UnitSphere g` and the commit `59d0375b9` uniform-limit
clause on `UnitSphere r`. -/
theorem generatorInvariance
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (r g : SmoothMetric B M) :
    (∀ (ν : FiniteMeasure (UnitSphere g)),
      (∀ (t : ℝ), ν.map (geodesicFlow g t) = ν) ↔
        ∀ (F : TangentBundle 𝓘(ℝ, B) M → ℝ),
          ContMDiff (𝓘(ℝ, B)).tangent 𝓘(ℝ, ℝ) ∞ F →
          ∫ z : UnitSphere g, deriv (fun t : ℝ ↦ F (geodesicFlow g t z).val) 0
            ∂(ν : Measure (UnitSphere g)) = 0) ∧
    (∀ (ν : ℕ → FiniteMeasure (UnitSphere r)) (ν₀ : FiniteMeasure (UnitSphere r))
        (X : ℕ → (UnitSphere r → ℝ) → (UnitSphere r → ℝ)),
      Tendsto ν atTop (𝓝 ν₀) →
      (∀ (n : ℕ) (F : TangentBundle 𝓘(ℝ, B) M → ℝ),
        ContMDiff (𝓘(ℝ, B)).tangent 𝓘(ℝ, ℝ) ∞ F →
        Integrable (X n (fun w : UnitSphere r ↦ F w.val)) (ν n : Measure (UnitSphere r)) ∧
        ∫ z : UnitSphere r, X n (fun w : UnitSphere r ↦ F w.val) z
          ∂(ν n : Measure (UnitSphere r)) = 0) →
      (∀ (F : TangentBundle 𝓘(ℝ, B) M → ℝ),
        ContMDiff (𝓘(ℝ, B)).tangent 𝓘(ℝ, ℝ) ∞ F →
        TendstoUniformly (fun n : ℕ ↦ X n (fun w : UnitSphere r ↦ F w.val))
          (fun z : UnitSphere r ↦
            deriv (fun t : ℝ ↦
              F ((radial g r).conjFlow (geodesicFlow g) t z).val) 0) atTop) →
      ∀ (t : ℝ), ν₀.map ((radial g r).conjFlow (geodesicFlow g) t) = ν₀) := by
  constructor
  · intro ν
    constructor
    · intro hi F hF
      obtain ⟨hDcont, hDderiv, -⟩ := nativeFlow_ambient_data g F hF
      exact GrassmannianEquidistribution.integral_generator_eq_zero
        (fun t ↦ by rw [← FiniteMeasure.toMeasure_map, hi t])
        (hF.continuous.comp continuous_subtypeVal) hDcont hDderiv
    · exact flowInvariant_of_ambient_stationarity g (geodesicFlow g)
        (nativeFlow_ambient_data g) ν
  · intro ν ν₀ X hν hzero hunif
    apply flowInvariant_of_ambient_stationarity r ((radial g r).conjFlow (geodesicFlow g))
      (conjFlow_ambient_data r g) ν₀
    intro F hF
    obtain ⟨hDcont, -, -⟩ := conjFlow_ambient_data r g F hF
    let D : C(UnitSphere r, ℝ) := ⟨fun z ↦
      deriv (fun t : ℝ ↦ F ((radial g r).conjFlow (geodesicFlow g) t z).val) 0, hDcont⟩
    exact integral_eq_zero_of_uniform_limit r hν (D := D) (fun n ↦ hzero n F hF) (hunif F hF)

end GrassmannianYangyang.Provider
