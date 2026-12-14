module

public import GrassmannianYangyang.Provider.Paper.StripQuotient.Busemann
public import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Polar Jacobian growth and Busemann gradient convergence (Step 2B)

Step 2B of `GE-S6-quotient` on the universal cover `(UniversalCover x₀, p^* g)`:

* `exists_forall_polarJacobian_ge`: at any center `x`, the polar Jacobian grows uniformly to `+∞`
  across all unit directions (via the Wronskian with a normal Jacobi field vanishing at `-1`).
* `busemann_sub_eq_const_of_forward_bounded` and `busemann_eq_of_stable`: two forward
  bounded-distance unit-speed geodesics have Busemann functions differing by a constant, and a
  stable lift `b` relative to `c` satisfies `B_b = B_c`.
-/

public noncomputable section

open Bundle CovariantDerivative Filter Manifold MeasureTheory Metric Module Set
open TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal InnerProductSpace Manifold TauCeti TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.StripQuotient

section BusemannGradient

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

private theorem pos_of_zero_deriv_one_prod_pos {f : ℝ → ℝ} (hC2 : ContDiff ℝ 2 f)
    (hf0 : f 0 = 0) (hf'0 : deriv f 0 = 1) (hprod : ∀ s, 0 < s → 0 < f s * deriv f s) :
    ∀ s, 0 < s → 0 < f s := by
  have hnear : ∀ᶠ s in 𝓝[>] (0 : ℝ), 0 < f s := by
    have hslope : Tendsto (fun s ↦ (f s - f 0) / (s - 0)) (𝓝[>] 0) (𝓝 (deriv f 0)) :=
      (hC2.differentiable (by norm_num) 0).hasDerivAt.tendsto_slope_zero_right.congr
        fun _ ↦ by simp only [zero_add, smul_eq_mul, sub_zero, div_eq_inv_mul]
    rw [hf0, hf'0] at hslope
    filter_upwards [self_mem_nhdsWithin, hslope.eventually (Ioi_mem_nhds zero_lt_one)] with s hs hgt
    exact (div_pos_iff_of_pos_right hs).mp (by simpa only [sub_zero] using hgt)
  obtain ⟨ε, hε, hε_sub⟩ := Metric.eventually_nhds_iff.mp (eventually_nhdsWithin_iff.mp hnear)
  have h_half : 0 < f (ε / 2) :=
    hε_sub (by rw [Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]; linarith) (half_pos hε)
  intro s hs
  by_contra hle
  push Not at hle
  have hne0 : f s ≠ 0 := fun hz ↦ by
    have hp := hprod s hs; rw [hz, zero_mul] at hp; exact lt_irrefl 0 hp
  have hlt : f s < 0 := lt_of_le_of_ne hle hne0
  have hmem : (0 : ℝ) ∈ uIcc (f (ε / 2)) (f s) := by
    rw [uIcc_of_ge (hlt.trans h_half).le]; exact ⟨hlt.le, h_half.le⟩
  obtain ⟨c, hc, hfc⟩ := intermediate_value_uIcc hC2.continuous.continuousOn hmem
  have hc_pos : 0 < c := by
    rcases le_total (ε / 2) s with hle' | hle'
    · rw [uIcc_of_le hle'] at hc; exact (half_pos hε).trans_le hc.1
    · rw [uIcc_of_ge hle'] at hc; exact hs.trans_le hc.1
  have hp := hprod c hc_pos
  rw [hfc, zero_mul] at hp
  exact lt_irrefl 0 hp

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
private theorem parallel_normal_for_exp_geodesic (g : SmoothMetric B M) (x₀ : M)
    (x : UniversalCover x₀)
    (v w : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      TangentSpace IB x)
    (hv : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖v‖ = 1)
    (hw : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖w‖ = 1)
    (hvw : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ⟪v, w⟫_ℝ = 0) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    let γ : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x (t • v)
    ∃ P₁ : ∀ t, TangentSpace IB (γ t),
      IsGeodesicCurve IB γ ∧ (∀ t, ‖curveVelocity IB γ t‖ = 1) ∧
      (∀ t, ‖P₁ t‖ = 1) ∧ (∀ t, ⟪P₁ t, curveVelocity IB γ t⟫_ℝ = 0) ∧
      ∀ t, ContMDiffAt 𝓘(ℝ) 𝓘(ℝ, B).tangent ∞ (fun u ↦ TotalSpace.mk' B (γ u) (P₁ u)) t ∧
        alongCurve (leviCivitaConnection IB (UniversalCover x₀)) γ P₁ t = 0 := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  intro γ
  have hproj := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) x₀
  have hx : IsGeodesicallyCompleteAt IB (UniversalCover x₀) x :=
    (hproj.isGeodesicallyCompleteAt_iff_of_isCoveringMap (UniversalCover.isCoveringMap x₀) x).1
      (isGeodesicallyCompleteAt_of_compactSpace _)
  have hdom : geodesicInterval IB (UniversalCover x₀) x v = univ := hx.geodesicInterval_eq_univ v
  have hγ0_eq : γ 0 = x := by simp [γ]
  have hinner0 {y : UniversalCover x₀} (hy : y = x) (a b : TangentSpace IB y) :
      ⟪a, b⟫_ℝ = ⟪tangentSpaceCast IB y x a, tangentSpaceCast IB y x b⟫_ℝ := by subst hy; rfl
  have hγ : IsGeodesicCurve IB γ := by
    simpa only [γ, riemannianExp_smul] using
      isGeodesicCurveOn_univ.mp
        (hdom ▸ (isGeodesicCurveOnFrom_maximalGeodesic x v).isGeodesicCurveOn)
  have hγ_unit : ∀ t, ‖curveVelocity IB γ t‖ = 1 := fun t ↦ by
    have hvel_norm {γ₁ γ₂ : ℝ → UniversalCover x₀} (heq : γ₁ = γ₂) (r : ℝ) :
        ‖curveVelocity IB γ₁ r‖ = ‖curveVelocity IB γ₂ r‖ := by subst heq; rfl
    have h := norm_curveVelocity_maximalGeodesic
      (I := IB) (M := UniversalCover x₀) (p := x) (v := v) (t := t) (by rw [hdom]; trivial)
    exact (hvel_norm (funext fun u ↦ riemannianExp_smul x v u) t).trans (h.trans hv)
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
        rw [hP0 0]; change (v : TangentSpace IB (γ 0)) = curveVelocity IB γ 0
        exact (curveVelocity_riemannianExp_smul_zero x v).symm)
  have hP1_norm : ∀ t, ‖P 1 t‖ = 1 := fun t ↦ by
    have h : ‖P 1 t‖ ^ 2 = 1 := by
      rw [← real_inner_self_eq_norm_sq, hPinner t 1 1, hinner0 hγ0_eq]
      change ⟪w, w⟫_ℝ = 1; rw [real_inner_self_eq_norm_sq, hw, one_pow]
    exact (sq_eq_one_iff.mp h).resolve_right (by linarith [norm_nonneg (P 1 t)])
  have hP1_orth : ∀ t, ⟪P 1 t, curveVelocity IB γ t⟫_ℝ = 0 := fun t ↦ by
    rw [← hP0_vel t, hPinner t 1 0, hinner0 hγ0_eq]; change ⟪w, v⟫_ℝ = 0
    rw [real_inner_comm]; exact hvw
  exact ⟨P 1, hγ, hγ_unit, hP1_norm, hP1_orth, hPpar 1⟩

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem exists_positive_jacobi_from_neg_one (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (x : UniversalCover x₀)
    (v w : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      TangentSpace IB x)
    (hv : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖v‖ = 1)
    (hw : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖w‖ = 1)
    (hvw : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ⟪v, w⟫_ℝ = 0) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    let γ : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x (t • v)
    ∃ f : ℝ → ℝ, ContDiff ℝ 2 f ∧ (∀ t, 0 ≤ t → 0 < f t) ∧
      ∀ t, deriv (deriv f) t +
        ((leviCivitaConnection IB (UniversalCover x₀)).scalarCurvature (γ t) / 2) * f t = 0 := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  intro γ
  have hproj := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) x₀
  obtain ⟨P₁, hγ, hγ_unit, hP1_norm, hP1_orth, hP1_par⟩ :=
    parallel_normal_for_exp_geodesic g x₀ x v w hv hw hvw
  obtain ⟨J, hJ, hJ_m1, hDJ_m1⟩ :=
    (isGeodesicCurveOn_univ.mpr hγ).exists_isJacobiFieldOn isPreconnected_univ
      (mem_univ (-1)) 0 (P₁ (-1))
  rw [alongCurveWithin_of_mem_nhds _ _ _ univ_mem] at hDJ_m1
  have hJnorm : ∀ t, ⟪J t, curveVelocity IB γ t⟫_ℝ = 0 := fun t ↦ by
    have h := hJ.inner_curveVelocityWithin_eq isPreconnected_univ (mem_univ (-1)) (mem_univ t)
    simp only [alongCurveWithin_of_mem_nhds _ _ _ univ_mem,
      curveVelocityWithin_of_mem_nhds univ_mem] at h
    rw [h, hJ_m1, hDJ_m1, inner_zero_left, hP1_orth (-1), mul_zero, add_zero]
  have hDJnorm : ∀ t, ⟪alongCurve (leviCivitaConnection IB (UniversalCover x₀)) γ J t,
      curveVelocity IB γ t⟫_ℝ = 0 := fun t ↦ by
    have h := hJ.inner_alongCurveWithin_curveVelocityWithin_eq isPreconnected_univ
      (mem_univ (-1)) (mem_univ t)
    simp only [alongCurveWithin_of_mem_nhds _ _ _ univ_mem,
      curveVelocityWithin_of_mem_nhds univ_mem] at h
    rw [← h, hDJ_m1, hP1_orth (-1)]
  obtain ⟨-, -, hJ_C2, hJ_ode⟩ :=
    scalar_normal_jacobi_ode hγ hγ_unit hJ hJnorm hDJnorm hP1_norm hP1_orth hP1_par
  set f : ℝ → ℝ := fun t ↦ ⟪J t, P₁ t⟫_ℝ
  have hf_m1 : f (-1) = 0 := by simp only [f, hJ_m1, inner_zero_left]
  have hf'_m1 : deriv f (-1) = 1 := by
    have hd := (isMetricCompatible_leviCivitaConnection (I := IB) (M := UniversalCover x₀)
      ).hasDerivAt_inner_alongCurve (hγ.contMDiff_infty.mdifferentiable (by simp) (-1))
      ((hJ.differentiableWithinAt_sectionCoord (mem_univ (-1))).differentiableAt univ_mem)
      (differentiableAt_sectionCoord γ P₁ ((hP1_par (-1)).1.mdifferentiableAt (by simp))
        (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) (γ (-1))))
    rw [hd.deriv, (hP1_par (-1)).2, inner_zero_right, add_zero, hDJ_m1,
      real_inner_self_eq_norm_sq, hP1_norm (-1), one_pow]
  let z₁ : UnitSphere g := ⟨TotalSpace.mk' B (UniversalCover.proj (γ (-1)))
    (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) (γ (-1))
      (curveVelocity IB γ (-1))), by
      change ‖mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) (γ (-1))
        (curveVelocity IB γ (-1))‖ = 1
      rw [hproj.norm_mfderiv, hγ_unit (-1)]⟩
  have hproj_shift : ∀ s : ℝ,
      UniversalCover.proj (γ (s - 1)) = baseProjection g (geodesicFlow g s z₁) := fun s ↦ by
    have hxs : IsGeodesicallyCompleteAt IB (UniversalCover x₀) (γ (-1)) :=
      (hproj.isGeodesicallyCompleteAt_iff_of_isCoveringMap (UniversalCover.isCoveringMap x₀) _).1
        (isGeodesicallyCompleteAt_of_compactSpace _)
    have heq1 : γ (s - 1) =
        riemannianExp IB (UniversalCover x₀) (γ (-1)) (s • curveVelocity IB γ (-1)) := by
      simpa only [sub_neg_eq_add, sub_add_cancel] using hγ.eq_riemannianExp_sub_smul (-1) (s - 1)
    have hvel : baseProjection g (geodesicFlow g s z₁) =
        maximalGeodesic IB M (UniversalCover.proj (γ (-1)))
          (mfderiv IB IB (UniversalCover.proj : UniversalCover x₀ → M) (γ (-1))
            (curveVelocity IB γ (-1))) s :=
      congrArg TotalSpace.proj (GrassmannianEquidistribution.UnitTangent.velocity_lift z₁ s)
    rw [heq1, hvel, ← riemannianExp_smul]
    have hm := hproj.riemannianExp_mfderiv hxs (s • curveVelocity IB γ (-1))
    rw [map_smul] at hm; exact hm.symm
  set f₁ : ℝ → ℝ := fun s ↦ f (s - 1)
  have hf₁_C2 : ContDiff ℝ 2 f₁ := hJ_C2.comp (contDiff_id.sub contDiff_const)
  have hf₁'_eq : ∀ s, deriv f₁ s = deriv f (s - 1) := fun s ↦ by
    simpa only [f₁, Function.comp_def, id_eq, mul_one] using
      ((hJ_C2.differentiable (by norm_num) (s - 1)).hasDerivAt.comp s
        ((hasDerivAt_id s).sub_const 1)).deriv
  have hf₁''_eq : ∀ s, deriv (deriv f₁) s = deriv (deriv f) (s - 1) := fun s ↦ by
    rw [funext hf₁'_eq]
    simpa only [Function.comp_def, id_eq, mul_one] using
      ((hJ_C2.differentiable_deriv_two (s - 1)).hasDerivAt.comp s
        ((hasDerivAt_id s).sub_const 1)).deriv
  have hf₁_prod : ∀ s, 0 < s → 0 < f₁ s * deriv f₁ s :=
    hf z₁ f₁ hf₁_C2 (by simp only [f₁, zero_sub, hf_m1])
      (by rw [hf₁'_eq 0, zero_sub, hf'_m1]; exact one_ne_zero) fun s ↦ by
      rw [hf₁''_eq s, ← hproj_shift s,
        g.scalarCurvature_eq_scalarCurvature_leviCivitaConnection rfl,
        hproj.scalarCurvature_map (γ (s - 1))]
      exact hJ_ode (s - 1)
  refine ⟨f, hJ_C2, fun t ht ↦ ?_, hJ_ode⟩
  have hpos := pos_of_zero_deriv_one_prod_pos hf₁_C2 (by simp only [f₁, zero_sub, hf_m1])
    (by rw [hf₁'_eq 0, zero_sub, hf'_m1]) hf₁_prod (t + 1) (by linarith)
  simpa only [f₁, add_sub_cancel_right] using hpos

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem wronskian_polarJacobian_const (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (x : UniversalCover x₀)
    (v w : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      TangentSpace IB x)
    (hv : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖v‖ = 1)
    (hw : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖w‖ = 1)
    (hvw : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ⟪v, w⟫_ℝ = 0)
    {f : ℝ → ℝ} (hJ_C2 : ContDiff ℝ 2 f)
    (hJ_ode : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ∀ t, deriv (deriv f) t + ((leviCivitaConnection IB (UniversalCover x₀)).scalarCurvature
        (riemannianExp IB (UniversalCover x₀) x (t • v)) / 2) * f t = 0) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    ∀ t, 0 < t →
      deriv (polarJacobian (I := IB) x v w) t * f t -
        polarJacobian (I := IB) x v w t * deriv f t = f 0 := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  set A : ℝ → ℝ := polarJacobian (I := IB) x v w
  have hA_pos : ∀ t, 0 < t → 0 < A t := fun t ht ↦
    (polarJacobian_pos_and_deriv_pos g x₀ hf x v w hv hw hvw t ht).1
  have hN := (isNormalDomain_univ_universalCover g x₀ hf x).2
  have hA_Cinf : ContDiffOn ℝ ∞ A (Ioi 0) := by
    simpa only [mem_univ, and_true, Ioi_def] using hN.contDiffOn_polarJacobian (v := v) (w := w)
  let W : ℝ → ℝ := fun t ↦ deriv A t * f t - A t * deriv f t
  have hW_deriv : ∀ t ∈ Ioi (0 : ℝ), HasDerivAt W 0 t := fun t ht ↦ by
    have hA_at : ContDiffAt ℝ ∞ A t := hA_Cinf.contDiffAt (isOpen_Ioi.mem_nhds ht)
    have hAd := (hA_at.differentiableAt (by simp)).hasDerivAt
    have hA'd := ((hA_at.derivWithin (m := 1) (by simp)).differentiableAt one_ne_zero).hasDerivAt
    have hfd := (hJ_C2.differentiable (by norm_num) t).hasDerivAt
    have hf'd := (hJ_C2.differentiable_deriv_two t).hasDerivAt
    have hAode := deriv_deriv_polarJacobian_add_scalarCurvature_div_two_mul (I := IB)
      (p := x) (v := v) (w := w) (r := t) (hN.subset_expDomain (mem_univ _))
      (hA_pos t ht).ne' hv hvw
      (by rw [TauCeti.finrank_tangentSpace, Fact.out (p := finrank ℝ B = 2)])
    have hfode := hJ_ode t
    exact ((hA'd.mul hfd).sub (hAd.mul hf'd)).congr_deriv (by
      dsimp only [A] at hfode ⊢
      linear_combination f t * hAode - polarJacobian (I := IB) x v w t * hfode)
  have hW_eq : ∀ t₁ ∈ Ioi (0 : ℝ), ∀ t₂ ∈ Ioi (0 : ℝ), W t₁ = W t₂ := fun t₁ ht₁ t₂ ht₂ ↦
    (convex_Ioi 0).is_const_of_fderivWithin_eq_zero
      (fun t ht ↦ (hW_deriv t ht).differentiableAt.differentiableWithinAt)
      (fun t ht ↦ by
        rw [← toSpanSingleton_derivWithin,
          (hW_deriv t ht).hasDerivWithinAt.derivWithin (isOpen_Ioi.uniqueDiffWithinAt ht)]
        simp) ht₁ ht₂
  have hW_lim : Tendsto W (𝓝[>] 0) (𝓝 (f 0)) := by
    have hA0 : Tendsto A (𝓝[>] 0) (𝓝 0) := by
      have h := (hasDerivWithinAt_polarJacobian_zero (I := IB) x v w).continuousWithinAt
      rw [ContinuousWithinAt, polarJacobian_zero] at h
      exact h.mono_left (nhdsWithin_mono 0 Ioi_subset_Ici_self)
    have hA'0 : Tendsto (deriv A) (𝓝[>] 0) (𝓝 1) := by
      simpa only [hw] using tendsto_deriv_polarJacobian_zero (I := IB) x v w
    have hf0 : Tendsto f (𝓝[>] 0) (𝓝 (f 0)) :=
      hJ_C2.continuous.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    have hf'0 : Tendsto (deriv f) (𝓝[>] 0) (𝓝 (deriv f 0)) :=
      (hJ_C2.continuous_deriv (by norm_num)).continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    simpa only [one_mul, zero_mul, sub_zero] using (hA'0.mul hf0).sub (hA0.mul hf'0)
  intro t ht
  exact tendsto_nhds_unique (tendsto_const_nhds.congr' (Filter.eventually_of_mem
    self_mem_nhdsWithin fun s hs ↦ hW_eq t ht s hs)) hW_lim

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem tendsto_polarJacobian_atTop (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (x : UniversalCover x₀)
    (v w : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      TangentSpace IB x)
    (hv : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖v‖ = 1)
    (hw : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖w‖ = 1)
    (hvw : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ⟪v, w⟫_ℝ = 0) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    Tendsto (polarJacobian (I := IB) x v w) atTop atTop := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  obtain ⟨f, hJ_C2, hf_pos, hJ_ode⟩ := exists_positive_jacobi_from_neg_one g x₀ hf x v w hv hw hvw
  set A : ℝ → ℝ := polarJacobian (I := IB) x v w
  have hA_pos : ∀ t, 0 < t → 0 < A t := fun t ht ↦
    (polarJacobian_pos_and_deriv_pos g x₀ hf x v w hv hw hvw t ht).1
  have hA_mono : MonotoneOn A (Ioi 0) := fun t₁ ht₁ t₂ ht₂ hle ↦
    polarJacobian_mono g x₀ hf x v w hv hvw t₁ t₂ (le_of_lt ht₁) hle
  have hN := (isNormalDomain_univ_universalCover g x₀ hf x).2
  have hA_Cinf : ContDiffOn ℝ ∞ A (Ioi 0) := by
    simpa only [mem_univ, and_true, Ioi_def] using hN.contDiffOn_polarJacobian (v := v) (w := w)
  have hW_const := wronskian_polarJacobian_const g x₀ hf x v w hv hw hvw hJ_C2 hJ_ode
  rw [tendsto_atTop_atTop]
  intro B₀
  by_contra hnot
  push Not at hnot
  have hbdd : ∀ t, 1 ≤ t → A t ≤ max B₀ 1 := fun t ht ↦ by
    obtain ⟨r, hr, hAr⟩ := hnot t
    exact (hA_mono (zero_lt_one.trans_le ht) (zero_lt_one.trans_le (ht.trans hr)) hr).trans
      (hAr.le.trans (le_max_left _ _))
  set M := max B₀ 1
  have hM_pos : 0 < M := zero_lt_one.trans_le (le_max_right _ _)
  set q : ℝ → ℝ := fun t ↦ f t / A t
  have hq_deriv : ∀ t ∈ Ici (1 : ℝ), HasDerivAt q (-(f 0) / A t ^ 2) t := fun t ht ↦ by
    have ht_pos : 0 < t := zero_lt_one.trans_le ht
    have hAd :=
      ((hA_Cinf.contDiffAt (isOpen_Ioi.mem_nhds ht_pos)).differentiableAt (by simp)).hasDerivAt
    have hfd := (hJ_C2.differentiable (by norm_num) t).hasDerivAt
    refine (hfd.div hAd (hA_pos t ht_pos).ne').congr_deriv ?_
    have hw := hW_const t ht_pos; rw [show deriv f t * A t - f t * deriv A t = -(f 0) by linarith]
  have hq_le : ∀ t, 1 ≤ t → q t ≤ q 1 - (f 0 / M ^ 2) * (t - 1) := fun t ht ↦ by
    rcases eq_or_lt_of_le ht with rfl | hlt
    · simp
    obtain ⟨c, hc, hcmvt⟩ := exists_deriv_eq_slope q hlt
      (fun u hu ↦ (hq_deriv u hu.1).continuousAt.continuousWithinAt)
      (fun u hu ↦ (hq_deriv u hu.1.le).differentiableAt.differentiableWithinAt)
    have hAu : 0 < A c := hA_pos c (zero_lt_one.trans_le hc.1.le)
    have hdiv : f 0 / M ^ 2 ≤ f 0 / A c ^ 2 := div_le_div_of_nonneg_left (hf_pos 0 le_rfl).le
      (sq_pos_of_pos hAu) (pow_le_pow_left₀ hAu.le (hbdd c hc.1.le) 2)
    have h1 : deriv q c ≤ -(f 0 / M ^ 2) := by
      rw [(hq_deriv c hc.1.le).deriv, neg_div]; linarith
    rw [hcmvt, div_le_iff₀ (sub_pos.mpr hlt)] at h1; linarith
  set T := 1 + (|q 1| + 1) * (M ^ 2 / f 0)
  have hT1 : 1 ≤ T := by
    have : 0 < M ^ 2 / f 0 := div_pos (sq_pos_of_pos hM_pos) (hf_pos 0 le_rfl)
    nlinarith [abs_nonneg (q 1)]
  have hqT_pos : 0 < q T := div_pos (hf_pos T (zero_le_one.trans hT1))
    (hA_pos T (zero_lt_one.trans_le hT1))
  have hqT_le := hq_le T hT1
  have hcalc : (f 0 / M ^ 2) * (T - 1) = |q 1| + 1 := by
    rw [show T - 1 = (|q 1| + 1) * (M ^ 2 / f 0) by simp [T]]
    field_simp [(hf_pos 0 le_rfl).ne', hM_pos.ne']
  linarith [le_abs_self (q 1)]

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- **Uniform growth of the polar Jacobian.** At any center `x` on `UniversalCover x₀`, the polar
Jacobian grows to `+∞` uniformly over all orthonormal pairs `(v, w)` in `T_x X`. -/
theorem exists_forall_polarJacobian_ge (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    ∀ (x : UniversalCover x₀) (C : ℝ),
      ∃ R > (0 : ℝ), ∀ (v w : TangentSpace IB x),
        ‖v‖ = 1 → ‖w‖ = 1 → ⟪v, w⟫_ℝ = 0 →
        ∀ r : ℝ, R ≤ r → C ≤ polarJacobian (I := IB) x v w r := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  intro x C
  have hdim : finrank ℝ (TangentSpace IB x) = 2 := by
    rw [TauCeti.finrank_tangentSpace, Fact.out (p := finrank ℝ B = 2)]
  let b : OrthonormalBasis (Fin 2) ℝ (TangentSpace IB x) :=
    stdOrthonormalBasis ℝ _ |>.reindex (finCongr hdim)
  let rotLin : TangentSpace IB x →ₗ[ℝ] TangentSpace IB x :=
    { toFun := fun v ↦ -(b.repr v 1) • b 0 + (b.repr v 0) • b 1
      map_add' := fun u v ↦ by simp only [map_add, PiLp.add_apply, neg_add, add_smul]; abel
      map_smul' := fun c v ↦ by
        simp only [map_smul, PiLp.smul_apply, smul_eq_mul, RingHom.id_apply, smul_add,
          neg_smul, smul_neg, smul_smul] }
  let rot : TangentSpace IB x →L[ℝ] TangentSpace IB x := rotLin.toContinuousLinearMap
  have hrot_apply : ∀ v, rot v = -(b.repr v 1) • b 0 + (b.repr v 0) • b 1 := fun _ ↦ rfl
  have hrot_orth : ∀ v : TangentSpace IB x, ⟪v, rot v⟫_ℝ = 0 := fun v ↦ by
    rw [← b.sum_repr' v, hrot_apply, Fin.sum_univ_two]
    simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
      b.inner_eq_ite]
    norm_num; ring
  have hrot_norm : ∀ v : TangentSpace IB x, ‖rot v‖ = ‖v‖ := fun v ↦ by
    have hsq1 : ‖rot v‖ ^ 2 = (b.repr v 0) ^ 2 + (b.repr v 1) ^ 2 := by
      rw [← real_inner_self_eq_norm_sq, hrot_apply]
      simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
        b.inner_eq_ite]
      norm_num; ring
    have hsq2 : ‖v‖ ^ 2 = (b.repr v 0) ^ 2 + (b.repr v 1) ^ 2 := by
      rw [← b.repr.norm_map v, EuclideanSpace.norm_sq_eq, Fin.sum_univ_two]
      simp [Real.norm_eq_abs, sq_abs]
    nlinarith [norm_nonneg (rot v), norm_nonneg v]
  have hcont_r : ∀ r : ℝ, 0 < r → Continuous (fun v : TangentSpace IB x ↦
      polarJacobian (I := IB) x v (rot v) r) := fun r _ ↦ by
    have hN := (isNormalDomain_univ_universalCover g x₀ hf x).2
    have hexp_Cinf : ContMDiff 𝓘(ℝ, TangentSpace IB x) IB ∞
        (riemannianExp IB (UniversalCover x₀) x) :=
      contMDiffOn_univ.mp ((contMDiffOn_riemannianExp (I := IB) x).mono hN.subset_expDomain)
    have hmk : Continuous (fun v : TangentSpace IB x ↦
        (tangentBundleModelSpaceHomeomorph (E := TangentSpace IB x) 𝓘(ℝ, TangentSpace IB x)).symm
          (r • v, r • rot v)) :=
      (tangentBundleModelSpaceHomeomorph _).symm.continuous.comp
        ((continuous_const_smul r).prodMk ((continuous_const_smul r).comp rot.continuous))
    have htm := (hexp_Cinf.contMDiff_tangentMap (m := 1) (by simp)).continuous.comp hmk
    have := g.continuous_metric
    refine ((TauCeti.continuous_norm_bundle B
      (fun z : UniversalCover x₀ ↦ TangentSpace IB z)).comp htm).congr fun v ↦ ?_
    rw [polarJacobian_eq_norm]; rfl
  let U : ℕ → Set (TangentSpace IB x) :=
    fun n ↦ {v | C < polarJacobian (I := IB) x v (rot v) ((n : ℝ) + 1)}
  have hU_open : ∀ n, IsOpen (U n) := fun n ↦
    isOpen_lt continuous_const (hcont_r ((n : ℝ) + 1) (by positivity))
  have hU_cover : sphere (0 : TangentSpace IB x) 1 ⊆ ⋃ n : ℕ, U n := by
    intro v hv
    have hv1 : ‖v‖ = 1 := mem_sphere_zero_iff_norm.mp hv
    have hgrow := tendsto_polarJacobian_atTop g x₀ hf x v (rot v) hv1
      (by rw [hrot_norm, hv1]) (hrot_orth v)
    obtain ⟨R₀, hR₀⟩ := Filter.eventually_atTop.mp (hgrow.eventually_gt_atTop C)
    obtain ⟨n, hn⟩ := exists_nat_ge R₀
    exact mem_iUnion.mpr ⟨n, hR₀ ((n : ℝ) + 1) (by linarith)⟩
  obtain ⟨t, ht⟩ :=
    (isCompact_sphere (0 : TangentSpace IB x) 1).elim_finite_subcover U hU_open hU_cover
  let N : ℕ := t.sup id
  refine ⟨(N : ℝ) + 1, by positivity, fun v w hv hw hvw r hr ↦ ?_⟩
  obtain ⟨n, hnt, hvn⟩ := mem_iUnion₂.mp (ht (mem_sphere_zero_iff_norm.mpr hv))
  have hnN : (n : ℝ) + 1 ≤ r := by
    have hle : (n : ℝ) ≤ (N : ℝ) := by exact_mod_cast (Finset.le_sup (f := id) hnt)
    linarith
  have hw_eq : polarJacobian (I := IB) x v w r = polarJacobian (I := IB) x v (rot v) r := by
    have : Fact (finrank ℝ (TangentSpace IB x) = 2) := ⟨hdim⟩
    have hv0 : v ≠ 0 := norm_ne_zero_iff.mp (by rw [hv]; exact one_ne_zero)
    have hrv0 : rot v ≠ 0 := norm_ne_zero_iff.mp (by rw [hrot_norm, hv]; exact one_ne_zero)
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.mp
      (Submodule.mem_span_singleton_of_inner_eq_zero_of_inner_eq_zero hv0 hrv0 hvw (hrot_orth v))
    have hc1 : |c| = 1 := by
      have h1 : ‖w‖ = |c| * ‖rot v‖ := by rw [← hc, norm_smul, Real.norm_eq_abs]
      rw [hw, hrot_norm, hv, mul_one] at h1; exact h1.symm
    rw [← hc, polarJacobian_smul_right, hc1, one_mul]
  rw [hw_eq]
  exact hvn.le.trans (polarJacobian_mono g x₀ hf x v (rot v) hv (hrot_orth v)
    ((n : ℝ) + 1) r (by positivity) hnN)

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem norm_deriv_polar_dir_le (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (z : UniversalCover x₀) {σ : ℝ → UniversalCover x₀} {C R ε τ : ℝ}
    (hC : 0 ≤ C) (hR : 0 < R) (hε : 0 < ε)
    (hAR : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      ∀ (v w : TangentSpace IB z), ‖v‖ = 1 → ‖w‖ = 1 → ⟪v, w⟫_ℝ = 0 →
        ∀ r : ℝ, R ≤ r → (C + 1) / ε ≤ polarJacobian (I := IB) z v w r)
    (hσ_Cinf : ContMDiff 𝓘(ℝ, ℝ) IB ∞ σ)
    (hσ_speed : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      ‖curveVelocity IB σ τ‖ ≤ C)
    (hσ_far : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      R < dist z (σ τ)) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
    let w : ℝ → TangentSpace IB z := fun u ↦ riemannianLog IB (UniversalCover x₀) z univ (σ u)
    let e : ℝ → TangentSpace IB z := fun u ↦ ‖w u‖⁻¹ • w u
    ContDiffAt ℝ 1 e τ ∧ ‖deriv e τ‖ ≤ C / ((C + 1) / ε) := by
  let : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  intro w e
  have hNz := (isNormalDomain_univ_universalCover g x₀ hf z).2
  have hbijz := (isNormalDomain_univ_universalCover g x₀ hf z).1
  have hlog_Cinf : ContMDiff IB 𝓘(ℝ, TangentSpace IB z) ∞
      (riemannianLog IB (UniversalCover x₀) z univ) := by
    rw [← contMDiffOn_univ, ← hbijz.2.range_eq, ← image_univ]; exact hNz.contMDiffOn_riemannianLog
  set r : ℝ → ℝ := fun u ↦ ‖w u‖
  have hw_Cinf : ContDiff ℝ ∞ w := contMDiff_iff_contDiff.mp (hlog_Cinf.comp hσ_Cinf)
  have hσ_mem : ∀ u, σ u ∈ riemannianExp IB (UniversalCover x₀) z '' univ := fun u ↦ by
    rw [image_univ, hbijz.2.range_eq]; trivial
  have hr_eq : ∀ u, r u = dist z (σ u) := fun u ↦ by
    have h1 := dist_riemannianExp_universalCover g x₀ hf z (w u)
    rw [riemannianExp_riemannianLog (hσ_mem u)] at h1; exact h1.symm
  have hr_pos : 0 < r τ := hR.trans (by rw [hr_eq τ]; exact hσ_far)
  have hr_C1 : ContDiffAt ℝ 1 r τ :=
    (contDiffAt_norm ℝ (norm_pos_iff.mp hr_pos)).comp τ (hw_Cinf.contDiffAt.of_le (by simp))
  have he_C1 : ContDiffAt ℝ 1 e τ :=
    (hr_C1.inv hr_pos.ne').smul (hw_Cinf.contDiffAt.of_le (by simp))
  refine ⟨he_C1, ?_⟩
  have hK_pos : 0 < (C + 1) / ε := by positivity
  have hrd := (hr_C1.differentiableAt one_ne_zero).hasDerivAt
  have hed := (he_C1.differentiableAt one_ne_zero).hasDerivAt
  have he_unit : ‖e τ‖ = 1 := by
    rw [norm_smul, norm_inv, norm_norm]; exact inv_mul_cancel₀ hr_pos.ne'
  have hpos_nhds : ∀ᶠ u in 𝓝 τ, 0 < r u :=
    hr_C1.continuousAt.eventually (isOpen_Ioi.mem_nhds hr_pos)
  have he_orth : ⟪e τ, deriv e τ⟫_ℝ = 0 := by
    have hconst : (fun u ↦ ⟪e u, e u⟫_ℝ) =ᶠ[𝓝 τ] fun _ ↦ (1 : ℝ) :=
      hpos_nhds.mono fun u hu ↦ by
        dsimp only [e]; rw [real_inner_self_eq_norm_sq, norm_smul, norm_inv, norm_norm,
          inv_mul_cancel₀ hu.ne', one_pow]
    have h0 := ((hed.inner ℝ hed).congr_of_eventuallyEq hconst.symm).unique
      (hasDerivAt_const τ (1 : ℝ))
    rw [real_inner_comm (e τ) (deriv e τ)] at h0; linarith
  have hσ_loc : σ =ᶠ[𝓝 τ] fun u ↦ riemannianExp IB (UniversalCover x₀) z (r u • e u) :=
    hpos_nhds.mono fun u hu ↦ by
      dsimp only; rw [smul_inv_smul₀ hu.ne' (w u), riemannianExp_riemannianLog (hσ_mem u)]
  have hre_d : HasDerivAt (fun u ↦ r u • e u) (deriv r τ • e τ + r τ • deriv e τ) τ :=
    (hrd.smul hed).congr_deriv (add_comm _ _)
  have hv1 := curveVelocity_riemannianExp_comp hre_d (hNz.subset_expDomain (mem_univ _))
  have hp1 := inner_mfderiv_riemannianExp_polar (I := IB) (p := z) (r := r τ)
    (v := e τ) (w := deriv e τ) (hNz.subset_expDomain (mem_univ _)) he_unit he_orth
    (deriv r τ) 1 (deriv r τ) 1
  simp only [one_smul, mul_one] at hp1
  have hA_le_speed : polarJacobian (I := IB) z (e τ) (deriv e τ) (r τ) ≤ C := by
    have hsq : ‖curveVelocity IB σ τ‖ ^ 2 =
        deriv r τ ^ 2 + polarJacobian (I := IB) z (e τ) (deriv e τ) (r τ) ^ 2 := by
      rw [hσ_loc.norm_curveVelocity_eq]
      change ‖curveVelocity IB
        (riemannianExp IB (UniversalCover x₀) z ∘ fun u ↦ r u • e u) τ‖ ^ 2 = _
      rw [← real_inner_self_eq_norm_sq, hv1, hp1]; ring
    nlinarith [sq_nonneg (deriv r τ), polarJacobian_nonneg (I := IB) z (e τ) (deriv e τ) (r τ),
      norm_nonneg (curveVelocity IB σ τ)]
  by_cases hd0 : deriv e τ = 0
  · rw [hd0, norm_zero]; positivity
  · set u_orth := ‖deriv e τ‖⁻¹ • deriv e τ
    have hu_norm : ‖u_orth‖ = 1 := by
      simp only [u_orth, norm_smul, norm_inv, norm_norm]
      exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr hd0)
    have hu_orth : ⟪e τ, u_orth⟫_ℝ = 0 := by
      simp only [u_orth, real_inner_smul_right, he_orth, mul_zero]
    have hscale : polarJacobian (I := IB) z (e τ) (deriv e τ) (r τ) =
        ‖deriv e τ‖ * polarJacobian (I := IB) z (e τ) u_orth (r τ) := by
      conv_lhs => rw [← smul_inv_smul₀ (norm_ne_zero_iff.mpr hd0) (deriv e τ)]
      rw [polarJacobian_smul_right, abs_of_nonneg (norm_nonneg _)]
    have hge := hAR (e τ) u_orth he_unit hu_norm hu_orth (r τ) (by rw [hr_eq τ]; exact hσ_far.le)
    rw [hscale] at hA_le_speed
    exact (le_div_iff₀ hK_pos).mpr
      ((mul_le_mul_of_nonneg_left hge (norm_nonneg _)).trans hA_le_speed)

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem unit_log_diff_lt_of_polar_bound (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (z p₁ p₂ : UniversalCover x₀) {C R ε : ℝ} (hC : 0 ≤ C) (hR : 0 < R) (hε : 0 < ε)
    (hAR : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      ∀ (v w : TangentSpace IB z), ‖v‖ = 1 → ‖w‖ = 1 → ⟪v, w⟫_ℝ = 0 →
        ∀ r : ℝ, R ≤ r → (C + 1) / ε ≤ polarJacobian (I := IB) z v w r)
    (hdist12 : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      dist p₁ p₂ ≤ C)
    (hfar1 : letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      R + C < dist z p₁) :
    letI : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    ‖(dist z p₁)⁻¹ • riemannianLog IB (UniversalCover x₀) z univ p₁ -
     (dist z p₂)⁻¹ • riemannianLog IB (UniversalCover x₀) z univ p₂‖ < ε := by
  let : RiemannianBundle (fun y : M ↦ TangentSpace IB y) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  have hcomp := completeSpace_universalCover_of_compact g x₀
  have hbijz := (isNormalDomain_univ_universalCover g x₀ hf z).1
  set vT : TangentSpace IB p₁ := riemannianLog IB (UniversalCover x₀) p₁ univ p₂
  set σ : ℝ → UniversalCover x₀ := fun τ ↦ riemannianExp IB (UniversalCover x₀) p₁ (τ • vT)
  have hNp₁ := (isNormalDomain_univ_universalCover g x₀ hf p₁).2
  have hvT_norm : ‖vT‖ = dist p₁ p₂ :=
    (hNp₁.dist_eq_norm_riemannianLog (r := dist p₁ p₂ + 1) (subset_univ _)
      (mem_closedBall'.mpr (by linarith))).symm
  have hσ0 : σ 0 = p₁ := by simp [σ]
  have hσ1 : σ 1 = p₂ := by
    have hm : p₂ ∈ riemannianExp IB (UniversalCover x₀) p₁ '' univ := by
      rw [image_univ, (isNormalDomain_univ_universalCover g x₀ hf p₁).1.2.range_eq]; trivial
    simpa only [σ, one_smul] using riemannianExp_riemannianLog hm
  have hdom := (isGeodesicallyCompleteAt_of_completeSpace (I := IB) p₁).geodesicInterval_eq_univ vT
  have hσ_geo : IsGeodesicCurve IB σ := by
    simpa only [σ, riemannianExp_smul] using
      isGeodesicCurveOn_univ.mp
        (hdom ▸ (isGeodesicCurveOnFrom_maximalGeodesic p₁ vT).isGeodesicCurveOn)
  have hσ_speed : ∀ τ : ℝ, ‖curveVelocity IB σ τ‖ ≤ C := fun τ ↦ by
    have hvel_norm {γ₁ γ₂ : ℝ → UniversalCover x₀} (heq : γ₁ = γ₂) (r : ℝ) :
        ‖curveVelocity IB γ₁ r‖ = ‖curveVelocity IB γ₂ r‖ := by subst heq; rfl
    have h := norm_curveVelocity_maximalGeodesic
      (I := IB) (M := UniversalCover x₀) (p := p₁) (v := vT) (t := τ) (by rw [hdom]; trivial)
    exact ((hvel_norm (funext fun u ↦ riemannianExp_smul p₁ vT u) τ).trans
      (h.trans hvT_norm)).le.trans hdist12
  have hσ_far : ∀ τ ∈ Icc (0 : ℝ) 1, R < dist z (σ τ) := fun τ hτ ↦ by
    have hd1 : dist p₁ (σ τ) ≤ dist p₁ p₂ := by
      rw [dist_riemannianExp_universalCover g x₀ hf, norm_smul, hvT_norm, Real.norm_of_nonneg hτ.1]
      exact mul_le_of_le_one_left dist_nonneg hτ.2
    have htri := dist_triangle z (σ τ) p₁; rw [dist_comm (σ τ) p₁] at htri; linarith
  set w : ℝ → TangentSpace IB z := fun τ ↦ riemannianLog IB (UniversalCover x₀) z univ (σ τ)
  set e : ℝ → TangentSpace IB z := fun τ ↦ ‖w τ‖⁻¹ • w τ
  have hstep : ∀ τ ∈ Icc (0 : ℝ) 1, ContDiffAt ℝ 1 e τ ∧ ‖deriv e τ‖ ≤ C / ((C + 1) / ε) :=
    fun τ hτ ↦ norm_deriv_polar_dir_le g x₀ hf z hC hR hε hAR hσ_geo.contMDiff_infty
      (hσ_speed τ) (hσ_far τ hτ)
  have he'_cont : ContinuousOn (deriv e) (uIcc (0 : ℝ) 1) := fun τ hτ ↦ by
    rw [uIcc_of_le zero_le_one] at hτ
    exact (((hstep τ hτ).1).derivWithin (m := 0) (by norm_num)).continuousAt.continuousWithinAt
  have hftc : ∫ τ in (0 : ℝ)..1, deriv e τ = e 1 - e 0 :=
    intervalIntegral.integral_eq_sub_of_hasDerivAt
      (fun τ hτ ↦ (((hstep τ (by rwa [uIcc_of_le zero_le_one] at hτ)).1).differentiableAt
        one_ne_zero).hasDerivAt) he'_cont.intervalIntegrable
  have hnorm_diff : ‖e 0 - e 1‖ ≤ C / ((C + 1) / ε) := by
    rw [norm_sub_rev, ← hftc]
    have hle := intervalIntegral.norm_integral_le_of_norm_le_const (C := C / ((C + 1) / ε))
      fun τ hτ ↦ (hstep τ (by rw [uIoc_of_le zero_le_one] at hτ; exact Ioc_subset_Icc_self hτ)).2
    norm_num at hle; exact hle
  have hlt_eps : C / ((C + 1) / ε) < ε := by
    have hK_pos : 0 < (C + 1) / ε := by positivity
    rw [div_lt_iff₀ hK_pos]; have h1 : ε * ((C + 1) / ε) = C + 1 := mul_div_cancel₀ _ hε.ne'
    linarith
  have hr_eq : ∀ τ, ‖w τ‖ = dist z (σ τ) := fun τ ↦ by
    have hm : σ τ ∈ riemannianExp IB (UniversalCover x₀) z '' univ := by
      rw [image_univ, hbijz.2.range_eq]; trivial
    have h1 := dist_riemannianExp_universalCover g x₀ hf z (w τ)
    rw [riemannianExp_riemannianLog hm] at h1; exact h1.symm
  have he0 : e 0 = (dist z p₁)⁻¹ • riemannianLog IB (UniversalCover x₀) z univ p₁ := by
    dsimp only [e]; rw [hr_eq 0]; dsimp only [w]; rw [hσ0]
  have he1 : e 1 = (dist z p₂)⁻¹ • riemannianLog IB (UniversalCover x₀) z univ p₂ := by
    dsimp only [e]; rw [hr_eq 1]; dsimp only [w]; rw [hσ1]
  rw [← he0, ← he1]
  exact hnorm_diff.trans_lt hlt_eps

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem diff_dist_ftc_and_continuousOn (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    {α : ℝ → UniversalCover x₀} (hα_Cinf : ContMDiff 𝓘(ℝ, ℝ) IB ∞ α)
    {q₁ q₂ : UniversalCover x₀}
    (hpos : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      ∀ τ ∈ Icc (0 : ℝ) 1, 0 < dist (α τ) q₁ ∧ 0 < dist (α τ) q₂) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    let G : ℝ → ℝ := fun τ ↦ dist (α τ) q₁ - dist (α τ) q₂
    let dG : ℝ → ℝ := fun τ ↦
      -⟪((dist (α τ) q₁)⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ q₁ -
         (dist (α τ) q₂)⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ q₂),
        curveVelocity IB α τ⟫_ℝ
    ContinuousOn dG (Icc 0 1) ∧ G 1 - G 0 = ∫ τ in (0 : ℝ)..1, dG τ := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  intro G dG
  have hderiv : ∀ τ ∈ Icc (0 : ℝ) 1, HasDerivAt G (dG τ) τ := fun τ hτ ↦ by
    obtain ⟨hdb, hdc⟩ := hpos τ hτ
    have hαd := hα_Cinf.mdifferentiable (by simp) τ
    exact ((hasDerivAt_dist_along_curve g x₀ hf hαd hdb).sub
      (hasDerivAt_dist_along_curve g x₀ hf hαd hdc)).congr_deriv (by
        simp only [dG, inner_sub_left]; ring)
  have hC1 : ∀ τ ∈ Icc (0 : ℝ) 1, ContDiffAt ℝ 1 G τ := fun τ hτ ↦ by
    obtain ⟨hdb, hdc⟩ := hpos τ hτ
    have hN₁ := (isNormalDomain_univ_universalCover g x₀ hf q₁).2
    have hN₂ := (isNormalDomain_univ_universalCover g x₀ hf q₂).2
    have h1 : ContMDiffAt 𝓘(ℝ, ℝ) 𝓘(ℝ) ∞ (fun t ↦ dist q₁ (α t)) τ :=
      (hN₁.contMDiffAt_dist (r := dist q₁ (α τ) + 1) (subset_univ _)
        (by rw [Metric.mem_ball, dist_comm]; linarith) (dist_pos.mp hdb)).comp τ hα_Cinf.contMDiffAt
    have h2 : ContMDiffAt 𝓘(ℝ, ℝ) 𝓘(ℝ) ∞ (fun t ↦ dist q₂ (α t)) τ :=
      (hN₂.contMDiffAt_dist (r := dist q₂ (α τ) + 1) (subset_univ _)
        (by rw [Metric.mem_ball, dist_comm]; linarith) (dist_pos.mp hdc)).comp τ hα_Cinf.contMDiffAt
    have hfeq : (fun t ↦ dist q₁ (α t) - dist q₂ (α t)) = G :=
      funext fun t ↦ by simp only [G, dist_comm (α t)]
    rw [← hfeq]
    exact ((contMDiffAt_iff_contDiffAt.mp h1).sub
      (contMDiffAt_iff_contDiffAt.mp h2)).of_le (by simp)
  have hcont : ContinuousOn dG (Icc 0 1) := fun τ hτ ↦
    (((hC1 τ hτ).derivWithin (m := 0) (by norm_num)).continuousAt.continuousWithinAt).congr
      (fun t ht ↦ (hderiv t ht).deriv.symm) (hderiv τ hτ).deriv.symm
  refine ⟨hcont, (intervalIntegral.integral_eq_sub_of_hasDerivAt ?_ ?_).symm⟩
  · intro τ hτ; exact hderiv τ (by rwa [uIcc_of_le zero_le_one] at hτ)
  · exact (by rwa [uIcc_of_le zero_le_one] : ContinuousOn dG (uIcc 0 1)).intervalIntegrable

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem tendsto_integral_grad_diff_zero (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    {b c α : ℝ → UniversalCover x₀} (hα_Cinf : ContMDiff 𝓘(ℝ, ℝ) IB ∞ α) {D : ℝ}
    (hα_speed : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ∀ τ : ℝ, ‖curveVelocity IB α τ‖ = D)
    (hfar : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      ∀ᶠ n : ℕ in atTop, ∀ τ ∈ Icc (0 : ℝ) 1, 0 < dist (α τ) (b n) ∧ 0 < dist (α τ) (c n))
    (hdir_tendsto :
      letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      ∀ z : UniversalCover x₀, Tendsto (fun T : ℝ ↦
        (dist z (b T))⁻¹ • riemannianLog IB (UniversalCover x₀) z univ (b T) -
        (dist z (c T))⁻¹ • riemannianLog IB (UniversalCover x₀) z univ (c T)) atTop (𝓝 0)) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    Tendsto (fun n : ℕ ↦ ∫ τ in (0 : ℝ)..1,
      -⟪((dist (α τ) (b n))⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ (b n) -
         (dist (α τ) (c n))⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ (c n)),
        curveVelocity IB α τ⟫_ℝ) atTop (𝓝 0) := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  let dG : ℕ → ℝ → ℝ := fun n τ ↦
    -⟪((dist (α τ) (b n))⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ (b n) -
       (dist (α τ) (c n))⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ (c n)),
      curveVelocity IB α τ⟫_ℝ
  simp_rw [intervalIntegral.integral_of_le zero_le_one]
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp hfar
  suffices hsuff : Tendsto (fun k : ℕ ↦ ∫ τ in Ioc (0 : ℝ) 1, dG (k + N) τ) atTop
      (𝓝 (∫ _ in Ioc (0 : ℝ) 1, (0 : ℝ))) by
    rw [MeasureTheory.integral_zero] at hsuff
    exact (tendsto_add_atTop_iff_nat N).mp hsuff
  refine MeasureTheory.tendsto_integral_of_dominated_convergence (fun _ ↦ 2 * D)
    ?_ (integrable_const _) ?_ ?_
  · intro k
    have hcont :=
      (diff_dist_ftc_and_continuousOn g x₀ hf hα_Cinf (hN (k + N) (Nat.le_add_left N k))).1
    exact (hcont.mono Ioc_subset_Icc_self).aestronglyMeasurable measurableSet_Ioc
  · intro k
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with τ hτ
    obtain ⟨hdb, hdc⟩ := hN (k + N) (Nat.le_add_left N k) τ (Ioc_subset_Icc_self hτ)
    have hNα := (isNormalDomain_univ_universalCover g x₀ hf (α τ)).2
    have hunit : ∀ {q : UniversalCover x₀}, 0 < dist (α τ) q →
        ‖(dist (α τ) q)⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ q‖ = 1 := by
      intro q hq
      have hlog : ‖riemannianLog IB (UniversalCover x₀) (α τ) univ q‖ = dist (α τ) q :=
        (hNα.dist_eq_norm_riemannianLog (r := dist (α τ) q + 1) (subset_univ _)
          (mem_closedBall'.mpr (by linarith))).symm
      rw [norm_smul, norm_inv, Real.norm_of_nonneg hq.le, hlog]
      exact inv_mul_cancel₀ hq.ne'
    dsimp only [dG]; rw [norm_neg]
    calc ‖⟪_, curveVelocity IB α τ⟫_ℝ‖
        ≤ ‖(dist (α τ) (b ((k + N : ℕ) : ℝ)))⁻¹ •
              riemannianLog IB (UniversalCover x₀) (α τ) univ (b ((k + N : ℕ) : ℝ)) -
            (dist (α τ) (c ((k + N : ℕ) : ℝ)))⁻¹ •
              riemannianLog IB (UniversalCover x₀) (α τ) univ (c ((k + N : ℕ) : ℝ))‖ *
            ‖curveVelocity IB α τ‖ := norm_inner_le_norm _ _
      _ ≤ (1 + 1) * D := by
          have hD : 0 ≤ D := hα_speed τ ▸ norm_nonneg _
          rw [hα_speed τ]
          refine mul_le_mul_of_nonneg_right ?_ hD
          have hsub := norm_sub_le
            ((dist (α τ) (b ((k + N : ℕ) : ℝ)))⁻¹ •
              riemannianLog IB (UniversalCover x₀) (α τ) univ (b ((k + N : ℕ) : ℝ)))
            ((dist (α τ) (c ((k + N : ℕ) : ℝ)))⁻¹ •
              riemannianLog IB (UniversalCover x₀) (α τ) univ (c ((k + N : ℕ) : ℝ)))
          rw [hunit hdb, hunit hdc] at hsub
          exact hsub
      _ = 2 * D := by ring
  · filter_upwards [ae_restrict_mem measurableSet_Ioc] with τ _
    have hdir := (hdir_tendsto (α τ)).comp
      (tendsto_natCast_atTop_atTop.comp (tendsto_add_atTop_nat N))
    have hinner := ((continuous_inner (𝕜 := ℝ)).continuousAt.tendsto.comp
      (hdir.prodMk_nhds (tendsto_const_nhds (x := curveVelocity IB α τ)))).neg
    simpa only [dG, Function.comp_apply, inner_zero_left, neg_zero] using hinner

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem tendsto_unit_log_diff_zero_of_bdd (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    {x_b : UniversalCover x₀}
    {v_b : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      TangentSpace IB x_b}
    (hvb : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖v_b‖ = 1)
    {c : ℝ → UniversalCover x₀} {C : ℝ}
    (hC : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      ∀ t : ℝ, 0 ≤ t →
        dist (riemannianExp IB (UniversalCover x₀) x_b (t • v_b)) (c t) ≤ C)
    (z : UniversalCover x₀) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    let b : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x_b (t • v_b)
    Tendsto (fun T : ℝ ↦
      (dist z (b T))⁻¹ • riemannianLog IB (UniversalCover x₀) z univ (b T) -
      (dist z (c T))⁻¹ • riemannianLog IB (UniversalCover x₀) z univ (c T)) atTop (𝓝 0) := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  intro b
  have hb_iso := dist_geodesic_universalCover g x₀ hf x_b v_b hvb
  rw [Metric.tendsto_nhds]; intro ε hε
  have hC0 : 0 ≤ max C 1 := zero_le_one.trans (le_max_right _ _)
  obtain ⟨R, hR, hAR⟩ := exists_forall_polarJacobian_ge g x₀ hf z ((max C 1 + 1) / ε)
  have hdist_b : Tendsto (fun T ↦ dist z (b T)) atTop atTop := by
    have htri : ∀ T ≥ 0, T - dist z x_b ≤ dist z (b T) := fun T hT ↦ by
      have h1 : dist x_b (b T) = T := by
        simpa only [b, zero_smul, riemannianExp_zero, zero_sub, abs_neg, abs_of_nonneg hT] using
          hb_iso 0 T
      have h2 := dist_triangle x_b z (b T); rw [dist_comm x_b z] at h2; linarith
    exact tendsto_atTop_mono' atTop (Filter.eventually_atTop.mpr ⟨0, htri⟩)
      (tendsto_id.atTop_add tendsto_const_nhds)
  filter_upwards [eventually_ge_atTop (0 : ℝ),
    hdist_b.eventually_gt_atTop (R + max C 1)] with T hT0 hTdist
  rw [dist_zero_right]
  exact unit_log_diff_lt_of_polar_bound g x₀ hf z (b T) (c T) hC0 hR hε hAR
    ((hC T hT0).trans (le_max_left _ _)) hTdist

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- **Step 2B (constancy of `B_b - B_c`).** If two unit-speed geodesics `b, c` on
`UniversalCover x₀` stay at bounded distance for all `t ≥ 0`, then `B_b - B_c` is constant on
`UniversalCover x₀`. -/
theorem busemann_sub_eq_const_of_forward_bounded (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    ∀ (x_b x_c : UniversalCover x₀) (v_b : TangentSpace IB x_b) (v_c : TangentSpace IB x_c),
      ‖v_b‖ = 1 → ‖v_c‖ = 1 →
      let b : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x_b (t • v_b)
      let c : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x_c (t • v_c)
      (∃ C : ℝ, ∀ t : ℝ, 0 ≤ t → dist (b t) (c t) ≤ C) →
      ∀ x y : UniversalCover x₀, busemann b x - busemann c x = busemann b y - busemann c y := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  have hcomp := completeSpace_universalCover_of_compact g x₀
  intro x_b x_c v_b v_c hvb hvc b c ⟨C, hC⟩ x y
  have hb_iso := dist_geodesic_universalCover g x₀ hf x_b v_b hvb
  have hc_iso := dist_geodesic_universalCover g x₀ hf x_c v_c hvc
  have hdir_tendsto := tendsto_unit_log_diff_zero_of_bdd g x₀ hf hvb hC
  set vxy : TangentSpace IB x := riemannianLog IB (UniversalCover x₀) x univ y
  set α : ℝ → UniversalCover x₀ := fun τ ↦ riemannianExp IB (UniversalCover x₀) x (τ • vxy)
  have hα0 : α 0 = x := by simp [α]
  have hα1 : α 1 = y := by
    have hm : y ∈ riemannianExp IB (UniversalCover x₀) x '' univ := by
      rw [image_univ, (isNormalDomain_univ_universalCover g x₀ hf x).1.2.range_eq]; trivial
    simpa only [α, one_smul] using riemannianExp_riemannianLog hm
  have hdom := (isGeodesicallyCompleteAt_of_completeSpace (I := IB) x).geodesicInterval_eq_univ vxy
  have hα_Cinf : ContMDiff 𝓘(ℝ, ℝ) IB ∞ α :=
    (isGeodesicCurveOn_univ.mp (by
      simpa only [α, riemannianExp_smul] using
        (hdom ▸ (isGeodesicCurveOnFrom_maximalGeodesic x vxy).isGeodesicCurveOn))).contMDiff_infty
  have hvxy : ‖vxy‖ = dist x y :=
    ((isNormalDomain_univ_universalCover g x₀ hf x).2.dist_eq_norm_riemannianLog
      (r := dist x y + 1) (subset_univ _) (mem_closedBall'.mpr (by linarith))).symm
  have hα_speed : ∀ τ : ℝ, ‖curveVelocity IB α τ‖ = dist x y := fun τ ↦ by
    have hvel_norm {γ₁ γ₂ : ℝ → UniversalCover x₀} (heq : γ₁ = γ₂) (r : ℝ) :
        ‖curveVelocity IB γ₁ r‖ = ‖curveVelocity IB γ₂ r‖ := by subst heq; rfl
    have h := norm_curveVelocity_maximalGeodesic
      (I := IB) (M := UniversalCover x₀) (p := x) (v := vxy) (t := τ) (by rw [hdom]; trivial)
    exact (hvel_norm (funext fun u ↦ riemannianExp_smul x vxy u) τ).trans (h.trans hvxy)
  have hα_dist : ∀ τ ∈ Icc (0 : ℝ) 1, dist x (α τ) ≤ dist x y := fun τ hτ ↦ by
    rw [dist_riemannianExp_universalCover g x₀ hf, norm_smul, Real.norm_of_nonneg hτ.1, hvxy]
    exact mul_le_of_le_one_left dist_nonneg hτ.2
  have hfar : ∀ᶠ n : ℕ in atTop, ∀ τ ∈ Icc (0 : ℝ) 1,
      0 < dist (α τ) (b (n : ℝ)) ∧ 0 < dist (α τ) (c (n : ℝ)) := by
    refine Filter.eventually_atTop.mpr
      ⟨max ⌈dist x x_b + dist x y + 1⌉₊ ⌈dist x x_c + dist x y + 1⌉₊, fun n hn τ hτ ↦ ?_⟩
    have hnb : dist x x_b + dist x y + 1 ≤ (n : ℝ) :=
      (Nat.le_ceil _).trans (by exact_mod_cast (le_max_left _ _).trans hn)
    have hnc : dist x x_c + dist x y + 1 ≤ (n : ℝ) :=
      (Nat.le_ceil _).trans (by exact_mod_cast (le_max_right _ _).trans hn)
    have h1b : dist x_b (b (n : ℝ)) = (n : ℝ) := by
      simpa only [b, zero_smul, riemannianExp_zero, zero_sub, abs_neg,
        abs_of_nonneg (Nat.cast_nonneg (α := ℝ) n)] using hb_iso 0 (n : ℝ)
    have h1c : dist x_c (c (n : ℝ)) = (n : ℝ) := by
      simpa only [c, zero_smul, riemannianExp_zero, zero_sub, abs_neg,
        abs_of_nonneg (Nat.cast_nonneg (α := ℝ) n)] using hc_iso 0 (n : ℝ)
    have h2 := hα_dist τ hτ
    constructor
    · have ht1 := dist_triangle x_b x (b (n : ℝ)); rw [dist_comm x_b x] at ht1
      linarith [dist_triangle x (α τ) (b (n : ℝ))]
    · have ht1 := dist_triangle x_c x (c (n : ℝ)); rw [dist_comm x_c x] at ht1
      linarith [dist_triangle x (α τ) (c (n : ℝ))]
  have hG_ftc : ∀ᶠ n : ℕ in atTop,
      (dist (α 1) (b n) - dist (α 1) (c n)) - (dist (α 0) (b n) - dist (α 0) (c n)) =
      ∫ τ in (0 : ℝ)..1,
        -⟪((dist (α τ) (b n))⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ (b n) -
           (dist (α τ) (c n))⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ (c n)),
          curveVelocity IB α τ⟫_ℝ :=
    hfar.mono fun n hn ↦ (diff_dist_ftc_and_continuousOn g x₀ hf hα_Cinf hn).2
  have hdG_lim := tendsto_integral_grad_diff_zero g x₀ hf hα_Cinf hα_speed hfar hdir_tendsto
  have hG_lim : Tendsto (fun n : ℕ ↦
        (dist (α 1) (b n) - dist (α 1) (c n)) - (dist (α 0) (b n) - dist (α 0) (c n)))
      atTop (𝓝 ((busemann b y - busemann c y) - (busemann b x - busemann c x))) := by
    have h1 : Tendsto (fun n : ℕ ↦ dist (α 1) (b n) - dist (α 1) (c n)) atTop
        (𝓝 (busemann b y - busemann c y)) := by
      simpa only [hα1, Function.comp_apply, sub_sub_sub_cancel_right] using
        ((tendsto_busemann hb_iso y).comp tendsto_natCast_atTop_atTop).sub
          ((tendsto_busemann hc_iso y).comp tendsto_natCast_atTop_atTop)
    have h0 : Tendsto (fun n : ℕ ↦ dist (α 0) (b n) - dist (α 0) (c n)) atTop
        (𝓝 (busemann b x - busemann c x)) := by
      simpa only [hα0, Function.comp_apply, sub_sub_sub_cancel_right] using
        ((tendsto_busemann hb_iso x).comp tendsto_natCast_atTop_atTop).sub
          ((tendsto_busemann hc_iso x).comp tendsto_natCast_atTop_atTop)
    exact h1.sub h0
  linarith [tendsto_nhds_unique (hG_lim.congr' hG_ftc) hdG_lim]

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- **Corollary:** if `b` is a stable lift relative to `c`, then `B_b = B_c` everywhere on
`UniversalCover x₀`. -/
theorem busemann_eq_of_stable (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    ∀ (x_b x_c : UniversalCover x₀) (v_b : TangentSpace IB x_b) (v_c : TangentSpace IB x_c),
      ‖v_b‖ = 1 → ‖v_c‖ = 1 →
      let b : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x_b (t • v_b)
      let c : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x_c (t • v_c)
      (∀ u : ℝ, busemann c (b u) = -u) →
      ∀ x : UniversalCover x₀, busemann b x = busemann c x := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  intro x_b x_c v_b v_c hvb hvc b c hstab x
  have hbdd : ∃ C : ℝ, ∀ t : ℝ, 0 ≤ t → dist (b t) (c t) ≤ C :=
    ⟨dist (b 0) (c 0), dist_le_dist_zero_of_stable g x₀ hf x_b x_c v_b v_c hvb hvc hstab⟩
  have hconst := busemann_sub_eq_const_of_forward_bounded g x₀ hf x_b x_c v_b v_c hvb hvc hbdd
    x (b 0)
  have hb0 : busemann b (b 0) = 0 := by
    simpa only [neg_zero] using busemann_self (dist_geodesic_universalCover g x₀ hf x_b v_b hvb) 0
  have hc0 : busemann c (b 0) = 0 := by simpa only [neg_zero] using hstab 0
  linarith

end BusemannGradient

end GrassmannianYangyang.Provider.StripQuotient
