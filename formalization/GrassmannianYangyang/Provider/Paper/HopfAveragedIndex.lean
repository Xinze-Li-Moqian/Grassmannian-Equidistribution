module

public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Frozen.Geometry.Admissible
import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Frozen.Paper.ConjugateDirectionIffNegativeIndex
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import GrassmannianYangyang.Frozen.Paper.NormalIndex
import GrassmannianEquidistribution.Paper.Section02.ClosedGeodesics.Proof
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Geometry.Manifold.ContMDiffMFDeriv
import Mathlib.Geometry.Manifold.MFDeriv.FDeriv
import Mathlib.MeasureTheory.Function.LocallyIntegrable
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti.Manifold
open scoped ContDiff Manifold Topology GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Step 1: Under `NoConjugatePoints g`, every smooth compactly supported real test has
nonnegative normal index along every complete unit-speed geodesic. -/
private theorem normalIndex_nonneg_of_noConjugatePoints
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g)
    (z : UnitSphere g) {b : ℝ → ℝ} (hb : ContDiff ℝ ∞ b) (hsupp : HasCompactSupport b) :
    0 ≤ normalIndex g z b := by
  by_contra hneg
  exact hg z ((_root_.GrassmannianYangyang.conjugateDirection_iff_negativeIndex g z).mpr
    ⟨b, hb, hsupp, lt_of_not_ge hneg⟩)

/-- Step 2a: Evaluating the differential of a smooth real base test on a unit vector
is continuous on the unit sphere bundle. -/
private theorem continuous_base_derivative
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) {f : M → ℝ} (hf : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f) :
    Continuous (fun z : UnitSphere g ↦
      (mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g z) z.val.snd : ℝ)) :=
  continuous_snd.comp ((tangentBundleModelSpaceHomeomorph 𝓘(ℝ)).continuous.comp
    ((hf.continuous_tangentMap (by simp)).comp continuous_subtypeVal))

/-- Step 2b: Along any orbit of the geodesic flow, a smooth base function lifts to a
smooth real function of time. -/
private theorem contDiff_orbit_base_test
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) {f : M → ℝ} (hf : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f)
    (z : UnitSphere g) :
    ContDiff ℝ ∞ (fun t : ℝ ↦ f (baseProjection g (geodesicFlow g t z))) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  have hspray : ContMDiff 𝓘(ℝ) 𝓘(ℝ, B).tangent ∞
      (fun t : ℝ ↦ GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M t z.val) :=
    (GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow (I := 𝓘(ℝ, B)) (M := M)).comp
      (contMDiff_id.prodMk contMDiff_const)
  have hcurve : ContMDiff 𝓘(ℝ) 𝓘(ℝ, B) ∞
      (fun t : ℝ ↦ baseProjection g (geodesicFlow g t z)) :=
    (contMDiff_proj (E := fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)).comp hspray
  exact contMDiff_iff_contDiff.mp (hf.comp hcurve)

/-- Step 2c: The time derivative of a smooth base function along a geodesic orbit equals
the differential of the function evaluated on the lifted unit velocity vector. -/
private theorem hasDerivAt_orbit_base_test
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) {f : M → ℝ} (hf : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f)
    (z : UnitSphere g) (t : ℝ) :
    HasDerivAt (fun s : ℝ ↦ f (baseProjection g (geodesicFlow g s z)))
      (mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g (geodesicFlow g t z))
        (geodesicFlow g t z).val.snd) t := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let γ : ℝ → M := fun s ↦ baseProjection g (geodesicFlow g s z)
  have hspray : ContMDiff 𝓘(ℝ) 𝓘(ℝ, B).tangent ∞
      (fun s : ℝ ↦ GrassmannianEquidistribution.UnitTangent.sprayFlow 𝓘(ℝ, B) M s z.val) :=
    (GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow (I := 𝓘(ℝ, B)) (M := M)).comp
      (contMDiff_id.prodMk contMDiff_const)
  have hγ : ContMDiff 𝓘(ℝ) 𝓘(ℝ, B) ∞ γ :=
    (contMDiff_proj (E := fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)).comp hspray
  have hmd : MDifferentiableAt 𝓘(ℝ) 𝓘(ℝ, B) γ t := hγ.mdifferentiable (by simp) t
  have hvel : HasMFDerivAt 𝓘(ℝ) 𝓘(ℝ, B) γ t
      ((1 : ℝ →L[ℝ] ℝ).smulRight (curveVelocity 𝓘(ℝ, B) γ t)) := by
    refine hmd.hasMFDerivAt.congr_mfderiv ?_
    refine ContinuousLinearMap.ext fun (c : ℝ) ↦ ?_
    exact mfderiv_apply_eq_smul_curveVelocity c
  have hcomp : HasDerivAt (f ∘ γ)
      (mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (γ t) (curveVelocity 𝓘(ℝ, B) γ t)) t :=
    hasDerivAt_comp_curve (hf.mdifferentiableAt (by simp)) hvel
  have hsnd : (geodesicFlow g t z).val.snd = curveVelocity 𝓘(ℝ, B) γ t := by
    have hv := g.flow_is_velocity z t
    exact congrArg TotalSpace.snd hv
  simpa only [Function.comp_def, hsnd] using hcomp

/-- For any compactly supported continuous `α : ℝ → ℝ` and continuous
`h : UnitSphere g → ℝ`, the time integral of `α t * h (φ_t z)` is integrable in `z`
and its Liouville integral factors as `(∫ t, α t) * (∫ z, h z ∂m_g)`. -/
private theorem integral_time_average_flow
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M)
    {α : ℝ → ℝ} (hα : Continuous α) (hα_supp : HasCompactSupport α)
    {h : UnitSphere g → ℝ} (hh : Continuous h) :
    Integrable (fun z : UnitSphere g ↦ ∫ t : ℝ, α t * h (geodesicFlow g t z))
      (liouville g : Measure (UnitSphere g)) ∧
    (∫ z : UnitSphere g, (∫ t : ℝ, α t * h (geodesicFlow g t z))
        ∂(liouville g : Measure (UnitSphere g))) =
      (∫ t : ℝ, α t) *
        (∫ z : UnitSphere g, h z ∂(liouville g : Measure (UnitSphere g))) := by
  let μ : Measure (UnitSphere g) := liouville g
  have : CompactSpace (UnitSphere g) := g.sphere_compact
  have hcont : Continuous
      (Function.uncurry fun (z : UnitSphere g) (t : ℝ) ↦ α t * h (geodesicFlow g t z)) :=
    (hα.comp continuous_snd).mul
      (hh.comp ((geodesicFlow g).continuous continuous_snd continuous_fst))
  have hsupp : HasCompactSupport
      (Function.uncurry fun (z : UnitSphere g) (t : ℝ) ↦ α t * h (geodesicFlow g t z)) := by
    refine HasCompactSupport.of_support_subset_isCompact (isCompact_univ.prod hα_supp) ?_
    rintro ⟨z, t⟩ hne
    refine ⟨mem_univ z, subset_tsupport α ?_⟩
    intro h0
    exact hne (by simp [Function.uncurry, h0])
  have hint : Integrable
      (Function.uncurry fun (z : UnitSphere g) (t : ℝ) ↦ α t * h (geodesicFlow g t z))
      (μ.prod volume) :=
    hcont.integrable_of_hasCompactSupport hsupp
  refine ⟨hint.integral_prod_left, ?_⟩
  rw [integral_integral_swap hint]
  have ha := _root_.GrassmannianYangyang.liouvilleMemAdmissible g
  have hinv (t : ℝ) :
      (∫ z : UnitSphere g, h (geodesicFlow g t z) ∂μ) = ∫ z : UnitSphere g, h z ∂μ := by
    have hmeas : AEMeasurable (geodesicFlow g t) μ :=
      ((geodesicFlow g).continuous continuous_const continuous_id).measurable.aemeasurable
    calc
      ∫ z : UnitSphere g, h (geodesicFlow g t z) ∂μ
          = ∫ z : UnitSphere g, h z ∂(Measure.map (geodesicFlow g t) μ) :=
        (integral_map hmeas hh.aestronglyMeasurable).symm
      _ = ∫ z : UnitSphere g, h z ∂μ := by
        rw [← ProbabilityMeasure.toMeasure_map, ha.flowInvariant t]
  simp_rw [integral_const_mul, hinv]
  exact integral_mul_const _ _

/-- For any smooth compactly supported `ρ : ℝ → ℝ`, the cross-term integral
`∫ ρ * ρ'` vanishes. -/
private theorem integral_mul_deriv_eq_zero {ρ : ℝ → ℝ}
    (hρ : ContDiff ℝ ∞ ρ) (hsupp : HasCompactSupport ρ) :
    (∫ u : ℝ, ρ u * deriv ρ u) = 0 := by
  have hd : ∀ u : ℝ, HasDerivAt (fun x ↦ (ρ x) ^ 2 / 2) (ρ u * deriv ρ u) u := fun u ↦ by
    have h1 := ((hρ.differentiable (by simp) u).hasDerivAt.pow 2).div_const 2
    convert h1 using 1
    ring
  have hint : Integrable (fun u : ℝ ↦ ρ u * deriv ρ u) :=
    (hρ.continuous.mul (hρ.continuous_deriv (by simp))).integrable_of_hasCompactSupport
      hsupp.mul_right
  have hsupp2 : HasCompactSupport (fun x : ℝ ↦ (ρ x) ^ 2 / 2) :=
    hsupp.comp_left (g := fun y : ℝ ↦ y ^ 2 / 2) (by simp)
  have htop : Tendsto (fun x : ℝ ↦ (ρ x) ^ 2 / 2) atTop (𝓝 0) := by
    obtain ⟨R, hR⟩ := hsupp2.isCompact.bddAbove
    refine tendsto_const_nhds.congr' (eventually_atTop.mpr ⟨R + 1, fun x hx ↦ ?_⟩)
    exact (image_eq_zero_of_notMem_tsupport (f := fun y : ℝ ↦ (ρ y) ^ 2 / 2)
      fun hmem ↦ by have := hR hmem; linarith).symm
  have hbot : Tendsto (fun x : ℝ ↦ (ρ x) ^ 2 / 2) atBot (𝓝 0) := by
    obtain ⟨R, hR⟩ := hsupp2.isCompact.bddBelow
    refine tendsto_const_nhds.congr' (eventually_atBot.mpr ⟨R - 1, fun x hx ↦ ?_⟩)
    exact (image_eq_zero_of_notMem_tsupport (f := fun y : ℝ ↦ (ρ y) ^ 2 / 2)
      fun hmem ↦ by have := hR hmem; linarith).symm
  simpa using integral_of_hasDerivAt_of_tendsto hd hint hbot htop

/-- Orbitwise decomposition of the normal index for the cutoff test
`b(t) = ρ(t / T) * f(π(φ_t z))` into three compactly supported time integrals. -/
private theorem orbit_cutoff_index_split
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g)
    {f : M → ℝ} (hf : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f)
    {ρ : ℝ → ℝ} (hρ : ContDiff ℝ ∞ ρ)
    {T : ℝ}
    (hρT_supp : HasCompactSupport (fun t : ℝ ↦ ρ (t / T)))
    (hdρT_supp : HasCompactSupport (fun t : ℝ ↦ deriv ρ (t / T)))
    (z : UnitSphere g) :
    0 ≤ (∫ t : ℝ, (T⁻¹ * deriv ρ (t / T)) ^ 2 *
          (f (baseProjection g (geodesicFlow g t z))) ^ 2) +
        (∫ t : ℝ, (2 * T⁻¹ * ρ (t / T) * deriv ρ (t / T)) *
          (let df : ℝ := mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g (geodesicFlow g t z))
            (geodesicFlow g t z).val.snd
           f (baseProjection g (geodesicFlow g t z)) * df)) +
        (∫ t : ℝ, (ρ (t / T)) ^ 2 *
          (let df : ℝ := mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g (geodesicFlow g t z))
            (geodesicFlow g t z).val.snd
           df ^ 2 - (g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2) *
             (f (baseProjection g (geodesicFlow g t z))) ^ 2)) := by
  let F : UnitSphere g → ℝ := fun w ↦ f (baseProjection g w)
  let D : UnitSphere g → ℝ := fun w ↦
    mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g w) w.val.snd
  let K : UnitSphere g → ℝ := fun w ↦ g.scalarCurvature (baseProjection g w) / 2
  let α₁ : ℝ → ℝ := fun t ↦ (T⁻¹ * deriv ρ (t / T)) ^ 2
  let α₂ : ℝ → ℝ := fun t ↦ 2 * T⁻¹ * ρ (t / T) * deriv ρ (t / T)
  let α₃ : ℝ → ℝ := fun t ↦ (ρ (t / T)) ^ 2
  let h₁ : UnitSphere g → ℝ := fun w ↦ F w ^ 2
  let h₂ : UnitSphere g → ℝ := fun w ↦ F w * D w
  let h₃ : UnitSphere g → ℝ := fun w ↦ D w ^ 2 - K w * F w ^ 2
  let b : ℝ → ℝ := fun t ↦ ρ (t / T) * F (geodesicFlow g t z)
  have hb_cd : ContDiff ℝ ∞ b :=
    (hρ.comp (contDiff_id.div_const T)).mul (contDiff_orbit_base_test g hf z)
  have hidx : 0 ≤ normalIndex g z b :=
    normalIndex_nonneg_of_noConjugatePoints g hg z hb_cd hρT_supp.mul_right
  have hb_deriv (t : ℝ) :
      deriv b t = T⁻¹ * deriv ρ (t / T) * F (geodesicFlow g t z) +
        ρ (t / T) * D (geodesicFlow g t z) := by
    have h1 : HasDerivAt (fun s : ℝ ↦ ρ (s / T)) (deriv ρ (t / T) * T⁻¹) t := by
      have hdiv : HasDerivAt (fun s : ℝ ↦ s / T) (1 / T) t :=
        (hasDerivAt_id t).div_const T
      simpa only [Function.comp_def, one_div] using
        ((hρ.differentiable (by simp) (t / T)).hasDerivAt).comp t hdiv
    have hprod : HasDerivAt b
        (deriv ρ (t / T) * T⁻¹ * F (geodesicFlow g t z) +
          ρ (t / T) * D (geodesicFlow g t z)) t :=
      h1.mul (hasDerivAt_orbit_base_test g hf z t)
    rw [hprod.deriv]
    ring
  have hdiv_cont : Continuous (fun t : ℝ ↦ t / T) := continuous_id.div_const T
  have hflow_cont : Continuous (fun t : ℝ ↦ geodesicFlow g t z) :=
    (geodesicFlow g).continuous continuous_id continuous_const
  have hF_cont : Continuous F := hf.continuous.comp (baseProjection g).continuous
  have hD_cont : Continuous D := continuous_base_derivative g hf
  have hK_cont : Continuous K :=
    (g.contMDiff_scalarCurvature.continuous.comp (baseProjection g).continuous).div_const 2
  have hα₁_cont : Continuous α₁ :=
    (continuous_const.mul ((hρ.continuous_deriv (by simp)).comp hdiv_cont)).pow 2
  have hα₂_cont : Continuous α₂ :=
    (continuous_const.mul (hρ.continuous.comp hdiv_cont)).mul
      ((hρ.continuous_deriv (by simp)).comp hdiv_cont)
  have hα₃_cont : Continuous α₃ := (hρ.continuous.comp hdiv_cont).pow 2
  have hα₁_supp : HasCompactSupport α₁ :=
    (hdρT_supp.mul_left (f := fun _ ↦ T⁻¹)).comp_left (g := fun y : ℝ ↦ y ^ 2) (by simp)
  have hα₂_supp : HasCompactSupport α₂ := (hρT_supp.mul_left).mul_right
  have hα₃_supp : HasCompactSupport α₃ :=
    hρT_supp.comp_left (g := fun y : ℝ ↦ y ^ 2) (by simp)
  have hi₁ : Integrable (fun t : ℝ ↦ α₁ t * h₁ (geodesicFlow g t z)) :=
    (hα₁_cont.mul ((hF_cont.pow 2).comp hflow_cont)).integrable_of_hasCompactSupport
      hα₁_supp.mul_right
  have hi₂ : Integrable (fun t : ℝ ↦ α₂ t * h₂ (geodesicFlow g t z)) :=
    (hα₂_cont.mul ((hF_cont.mul hD_cont).comp hflow_cont)).integrable_of_hasCompactSupport
      hα₂_supp.mul_right
  have hi₃ : Integrable (fun t : ℝ ↦ α₃ t * h₃ (geodesicFlow g t z)) :=
    (hα₃_cont.mul (((hD_cont.pow 2).sub (hK_cont.mul (hF_cont.pow 2))).comp hflow_cont))
      |>.integrable_of_hasCompactSupport hα₃_supp.mul_right
  have heq : normalIndex g z b =
      (∫ t : ℝ, α₁ t * h₁ (geodesicFlow g t z)) +
      (∫ t : ℝ, α₂ t * h₂ (geodesicFlow g t z)) +
      (∫ t : ℝ, α₃ t * h₃ (geodesicFlow g t z)) := by
    have hadd1 := integral_add (hi₁.add hi₂) hi₃
    have hadd2 := integral_add hi₁ hi₂
    simp only [Pi.add_apply] at hadd1 hadd2
    rw [← hadd2, ← hadd1]
    refine integral_congr_ae (Eventually.of_forall fun t ↦ ?_)
    change (deriv b t) ^ 2 - K (geodesicFlow g t z) * (b t) ^ 2 = _
    rw [hb_deriv t]
    simp only [b, α₁, α₂, α₃, h₁, h₂, h₃]
    ring
  exact heq ▸ hidx

/-- Step 3a: For any fixed cutoff `ρ` and scale `T > 0`, averaging the cutoff index
inequality over `UnitSphere g` and rescaling `t = T u` gives the `1 / T²` bound. -/
private theorem hopfAveragedIndex_cutoff_bound
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g)
    {f : M → ℝ} (hf : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f)
    {ρ : ℝ → ℝ} (hρ : ContDiff ℝ ∞ ρ) (hρ_supp : HasCompactSupport ρ)
    (hc₀_pos : 0 < ∫ u : ℝ, (ρ u) ^ 2)
    {T : ℝ} (hT : 0 < T) :
    let μ : Measure (UnitSphere g) := liouville g
    let F : UnitSphere g → ℝ := fun z ↦ f (baseProjection g z)
    let D : UnitSphere g → ℝ := fun z ↦
      mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g z) z.val.snd
    let K : UnitSphere g → ℝ := fun z ↦ g.scalarCurvature (baseProjection g z) / 2
    0 ≤ ((∫ u : ℝ, (deriv ρ u) ^ 2) / ((∫ u : ℝ, (ρ u) ^ 2) * T ^ 2)) *
        (∫ z : UnitSphere g, F z ^ 2 ∂μ) +
      (∫ z : UnitSphere g, (D z ^ 2 - K z * F z ^ 2) ∂μ) := by
  intro μ F D K
  let α₁ : ℝ → ℝ := fun t ↦ (T⁻¹ * deriv ρ (t / T)) ^ 2
  let α₂ : ℝ → ℝ := fun t ↦ 2 * T⁻¹ * ρ (t / T) * deriv ρ (t / T)
  let α₃ : ℝ → ℝ := fun t ↦ (ρ (t / T)) ^ 2
  let h₁ : UnitSphere g → ℝ := fun z ↦ F z ^ 2
  let h₂ : UnitSphere g → ℝ := fun z ↦ F z * D z
  let h₃ : UnitSphere g → ℝ := fun z ↦ D z ^ 2 - K z * F z ^ 2
  have hdiv_cont : Continuous (fun t : ℝ ↦ t / T) := continuous_id.div_const T
  have hρT_supp : HasCompactSupport (fun t : ℝ ↦ ρ (t / T)) := by
    have hfun : (fun t : ℝ ↦ ρ (t / T)) =
        ρ ∘ Homeomorph.mulRight₀ T⁻¹ (inv_ne_zero hT.ne') :=
      funext fun t ↦ congrArg ρ (div_eq_mul_inv t T)
    rw [hfun]
    exact hρ_supp.comp_homeomorph _
  have hdρT_supp : HasCompactSupport (fun t : ℝ ↦ deriv ρ (t / T)) := by
    have hfun : (fun t : ℝ ↦ deriv ρ (t / T)) =
        deriv ρ ∘ Homeomorph.mulRight₀ T⁻¹ (inv_ne_zero hT.ne') :=
      funext fun t ↦ congrArg (deriv ρ) (div_eq_mul_inv t T)
    rw [hfun]
    exact hρ_supp.deriv.comp_homeomorph _
  have hα₁_cont : Continuous α₁ :=
    (continuous_const.mul ((hρ.continuous_deriv (by simp)).comp hdiv_cont)).pow 2
  have hα₂_cont : Continuous α₂ :=
    (continuous_const.mul (hρ.continuous.comp hdiv_cont)).mul
      ((hρ.continuous_deriv (by simp)).comp hdiv_cont)
  have hα₃_cont : Continuous α₃ := (hρ.continuous.comp hdiv_cont).pow 2
  have hα₁_supp : HasCompactSupport α₁ :=
    (hdρT_supp.mul_left (f := fun _ ↦ T⁻¹)).comp_left (g := fun y : ℝ ↦ y ^ 2) (by simp)
  have hα₂_supp : HasCompactSupport α₂ := (hρT_supp.mul_left).mul_right
  have hα₃_supp : HasCompactSupport α₃ :=
    hρT_supp.comp_left (g := fun y : ℝ ↦ y ^ 2) (by simp)
  have hF_cont : Continuous F := hf.continuous.comp (baseProjection g).continuous
  have hD_cont : Continuous D := continuous_base_derivative g hf
  have hK_cont : Continuous K :=
    (g.contMDiff_scalarCurvature.continuous.comp (baseProjection g).continuous).div_const 2
  obtain ⟨hI₁, hEq₁⟩ :=
    integral_time_average_flow g hα₁_cont hα₁_supp (h := h₁) (hF_cont.pow 2)
  obtain ⟨hI₂, hEq₂⟩ :=
    integral_time_average_flow g hα₂_cont hα₂_supp (h := h₂) (hF_cont.mul hD_cont)
  obtain ⟨hI₃, hEq₃⟩ := integral_time_average_flow g hα₃_cont hα₃_supp (h := h₃)
    ((hD_cont.pow 2).sub (hK_cont.mul (hF_cont.pow 2)))
  have havg : 0 ≤ (∫ t : ℝ, α₁ t) * (∫ z : UnitSphere g, h₁ z ∂μ) +
      (∫ t : ℝ, α₂ t) * (∫ z : UnitSphere g, h₂ z ∂μ) +
      (∫ t : ℝ, α₃ t) * (∫ z : UnitSphere g, h₃ z ∂μ) := by
    have h0 : 0 ≤ ∫ z : UnitSphere g,
        ((∫ t : ℝ, α₁ t * h₁ (geodesicFlow g t z)) +
         (∫ t : ℝ, α₂ t * h₂ (geodesicFlow g t z)) +
         (∫ t : ℝ, α₃ t * h₃ (geodesicFlow g t z))) ∂μ :=
      integral_nonneg (fun z ↦ orbit_cutoff_index_split g hg hf hρ hρT_supp hdρT_supp z)
    have hadd1 := integral_add (hI₁.add hI₂) hI₃
    have hadd2 := integral_add hI₁ hI₂
    simp only [Pi.add_apply] at hadd1 hadd2
    rw [hadd1, hadd2, hEq₁, hEq₂, hEq₃] at h0
    exact h0
  have hscale₁ : (∫ t : ℝ, α₁ t) = (∫ u : ℝ, (deriv ρ u) ^ 2) / T := by
    have hfun : α₁ = fun t ↦ T⁻¹ ^ 2 * (deriv ρ (t / T)) ^ 2 := by
      funext t; simp only [α₁]; ring
    rw [hfun, integral_const_mul, Measure.integral_comp_div (fun u ↦ (deriv ρ u) ^ 2) T,
      abs_of_pos hT, smul_eq_mul]
    field_simp [hT.ne']
  have hscale₂ : (∫ t : ℝ, α₂ t) = 0 := by
    have hfun : α₂ = fun t ↦ (2 * T⁻¹) * (ρ (t / T) * deriv ρ (t / T)) := by
      funext t; simp only [α₂]; ring
    rw [hfun, integral_const_mul,
      Measure.integral_comp_div (fun u ↦ ρ u * deriv ρ u) T,
      integral_mul_deriv_eq_zero hρ hρ_supp, smul_zero, mul_zero]
  have hscale₃ : (∫ t : ℝ, α₃ t) = T * (∫ u : ℝ, (ρ u) ^ 2) := by
    rw [Measure.integral_comp_div (fun u ↦ (ρ u) ^ 2) T, abs_of_pos hT, smul_eq_mul]
  rw [hscale₁, hscale₂, hscale₃, zero_mul, add_zero] at havg
  have hTc₀ : 0 < T * (∫ u : ℝ, (ρ u) ^ 2) := mul_pos hT hc₀_pos
  have hdiv := div_nonneg havg hTc₀.le
  have halg :
      (((∫ u : ℝ, (deriv ρ u) ^ 2) / T) * (∫ z : UnitSphere g, h₁ z ∂μ) +
        (T * (∫ u : ℝ, (ρ u) ^ 2)) * (∫ z : UnitSphere g, h₃ z ∂μ)) /
        (T * (∫ u : ℝ, (ρ u) ^ 2)) =
      ((∫ u : ℝ, (deriv ρ u) ^ 2) / ((∫ u : ℝ, (ρ u) ^ 2) * T ^ 2)) *
        (∫ z : UnitSphere g, h₁ z ∂μ) + (∫ z : UnitSphere g, h₃ z ∂μ) := by
    field_simp [hT.ne', hc₀_pos.ne']
  exact halg ▸ hdiv

/-- The Liouville-averaged normal index is nonnegative for tests lifted from the base
of a closed surface without conjugate points. -/
theorem hopfAveragedIndexNonnegative
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g)
    (f : M → ℝ) (hf : ContMDiff 𝓘(ℝ, B) 𝓘(ℝ) ∞ f) :
    0 ≤ ∫ z : UnitSphere g,
      (let df : ℝ := mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g z) z.val.snd
       df ^ 2 - (g.scalarCurvature (baseProjection g z) / 2) * (f (baseProjection g z)) ^ 2)
        ∂(liouville g : Measure (UnitSphere g)) := by
  let bump : ContDiffBump (0 : ℝ) := ⟨1, 2, zero_lt_one, one_lt_two⟩
  let ρ : ℝ → ℝ := fun u ↦ bump u
  have hρ : ContDiff ℝ ∞ ρ := bump.contDiff
  have hρ_supp : HasCompactSupport ρ := bump.hasCompactSupport
  let c₀ : ℝ := ∫ u : ℝ, (ρ u) ^ 2
  let c₁ : ℝ := ∫ u : ℝ, (deriv ρ u) ^ 2
  have hc₀_pos : 0 < c₀ := by
    have hρ2_cont : Continuous (fun u : ℝ ↦ (ρ u) ^ 2) := hρ.continuous.pow 2
    have hρ2_int : Integrable (fun u : ℝ ↦ (ρ u) ^ 2) :=
      hρ2_cont.integrable_of_hasCompactSupport
        (hρ_supp.comp_left (g := fun y : ℝ ↦ y ^ 2) (by simp))
    have hρ0 : (ρ 0) ^ 2 ≠ 0 := by
      have h1 : ρ 0 = 1 := bump.one_of_mem_closedBall (Metric.mem_closedBall_self zero_le_one)
      rw [h1]
      norm_num
    exact integral_pos_of_integrable_nonneg_ne_zero hρ2_cont hρ2_int
      (fun u ↦ sq_nonneg (ρ u)) hρ0
  let μ : Measure (UnitSphere g) := liouville g
  let I : ℝ := ∫ z : UnitSphere g,
    (let df : ℝ := mfderiv 𝓘(ℝ, B) 𝓘(ℝ) f (baseProjection g z) z.val.snd
     df ^ 2 - (g.scalarCurvature (baseProjection g z) / 2) * (f (baseProjection g z)) ^ 2) ∂μ
  let A : ℝ := ∫ z : UnitSphere g, (f (baseProjection g z)) ^ 2 ∂μ
  have htend : Tendsto (fun T : ℝ ↦ (c₁ / (c₀ * T ^ 2)) * A + I) atTop (𝓝 (0 + I)) := by
    have hsq : Tendsto (fun T : ℝ ↦ c₀ * T ^ 2) atTop atTop :=
      Tendsto.const_mul_atTop hc₀_pos (tendsto_pow_atTop (by norm_num : 2 ≠ 0))
    have hinv : Tendsto (fun T : ℝ ↦ c₁ / (c₀ * T ^ 2)) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop hsq
    have hmul : Tendsto (fun T : ℝ ↦ (c₁ / (c₀ * T ^ 2)) * A) atTop (𝓝 (0 * A)) :=
      hinv.mul tendsto_const_nhds
    simpa [zero_mul] using hmul.add tendsto_const_nhds
  have hev : ∀ᶠ T : ℝ in atTop, 0 ≤ (c₁ / (c₀ * T ^ 2)) * A + I :=
    eventually_atTop.mpr ⟨1, fun T hT ↦
      hopfAveragedIndex_cutoff_bound g hg hf hρ hρ_supp hc₀_pos
        (lt_of_lt_of_le zero_lt_one hT)⟩
  simpa [zero_add] using ge_of_tendsto htend hev

end GrassmannianYangyang.Provider
