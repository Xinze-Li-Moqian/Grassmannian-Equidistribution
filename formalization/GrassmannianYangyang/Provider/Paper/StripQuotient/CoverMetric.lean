module

public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Paper.AuxiliaryHyperbolicModel
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.Nonconjugate
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MinimizeLift
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.LengthLift
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Jacobi.ParallelNormal
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Jacobi.FirstIntegral
public import TauCeti.AlgebraicTopology.UniversalCover.Classification.Pointed.Basic
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
public import TauCeti.Geometry.Manifold.Riemannian.EDistComparison
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Gauss.Distance
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Gauss.Polar.JacobiEquation
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Ray
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Curvature
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance
public import TauCeti.Geometry.Manifold.Riemannian.Isometry.Exponential
public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Existence
public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.ExpKernel
public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Reparametrization
public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.TwoDim
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Polarization
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Universal-cover metric, no-conjugate-points geometry, and hyperbolic comparison

Step 1 and the metric-comparison half of Step 3 for `GE-S6-quotient`:

* `scalar_normal_jacobi_ode`: along a complete unit-speed geodesic of a 2D smooth Riemannian
  manifold, the normal coordinate of any normal Jacobi field satisfies the scalar Jacobi ODE
  `j'' + (Scal / 2) j = 0`.
* `no_conjugate_points_of_no_focal`: the no-focal-points hypothesis `hf` rules out conjugate
  points on `(M, g)`.
* `bijective_riemannianExp_universalCover` and `isNormalDomain_univ_universalCover`: the
  exponential map at every point of `(UniversalCover x₀, p^* g)` is a global diffeomorphism,
  so every lifted unit-speed geodesic is globally minimizing and `polarJacobian` has positive
  value and positive radial derivative for all `r > 0`.
* `diskHomeomorphUniversalCover` and `diskDist_eq_dist`: identifies the open-disk covering `p`
  with `UniversalCover (p 0)` and its piecewise-`C¹` path-length infimum `d` with the Riemannian
  distance on `UniversalCover (p 0)`.
* `riemannianEDist_comparable`: uniform bi-Lipschitz comparability between the pullback metrics
  of two smooth metrics on a compact connected manifold.
* `exists_pos_le_hyperbolic_displacement`: uniform positive displacement lower bound for all
  nonidentity deck transformations in the auxiliary hyperbolic disk model.
-/

public noncomputable section

open Bundle CovariantDerivative Filter Manifold Metric Module Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal InnerProductSpace Manifold TauCeti TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.StripQuotient

section ScalarJacobi

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {N : Type*} [TopologicalSpace N] [ChartedSpace B N] [T2Space N]
  [IsManifold 𝓘(ℝ, B) ∞ N]
  [RiemannianBundle (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : N ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)

/-- Along a complete unit-speed geodesic `γ` of a surface, any normal Jacobi field `V` projected
onto a unit parallel normal `P₁` satisfies the scalar Jacobi equation `j'' + (Scal / 2) j = 0`. -/
theorem scalar_normal_jacobi_ode {γ : ℝ → N} (hγ : IsGeodesicCurve IB γ)
    (hunit : ∀ t, ‖curveVelocity IB γ t‖ = 1)
    {V : ∀ t, TangentSpace IB (γ t)} (hV : IsJacobiFieldOn IB γ V univ)
    (hVnorm : ∀ t, ⟪V t, curveVelocity IB γ t⟫_ℝ = 0)
    (hDVnorm : ∀ t, ⟪alongCurve (leviCivitaConnection IB N) γ V t, curveVelocity IB γ t⟫_ℝ = 0)
    {P₁ : ∀ t, TangentSpace IB (γ t)}
    (hP₁_norm : ∀ t, ‖P₁ t‖ = 1)
    (hP₁_orth : ∀ t, ⟪P₁ t, curveVelocity IB γ t⟫_ℝ = 0)
    (hP₁_par : ∀ t, ContMDiffAt 𝓘(ℝ) 𝓘(ℝ, B).tangent ∞ (fun u ↦ TotalSpace.mk' B (γ u) (P₁ u)) t ∧
      alongCurve (leviCivitaConnection IB N) γ P₁ t = 0) :
    let j : ℝ → ℝ := fun t ↦ ⟪V t, P₁ t⟫_ℝ
    (∀ t, V t = j t • P₁ t) ∧
    (∀ t, alongCurve (leviCivitaConnection IB N) γ V t = deriv j t • P₁ t) ∧
    ContDiff ℝ 2 j ∧
    ∀ t, deriv (deriv j) t + ((leviCivitaConnection IB N).scalarCurvature (γ t) / 2) * j t = 0 := by
  intro j
  have hdim : ∀ x : N, finrank ℝ (TangentSpace IB x) = 2 := fun x ↦ by
    rw [TauCeti.finrank_tangentSpace, Fact.out (p := finrank ℝ B = 2)]
  have hdecom (t : ℝ) (w : TangentSpace IB (γ t)) (hw : ⟪w, curveVelocity IB γ t⟫_ℝ = 0) :
      w = ⟪w, P₁ t⟫_ℝ • P₁ t := by
    have : Fact (finrank ℝ (TangentSpace IB (γ t)) = 2) := ⟨hdim (γ t)⟩
    have hγne : curveVelocity IB γ t ≠ 0 := by
      intro hz; have h := hunit t; rw [hz, norm_zero] at h; norm_num at h
    have hPne : P₁ t ≠ 0 := by
      intro hz; have h := hP₁_norm t; rw [hz, norm_zero] at h; norm_num at h
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp
      (Submodule.mem_span_singleton_of_inner_eq_zero_of_inner_eq_zero hγne hPne
        ((real_inner_comm w (curveVelocity IB γ t)).trans hw)
        ((real_inner_comm (P₁ t) (curveVelocity IB γ t)).trans (hP₁_orth t)))
    have hinner : ⟪w, P₁ t⟫_ℝ = c := by
      rw [← hc, real_inner_smul_left, real_inner_self_eq_norm_sq, hP₁_norm t, one_pow, mul_one]
    rw [hinner, hc]
  have hVeq : ∀ t, V t = j t • P₁ t := fun t ↦ hdecom t (V t) (hVnorm t)
  have hm := isMetricCompatible_leviCivitaConnection (I := IB) (M := N)
  have hγd : ∀ t, MDifferentiableAt 𝓘(ℝ, ℝ) IB γ t := fun t ↦
    hγ.contMDiff_infty.mdifferentiable (by simp) t
  have hP₁coord (t : ℝ) : DifferentiableAt ℝ (sectionCoord ℝ (F := B) γ P₁ (γ t)) t :=
    differentiableAt_sectionCoord γ P₁ ((hP₁_par t).1.mdifferentiableAt (by simp))
      (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) (γ t))
  have hVcoord (t : ℝ) : DifferentiableAt ℝ (sectionCoord ℝ (F := B) γ V (γ t)) t :=
    (hV.differentiableWithinAt_sectionCoord (mem_univ t)).differentiableAt univ_mem
  have hDV_eq_within : alongCurveWithin (leviCivitaConnection IB N) γ V univ =
      alongCurve (leviCivitaConnection IB N) γ V := by
    funext t
    exact alongCurveWithin_of_mem_nhds _ _ _ univ_mem
  have hDVcoord (t : ℝ) :
      DifferentiableAt ℝ
        (sectionCoord ℝ (F := B) γ (alongCurve (leviCivitaConnection IB N) γ V) (γ t)) t := by
    rw [← hDV_eq_within]
    exact (hV.differentiableWithinAt_sectionCoord_alongCurveWithin (mem_univ t)).differentiableAt
      univ_mem
  have hj_deriv (t : ℝ) :
      HasDerivAt j ⟪alongCurve (leviCivitaConnection IB N) γ V t, P₁ t⟫_ℝ t := by
    have hd := hm.hasDerivAt_inner_alongCurve (hγd t) (hVcoord t) (hP₁coord t)
    simpa only [(hP₁_par t).2, inner_zero_right, add_zero] using hd
  have hDVeq : ∀ t, alongCurve (leviCivitaConnection IB N) γ V t = deriv j t • P₁ t := fun t ↦ by
    rw [(hj_deriv t).deriv]
    exact hdecom t _ (hDVnorm t)
  have hcurv (t : ℝ) :
      ⟪(leviCivitaConnection IB N).curvatureTensor (γ t) (P₁ t)
          (curveVelocity IB γ t) (curveVelocity IB γ t), P₁ t⟫_ℝ =
        (leviCivitaConnection IB N).scalarCurvature (γ t) / 2 := by
    have hli : LinearIndependent ℝ ![P₁ t, curveVelocity IB γ t] := by
      apply Matrix.det_gram_ne_zero_iff_linearIndependent.mp
      rw [Matrix.real_det_gram_fin_two, hP₁_orth t, real_inner_self_eq_norm_sq,
        real_inner_self_eq_norm_sq, hP₁_norm t, hunit t]
      norm_num
    have hK := ((leviCivitaConnection IB N).hasSectionalCurvatureAt_scalarCurvature_div_two
      hm (hdim (γ t))).sectionalCurvature_eq (P₁ t) (curveVelocity IB γ t) hli
    rw [← hK, sectionalCurvature_apply, Matrix.real_det_gram_fin_two, hP₁_orth t,
      real_inner_self_eq_norm_sq, real_inner_self_eq_norm_sq, hP₁_norm t, hunit t]
    simp only [one_pow, mul_one, zero_pow two_ne_zero, sub_zero, div_one]
  have hj'' (t : ℝ) :
      HasDerivAt (deriv j)
        (-(((leviCivitaConnection IB N).scalarCurvature (γ t) / 2) * j t)) t := by
    have heq : deriv j = fun r ↦ ⟪alongCurve (leviCivitaConnection IB N) γ V r, P₁ r⟫_ℝ :=
      funext fun r ↦ (hj_deriv r).deriv
    rw [heq]
    have hd := hm.hasDerivAt_inner_alongCurve (hγd t) (hDVcoord t) (hP₁coord t)
    have h2 : alongCurve (leviCivitaConnection IB N) γ
        (alongCurve (leviCivitaConnection IB N) γ V) t =
        -(leviCivitaConnection IB N).curvatureTensor (γ t) (V t)
          (curveVelocity IB γ t) (curveVelocity IB γ t) := by
      have heq' := hV.alongCurveWithin_alongCurveWithin_eq (mem_univ t)
      rw [hDV_eq_within, alongCurveWithin_of_mem_nhds _ _ _ univ_mem,
        curveVelocityWithin_of_mem_nhds univ_mem] at heq'
      exact heq'
    rw [h2, (hP₁_par t).2, inner_zero_right, add_zero, hVeq t] at hd
    refine hd.congr_deriv ?_
    simp only [map_smul, LinearMap.smul_apply, inner_neg_left, real_inner_smul_left, hcurv t]
    ring
  have hKcont : Continuous (fun t ↦ (leviCivitaConnection IB N).scalarCurvature (γ t) / 2) :=
    (((leviCivitaConnection IB N).contMDiff_scalarCurvature (n := ⊤)).continuous.div_const 2).comp
      hγ.contMDiff_infty.continuous
  obtain ⟨hC2, hode⟩ := GrassmannianEquidistribution.Microlocal.contDiff_jacobi_of_pointwise hKcont
    (fun t ↦ ⟨(hj_deriv t).differentiableAt, by
      simpa only [neg_mul] using hj'' t⟩)
  refine ⟨hVeq, hDVeq, hC2, fun t ↦ ?_⟩
  linarith [hode t]

end ScalarJacobi

section BaseAndCover

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M] in
private theorem exists_normal_endpoint_jacobi_at_zero (g : SmoothMetric B M)
    (z : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      GrassmannianEquidistribution.UnitTangent IB M)
    {a b : ℝ} (hab : a < b)
    (hconj : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      IsConjugateOn IB
        (fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t z).val.proj) univ a b) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∃ W : ∀ t, TangentSpace IB
      ((GrassmannianEquidistribution.UnitTangent.flow IB M t (geodesicFlow g a z)).val.proj),
      IsGeodesicCurve IB
        (fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t
          (geodesicFlow g a z)).val.proj) ∧
      (∀ t, ‖curveVelocity IB (fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t
        (geodesicFlow g a z)).val.proj) t‖ = 1) ∧
      IsJacobiFieldOn IB (fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t
        (geodesicFlow g a z)).val.proj) W univ ∧
      W 0 = 0 ∧ W (b - a) = 0 ∧ (∃ s, W s ≠ 0) ∧
      (∀ t, ⟪W t, curveVelocity IB (fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t
        (geodesicFlow g a z)).val.proj) t⟫_ℝ = 0) ∧
      (∀ t, ⟪alongCurve (leviCivitaConnection IB M)
        (fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t
          (geodesicFlow g a z)).val.proj) W t,
        curveVelocity IB (fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t
          (geodesicFlow g a z)).val.proj) t⟫_ℝ = 0) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨-, -, -, V, hV, hVa, hVb, t₀, -, hVt₀⟩ := isConjugateOn_iff.mp hconj
  set z' : UnitSphere g := geodesicFlow g a z
  set γ : ℝ → M := fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t z).val.proj
  set γ' : ℝ → M := fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t z').val.proj
  have hγ'_eq : ∀ t, γ' t = γ (t + a) := fun t ↦ by
    change (geodesicFlow g t (geodesicFlow g a z)).val.proj = (geodesicFlow g (t + a) z).val.proj
    rw [Flow.map_add]
  have hγ'_eq_max : γ' = maximalGeodesic IB M z'.val.proj z'.val.snd :=
    funext fun s ↦
      congrArg TotalSpace.proj (GrassmannianEquidistribution.UnitTangent.velocity_lift z' s)
  have hγ'_geo : IsGeodesicCurve IB γ' :=
    isGeodesicCurveOn_univ.mp
      (GrassmannianEquidistribution.UnitTangent.geodesic z').isGeodesicCurveOn
  have hγ'_unit : ∀ t, ‖curveVelocity IB γ' t‖ = 1 := fun t ↦ by
    rw [hγ'_eq_max]
    have hdom := (isGeodesicallyCompleteAt_of_compactSpace
      (I := IB) z'.val.proj).geodesicInterval_eq_univ z'.val.snd
    exact (norm_curveVelocity_maximalGeodesic (t := t) (hdom.symm ▸ mem_univ t)).trans z'.property
  let W : ∀ t, TangentSpace IB (γ' t) := fun t ↦
    tangentSpaceCast IB (γ (t + a)) (γ' t) (V (t + a))
  have hW : IsJacobiFieldOn IB γ' W univ := by
    have hshift : IsJacobiFieldOn IB (γ ∘ fun t ↦ t + a) (fun t ↦ V (t + a)) univ :=
      hV.comp_add_const a uniqueDiffOn_univ (mapsTo_univ _ _)
    refine hshift.congr_totalSpace fun r _ ↦ ?_
    exact TotalSpace.ext (hγ'_eq r) (TauCeti.heq_tangentSpaceCast (hγ'_eq r).symm _)
  have hW_eq_zero_iff (r : ℝ) : W r = 0 ↔ V (r + a) = 0 := by
    constructor
    · intro hz
      exact (tangentSpaceCast IB (γ (r + a)) (γ' r)).injective (hz.trans (map_zero _).symm)
    · intro hz
      simp only [W, hz, map_zero]
  have hV_eq {s t : ℝ} (hst : s = t) (hs : V s = 0) : V t = 0 := by
    subst hst; exact hs
  have hW0 : W 0 = 0 := (hW_eq_zero_iff 0).mpr (hV_eq (zero_add a).symm hVa)
  have hWba : W (b - a) = 0 := (hW_eq_zero_iff (b - a)).mpr (hV_eq (sub_add_cancel b a).symm hVb)
  have hWne : W (t₀ - a) ≠ 0 := fun hz ↦
    hVt₀ (hV_eq (sub_add_cancel t₀ a) ((hW_eq_zero_iff (t₀ - a)).mp hz))
  let Wep : endpointJacobiFieldSpace hW.isGeodesicCurveOn 0 (b - a) :=
    ⟨hW.toJacobiFieldSpace, by
      rw [mem_endpointJacobiFieldSpace]
      simp [hW0, hWba]⟩
  have hba_ne : (0 : ℝ) ≠ b - a := ne_of_lt (sub_pos.mpr hab)
  have hWnorm : ∀ t, ⟪W t, curveVelocity IB γ' t⟫_ℝ = 0 := fun t ↦ by
    have h := inner_endpointJacobiFieldSpace_velocity_eq_zero Wep isPreconnected_univ
      (mem_univ 0) (mem_univ (b - a)) hba_ne (mem_univ t)
    simpa only [Wep, IsJacobiFieldOn.toJacobiFieldSpace_apply _ (mem_univ t),
      curveVelocityWithin_of_mem_nhds univ_mem] using h
  have hDWnorm : ∀ t, ⟪alongCurve (leviCivitaConnection IB M) γ' W t,
      curveVelocity IB γ' t⟫_ℝ = 0 := fun t ↦ by
    have h0 := inner_endpointJacobiFieldSpace_deriv_velocity_eq_zero Wep isPreconnected_univ
      (mem_univ 0) (mem_univ (b - a)) hba_ne
    have hconst := hW.inner_alongCurveWithin_curveVelocityWithin_eq isPreconnected_univ
      (mem_univ 0) (mem_univ t)
    rw [alongCurveWithin_of_mem_nhds _ _ _ univ_mem,
      alongCurveWithin_of_mem_nhds _ _ _ univ_mem,
      curveVelocityWithin_of_mem_nhds univ_mem,
      curveVelocityWithin_of_mem_nhds univ_mem] at hconst
    rw [← hconst]
    simpa only [Wep, IsJacobiFieldOn.alongCurveWithin_toJacobiFieldSpace _ (mem_univ 0),
      alongCurveWithin_of_mem_nhds _ _ _ univ_mem,
      curveVelocityWithin_of_mem_nhds univ_mem] using h0
  exact ⟨W, hγ'_geo, hγ'_unit, hW, hW0, hWba, ⟨t₀ - a, hWne⟩, hWnorm, hDWnorm⟩

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M] in
/-- The no-focal-points hypothesis rules out conjugate points along every unit-speed geodesic
of `(M, g)`. -/
theorem no_conjugate_points_of_no_focal (g : SmoothMetric B M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ z : GrassmannianEquidistribution.UnitTangent IB M,
      ¬ GrassmannianEquidistribution.HasConjugatePoints IB
        (fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t z).val.proj) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro z ⟨a, b, hconj⟩
  wlog hab : a < b generalizing a b
  · rcases lt_trichotomy a b with hlt | rfl | hgt
    · exact (hab hlt).elim
    · exact not_isConjugateOn_self hconj
    · exact this b a (isConjugateOn_comm.mp hconj) hgt
  set z' : UnitSphere g := geodesicFlow g a z
  set γ' : ℝ → M := fun t ↦ (GrassmannianEquidistribution.UnitTangent.flow IB M t z').val.proj
  obtain ⟨W, hγ'_geo, hγ'_unit, hW, hW0, hWba, ⟨s₀, hWne⟩, hWnorm, hDWnorm⟩ :=
    exists_normal_endpoint_jacobi_at_zero g z hab hconj
  obtain ⟨P, hP0, hPpar, hPorth⟩ :=
    GrassmannianEquidistribution.parallel_tangent_frame hγ'_geo (hγ'_unit 0)
      (Fact.out (p := finrank ℝ B = 2))
  have hP1_norm : ∀ t, ‖P 1 t‖ = 1 := fun t ↦ (hPorth t).1 1
  have hP1_orth : ∀ t, ⟪P 1 t, curveVelocity IB γ' t⟫_ℝ = 0 := fun t ↦ by
    rw [← hP0 t]
    exact (hPorth t).2 (by decide : (1 : Fin 2) ≠ 0)
  obtain ⟨-, hDWeq, hC2, hode⟩ :=
    scalar_normal_jacobi_ode hγ'_geo hγ'_unit hW hWnorm hDWnorm hP1_norm hP1_orth (hPpar 1)
  set j : ℝ → ℝ := fun t ↦ ⟪W t, P 1 t⟫_ℝ
  have hj0 : j 0 = 0 := by simp only [j, hW0, inner_zero_left]
  have hj'0 : deriv j 0 ≠ 0 := by
    intro hdj0
    have hDW0 : alongCurve (leviCivitaConnection IB M) γ' W 0 = 0 := by
      rw [hDWeq 0, hdj0, zero_smul]
    have hzero : hW.toJacobiFieldSpace = 0 := by
      apply jacobiInitialData_injective hW.isGeodesicCurveOn isPreconnected_univ (mem_univ 0)
      ext
      · simpa only [jacobiInitialData_apply, map_zero, Prod.fst_zero,
          IsJacobiFieldOn.toJacobiFieldSpace_apply _ (mem_univ 0)] using hW0
      · simpa only [jacobiInitialData_apply, map_zero, Prod.snd_zero,
          IsJacobiFieldOn.alongCurveWithin_toJacobiFieldSpace _ (mem_univ 0),
          alongCurveWithin_of_mem_nhds _ _ _ univ_mem] using hDW0
    apply hWne
    have := congrArg (fun X : jacobiFieldSpace hW.isGeodesicCurveOn ↦ X.val s₀) hzero
    simpa only [IsJacobiFieldOn.toJacobiFieldSpace_apply _ (mem_univ _), ZeroMemClass.coe_zero,
      Pi.zero_apply] using this
  have hode_g : ∀ t : ℝ, deriv (deriv j) t +
      g.scalarCurvature (baseProjection g (geodesicFlow g t z')) / 2 * j t = 0 := fun t ↦ by
    have hbase : baseProjection g (geodesicFlow g t z') = γ' t := rfl
    rw [hbase, g.scalarCurvature_eq_scalarCurvature_leviCivitaConnection rfl]
    exact hode t
  have hpos := hf z' j hC2 hj0 hj'0 hode_g (b - a) (sub_pos.mpr hab)
  have hjba : j (b - a) = 0 := by simp only [j, hWba, inner_zero_left]
  rw [hjba, zero_mul] at hpos
  exact lt_irrefl 0 hpos

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Complete Riemannian metric space on `UniversalCover x₀` induced by `g` via the
`TauCeti.UniversalCover.instRiemannianBundle` pullback. -/
theorem completeSpace_universalCover_of_compact (g : SmoothMetric B M) (x₀ : M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    CompleteSpace (UniversalCover x₀) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  apply (TauCeti.Manifold.completeSpace_iff_isGeodesicallyCompleteAt
    (I := IB) (UniversalCover.basepointLift x₀ : UniversalCover x₀)).2
  exact ((TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) x₀
    ).isGeodesicallyCompleteAt_iff_of_isCoveringMap (UniversalCover.isCoveringMap x₀) _).1
      (isGeodesicallyCompleteAt_of_compactSpace (I := IB) (M := M) _)

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Under `hf`, the exponential map at every point of `UniversalCover x₀` is a bijection and a
local diffeomorphism everywhere, hence `univ` is a global normal domain at every point. -/
theorem isNormalDomain_univ_universalCover (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ x : UniversalCover x₀,
      Function.Bijective (riemannianExp IB (UniversalCover x₀) x) ∧
      IsNormalDomain IB (UniversalCover x₀) x univ := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hnc := no_conjugate_points_of_no_focal g hf
  have hproj := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) x₀
  intro x
  have hx : IsGeodesicallyCompleteAt IB (UniversalCover x₀) x :=
    (hproj.isGeodesicallyCompleteAt_iff_of_isCoveringMap (UniversalCover.isCoveringMap x₀) x).1
      (isGeodesicallyCompleteAt_of_compactSpace (I := IB) (M := M) _)
  have hcov : IsCoveringMap (riemannianExp IB M (UniversalCover.proj x)) :=
    GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate hnc (UniversalCover.proj x)
  have hbij : Function.Bijective (riemannianExp IB (UniversalCover x₀) x) :=
    GrassmannianEquidistribution.bijective_exp_on_cover
      (UniversalCover.isCoveringMap x₀) hproj x hx hcov
  have hlocM : IsLocalDiffeomorph 𝓘(ℝ, TangentSpace IB (UniversalCover.proj x)) IB ∞
      (riemannianExp IB M (UniversalCover.proj x)) :=
    GrassmannianEquidistribution.isLocalDiffeomorph_exp_of_no_conjugate hnc (UniversalCover.proj x)
  have hdom : expDomain IB (UniversalCover x₀) x = univ :=
    expDomain_eq_univ_iff.mpr hx
  have hlocX : IsLocalDiffeomorph 𝓘(ℝ, TangentSpace IB x) IB ∞
      (riemannianExp IB (UniversalCover x₀) x) := by
    intro v
    obtain ⟨L, hL_eq⟩ := hproj.isInvertible_mfderiv x
    have hcomp : UniversalCover.proj ∘ riemannianExp IB (UniversalCover x₀) x =
        riemannianExp IB M (UniversalCover.proj x) ∘ L := by
      funext w
      have h1 := (hproj.riemannianExp_mfderiv hx w).symm
      rw [← hL_eq] at h1
      exact h1
    have hL : IsLocalDiffeomorphAt 𝓘(ℝ, TangentSpace IB x)
        𝓘(ℝ, TangentSpace IB (UniversalCover.proj x)) ∞ L v := by
      simpa only [ContinuousLinearEquiv.coe_toDiffeomorph] using
        L.toDiffeomorph.isLocalDiffeomorph v
    have hRHS : IsLocalDiffeomorphAt 𝓘(ℝ, TangentSpace IB x) IB ∞
        (riemannianExp IB M (UniversalCover.proj x) ∘ L) v :=
      hL.comp (hg := hlocM (L v))
    have hP : IsLocalDiffeomorphAt IB IB ∞ (UniversalCover.proj : UniversalCover x₀ → M)
        (riemannianExp IB (UniversalCover x₀) x v) :=
      hproj.isLocalDiffeomorph (n := ∞) (by simp) le_rfl _
    have hcont : ContMDiffAt 𝓘(ℝ, TangentSpace IB x) IB ∞
        (riemannianExp IB (UniversalCover x₀) x) v :=
      (contMDiffOn_riemannianExp (I := IB) x).contMDiffAt (by rw [hdom]; exact univ_mem)
    have hinj_d : Function.Injective
        (mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB (UniversalCover x₀) x) v) := by
      have hcomp_v : mfderiv 𝓘(ℝ, TangentSpace IB x) IB
          (UniversalCover.proj ∘ riemannianExp IB (UniversalCover x₀) x) v =
          mfderiv 𝓘(ℝ, TangentSpace IB x) IB
            (riemannianExp IB M (UniversalCover.proj x) ∘ L) v := by
        rw [hcomp]
      have hmd : mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M)
          (riemannianExp IB (UniversalCover x₀) x v) ∘L
          mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB (UniversalCover x₀) x) v =
          mfderiv 𝓘(ℝ, TangentSpace IB x) IB
            (riemannianExp IB M (UniversalCover.proj x) ∘ L) v := by
        rw [← mfderiv_comp v (hP.contMDiffAt.mdifferentiableAt (by simp))
          (hcont.mdifferentiableAt (by simp))]
        exact hcomp_v
      intro u₁ u₂ hu
      have h1 : mfderiv 𝓘(ℝ, TangentSpace IB x) IB
          (riemannianExp IB M (UniversalCover.proj x) ∘ L) v u₁ =
          mfderiv 𝓘(ℝ, TangentSpace IB x) IB
            (riemannianExp IB M (UniversalCover.proj x) ∘ L) v u₂ := by
        have h1a := congrArg (fun T ↦ T u₁) hmd
        have h1b := congrArg (fun T ↦ T u₂) hmd
        have h1m : (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M)
            (riemannianExp IB (UniversalCover x₀) x v) ∘L
            mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB (UniversalCover x₀) x) v) u₁ =
          (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M)
            (riemannianExp IB (UniversalCover x₀) x v) ∘L
            mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB (UniversalCover x₀) x) v) u₂ := by
          simp only [ContinuousLinearMap.comp_apply, hu]
        exact h1a.symm.trans (h1m.trans h1b)
      exact (hRHS.isInvertible_mfderiv (by simp)).injective h1
    let e := (mfderiv 𝓘(ℝ, TangentSpace IB x) IB
        (riemannianExp IB (UniversalCover x₀) x) v).toLinearMap.linearEquivOfInjective hinj_d
      (by simp [TauCeti.finrank_tangentSpace])
    exact isLocalDiffeomorphAt_of_mfderiv_eq (contMDiffOn_riemannianExp (I := IB) x)
      (isOpen_expDomain (I := IB) x) (by rw [hdom]; trivial)
      BoundarylessManifold.isInteriorPoint (by simp) (e := e.toContinuousLinearEquiv)
      (by ext; simp [e])
  refine ⟨hbij, ⟨isOpen_univ, mem_univ _, starConvex_univ _, hdom.ge,
    fun _ _ _ _ h ↦ hbij.1 h, fun v ↦ hlocX v.val⟩⟩

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Every lifted radial geodesic on `UniversalCover x₀` is globally minimizing. -/
theorem dist_riemannianExp_universalCover (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    ∀ (x : UniversalCover x₀) (v : TangentSpace IB x),
      dist x (riemannianExp IB (UniversalCover x₀) x v) = ‖v‖ := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  intro x v
  obtain ⟨_, hN⟩ := isNormalDomain_univ_universalCover g x₀ hf x
  exact hN.dist_riemannianExp_eq (r := ‖v‖ + 1) (subset_univ _)
    (mem_closedBall_zero_iff.mpr (by linarith))

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Every unit-speed geodesic `t ↦ exp_x (t • v)` on `UniversalCover x₀` is a global isometric
embedding of `ℝ`. -/
theorem dist_geodesic_universalCover (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    ∀ (x : UniversalCover x₀) (v : TangentSpace IB x), ‖v‖ = 1 →
      ∀ s t : ℝ, dist (riemannianExp IB (UniversalCover x₀) x (s • v))
        (riemannianExp IB (UniversalCover x₀) x (t • v)) = |s - t| := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  intro x v hv s t
  have hcomp := completeSpace_universalCover_of_compact g x₀
  have hgeod : IsGeodesicCurve IB (fun u : ℝ ↦ riemannianExp IB (UniversalCover x₀) x (u • v)) := by
    have hdom := (isGeodesicallyCompleteAt_of_completeSpace (I := IB) x).geodesicInterval_eq_univ v
    simpa only [riemannianExp_smul] using
      isGeodesicCurveOn_univ.mp
        (hdom ▸ (isGeodesicCurveOnFrom_maximalGeodesic x v).isGeodesicCurveOn)
  set y := riemannianExp IB (UniversalCover x₀) x (s • v)
  set w := curveVelocity IB (fun u : ℝ ↦ riemannianExp IB (UniversalCover x₀) x (u • v)) s
  have hw : ‖w‖ = 1 := by
    have hvel_norm {γ₁ γ₂ : ℝ → UniversalCover x₀} (heq : γ₁ = γ₂) (r : ℝ) :
        ‖curveVelocity IB γ₁ r‖ = ‖curveVelocity IB γ₂ r‖ := by
      subst heq; rfl
    have hfun : (fun u : ℝ ↦ riemannianExp IB (UniversalCover x₀) x (u • v)) =
        maximalGeodesic IB (UniversalCover x₀) x v :=
      funext fun u ↦ riemannianExp_smul x v u
    have h := norm_curveVelocity_maximalGeodesic
      (I := IB) (M := UniversalCover x₀) (p := x) (v := v) (t := s)
      (by rw [(isGeodesicallyCompleteAt_of_completeSpace (I := IB) x).geodesicInterval_eq_univ]
          trivial)
    exact (hvel_norm hfun s).trans (h.trans hv)
  have hshift : riemannianExp IB (UniversalCover x₀) x (t • v) =
      riemannianExp IB (UniversalCover x₀) y ((t - s) • w) :=
    hgeod.eq_riemannianExp_sub_smul s t
  rw [hshift, dist_riemannianExp_universalCover g x₀ hf y ((t - s) • w),
    norm_smul, Real.norm_eq_abs, hw, mul_one, abs_sub_comm]

private theorem pos_of_zero_deriv_one_mul_pos {j : ℝ → ℝ} (hC2 : ContDiff ℝ 2 j)
    (hj0 : j 0 = 0) (hj'0 : deriv j 0 = 1) (hprod : ∀ r, 0 < r → 0 < j r * deriv j r) :
    ∀ r, 0 < r → 0 < j r := by
  have hpos_near : ∀ᶠ t in 𝓝[>] (0 : ℝ), 0 < j t := by
    have hslope : Tendsto (fun t ↦ (j t - j 0) / (t - 0)) (𝓝[>] 0) (𝓝 (deriv j 0)) :=
      (hC2.differentiable (by norm_num) 0).hasDerivAt.tendsto_slope_zero_right.congr
        (fun _ ↦ by simp only [zero_add, smul_eq_mul, sub_zero, div_eq_inv_mul])
    rw [hj0, hj'0] at hslope
    filter_upwards [self_mem_nhdsWithin, hslope.eventually (Ioi_mem_nhds zero_lt_one)] with
      t ht hgt
    have : 0 < j t / t := by simpa only [sub_zero] using hgt
    exact (div_pos_iff_of_pos_right ht).mp this
  obtain ⟨ε, hε, hε_sub⟩ := Metric.eventually_nhds_iff.mp (eventually_nhdsWithin_iff.mp hpos_near)
  have h_half : 0 < j (ε / 2) :=
    hε_sub (by rw [Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]; linarith)
      (half_pos hε)
  intro r hr
  by_contra hle
  push Not at hle
  have hne0 : j r ≠ 0 := fun hz ↦ by
    have hp := hprod r hr; rw [hz, zero_mul] at hp; exact lt_irrefl 0 hp
  have hlt : j r < 0 := lt_of_le_of_ne hle hne0
  have hcont : ContinuousOn j (uIcc (ε / 2) r) := hC2.continuous.continuousOn
  have hmem : (0 : ℝ) ∈ uIcc (j (ε / 2)) (j r) := by
    rw [uIcc_of_ge (hlt.trans h_half).le]
    exact ⟨hlt.le, h_half.le⟩
  obtain ⟨c, hc, hjc⟩ := intermediate_value_uIcc hcont hmem
  have hc_pos : 0 < c := by
    rcases le_total (ε / 2) r with hle' | hle'
    · rw [uIcc_of_le hle'] at hc; exact (half_pos hε).trans_le hc.1
    · rw [uIcc_of_ge hle'] at hc; exact hr.trans_le hc.1
  have hp := hprod c hc_pos
  rw [hjc, zero_mul] at hp
  exact lt_irrefl 0 hp

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
private theorem parallel_normal_along_radial_geodesic (g : SmoothMetric B M) (x₀ : M)
    (x : UniversalCover x₀)
    (v w : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      TangentSpace IB x)
    (hv : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      ‖v‖ = 1)
    (hw : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      ‖w‖ = 1)
    (hvw : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      ⟪v, w⟫_ℝ = 0) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
    let γ : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x (t • v)
    ∃ P₁ : ∀ t, TangentSpace IB (γ t),
      IsGeodesicCurve IB γ ∧ (∀ t, ‖curveVelocity IB γ t‖ = 1) ∧
      tangentSpaceCast IB (γ 0) x (P₁ 0) = w ∧
      (∀ t, ‖P₁ t‖ = 1) ∧ (∀ t, ⟪P₁ t, curveVelocity IB γ t⟫_ℝ = 0) ∧
      ∀ t, ContMDiffAt 𝓘(ℝ) 𝓘(ℝ, B).tangent ∞ (fun u ↦ TotalSpace.mk' B (γ u) (P₁ u)) t ∧
        alongCurve (leviCivitaConnection IB (UniversalCover x₀)) γ P₁ t = 0 := by
  let : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
  have hproj := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) x₀
  have hx : IsGeodesicallyCompleteAt IB (UniversalCover x₀) x :=
    (hproj.isGeodesicallyCompleteAt_iff_of_isCoveringMap (UniversalCover.isCoveringMap x₀) x).1
      (isGeodesicallyCompleteAt_of_compactSpace (I := IB) (M := M) _)
  have hdom : geodesicInterval IB (UniversalCover x₀) x v = univ := hx.geodesicInterval_eq_univ v
  set γ : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x (t • v)
  have hγ0_eq : γ 0 = x := by simp [γ]
  have hinner0 {y : UniversalCover x₀} (hy : y = x) (a b : TangentSpace IB y) :
      ⟪a, b⟫_ℝ = ⟪tangentSpaceCast IB y x a, tangentSpaceCast IB y x b⟫_ℝ := by
    subst hy; rfl
  have hγ : IsGeodesicCurve IB γ := by
    simpa only [γ, riemannianExp_smul] using
      isGeodesicCurveOn_univ.mp
        (hdom ▸ (isGeodesicCurveOnFrom_maximalGeodesic x v).isGeodesicCurveOn)
  have hγ_unit : ∀ t, ‖curveVelocity IB γ t‖ = 1 := fun t ↦ by
    have hvel_norm {γ₁ γ₂ : ℝ → UniversalCover x₀} (heq : γ₁ = γ₂) (r : ℝ) :
        ‖curveVelocity IB γ₁ r‖ = ‖curveVelocity IB γ₂ r‖ := by
      subst heq; rfl
    have hfun : γ = maximalGeodesic IB (UniversalCover x₀) x v :=
      funext fun u ↦ riemannianExp_smul x v u
    have h := norm_curveVelocity_maximalGeodesic
      (I := IB) (M := UniversalCover x₀) (p := x) (v := v) (t := t) (by rw [hdom]; trivial)
    exact (hvel_norm hfun t).trans (h.trans hv)
  obtain ⟨P, hP0, hPpar, hPinner⟩ := hγ.exists_parallel_inner_eq 0 ![v, w]
  have hP0_vel : ∀ t, P 0 t = curveVelocity IB γ t := fun t ↦ by
    have hc : ContMDiff 𝓘(ℝ) 𝓘(ℝ, B).tangent ∞
        (fun u ↦ TotalSpace.mk' B (γ u) (curveVelocity IB γ u)) := by
      simpa only [show (fun u ↦ TotalSpace.mk' B (γ u) (curveVelocity IB γ u)) =
        curveVelocityLift IB γ from funext fun u ↦ (curveVelocityLift_apply γ u).symm]
        using hγ.contMDiff_infty.contMDiff_curveVelocityLift (m := ∞) (by simp)
    exact (isMetricCompatible_leviCivitaConnection IB).eq_of_alongCurve_eq_zero_of_mdifferentiableAt
      (V := P 0) (W := curveVelocity IB γ) isPreconnected_univ
      (fun u _ ↦ (hPpar 0 u).1.mdifferentiableAt (by simp))
      (fun u _ ↦ hc.mdifferentiable (by simp) u)
      (fun u _ ↦ (hPpar 0 u).2)
      (fun u _ ↦ by rw [← acceleration_def]; exact hγ.acceleration_eq_zero u)
      (mem_univ 0) (mem_univ t) (by
        rw [hP0 0]
        change (v : TangentSpace IB (γ 0)) = curveVelocity IB γ 0
        exact (curveVelocity_riemannianExp_smul_zero x v).symm)
  have hP1_norm : ∀ t, ‖P 1 t‖ = 1 := fun t ↦ by
    have h : ‖P 1 t‖ ^ 2 = 1 := by
      rw [← real_inner_self_eq_norm_sq, hPinner t 1 1, hinner0 hγ0_eq]
      change ⟪w, w⟫_ℝ = 1
      rw [real_inner_self_eq_norm_sq, hw, one_pow]
    exact (sq_eq_one_iff.mp h).resolve_right (by linarith [norm_nonneg (P 1 t)])
  have hP1_orth : ∀ t, ⟪P 1 t, curveVelocity IB γ t⟫_ℝ = 0 := fun t ↦ by
    rw [← hP0_vel t, hPinner t 1 0, hinner0 hγ0_eq]
    change ⟪w, v⟫_ℝ = 0
    rw [real_inner_comm]
    exact hvw
  exact ⟨P 1, hγ, hγ_unit, by rw [hP0 1]; rfl, hP1_norm, hP1_orth, hPpar 1⟩

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem radial_jacobi_normal_ode (g : SmoothMetric B M) (x₀ : M)
    (x : UniversalCover x₀)
    (v w : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      TangentSpace IB x)
    (hv : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      ‖v‖ = 1)
    (hw : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      ‖w‖ = 1)
    (hvw : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      ⟪v, w⟫_ℝ = 0) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
    let hproj := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) x₀
    let z : UnitSphere g := ⟨TotalSpace.mk' B (UniversalCover.proj x)
      (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) x v), by
        change ‖mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) x v‖ = 1
        rw [hproj.norm_mfderiv, hv]⟩
    ∃ j : ℝ → ℝ, ContDiff ℝ 2 j ∧ j 0 = 0 ∧ deriv j 0 = 1 ∧
      (∀ t, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) ∧
      ∀ r, polarJacobian (I := IB) x v w r = |j r| := by
  let : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
  have hproj := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) x₀
  have hx : IsGeodesicallyCompleteAt IB (UniversalCover x₀) x :=
    (hproj.isGeodesicallyCompleteAt_iff_of_isCoveringMap (UniversalCover.isCoveringMap x₀) x).1
      (isGeodesicallyCompleteAt_of_compactSpace (I := IB) (M := M) _)
  have hdom : geodesicInterval IB (UniversalCover x₀) x v = univ := hx.geodesicInterval_eq_univ v
  set γ : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x (t • v)
  have hγ0_eq : γ 0 = x := by simp [γ]
  have hinner0 {y : UniversalCover x₀} (hy : y = x) (a b : TangentSpace IB y) :
      ⟪a, b⟫_ℝ = ⟪tangentSpaceCast IB y x a, tangentSpaceCast IB y x b⟫_ℝ := by
    subst hy; rfl
  obtain ⟨P₁, hγ, hγ_unit, hP1_0, hP1_norm, hP1_orth, hP1_par⟩ :=
    parallel_normal_along_radial_geodesic g x₀ x v w hv hw hvw
  let V : ∀ t, TangentSpace IB (γ t) := fun t ↦
    mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB (UniversalCover x₀) x) (t • v) (t • w)
  have hV : IsJacobiFieldOn IB γ V univ := hdom ▸ isJacobiFieldOn_mfderiv_riemannianExp x v w
  have hV0 : V 0 = 0 := by
    dsimp only [V]
    rw [show ((0 : ℝ) • w : TangentSpace 𝓘(ℝ, TangentSpace IB x) (0 • v)) = 0 from zero_smul ℝ w]
    exact ContinuousLinearMap.map_zero _
  have hDV0 : alongCurve (leviCivitaConnection IB (UniversalCover x₀)) γ V 0 = w := by
    have h := alongCurveWithin_mfderiv_riemannianExp_zero (I := IB) x v w
    rwa [hdom, alongCurveWithin_of_mem_nhds _ _ _ univ_mem] at h
  have hγ0 : curveVelocity IB γ 0 = v := by
    simpa only [γ] using curveVelocity_riemannianExp_smul_zero x v
  have hwv0 : ⟪alongCurve (leviCivitaConnection IB (UniversalCover x₀)) γ V 0,
      curveVelocity IB γ 0⟫_ℝ = 0 := by
    rw [hinner0 hγ0_eq]
    have ha : tangentSpaceCast IB (γ 0) x
        (alongCurve (leviCivitaConnection IB (UniversalCover x₀)) γ V 0) = w := by rw [hDV0]; rfl
    have hb : tangentSpaceCast IB (γ 0) x (curveVelocity IB γ 0) = v := by rw [hγ0]; rfl
    rw [ha, hb, real_inner_comm]; exact hvw
  have hVnorm : ∀ t, ⟪V t, curveVelocity IB γ t⟫_ℝ = 0 := fun t ↦ by
    have h := hV.inner_curveVelocityWithin_eq isPreconnected_univ (mem_univ 0) (mem_univ t)
    simp only [alongCurveWithin_of_mem_nhds _ _ _ univ_mem,
      curveVelocityWithin_of_mem_nhds univ_mem] at h
    rw [h, hV0, inner_zero_left, hwv0, mul_zero, add_zero]
  have hDVnorm : ∀ t, ⟪alongCurve (leviCivitaConnection IB (UniversalCover x₀)) γ V t,
      curveVelocity IB γ t⟫_ℝ = 0 := fun t ↦ by
    have h := hV.inner_alongCurveWithin_curveVelocityWithin_eq isPreconnected_univ
      (mem_univ 0) (mem_univ t)
    simp only [alongCurveWithin_of_mem_nhds _ _ _ univ_mem,
      curveVelocityWithin_of_mem_nhds univ_mem] at h
    rw [← h]; exact hwv0
  obtain ⟨hVeq, -, hC2, hode⟩ :=
    scalar_normal_jacobi_ode hγ hγ_unit hV hVnorm hDVnorm hP1_norm hP1_orth hP1_par
  set j : ℝ → ℝ := fun t ↦ ⟪V t, P₁ t⟫_ℝ
  have hj0 : j 0 = 0 := by simp only [j, hV0, inner_zero_left]
  have hj'0 : deriv j 0 = 1 := by
    have hm := isMetricCompatible_leviCivitaConnection (I := IB) (M := UniversalCover x₀)
    have hd := hm.hasDerivAt_inner_alongCurve (hγ.contMDiff_infty.mdifferentiable (by simp) 0)
      ((hV.differentiableWithinAt_sectionCoord (mem_univ 0)).differentiableAt univ_mem)
      (differentiableAt_sectionCoord γ P₁ ((hP1_par 0).1.mdifferentiableAt (by simp))
        (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) (γ 0)))
    rw [hd.deriv, (hP1_par 0).2, inner_zero_right, add_zero, hinner0 hγ0_eq]
    have ha : tangentSpaceCast IB (γ 0) x
        (alongCurve (leviCivitaConnection IB (UniversalCover x₀)) γ V 0) = w := by rw [hDV0]; rfl
    rw [ha, hP1_0, real_inner_self_eq_norm_sq, hw, one_pow]
  let z : UnitSphere g := ⟨TotalSpace.mk' B (UniversalCover.proj x)
    (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) x v), by
      change ‖mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) x v‖ = 1
      rw [hproj.norm_mfderiv, hv]⟩
  have hproj_γ : ∀ t,
      UniversalCover.proj (γ t) = baseProjection g (geodesicFlow g t z) := fun t ↦ by
    have h1 := hproj.riemannianExp_mfderiv hx (t • v)
    rw [map_smul] at h1
    have h2 : baseProjection g (geodesicFlow g t z) =
        maximalGeodesic IB M (UniversalCover.proj x)
          (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) x v) t :=
      congrArg TotalSpace.proj (GrassmannianEquidistribution.UnitTangent.velocity_lift z t)
    rw [h2, ← riemannianExp_smul]; exact h1.symm
  refine ⟨j, hC2, hj0, hj'0, fun t ↦ ?_, fun r ↦ ?_⟩
  · have hsc : (leviCivitaConnection IB (UniversalCover x₀)).scalarCurvature (γ t) =
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) := by
      rw [← hproj_γ t, g.scalarCurvature_eq_scalarCurvature_leviCivitaConnection rfl]
      exact (hproj.scalarCurvature_map (γ t)).symm
    rw [← hsc]; exact hode t
  · rw [polarJacobian_eq_norm]
    change ‖V r‖ = |j r|
    rw [hVeq r, norm_smul, Real.norm_eq_abs, hP1_norm r, mul_one]

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Under `hf`, the polar Jacobian along any unit-speed radial geodesic on `UniversalCover x₀`
has strictly positive value and strictly positive radial derivative for every `r > 0`. -/
theorem polarJacobian_pos_and_deriv_pos (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (x : UniversalCover x₀) (v w : TangentSpace IB x),
      ‖v‖ = 1 → ‖w‖ = 1 → ⟪v, w⟫_ℝ = 0 →
      ∀ r : ℝ, 0 < r →
        0 < polarJacobian (I := IB) x v w r ∧ 0 < deriv (polarJacobian (I := IB) x v w) r := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro x v w hv hw hvw
  obtain ⟨j, hC2, hj0, hj'0, hode_g, hnorm⟩ := radial_jacobi_normal_ode g x₀ x v w hv hw hvw
  have hproj := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) x₀
  let z : UnitSphere g := ⟨TotalSpace.mk' B (UniversalCover.proj x)
    (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) x v), by
      change ‖mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) x v‖ = 1
      rw [hproj.norm_mfderiv, hv]⟩
  have hprod : ∀ r, 0 < r → 0 < j r * deriv j r :=
    hf z j hC2 hj0 (by rw [hj'0]; exact one_ne_zero) hode_g
  have hj_pos : ∀ r, 0 < r → 0 < j r := pos_of_zero_deriv_one_mul_pos hC2 hj0 hj'0 hprod
  have hj_eq : ∀ r, 0 < r → polarJacobian (I := IB) x v w r = j r := fun r hr ↦ by
    rw [hnorm r, abs_of_pos (hj_pos r hr)]
  intro r hr
  have hApos : 0 < polarJacobian (I := IB) x v w r := by
    rw [hj_eq r hr]; exact hj_pos r hr
  have hA' : deriv (polarJacobian (I := IB) x v w) r = deriv j r :=
    Filter.EventuallyEq.deriv_eq (Filter.eventually_of_mem (isOpen_Ioi.mem_nhds hr) hj_eq)
  refine ⟨hApos, ?_⟩
  rw [hA']
  have hp := hprod r hr
  nlinarith [hj_pos r hr]

end BaseAndCover

section DiskIdentification

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)
local notation "𝔻" => (Metric.ball (0 : ℂ) 1)

/-- The open unit disk `𝔻` in `ℂ` is homeomorphic over `M` to `UniversalCover (p 0)`, matching
the origin `0 ∈ 𝔻` with `UniversalCover.basepointLift (p 0)`. -/
def diskHomeomorphUniversalCover (p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) :
    𝔻 ≃ₜ UniversalCover (p 0) :=
  haveI : ContractibleSpace 𝔻 :=
    (convex_ball (0 : ℂ) 1).contractibleSpace (Metric.nonempty_ball.mpr zero_lt_one)
  haveI : SimplyConnectedSpace 𝔻 := inferInstance
  haveI : LocallyPathConnectedSpace 𝔻 :=
    Metric.isOpen_ball.locallyPathConnectedSpace
  (IsCoveringMap.exists_homeomorph_comp_eq_of_simplyConnectedSpace
    (e₀ := (⟨0, Metric.mem_ball_self zero_lt_one⟩ : 𝔻))
    (f₀ := (UniversalCover.basepointLift (p 0) : UniversalCover (p 0)))
    hp (UniversalCover.isCoveringMap (p 0)) rfl (UniversalCover.proj_basepointLift (p 0))).choose

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- `diskHomeomorphUniversalCover` sends the origin `0 ∈ 𝔻` to `UniversalCover.basepointLift`. -/
theorem diskHomeomorphUniversalCover_zero (p : ℂ → M)
    (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) :
    diskHomeomorphUniversalCover p hp ⟨0, Metric.mem_ball_self zero_lt_one⟩ =
      (UniversalCover.basepointLift (p 0) : UniversalCover (p 0)) := by
  have : ContractibleSpace 𝔻 :=
    (convex_ball (0 : ℂ) 1).contractibleSpace (Metric.nonempty_ball.mpr zero_lt_one)
  have : SimplyConnectedSpace 𝔻 := inferInstance
  have : LocallyPathConnectedSpace 𝔻 := Metric.isOpen_ball.locallyPathConnectedSpace
  exact (IsCoveringMap.exists_homeomorph_comp_eq_of_simplyConnectedSpace
    (e₀ := (⟨0, Metric.mem_ball_self zero_lt_one⟩ : 𝔻))
    (f₀ := (UniversalCover.basepointLift (p 0) : UniversalCover (p 0)))
    hp (UniversalCover.isCoveringMap (p 0)) rfl
    (UniversalCover.proj_basepointLift (p 0))).choose_spec.1

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- `diskHomeomorphUniversalCover` intertwines the covering projections `p` and `proj`. -/
theorem proj_diskHomeomorphUniversalCover (p : ℂ → M)
    (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) (z : 𝔻) :
    UniversalCover.proj (diskHomeomorphUniversalCover p hp z) = p z.val := by
  have : ContractibleSpace 𝔻 :=
    (convex_ball (0 : ℂ) 1).contractibleSpace (Metric.nonempty_ball.mpr zero_lt_one)
  have : SimplyConnectedSpace 𝔻 := inferInstance
  have : LocallyPathConnectedSpace 𝔻 := Metric.isOpen_ball.locallyPathConnectedSpace
  exact congrFun (IsCoveringMap.exists_homeomorph_comp_eq_of_simplyConnectedSpace
    (e₀ := (⟨0, Metric.mem_ball_self zero_lt_one⟩ : 𝔻))
    (f₀ := (UniversalCover.basepointLift (p 0) : UniversalCover (p 0)))
    hp (UniversalCover.isCoveringMap (p 0)) rfl
    (UniversalCover.proj_basepointLift (p 0))).choose_spec.2 z

omit [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Inverse form of `proj_diskHomeomorphUniversalCover`. -/
theorem p_diskHomeomorphUniversalCover_symm (p : ℂ → M)
    (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) :
    ∀ x : UniversalCover (p 0),
      p ((diskHomeomorphUniversalCover p hp).symm x).val = UniversalCover.proj x := by
  intro x
  have h := proj_diskHomeomorphUniversalCover p hp ((diskHomeomorphUniversalCover p hp).symm x)
  rw [Homeomorph.apply_symm_apply] at h
  exact h.symm

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- The piecewise-`C¹` path-length infimum `d` on `𝔻` agrees with the Riemannian distance on
`UniversalCover (p 0)` transported along `diskHomeomorphUniversalCover`. -/
theorem diskDist_eq_dist (g : SmoothMetric B M) (p : ℂ → M)
    (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover (p 0)) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover (p 0)) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover (p 0))
    ∀ x y : 𝔻,
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x.val ∧ c 1 = y.val ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal =
      dist (diskHomeomorphUniversalCover p hp x) (diskHomeomorphUniversalCover p hp y) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover (p 0)) IB
  let : MetricSpace (UniversalCover (p 0)) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover (p 0))
  let Φ := diskHomeomorphUniversalCover p hp
  have hproj := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) (p 0)
  intro x y
  set E := ⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x.val ∧ c 1 = y.val ∧
    IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)
  have hEq : E = edist (Φ x) (Φ y) := by
    apply le_antisymm
    · rw [_root_.IsRiemannianManifold.out (I := IB)]
      refine le_riemannianEDist_of_forall_le_pathELength fun γ hγ0 hγ1 hγ ↦ ?_
      let γ' : ℝ → UniversalCover (p 0) := fun t ↦ γ (projIcc (0 : ℝ) 1 zero_le_one t)
      let c : ℝ → ℂ := fun t ↦ (Φ.symm (γ' t)).val
      have hγ'cont : Continuous γ' :=
        hγ.continuousOn.comp_continuous (continuous_subtypeVal.comp continuous_projIcc)
          fun t ↦ (projIcc 0 1 zero_le_one t).2
      have hccont : Continuous c := continuous_subtypeVal.comp (Φ.symm.continuous.comp hγ'cont)
      have hcrange : range c ⊆ 𝔻 := by
        rintro _ ⟨t, rfl⟩; exact (Φ.symm (γ' t)).property
      have hc0 : c 0 = x.val := by
        simp only [c, γ', projIcc_left, hγ0, Homeomorph.symm_apply_apply]
      have hc1 : c 1 = y.val := by
        simp only [c, γ', projIcc_right, hγ1, Homeomorph.symm_apply_apply]
      have hpc_eq : EqOn (p ∘ c) (UniversalCover.proj ∘ γ) (Icc 0 1) := fun t ht ↦ by
        simp only [Function.comp_apply, c, γ', projIcc_of_mem zero_le_one ht]
        exact p_diskHomeomorphUniversalCover_symm p hp (γ t)
      have hpc_C1 : ContMDiffOn 𝓘(ℝ, ℝ) IB 1 (p ∘ c) (Icc 0 1) :=
        ((hproj.contMDiff.of_le (by simp)).comp_contMDiffOn hγ).congr hpc_eq
      have hpc_pw : IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1 :=
        IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one hpc_C1
      have hlen : g.loopLength (p ∘ c) = pathELength IB γ 0 1 := by
        change pathELength IB (p ∘ c) 0 1 = pathELength IB γ 0 1
        rw [pathELength_congr hpc_eq, hproj.pathELength_comp hγ]
      dsimp only [E]
      refine le_trans ?_ hlen.le
      exact iInf_le_of_le c (iInf_le_of_le ⟨hccont, hcrange, hc0, hc1, hpc_pw⟩ le_rfl)
    · refine le_iInf fun c ↦ le_iInf fun ⟨hccont, hcrange, hc0, hc1, hpc_pw⟩ ↦ ?_
      let l : ℝ → UniversalCover (p 0) := fun t ↦ Φ ⟨c t, hcrange ⟨t, rfl⟩⟩
      have hlcont : Continuous l := Φ.continuous.comp (hccont.subtype_mk _)
      have hl0 : l 0 = Φ x := congrArg Φ (Subtype.ext hc0)
      have hl1 : l 1 = Φ y := congrArg Φ (Subtype.ext hc1)
      have hprojl : EqOn (UniversalCover.proj ∘ l) (p ∘ c) (Icc 0 1) := fun t _ ↦
        proj_diskHomeomorphUniversalCover p hp ⟨c t, hcrange ⟨t, rfl⟩⟩
      have hle := GrassmannianEquidistribution.lift_edist_le_length hproj hpc_pw hlcont hprojl
      rw [hl0, hl1] at hle
      exact hle
  rw [hEq, dist_edist]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Every lift `c : ℝ → ℂ` of a unit tangent vector `v : UnitSphere g` corresponds under
`diskHomeomorphUniversalCover` to a complete unit-speed geodesic on `UniversalCover (p 0)`. -/
theorem lifts_iff_universalCover_geodesic (g : SmoothMetric B M) (p : ℂ → M)
    (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (v : UnitSphere g) (c : ℝ → ℂ),
      (Continuous c ∧ range c ⊆ 𝔻 ∧ ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)) ↔
      ∃ x : UniversalCover (p 0), ∃ w : TangentSpace IB x,
        UniversalCover.proj x = baseProjection g v ∧
        mfderiv IB IB (UniversalCover.proj : UniversalCover (p 0) → M) x w = v.val.snd ∧
        ‖w‖ = 1 ∧
        ∀ t : ℝ, c t = ((diskHomeomorphUniversalCover p hp).symm
          (riemannianExp IB (UniversalCover (p 0)) x (t • w))).val := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let Φ := diskHomeomorphUniversalCover p hp
  have hproj := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) (p 0)
  intro v c
  obtain ⟨⟨y, w₀⟩, hw₀⟩ := v
  constructor
  · rintro ⟨hccont, hcrange, hpc⟩
    set x : UniversalCover (p 0) := Φ ⟨c 0, hcrange ⟨0, rfl⟩⟩
    have hpx : UniversalCover.proj x = y := by
      have h0 := hpc 0
      rw [Flow.map_zero] at h0
      exact (proj_diskHomeomorphUniversalCover p hp _).trans h0
    subst hpx
    obtain ⟨e, he_eq⟩ := hproj.isInvertible_mfderiv x
    let w : TangentSpace IB x := e.symm w₀
    have hmw : mfderiv IB IB (UniversalCover.proj : UniversalCover (p 0) → M) x w = w₀ := by
      rw [← he_eq]
      exact e.apply_symm_apply w₀
    have hw_norm : ‖w‖ = 1 := by
      rw [← hproj.norm_mfderiv x w, hmw]
      exact hw₀
    have hx : IsGeodesicallyCompleteAt IB (UniversalCover (p 0)) x :=
      (hproj.isGeodesicallyCompleteAt_iff_of_isCoveringMap (UniversalCover.isCoveringMap (p 0)) x).1
        (isGeodesicallyCompleteAt_of_compactSpace (I := IB) (M := M) _)
    let l₁ : ℝ → UniversalCover (p 0) := fun t ↦ Φ ⟨c t, hcrange ⟨t, rfl⟩⟩
    let l₂ : ℝ → UniversalCover (p 0) := fun t ↦ riemannianExp IB (UniversalCover (p 0)) x (t • w)
    have hl₁ : Continuous l₁ := Φ.continuous.comp (hccont.subtype_mk _)
    have hl₂ : Continuous l₂ :=
      ((continuousOn_riemannianExp (I := IB) x).mono
        (by rw [expDomain_eq_univ_iff.mpr hx])).comp_continuous
          (continuous_id.smul continuous_const) fun _ ↦ trivial
    have hcomp : UniversalCover.proj ∘ l₁ = UniversalCover.proj ∘ l₂ := by
      funext t
      have h1 : UniversalCover.proj (l₁ t) =
          baseProjection g (geodesicFlow g t ⟨⟨UniversalCover.proj x, w₀⟩, hw₀⟩) :=
        (proj_diskHomeomorphUniversalCover p hp _).trans (hpc t)
      have h2 : UniversalCover.proj (l₂ t) =
          baseProjection g (geodesicFlow g t ⟨⟨UniversalCover.proj x, w₀⟩, hw₀⟩) := by
        have hm := hproj.riemannianExp_mfderiv hx (t • w)
        rw [map_smul, hmw] at hm
        have hvel : baseProjection g (geodesicFlow g t ⟨⟨UniversalCover.proj x, w₀⟩, hw₀⟩) =
            maximalGeodesic IB M (UniversalCover.proj x) w₀ t :=
          congrArg TotalSpace.proj
            (GrassmannianEquidistribution.UnitTangent.velocity_lift
              ⟨⟨UniversalCover.proj x, w₀⟩, hw₀⟩ t)
        rw [hvel, ← riemannianExp_smul]
        exact hm.symm
      exact h1.trans h2.symm
    have h0 : l₁ 0 = l₂ 0 := by simp [l₁, l₂, x]
    have heq := (UniversalCover.isCoveringMap (p 0)).eq_of_comp_eq hl₁ hl₂ hcomp 0 h0
    refine ⟨x, w, rfl, hmw, hw_norm, fun t ↦ ?_⟩
    have ht := congrFun heq t
    have := congrArg (fun z ↦ (Φ.symm z).val) ht
    simpa only [l₁, l₂, Homeomorph.symm_apply_apply] using this
  · rintro ⟨x, w, hpx, hmw, -, hc⟩
    change UniversalCover.proj x = y at hpx
    subst hpx
    have hx : IsGeodesicallyCompleteAt IB (UniversalCover (p 0)) x :=
      (hproj.isGeodesicallyCompleteAt_iff_of_isCoveringMap (UniversalCover.isCoveringMap (p 0)) x).1
        (isGeodesicallyCompleteAt_of_compactSpace (I := IB) (M := M) _)
    have hl₂ : Continuous (fun t : ℝ ↦ riemannianExp IB (UniversalCover (p 0)) x (t • w)) :=
      ((continuousOn_riemannianExp (I := IB) x).mono
        (by rw [expDomain_eq_univ_iff.mpr hx])).comp_continuous
          (continuous_id.smul continuous_const) fun _ ↦ trivial
    have hce : c = fun t ↦ (Φ.symm (riemannianExp IB (UniversalCover (p 0)) x (t • w))).val :=
      funext hc
    refine ⟨by rw [hce]; exact continuous_subtypeVal.comp (Φ.symm.continuous.comp hl₂),
      by rintro _ ⟨t, rfl⟩; rw [hc t]; exact (Φ.symm _).property, fun t ↦ ?_⟩
    rw [hc t, p_diskHomeomorphUniversalCover_symm p hp]
    have hm := hproj.riemannianExp_mfderiv hx (t • w)
    rw [map_smul, hmw] at hm
    have hvel : baseProjection g (geodesicFlow g t ⟨⟨UniversalCover.proj x, w₀⟩, hw₀⟩) =
        maximalGeodesic IB M (UniversalCover.proj x) w₀ t :=
      congrArg TotalSpace.proj
        (GrassmannianEquidistribution.UnitTangent.velocity_lift
          ⟨⟨UniversalCover.proj x, w₀⟩, hw₀⟩ t)
    rw [hvel, ← riemannianExp_smul]
    exact hm.symm

end DiskIdentification

section HyperbolicComparison

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] in
private theorem riemannianEDist_le_mul_same {X : Type*} [TopologicalSpace X] [ChartedSpace B X]
    (rb₁ rb₂ : RiemannianBundle (fun x : X ↦ TangentSpace IB x)) {C : NNReal} (hC0 : C ≠ 0)
    (hC : ∀ (x : X) (v : TangentSpace IB x),
      @norm (TangentSpace IB x) (letI := rb₂; inferInstance) v ≤
        C * @norm (TangentSpace IB x) (letI := rb₁; inferInstance) v) (x y : X) :
    (letI := rb₂; Manifold.riemannianEDist IB x y) ≤
      C * (letI := rb₁; Manifold.riemannianEDist IB x y) :=
  @TauCeti.Manifold.riemannianEDist_le_mul B _ _ B _ IB X _ _ rb₁
    B _ _ B _ IB X _ _ rb₂ id contMDiff_id C hC0
    (fun z v ↦ by simpa only [mfderiv_id, ContinuousLinearMap.id_apply] using hC z v) x y

omit [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M] in
private theorem pointwise_inner_comparable_compact (g h : SmoothMetric B M) (x₀ : M) :
    ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧
      ∀ (x : M) (v : TangentSpace IB x),
        c₁ ^ 2 * h.inner x v v ≤ g.inner x v v ∧ g.inner x v v ≤ c₂ ^ 2 * h.inner x v v := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩
  have : CompactSpace (UnitSphere h) := h.sphere_compact
  have hneS : Nonempty (UnitSphere h) := by
    let b := stdOrthonormalBasis ℝ (TangentSpace IB x₀)
    have h0 : 0 < finrank ℝ (TangentSpace IB x₀) := by
      rw [TauCeti.finrank_tangentSpace, Fact.out (p := finrank ℝ B = 2)]
      norm_num
    exact ⟨⟨TotalSpace.mk' B x₀ (b ⟨0, h0⟩), b.orthonormal.1 ⟨0, h0⟩⟩⟩
  let φ : UnitSphere h → ℝ := fun z ↦ g.inner z.val.proj z.val.snd z.val.snd
  have hφ_cont : Continuous φ := by
    have hcont_tb : Continuous (fun z : TangentBundle IB M ↦ g.inner z.proj z.snd z.snd) := by
      let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      have := g.continuous_metric
      have heq : (fun z : TangentBundle IB M ↦ g.inner z.proj z.snd z.snd) =
          fun z : TangentBundle IB M ↦ ‖z.snd‖ ^ 2 :=
        funext fun z ↦ real_inner_self_eq_norm_sq z.snd
      rw [heq]
      exact (TauCeti.continuous_norm_bundle B (fun x : M ↦ TangentSpace IB x)).pow 2
    exact hcont_tb.comp continuous_subtypeVal
  have hφ_pos : ∀ z : UnitSphere h, 0 < φ z := fun z ↦ by
    have hne : z.val.snd ≠ 0 := by
      intro hz
      have h1 : ‖z.val.snd‖ = 1 := z.property
      rw [hz, norm_zero] at h1
      norm_num at h1
    exact g.pos z.val.proj z.val.snd hne
  obtain ⟨z₁, -, hz₁⟩ := isCompact_univ.exists_isMinOn Set.univ_nonempty hφ_cont.continuousOn
  obtain ⟨z₂, -, hz₂⟩ := isCompact_univ.exists_isMaxOn Set.univ_nonempty hφ_cont.continuousOn
  set c₁ := Real.sqrt (φ z₁)
  set c₂ := Real.sqrt (φ z₂)
  refine ⟨c₁, c₂, Real.sqrt_pos.mpr (hφ_pos z₁), Real.sqrt_pos.mpr (hφ_pos z₂), fun x v ↦ ?_⟩
  by_cases hv : v = 0
  · simp [hv]
  · have hhpos : 0 < h.inner x v v := h.pos x v hv
    set r := Real.sqrt (h.inner x v v)
    have hr : 0 < r := Real.sqrt_pos.mpr hhpos
    have hv_norm : ‖v‖ = r := by
      have hsq : ‖v‖ ^ 2 = h.inner x v v := (real_inner_self_eq_norm_sq v).symm
      dsimp only [r]
      rw [← hsq, Real.sqrt_sq (norm_nonneg v)]
    let u : UnitSphere h := ⟨TotalSpace.mk' B x (r⁻¹ • v), by
      change ‖r⁻¹ • v‖ = 1
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hr), hv_norm,
        inv_mul_cancel₀ hr.ne']⟩
    have h1 : φ z₁ ≤ φ u := hz₁ (mem_univ u)
    have h2 : φ u ≤ φ z₂ := hz₂ (mem_univ u)
    have hφu : φ u = r⁻¹ ^ 2 * g.inner x v v := by
      change g.inner x (r⁻¹ • v) (r⁻¹ • v) = r⁻¹ ^ 2 * g.inner x v v
      rw [map_smul, map_smul]
      change r⁻¹ * (r⁻¹ * g.inner x v v) = r⁻¹ ^ 2 * g.inner x v v
      ring
    have hr2 : r ^ 2 = h.inner x v v := Real.sq_sqrt hhpos.le
    have hc1_sq : c₁ ^ 2 = φ z₁ := Real.sq_sqrt (hφ_pos z₁).le
    have hc2_sq : c₂ ^ 2 = φ z₂ := Real.sq_sqrt (hφ_pos z₂).le
    rw [hφu, ← hc1_sq] at h1
    rw [hφu, ← hc2_sq] at h2
    have hr2_pos : 0 < r ^ 2 := sq_pos_of_pos hr
    constructor
    · have := mul_le_mul_of_nonneg_right h1 hr2_pos.le
      field_simp [hr2_pos.ne'] at this
      rw [hr2] at this
      linarith
    · have := mul_le_mul_of_nonneg_right h2 hr2_pos.le
      field_simp [hr2_pos.ne'] at this
      rw [hr2] at this
      linarith

omit [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Two smooth Riemannian metrics on a compact connected manifold have uniformly comparable
pullback distances on `UniversalCover x₀`. -/
theorem riemannianEDist_comparable (g h : SmoothMetric B M) (x₀ : M) :
    ∃ c₁ c₂ : ℝ, 0 < c₁ ∧ 0 < c₂ ∧
      ∀ x y : UniversalCover x₀,
        let dg := (letI : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
          ⟨(g.universalCover x₀).toRiemannianMetric⟩;
          (Manifold.riemannianEDist IB x y).toReal)
        let dh := (letI : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
          ⟨(h.universalCover x₀).toRiemannianMetric⟩;
          (Manifold.riemannianEDist IB x y).toReal)
        c₁ * dh ≤ dg ∧ dg ≤ c₂ * dh := by
  obtain ⟨c₁, c₂, hc₁, hc₂, hnorm_M⟩ := pointwise_inner_comparable_compact g h x₀
  let rbg : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
    ⟨(g.universalCover x₀).toRiemannianMetric⟩
  let rbh : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
    ⟨(h.universalCover x₀).toRiemannianMetric⟩
  have hnorm_uc (z : UniversalCover x₀) (v : TangentSpace IB z) :
      c₁ * @norm (TangentSpace IB z) (letI := rbh; inferInstance) v ≤
        @norm (TangentSpace IB z) (letI := rbg; inferInstance) v ∧
      @norm (TangentSpace IB z) (letI := rbg; inferInstance) v ≤
        c₂ * @norm (TangentSpace IB z) (letI := rbh; inferInstance) v := by
    have hcmp := hnorm_M (UniversalCover.proj z)
      (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) z v)
    set ng : ℝ := @norm (TangentSpace IB z) (letI := rbg; inferInstance) v
    set nh : ℝ := @norm (TangentSpace IB z) (letI := rbh; inferInstance) v
    have hg_sq : ng ^ 2 =
        g.inner (UniversalCover.proj z)
          (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) z v)
          (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) z v) := by
      let := rbg
      change ‖v‖ ^ 2 = _
      rw [← real_inner_self_eq_norm_sq]
      exact g.universalCover_inner z v v
    have hh_sq : nh ^ 2 =
        h.inner (UniversalCover.proj z)
          (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) z v)
          (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) z v) := by
      let := rbh
      change ‖v‖ ^ 2 = _
      rw [← real_inner_self_eq_norm_sq]
      exact h.universalCover_inner z v v
    have hng : 0 ≤ ng := by let := rbg; exact norm_nonneg v
    have hnh : 0 ≤ nh := by let := rbh; exact norm_nonneg v
    constructor
    · nlinarith [mul_nonneg hc₁.le hnh]
    · nlinarith [mul_nonneg hc₂.le hnh]
  refine ⟨c₁, c₂, hc₁, hc₂, fun x y ↦ ?_⟩
  have hle_right :
      (letI := rbg; Manifold.riemannianEDist IB x y) ≤
      ENNReal.ofReal c₂ * (letI := rbh; Manifold.riemannianEDist IB x y) := by
    set C₂ : NNReal := ⟨c₂, hc₂.le⟩
    have hC₂0 : C₂ ≠ 0 := fun h0 ↦ hc₂.ne' (congrArg NNReal.toReal h0)
    have hmul := riemannianEDist_le_mul_same rbh rbg hC₂0 (fun z v ↦ (hnorm_uc z v).2) x y
    rw [ENNReal.ofReal_eq_coe_nnreal hc₂.le]
    exact hmul
  have hle_left :
      (letI := rbh; Manifold.riemannianEDist IB x y) ≤
      ENNReal.ofReal c₁⁻¹ * (letI := rbg; Manifold.riemannianEDist IB x y) := by
    set C₁' : NNReal := ⟨c₁⁻¹, inv_nonneg.mpr hc₁.le⟩
    have hC₁'0 : C₁' ≠ 0 := fun h0 ↦ (inv_pos.mpr hc₁).ne' (congrArg NNReal.toReal h0)
    have hmul := riemannianEDist_le_mul_same rbg rbh hC₁'0
      (fun z v ↦ by
        have h1 := mul_le_mul_of_nonneg_left (hnorm_uc z v).1 (inv_nonneg.mpr hc₁.le)
        rw [← mul_assoc, inv_mul_cancel₀ hc₁.ne', one_mul] at h1
        exact h1) x y
    rw [ENNReal.ofReal_eq_coe_nnreal (inv_nonneg.mpr hc₁.le)]
    exact hmul
  have hfin_g : (letI := rbg; Manifold.riemannianEDist IB x y) ≠ ⊤ := by
    let := rbg
    have : IsContinuousRiemannianBundle B (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
      GrassmannianEquidistribution.SmoothMetric.continuous_metric (g.universalCover x₀)
    exact TauCeti.Manifold.riemannianEDist_ne_top IB x y
  have hfin_h : (letI := rbh; Manifold.riemannianEDist IB x y) ≠ ⊤ := by
    let := rbh
    have : IsContinuousRiemannianBundle B (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
      GrassmannianEquidistribution.SmoothMetric.continuous_metric (h.universalCover x₀)
    exact TauCeti.Manifold.riemannianEDist_ne_top IB x y
  constructor
  · have h1 := ENNReal.toReal_mono (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hfin_g) hle_left
    rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal (inv_nonneg.mpr hc₁.le)] at h1
    have h2 := mul_le_mul_of_nonneg_left h1 hc₁.le
    rwa [← mul_assoc, mul_inv_cancel₀ hc₁.ne', one_mul] at h2
  · have h1 := ENNReal.toReal_mono (ENNReal.mul_ne_top ENNReal.ofReal_ne_top hfin_h) hle_right
    rwa [ENNReal.toReal_mul, ENNReal.toReal_ofReal hc₂.le] at h1

/-- In the auxiliary hyperbolic model of `UniversalCover x₀`, nonidentity deck transformations have
a uniform positive lower bound on their hyperbolic displacement. -/
theorem exists_pos_le_hyperbolic_displacement {X : Type*} [MetricSpace X]
    {G : Type*} [Group G] [MulAction G X]
    (hiso : ∀ a : G, ∀ x y : X, dist (a • x) (a • y) = dist x y)
    (hfree : ∀ a : G, ∀ x : X, a • x = x → a = 1)
    (hprop : ∀ K : Set X, IsCompact K → {a : G | ∃ x ∈ K, a • x ∈ K}.Finite)
    (hcocomp : ∃ K : Set X, IsCompact K ∧ ∀ x : X, ∃ a : G, a • x ∈ K)
    (hproper : ∀ K : Set X, IsCompact K → IsCompact (Metric.cthickening 1 K)) :
    ∃ δ > (0 : ℝ), ∀ a : G, a ≠ 1 → ∀ x : X, δ ≤ dist x (a • x) := by
  obtain ⟨K, hK, hcov⟩ := hcocomp
  set K₁ := Metric.cthickening (1 : ℝ) K
  have hK₁ : IsCompact K₁ := hproper K hK
  have hK_sub : K ⊆ K₁ := Metric.self_subset_cthickening K
  set S : Set G := {a : G | a ≠ 1 ∧ ∃ x ∈ K₁, a • x ∈ K₁}
  have hSfin : S.Finite := (hprop K₁ hK₁).subset fun _ ha ↦ ha.2
  -- For each `a ∈ S`, `x ↦ dist x (a • x)` is continuous and strictly positive on compact `K`.
  have hact_cont (a : G) : Continuous (fun x : X ↦ a • x) :=
    (Isometry.of_dist_eq (hiso a)).continuous
  have hpos_a (a : G) (ha : a ≠ 1) : ∃ δa > (0 : ℝ), ∀ x ∈ K, δa ≤ dist x (a • x) := by
    by_cases hKne : K.Nonempty
    · have hcont : Continuous (fun x : X ↦ dist x (a • x)) :=
        continuous_id.dist (hact_cont a)
      obtain ⟨x₀, hx₀, hmin⟩ := hK.exists_isMinOn hKne hcont.continuousOn
      have hne : x₀ ≠ a • x₀ := fun h ↦ ha (hfree a x₀ h.symm)
      exact ⟨dist x₀ (a • x₀), dist_pos.mpr hne, fun x hx ↦ hmin hx⟩
    · exact ⟨1, zero_lt_one, fun x hx ↦ (hKne ⟨x, hx⟩).elim⟩
  choose δa hδa_pos hδa_le using fun a : S ↦ hpos_a a.val a.property.1
  have : Fintype S := hSfin.fintype
  let δ : ℝ := (Finset.univ.image (fun a : S ↦ δa a) ∪ {1}).min' (by simp)
  have hδ_pos : 0 < δ := by
    rw [Finset.lt_min'_iff]
    intro r hr
    simp only [Finset.mem_union, Finset.mem_image, Finset.mem_univ, true_and,
      Finset.mem_singleton] at hr
    rcases hr with ⟨a, rfl⟩ | rfl
    · exact hδa_pos a
    · exact zero_lt_one
  refine ⟨δ, hδ_pos, fun a ha x ↦ ?_⟩
  obtain ⟨g, hgx⟩ := hcov x
  set b : G := g * a * g⁻¹
  have hb_ne : b ≠ 1 := by
    intro hb
    apply ha
    have : g * a = g := by simpa only [b, mul_inv_eq_iff_eq_mul, one_mul] using hb
    exact mul_left_cancel (this.trans (mul_one g).symm)
  have hdist_eq : dist x (a • x) = dist (g • x) (b • (g • x)) := by
    rw [← hiso g x (a • x)]
    congr 1
    simp only [b, mul_smul, inv_smul_smul]
  rw [hdist_eq]
  by_cases hle1 : dist (g • x) (b • (g • x)) ≤ 1
  · have hb_mem : b ∈ S := by
      refine ⟨hb_ne, g • x, hK_sub hgx, ?_⟩
      exact Metric.mem_cthickening_of_dist_le (b • (g • x)) (g • x) 1 K hgx
        (by rw [dist_comm]; exact hle1)
    have hδ_le_b : δ ≤ δa ⟨b, hb_mem⟩ :=
      Finset.min'_le _ _ (by simp)
    exact hδ_le_b.trans (hδa_le ⟨b, hb_mem⟩ (g • x) hgx)
  · have hδ_le_1 : δ ≤ 1 := Finset.min'_le _ _ (by simp)
    linarith

end HyperbolicComparison

end GrassmannianYangyang.Provider.StripQuotient
