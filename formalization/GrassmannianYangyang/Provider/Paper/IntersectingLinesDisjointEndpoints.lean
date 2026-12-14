module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.Nonconjugate
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.CoverComparison
public import GrassmannianYangyang.Frozen.Paper.DiskGeometry
public import GrassmannianYangyang.Frozen.Paper.UniformHyperbolicTracking
public import GrassmannianYangyang.Frozen.Paper.UniversalCoverMinimization
public import GrassmannianYangyang.Provider.Paper.IntersectingLinesDisjointEndpoints.Analysis
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleMap
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.ArcLength
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Riemannian.Distance
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Gauss.Polar.Circle
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Gauss.Polar.JacobiEquation
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Gauss.Polar.Jacobian
public import TauCeti.Geometry.Manifold.Topology
import Mathlib.MeasureTheory.Integral.CircleIntegral

public noncomputable section

open Bundle CovariantDerivative Filter Function Manifold MeasureTheory Metric Module Set
open TauCeti TauCeti.Manifold GrassmannianYangyang.Provider.IntersectingLinesAnalysis
open scoped ContDiff ENNReal InnerProductSpace Manifold Real TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang.Provider

universe u v w

/-! ### Part 1: Global polar geometry and Jacobi divergence on `UniversalCover x₀` -/

/-- Any two-dimensional real inner product space is linearly isometric to `ℂ`. -/
private theorem exists_linearIsometryEquiv_complex
    {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]
    (hdim : finrank ℝ V = 2) : Nonempty (ℂ ≃ₗᵢ[ℝ] V) := by
  let bV : OrthonormalBasis (Fin 2) ℝ V :=
    (stdOrthonormalBasis ℝ V).reindex (Fintype.equivFinOfCardEq (by simp [hdim]))
  exact ⟨Complex.orthonormalBasisOneI.equiv bV (Equiv.refl (Fin 2))⟩

/-- Under `NoConjugatePoints g`, the whole tangent space at any point of `UniversalCover x₀`
is a normal domain for the lifted metric `g.universalCover x₀`. -/
private theorem isNormalDomain_univ_universalCover
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (x₀ : M) (g : SmoothMetric B M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(g.universalCover x₀).toRiemannianMetric⟩
    ∀ p : UniversalCover x₀, IsNormalDomain 𝓘(ℝ, B) (UniversalCover x₀) p univ := by
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  let U := UniversalCover x₀
  let lifted := g.universalCover x₀
  let _ : RiemannianBundle (fun x : U ↦ TangentSpace I x) := ⟨lifted.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : U ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle lifted
  let _ : IsContinuousRiemannianBundle B (fun x : U ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := I) (n := ∞)
  let _ : LocallyCompactSpace U := Manifold.locallyCompact_of_finiteDimensional I
  let _ : MetricSpace U := TauCeti.MetricSpace.ofRiemannianMetric I U
  let _ : IsRiemannianManifold I U := ⟨fun _ _ ↦ rfl⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle g
  have hq : IsCoveringMap (UniversalCover.proj : U → M) := UniversalCover.isCoveringMap x₀
  have hi := g.isLocalRiemannianIsometry_universalCoverProj x₀
  have hbij := (_root_.GrassmannianYangyang.universalCoverMinimization g hg
    (UniversalCover.proj : U → M) hq hi).2.1
  intro p
  have hcomp : IsGeodesicallyCompleteAt I U p :=
    hi.isGeodesicallyCompleteAt_of_isCoveringMap hq
      (isGeodesicallyCompleteAt_of_compactSpace (UniversalCover.proj p))
  have hexp : expDomain I U p = univ := expDomain_eq_univ_iff.mpr hcomp
  refine ⟨isOpen_univ, mem_univ 0, starConvex_univ 0, hexp ▸ Subset.rfl,
    (hbij p).injective.injOn, ?_⟩
  rintro ⟨v, -⟩
  have hbase_loc : IsLocalDiffeomorph 𝓘(ℝ, TangentSpace I (UniversalCover.proj p)) I ∞
      (riemannianExp I M (UniversalCover.proj p)) :=
    GrassmannianEquidistribution.isLocalDiffeomorph_exp_of_no_conjugate hg (UniversalCover.proj p)
  have hmf : IsLocalDiffeomorph 𝓘(ℝ, TangentSpace I p)
      𝓘(ℝ, TangentSpace I (UniversalCover.proj p)) ∞
      (mfderiv I I (UniversalCover.proj : U → M) p) := by
    obtain ⟨e, he⟩ := hi.isInvertible_mfderiv p
    have heq : (mfderiv I I (UniversalCover.proj : U → M) p : _ → _) = e.toDiffeomorph := by
      rw [← he]; rfl
    rw [heq]
    exact e.toDiffeomorph.isLocalDiffeomorph
  have hcomp_loc : IsLocalDiffeomorphAt 𝓘(ℝ, TangentSpace I p) I ∞
      ((UniversalCover.proj : U → M) ∘ riemannianExp I U p) v := by
    have heq : ((UniversalCover.proj : U → M) ∘ riemannianExp I U p) =
        riemannianExp I M (UniversalCover.proj p) ∘ mfderiv I I (UniversalCover.proj : U → M) p :=
      funext fun w ↦ (hi.riemannianExp_mfderiv hcomp w).symm
    rw [heq]
    exact (hmf v).comp (hg := hbase_loc _)
  have hproj_loc : IsLocalDiffeomorphAt I I ∞ (UniversalCover.proj : U → M)
      (riemannianExp I U p v) :=
    hi.isLocalDiffeomorph (n := ∞) (by simp) (by simp) _
  have hcont : ContinuousAt (riemannianExp I U p) v :=
    ((continuousOn_riemannianExp (I := I) p).mono (by rw [hexp])).continuousAt
      (isOpen_univ.mem_nhds (mem_univ v))
  exact hcomp_loc.of_comp_left hproj_loc hcont

/-- Global bound on half the scalar curvature on `UniversalCover x₀`, pulled back from `M`. -/
private theorem exists_abs_scalarCurvature_div_two_le
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (x₀ : M) (g : SmoothMetric B M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(g.universalCover x₀).toRiemannianMetric⟩
    ∃ K₀ : ℝ, 0 ≤ K₀ ∧ ∀ z : UniversalCover x₀,
      |(leviCivitaConnection 𝓘(ℝ, B) (UniversalCover x₀)).scalarCurvature z / 2| ≤ K₀ := by
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  let U := UniversalCover x₀
  let lifted := g.universalCover x₀
  let _ : RiemannianBundle (fun x : U ↦ TangentSpace I x) := ⟨lifted.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : U ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle lifted
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle g
  let _ : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := I) (n := ∞)
  have hcont : Continuous fun x : M ↦ g.scalarCurvature x / 2 := by
    have heq : (fun x : M ↦ g.scalarCurvature x / 2) =
        fun x : M ↦ (leviCivitaConnection I M).scalarCurvature x / 2 := by
      funext x
      rw [Bundle.ContMDiffRiemannianMetric.scalarCurvature_def]
    rw [heq]
    exact (leviCivitaConnection I M).continuous_scalarCurvature.div_const 2
  obtain ⟨K₀, hK₀⟩ := isCompact_univ.exists_bound_of_continuousOn hcont.continuousOn
  refine ⟨max K₀ 0, le_max_right _ _, fun z ↦ ?_⟩
  have heq : (leviCivitaConnection I U).scalarCurvature z =
      g.scalarCurvature (UniversalCover.proj z) := by
    rw [← Bundle.ContMDiffRiemannianMetric.scalarCurvature_def (g := lifted),
      g.scalarCurvature_universalCover z]
  rw [heq]
  have hb := hK₀ (UniversalCover.proj z) (mem_univ _)
  rw [Real.norm_eq_abs] at hb
  exact hb.trans (le_max_left _ _)

/-- Companion positive Jacobi solution `b` on `(-1, ∞)` along a complete radial geodesic,
obtained as the polar Jacobian centered at `γ(-1)`. -/
private theorem exists_companion_jacobi
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {X : Type w} [TopologicalSpace X] [ChartedSpace B X]
    [IsManifold 𝓘(ℝ, B) ∞ X] [T2Space X]
    [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    (hnorm : ∀ z : X, IsNormalDomain 𝓘(ℝ, B) X z univ)
    (p : X) (v : TangentSpace 𝓘(ℝ, B) p) (hv : ‖v‖ = 1) :
    ∃ b : ℝ → ℝ, ContDiffOn ℝ 2 b (Ioi (-1)) ∧ (∀ r > -1, 0 < b r) ∧
      ∀ r > 0, deriv (deriv b) r +
        ((leviCivitaConnection 𝓘(ℝ, B) X).scalarCurvature
          (riemannianExp 𝓘(ℝ, B) X p (r • v)) / 2) * b r = 0 := by
  let I := 𝓘(ℝ, B)
  have hU_p := hnorm p
  have hexp_p (r : ℝ) : r • v ∈ expDomain I X p := hU_p.subset_expDomain (mem_univ _)
  let γ (t : ℝ) : X := riemannianExp I X p (t • v)
  have hγ_geo : IsGeodesicCurve I γ := by
    refine isGeodesicCurveOn_univ.mp ?_
    have hcomp := expDomain_eq_univ_iff.mp (eq_univ_of_univ_subset hU_p.subset_expDomain)
    have hdom : geodesicInterval I X p v = univ := hcomp.geodesicInterval_eq_univ v
    exact (hdom ▸ (isGeodesicCurveOnFrom_maximalGeodesic p v).isGeodesicCurveOn).congr
      fun t _ ↦ riemannianExp_smul p v t
  let q : X := γ (-1)
  have hU_q := hnorm q
  let v₁ : TangentSpace I q := curveVelocity I γ (-1)
  have hv₁_norm : ‖v₁‖ = 1 := by
    have hvel : v₁ = mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) ((-1 : ℝ) • v) v :=
      curveVelocity_riemannianExp_smul (hexp_p (-1))
    rw [hvel]
    have hg1 := inner_mfderiv_riemannianExp_unit_radial (hexp_p (-1)) hv
    rw [real_inner_self_eq_norm_sq] at hg1
    have hnn :=
      norm_nonneg (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) ((-1 : ℝ) • v) v)
    nlinarith
  have hdim_all (z : X) : finrank ℝ (TangentSpace I z) = 2 := (Fact.out : finrank ℝ B = 2)
  obtain ⟨Ψ⟩ := exists_linearIsometryEquiv_complex (hdim_all q)
  let w₁ : TangentSpace I q := Ψ (Ψ.symm v₁ * Complex.I)
  have hw₁_norm : ‖w₁‖ = 1 := by
    dsimp only [w₁]
    rw [Ψ.norm_map, norm_mul, Complex.norm_I, mul_one, Ψ.symm.norm_map, hv₁_norm]
  have hv₁w₁ : ⟪v₁, w₁⟫_ℝ = 0 := by
    dsimp only [w₁]
    conv_lhs => rw [← Ψ.apply_symm_apply v₁]
    rw [Ψ.inner_map_map]; simp [Complex.inner]; ring
  have hγ_q (r : ℝ) : riemannianExp I X q ((r + 1) • v₁) = γ r := by
    simpa [q, v₁, sub_neg_eq_add] using (hγ_geo.eq_riemannianExp_sub_smul (-1) r).symm
  refine ⟨fun r ↦ polarJacobian (I := I) q v₁ w₁ (r + 1), ?_, ?_, ?_⟩
  · exact ((hU_q.contDiffOn_polarJacobian (v := v₁) (w := w₁)).of_le (by decide)).comp
      (contDiff_id.add contDiff_const).contDiffOn fun r hr ↦
      ⟨by linarith [mem_Ioi.mp hr], mem_univ _⟩
  · exact fun r hr ↦ hU_q.polarJacobian_pos (by linarith)
      (norm_ne_zero_iff.mp (by rw [hw₁_norm]; exact one_ne_zero)) (mem_univ _)
  · intro r hr
    have h1 : deriv (fun s ↦ polarJacobian (I := I) q v₁ w₁ (s + 1)) =
        fun s ↦ deriv (polarJacobian (I := I) q v₁ w₁) (s + 1) :=
      funext fun s ↦ deriv_comp_add_const (polarJacobian (I := I) q v₁ w₁) 1 s
    rw [h1, deriv_comp_add_const]
    have hpos : 0 < polarJacobian (I := I) q v₁ w₁ (r + 1) :=
      hU_q.polarJacobian_pos (by linarith)
        (norm_ne_zero_iff.mp (by rw [hw₁_norm]; exact one_ne_zero)) (mem_univ _)
    have hode := deriv_deriv_polarJacobian_add_scalarCurvature_div_two_mul
      (hU_q.subset_expDomain (mem_univ ((r + 1) • v₁))) hpos.ne' hv₁_norm hv₁w₁ (hdim_all _)
    rw [hγ_q r] at hode
    exact hode

/-- Along every ray from any point `p : UniversalCover x₀`, the polar Jacobian tends to `∞`. -/
private theorem tendsto_polarJacobian_atTop
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (x₀ : M) (g : SmoothMetric B M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(g.universalCover x₀).toRiemannianMetric⟩
    ∀ (p : UniversalCover x₀) (v w : TangentSpace 𝓘(ℝ, B) p),
      ‖v‖ = 1 → ‖w‖ = 1 → ⟪v, w⟫_ℝ = 0 →
      Tendsto (polarJacobian (I := 𝓘(ℝ, B)) p v w) atTop atTop := by
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  let U := UniversalCover x₀
  let lifted := g.universalCover x₀
  let _ : RiemannianBundle (fun x : U ↦ TangentSpace I x) := ⟨lifted.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : U ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle lifted
  have hnorm : ∀ z : U, IsNormalDomain I U z univ := isNormalDomain_univ_universalCover x₀ g hg
  obtain ⟨K₀, hK₀, hK_bd⟩ := exists_abs_scalarCurvature_div_two_le x₀ g
  intro p v w hv hw hvw
  have hU_p := hnorm p
  have hexp_p (r : ℝ) : r • v ∈ expDomain I U p := hU_p.subset_expDomain (mem_univ _)
  obtain ⟨b, hb_c, hb_pos, hb_ode⟩ := exists_companion_jacobi hnorm p v hv
  let j := polarJacobian (I := I) p v w
  let K (r : ℝ) : ℝ :=
    (leviCivitaConnection I U).scalarCurvature (riemannianExp I U p (r • v)) / 2
  have hdim_all (z : U) : finrank ℝ (TangentSpace I z) = 2 := (Fact.out : finrank ℝ B = 2)
  have hj_c : ContDiffOn ℝ 2 j (Ioi 0) :=
    ((hU_p.contDiffOn_polarJacobian (v := v) (w := w)).of_le (by decide)).mono
      fun r hr ↦ ⟨hr, mem_univ _⟩
  have hj_pos (r : ℝ) (hr : 0 < r) : 0 < j r :=
    hU_p.polarJacobian_pos hr.ne' (norm_ne_zero_iff.mp (by rw [hw]; exact one_ne_zero)) (mem_univ _)
  have hj0 : Tendsto j (𝓝[>] 0) (𝓝 0) := by
    have h := (hasDerivWithinAt_polarJacobian_zero (I := I) p v w).continuousWithinAt.tendsto
    rw [polarJacobian_zero] at h
    exact h.mono_left (nhdsWithin_mono 0 Ioi_subset_Ici_self)
  have hj'0 : Tendsto (deriv j) (𝓝[>] 0) (𝓝 1) := by
    simpa only [hw] using tendsto_deriv_polarJacobian_zero (I := I) p v w
  have hj_ode (r : ℝ) (hr : 0 < r) : deriv (deriv j) r + K r * j r = 0 :=
    deriv_deriv_polarJacobian_add_scalarCurvature_div_two_mul (hexp_p r)
      (hj_pos r hr).ne' hv hvw (hdim_all _)
  let A : ℝ := max 5 (Real.sqrt (2 * K₀) + 1)
  have hAK : 2 * K₀ ≤ A ^ 2 := by
    have h1 : Real.sqrt (2 * K₀) ≤ A :=
      (le_add_of_nonneg_right zero_le_one).trans (le_max_right _ _)
    simpa only [Real.sq_sqrt (by linarith : 0 ≤ 2 * K₀)] using
      pow_le_pow_left₀ (Real.sqrt_nonneg _) h1 2
  have hj_abs (r : ℝ) (hr : 0 < r) : |deriv (deriv j) r| ≤ K₀ * j r := by
    have heq : deriv (deriv j) r = -(K r * j r) := by linarith [hj_ode r hr]
    rw [heq, abs_neg, abs_mul, abs_of_pos (hj_pos r hr)]
    exact mul_le_mul_of_nonneg_right (hK_bd _) (hj_pos r hr).le
  exact tendsto_atTop_of_integral_inv_sq_bdd (by linarith [le_max_left 5 (Real.sqrt (2 * K₀) + 1)])
    (hj_c.of_le (by norm_num)) hj_pos
    (integral_inv_sq_le_of_wronskian hj_c hj_pos hj0 hj'0 hj_ode hb_c hb_pos hb_ode)
    (abs_deriv_le_of_second_deriv_le (lt_of_lt_of_le (by norm_num) (le_max_left _ _))
      hAK hj_c hj_pos hj_abs)

/-- Joint continuity of `(r, φ) ↦ polarJacobian p (e φ) (e' φ) r` on a global normal domain. -/
private theorem continuous_polarJacobian_frame
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {X : Type w} [TopologicalSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X] [T2Space X]
    [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    (p : X) (hU : IsNormalDomain 𝓘(ℝ, B) X p univ) (Φ : ℂ ≃ₗᵢ[ℝ] TangentSpace 𝓘(ℝ, B) p) :
    Continuous fun q : ℝ × ℝ ↦
      polarJacobian (I := 𝓘(ℝ, B)) p (Φ (circleMap 0 1 q.2))
        (Φ (circleMap 0 1 q.2 * Complex.I)) q.1 := by
  let I := 𝓘(ℝ, B)
  have hexp : expDomain I X p = univ := eq_univ_of_univ_subset hU.subset_expDomain
  have hg (w₁ w₂ : TangentSpace I p) :
      Continuous fun z : TangentSpace I p ↦
        inner ℝ (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) z w₁)
          (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) z w₂) := by
    rw [← continuousOn_univ, ← hexp]
    exact ((contMDiffOn_riemannianExp p).contDiffOn_inner_mfderiv (m := ∞) (by simp)
      (isOpen_expDomain p) w₁ w₂).continuousOn
  let e₁ : TangentSpace I p := Φ 1
  let e₂ : TangentSpace I p := Φ Complex.I
  let zmap (q : ℝ × ℝ) : TangentSpace I p := q.1 • Φ (circleMap 0 1 q.2)
  have hz_cont : Continuous zmap :=
    continuous_fst.smul (Φ.continuous.comp ((continuous_circleMap 0 1).comp continuous_snd))
  have hdecomp (φ : ℝ) :
      Φ (circleMap 0 1 φ * Complex.I) = (-Real.sin φ) • e₁ + (Real.cos φ) • e₂ := by
    have hcm : circleMap 0 1 φ * Complex.I =
        (-Real.sin φ) • (1 : ℂ) + (Real.cos φ) • Complex.I := by
      rw [circleMap_zero, Complex.ofReal_one, one_mul, Complex.exp_mul_I]
      apply Complex.ext <;> simp [Complex.cos_ofReal_re, Complex.sin_ofReal_re]
    rw [hcm, map_add, map_smul, map_smul]
  let g11 (q : ℝ × ℝ) : ℝ :=
    inner ℝ (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) (zmap q) e₁)
      (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) (zmap q) e₁)
  let g12 (q : ℝ × ℝ) : ℝ :=
    inner ℝ (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) (zmap q) e₁)
      (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) (zmap q) e₂)
  let g22 (q : ℝ × ℝ) : ℝ :=
    inner ℝ (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) (zmap q) e₂)
      (mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) (zmap q) e₂)
  have hformula (q : ℝ × ℝ) :
      polarJacobian (I := I) p (Φ (circleMap 0 1 q.2))
        (Φ (circleMap 0 1 q.2 * Complex.I)) q.1 =
      |q.1| * Real.sqrt ((-Real.sin q.2) ^ 2 * g11 q +
        2 * (-Real.sin q.2) * Real.cos q.2 * g12 q + (Real.cos q.2) ^ 2 * g22 q) := by
    rw [polarJacobian_eq_abs_mul, hdecomp q.2]
    congr 1
    let L : TangentSpace I p →L[ℝ] TangentSpace I (riemannianExp I X p (zmap q)) :=
      mfderiv 𝓘(ℝ, TangentSpace I p) I (riemannianExp I X p) (zmap q)
    change ‖L ((-Real.sin q.2) • e₁ + Real.cos q.2 • e₂)‖ = _
    rw [norm_eq_sqrt_real_inner]
    congr 1
    have hcomm : ⟪L e₂, L e₁⟫_ℝ = ⟪L e₁, L e₂⟫_ℝ := real_inner_comm _ _
    rw [L.map_add, L.map_smul, L.map_smul, inner_add_left, inner_add_right, inner_add_right,
      real_inner_smul_left, real_inner_smul_right, real_inner_smul_left, real_inner_smul_right,
      real_inner_smul_left, real_inner_smul_right, real_inner_smul_left, real_inner_smul_right,
      hcomm]
    change _ = (-Real.sin q.2) ^ 2 * ⟪L e₁, L e₁⟫_ℝ +
      2 * (-Real.sin q.2) * Real.cos q.2 * ⟪L e₁, L e₂⟫_ℝ + (Real.cos q.2) ^ 2 * ⟪L e₂, L e₂⟫_ℝ
    ring
  simp_rw [hformula]
  have hsin : Continuous fun q : ℝ × ℝ ↦ -Real.sin q.2 :=
    (Real.continuous_sin.comp continuous_snd).neg
  have hcos : Continuous fun q : ℝ × ℝ ↦ Real.cos q.2 := Real.continuous_cos.comp continuous_snd
  exact (continuous_abs.comp continuous_fst).mul (Real.continuous_sqrt.comp
    ((((hsin.pow 2).mul ((hg e₁ e₁).comp hz_cont)).add
      (((continuous_const.mul hsin).mul hcos).mul ((hg e₁ e₂).comp hz_cont))).add
      ((hcos.pow 2).mul ((hg e₂ e₂).comp hz_cont))))

/-- Pointwise polar speed inequality `j(r(t), θ(t)) |θ'(t)| ≤ ‖γ'(t)‖` for a `C^1` curve
staying away from `p` in a global normal domain. -/
private theorem polar_speed_ge_jacobian_mul_abs_deriv
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {X : Type w} [TopologicalSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X] [T2Space X]
    [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    {p : X} (hU : IsNormalDomain 𝓘(ℝ, B) X p univ) (Φ : ℂ ≃ₗᵢ[ℝ] TangentSpace 𝓘(ℝ, B) p)
    {γ : ℝ → X} {r θ : ℝ → ℝ} {t : ℝ}
    (hγ_eq : ∀ s ∈ Ioo (0 : ℝ) 1,
      γ s = riemannianExp 𝓘(ℝ, B) X p (r s • Φ (circleMap 0 1 (θ s))))
    (ht : t ∈ Ioo (0 : ℝ) 1)
    (hr : HasDerivAt r (deriv r t) t) (hθ : HasDerivAt θ (deriv θ t) t) :
    polarJacobian (I := 𝓘(ℝ, B)) p (Φ (circleMap 0 1 (θ t)))
      (Φ (circleMap 0 1 (θ t) * Complex.I)) (r t) * |deriv θ t| ≤
      ‖curveVelocity 𝓘(ℝ, B) γ t‖ := by
  let u (s : ℝ) : TangentSpace 𝓘(ℝ, B) p := r s • Φ (circleMap 0 1 (θ s))
  let e (φ : ℝ) : TangentSpace 𝓘(ℝ, B) p := Φ (circleMap 0 1 φ)
  let e' (φ : ℝ) : TangentSpace 𝓘(ℝ, B) p := Φ (circleMap 0 1 φ * Complex.I)
  have he_d : HasDerivAt (fun s ↦ e (θ s)) (deriv θ t • e' (θ t)) t := by
    have hc : HasDerivAt (fun s ↦ circleMap 0 1 (θ s))
        (deriv θ t • (circleMap 0 1 (θ t) * Complex.I)) t :=
      (hasDerivAt_circleMap 0 1 (θ t)).scomp t hθ
    have hcomp := Φ.toLinearIsometry.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t hc
    simpa only [Function.comp_def, LinearIsometry.coe_toContinuousLinearMap,
      LinearIsometryEquiv.coe_toLinearIsometry, map_smul] using hcomp
  have hu_d : HasDerivAt u (deriv r t • e (θ t) + deriv θ t • (r t • e' (θ t))) t := by
    refine (hr.smul he_d).congr_deriv ?_
    rw [smul_comm, add_comm]
  have hnorm_vel : ‖curveVelocity 𝓘(ℝ, B) γ t‖ =
      ‖mfderiv 𝓘(ℝ, TangentSpace 𝓘(ℝ, B) p) 𝓘(ℝ, B) (riemannianExp 𝓘(ℝ, B) X p) (u t)
        (deriv r t • e (θ t) + deriv θ t • (r t • e' (θ t)))‖ := by
    have hev : γ =ᶠ[𝓝 t] riemannianExp 𝓘(ℝ, B) X p ∘ u :=
      Filter.eventually_of_mem (isOpen_Ioo.mem_nhds ht) fun s hs ↦ hγ_eq s hs
    have hcast : ∀ {a b : X} (hab : a = b) (v : TangentSpace 𝓘(ℝ, B) a),
        ‖(tangentSpaceCast 𝓘(ℝ, B) a b : TangentSpace 𝓘(ℝ, B) a → TangentSpace 𝓘(ℝ, B) b) v‖ =
          ‖v‖ := by
      rintro a _ rfl v; rfl
    have h1 : ‖curveVelocity 𝓘(ℝ, B) γ t‖ =
        ‖curveVelocity 𝓘(ℝ, B) (riemannianExp 𝓘(ℝ, B) X p ∘ u) t‖ := by
      simp only [curveVelocity_apply, hev.mfderiv_eq]
      exact hcast (hγ_eq t ht).symm _
    rw [h1, curveVelocity_riemannianExp_comp hu_d (hU.subset_expDomain (mem_univ _))]
  have hv_norm : ‖e (θ t)‖ = 1 := by rw [Φ.norm_map, norm_circleMap_zero, abs_one]
  have hvw_orth : ⟪e (θ t), e' (θ t)⟫_ℝ = 0 := by rw [Φ.inner_map_map]; simp [Complex.inner]; ring
  have hsq : ‖curveVelocity 𝓘(ℝ, B) γ t‖ ^ 2 =
      deriv r t ^ 2 +
        polarJacobian (I := 𝓘(ℝ, B)) p (e (θ t)) (e' (θ t)) (r t) ^ 2 * deriv θ t ^ 2 := by
    rw [hnorm_vel, ← real_inner_self_eq_norm_sq]
    simpa [u, sq, mul_assoc] using inner_mfderiv_riemannianExp_polar
      (hU.subset_expDomain (mem_univ _)) hv_norm hvw_orth
      (deriv r t) (deriv θ t) (deriv r t) (deriv θ t)
  exact le_of_sq_le_sq
    (by rw [hsq, mul_pow, sq_abs]; nlinarith [sq_nonneg (deriv r t)]) (norm_nonneg _)

/-! ### Part 2: Fatou divergence of two distinct rays -/

/-- Radial annulus and smooth polar lift for a `C^1` connector of length `< B₀` joining
two points on the geodesic sphere of radius `R₀ + B₀`. -/
private theorem connector_polar_lift
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {X : Type w} [MetricSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X]
    [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContinuousRiemannianBundle B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsRiemannianManifold 𝓘(ℝ, B) X]
    {p : X} (hU : IsNormalDomain 𝓘(ℝ, B) X p univ)
    (hbij : Function.Bijective (riemannianExp 𝓘(ℝ, B) X p))
    (hrad_dist : ∀ v : TangentSpace 𝓘(ℝ, B) p, dist p (riemannianExp 𝓘(ℝ, B) X p v) = ‖v‖)
    (Φ : ℂ ≃ₗᵢ[ℝ] TangentSpace 𝓘(ℝ, B) p)
    {u₁ u₂ : TangentSpace 𝓘(ℝ, B) p} (hu₁ : ‖u₁‖ = 1) (hu₂ : ‖u₂‖ = 1)
    {α₁ α₂ R₀ B₀ : ℝ} (hca₁ : circleMap 0 1 α₁ = Φ.symm u₁) (hca₂ : circleMap 0 1 α₂ = Φ.symm u₂)
    (hR₀ : 0 < R₀) (hB₀ : 0 < B₀)
    {γ : ℝ → X} (hγ0 : γ 0 = riemannianExp 𝓘(ℝ, B) X p ((R₀ + B₀) • u₁))
    (hγ1 : γ 1 = riemannianExp 𝓘(ℝ, B) X p ((R₀ + B₀) • u₂))
    (hγ_sm : ContMDiff 𝓘(ℝ, ℝ) 𝓘(ℝ, B) 1 γ)
    (hγ_len : Manifold.pathELength 𝓘(ℝ, B) γ 0 1 < ENNReal.ofReal B₀) :
    ∃ r θ : ℝ → ℝ,
      (∀ t ∈ Icc (0 : ℝ) 1, R₀ ≤ r t ∧ r t ≤ R₀ + B₀ + B₀) ∧
      (∀ s ∈ Ioo (0 : ℝ) 1, γ s = riemannianExp 𝓘(ℝ, B) X p (r s • Φ (circleMap 0 1 (θ s)))) ∧
      ContinuousOn θ (Icc 0 1) ∧ ContinuousOn (deriv θ) (Icc 0 1) ∧
      (∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt r (deriv r t) t ∧ HasDerivAt θ (deriv θ t) t) ∧
      circleMap 0 1 (θ 0) = circleMap 0 1 α₁ ∧ circleMap 0 1 (θ 1) = circleMap 0 1 α₂ := by
  let I := 𝓘(ℝ, B)
  let T : ℝ := R₀ + B₀
  have hT_pos : 0 < T := by positivity
  have hrad (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : R₀ ≤ dist p (γ t) ∧ dist p (γ t) ≤ T + B₀ := by
    have hlen_le : Manifold.pathELength I γ 0 t ≤ ENNReal.ofReal B₀ :=
      (Manifold.pathELength_mono le_rfl ht.2).trans hγ_len.le
    have hdt : dist (γ 0) (γ t) ≤ B₀ := calc
      dist (γ 0) (γ t) ≤ (Manifold.pathELength I γ 0 t).toReal :=
        TauCeti.IsRiemannianManifold.dist_le_toReal_pathELength I hγ_sm.contMDiffOn rfl rfl ht.1
          (ne_top_of_le_ne_top ENNReal.ofReal_ne_top hlen_le)
      _ ≤ (ENNReal.ofReal B₀).toReal := ENNReal.toReal_mono ENNReal.ofReal_ne_top hlen_le
      _ = B₀ := ENNReal.toReal_ofReal hB₀.le
    have hd0 : dist p (γ 0) = T := by
      rw [hγ0, hrad_dist, norm_smul, Real.norm_of_nonneg hT_pos.le, hu₁, mul_one]
    exact ⟨by have := dist_triangle p (γ t) (γ 0); rw [dist_comm (γ t) (γ 0)] at this; linarith,
      by have := dist_triangle p (γ 0) (γ t); linarith⟩
  have hsurj : riemannianExp I X p '' univ = univ := by
    rw [Set.image_univ, hbij.surjective.range_eq]
  let z (t : ℝ) : ℂ := Φ.symm (riemannianLog I X p univ (γ t))
  have hz_sm : ContDiff ℝ 1 z := by
    rw [← contMDiff_iff_contDiff]
    have hlog : ContMDiff I 𝓘(ℝ, TangentSpace I p) ∞ (riemannianLog I X p univ) := by
      rw [← contMDiffOn_univ, ← hsurj]; exact hU.contMDiffOn_riemannianLog
    exact Φ.symm.toContinuousLinearMap.contDiff.contMDiff.comp ((hlog.of_le (by simp)).comp hγ_sm)
  have hz_norm (t : ℝ) : ‖z t‖ = dist p (γ t) := by
    dsimp only [z]
    rw [Φ.symm.norm_map, ← hrad_dist, riemannianExp_riemannianLog (hsurj ▸ mem_univ _)]
  obtain ⟨r, θ, hpol, -, hθ_c, hθ'_c, hd⟩ := exists_angle_lift_of_contDiff hz_sm
    (fun t ht ↦ norm_ne_zero_iff.mp (by rw [hz_norm]; linarith [(hrad t ht).1]))
  have hend {t₀ : ℝ} {u : TangentSpace I p} {α : ℝ} (ht₀ : t₀ ∈ Icc (0 : ℝ) 1) (hu : ‖u‖ = 1)
      (hca : circleMap 0 1 α = Φ.symm u) (hγt : γ t₀ = riemannianExp I X p (T • u)) :
      circleMap 0 1 (θ t₀) = circleMap 0 1 α := by
    have hzt : z t₀ = (T : ℂ) * circleMap 0 1 α := by
      dsimp only [z]
      rw [hγt, hU.riemannianLog_riemannianExp (mem_univ _), map_smul, ← hca, Complex.real_smul]
    have hrt : r t₀ = T := by
      rw [(hpol t₀ ht₀).1, hz_norm, hγt, hrad_dist, norm_smul,
        Real.norm_of_nonneg hT_pos.le, hu, mul_one]
    exact mul_left_cancel₀ (Complex.ofReal_ne_zero.mpr hT_pos.ne')
      ((hrt ▸ (hpol t₀ ht₀).2).symm.trans hzt)
  refine ⟨r, θ, fun t ht ↦ (hpol t ht).1 ▸ hz_norm t ▸ hrad t ht, fun s hs ↦ ?_, hθ_c, hθ'_c, hd,
    hend ⟨le_rfl, zero_le_one⟩ hu₁ hca₁ hγ0, hend ⟨zero_le_one, le_rfl⟩ hu₂ hca₂ hγ1⟩
  have h2 : Φ (z s) = r s • Φ (circleMap 0 1 (θ s)) := by
    rw [(hpol s (Ioo_subset_Icc_self hs)).2, ← Complex.real_smul, map_smul]
  rw [← h2, Φ.apply_symm_apply, riemannianExp_riemannianLog (hsurj ▸ mem_univ _)]

/-- Per-radius arc-integral lower bound from a bounded-length connector between two rays. -/
private theorem arc_min_le_of_dist_lt
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {X : Type w} [MetricSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X]
    [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContinuousRiemannianBundle B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsRiemannianManifold 𝓘(ℝ, B) X]
    {p : X} (hU : IsNormalDomain 𝓘(ℝ, B) X p univ)
    (hbij : Function.Bijective (riemannianExp 𝓘(ℝ, B) X p))
    (hrad_dist : ∀ v : TangentSpace 𝓘(ℝ, B) p, dist p (riemannianExp 𝓘(ℝ, B) X p v) = ‖v‖)
    (Φ : ℂ ≃ₗᵢ[ℝ] TangentSpace 𝓘(ℝ, B) p)
    {u₁ u₂ : TangentSpace 𝓘(ℝ, B) p} (hu₁ : ‖u₁‖ = 1) (hu₂ : ‖u₂‖ = 1)
    {α₁ α₂ : ℝ} (hα₁₂ : α₁ < α₂) (hα₂₁ : α₂ < α₁ + 2 * π)
    (hca₁ : circleMap 0 1 α₁ = Φ.symm u₁) (hca₂ : circleMap 0 1 α₂ = Φ.symm u₂)
    {R₀ B₀ : ℝ} (hR₀ : 0 < R₀) (hB₀ : 0 < B₀) {m : ℝ → ENNReal}
    (hm_le : ∀ r φ : ℝ, R₀ ≤ r → m φ ≤ ENNReal.ofReal
      (polarJacobian (I := 𝓘(ℝ, B)) p (Φ (circleMap 0 1 φ))
        (Φ (circleMap 0 1 φ * Complex.I)) r))
    (hdist_lt : dist (riemannianExp 𝓘(ℝ, B) X p ((R₀ + B₀) • u₁))
      (riemannianExp 𝓘(ℝ, B) X p ((R₀ + B₀) • u₂)) < B₀) :
    min (∫⁻ φ in Icc α₁ α₂, m φ) (∫⁻ φ in Icc α₂ (α₁ + 2 * π), m φ) ≤ ENNReal.ofReal B₀ := by
  let I := 𝓘(ℝ, B)
  let T : ℝ := R₀ + B₀
  let j (r φ : ℝ) : ℝ := polarJacobian (I := I) p (Φ (circleMap 0 1 φ))
    (Φ (circleMap 0 1 φ * Complex.I)) r
  have hj_cont : Continuous fun q : ℝ × ℝ ↦ j q.1 q.2 := continuous_polarJacobian_frame p hU Φ
  have hed_lt : Manifold.riemannianEDist I (riemannianExp I X p (T • u₁))
      (riemannianExp I X p (T • u₂)) < ENNReal.ofReal B₀ := by
    rw [← IsRiemannianManifold.out (I := I), edist_dist]
    exact (ENNReal.ofReal_lt_ofReal_iff hB₀).mpr hdist_lt
  obtain ⟨γ, hγ0, hγ1, hγ_sm, hγ_len, -, -⟩ :=
    Manifold.exists_lt_locally_constant_of_riemannianEDist_lt hed_lt zero_lt_one
  obtain ⟨r, θ, hrad_r, hγ_pol, hθ_c, hθ'_c, hd, hce0, hce1⟩ :=
    connector_polar_lift hU hbij hrad_dist Φ hu₁ hu₂ hca₁ hca₂ hR₀ hB₀ hγ0 hγ1 hγ_sm hγ_len
  let gn (φ : ℝ) : ℝ := sInf ((fun s ↦ j s φ) '' Icc R₀ (T + B₀))
  have hgn_c : Continuous gn := continuous_sInf_Icc hj_cont (by linarith)
  have hgn_p : Periodic gn (2 * π) := fun φ ↦ by
    dsimp only [gn, j]; simp only [periodic_circleMap 0 1 φ]
  have hgn_nn (φ : ℝ) : 0 ≤ gn φ :=
    le_csInf ((nonempty_Icc.mpr (by linarith)).image _)
      (by rintro _ ⟨s, -, rfl⟩; exact polarJacobian_nonneg ..)
  have hm_le_gn (φ : ℝ) : m φ ≤ ENNReal.ofReal (gn φ) := by
    obtain ⟨s₀, hs₀, hmin_s⟩ := (isCompact_Icc (a := R₀) (b := T + B₀)).exists_isMinOn
      (nonempty_Icc.mpr (by linarith))
      (hj_cont.comp (continuous_id.prodMk continuous_const)).continuousOn
    have hge : gn φ ≤ j s₀ φ :=
      csInf_le ⟨0, by rintro _ ⟨s, -, rfl⟩; exact polarJacobian_nonneg ..⟩ ⟨s₀, hs₀, rfl⟩
    have hle : j s₀ φ ≤ gn φ := le_csInf ((nonempty_Icc.mpr (by linarith)).image _)
      (by rintro _ ⟨s, hs, rfl⟩; exact hmin_s hs)
    rw [← le_antisymm hle hge]
    exact hm_le s₀ φ hs₀.1
  have harc := arc_integral_lower_bound hgn_c hgn_p hgn_nn hθ_c hθ'_c
    (fun t ht ↦ (hd t ht).2) hα₁₂ hα₂₁ hce0 hce1
  have hlen_ge : ENNReal.ofReal (∫ t in (0 : ℝ)..1, gn (θ t) * |deriv θ t|) ≤
      Manifold.pathELength I γ 0 1 := by
    have hint_g : IntegrableOn (fun t ↦ gn (θ t) * |deriv θ t|) (Ioc 0 1) volume :=
      ((hgn_c.comp_continuousOn hθ_c).mul
        (continuous_abs.comp_continuousOn hθ'_c)).integrableOn_Icc.mono_set Ioc_subset_Icc_self
    rw [pathELength_eq_setLIntegral_enorm_curveVelocity_Ioo,
      intervalIntegral.integral_of_le zero_le_one,
      ofReal_integral_eq_lintegral_ofReal hint_g
        (ae_of_all _ fun t ↦ mul_nonneg (hgn_nn _) (abs_nonneg _)),
      ← restrict_Ioo_eq_restrict_Ioc]
    refine setLIntegral_mono' measurableSet_Ioo fun t ht ↦ ?_
    rw [← ofReal_norm]
    refine ENNReal.ofReal_le_ofReal ?_
    have hgn_le : gn (θ t) ≤ j (r t) (θ t) :=
      csInf_le ⟨0, by rintro _ ⟨s, -, rfl⟩; exact polarJacobian_nonneg ..⟩
        ⟨r t, hrad_r t (Ioo_subset_Icc_self ht), rfl⟩
    exact (mul_le_mul_of_nonneg_right hgn_le (abs_nonneg _)).trans
      (polar_speed_ge_jacobian_mul_abs_deriv hU Φ hγ_pol ht
        (hd t (Ioo_subset_Icc_self ht)).1 (hd t (Ioo_subset_Icc_self ht)).2)
  have h_int_bound (a b : ℝ) (hab : a ≤ b) :
      ∫⁻ φ in Icc a b, m φ ≤ ENNReal.ofReal (∫ φ in a..b, gn φ) := by
    rw [intervalIntegral.integral_of_le hab,
      ofReal_integral_eq_lintegral_ofReal (hgn_c.integrableOn_Icc.mono_set Ioc_subset_Icc_self)
        (ae_of_all _ fun φ ↦ hgn_nn φ),
      restrict_Ioc_eq_restrict_Icc]
    exact setLIntegral_mono' measurableSet_Icc fun φ _ ↦ hm_le_gn φ
  calc
    min (∫⁻ φ in Icc α₁ α₂, m φ) (∫⁻ φ in Icc α₂ (α₁ + 2 * π), m φ)
      ≤ min (ENNReal.ofReal (∫ φ in α₁..α₂, gn φ))
          (ENNReal.ofReal (∫ φ in α₂..(α₁ + 2 * π), gn φ)) :=
        min_le_min (h_int_bound α₁ α₂ hα₁₂.le) (h_int_bound α₂ (α₁ + 2 * π) hα₂₁.le)
    _ = ENNReal.ofReal (min (∫ φ in α₁..α₂, gn φ) (∫ φ in α₂..(α₁ + 2 * π), gn φ)) := by
        rw [ENNReal.ofReal_min]
    _ ≤ ENNReal.ofReal (∫ t in (0 : ℝ)..1, gn (θ t) * |deriv θ t|) :=
        ENNReal.ofReal_le_ofReal harc
    _ ≤ Manifold.pathELength I γ 0 1 := hlen_ge
    _ ≤ ENNReal.ofReal B₀ := hγ_len.le

/-- Rational tail infimum of a continuous function `j(r, φ)` that diverges radially is
measurable, bounds `j(r, φ)` below for `r ≥ n + 1`, and tends pointwise to `⊤`. -/
private theorem rat_tail_iInf_properties {j : ℝ → ℝ → ℝ}
    (hj_cont : Continuous fun q : ℝ × ℝ ↦ j q.1 q.2)
    (hj_top : ∀ φ : ℝ, Tendsto (fun r ↦ j r φ) atTop atTop) :
    let m : ℕ → ℝ → ENNReal := fun n φ ↦
      ⨅ q : {q : ℚ // (n + 1 : ℝ) ≤ (q : ℝ)}, ENNReal.ofReal (j (q : ℝ) φ)
    (∀ n : ℕ, Measurable (m n)) ∧
    (∀ (n : ℕ) (r φ : ℝ), (n + 1 : ℝ) ≤ r → m n φ ≤ ENNReal.ofReal (j r φ)) ∧
    (∀ φ : ℝ, Tendsto (fun n ↦ m n φ) atTop (𝓝 ⊤)) := by
  dsimp only
  refine ⟨fun n ↦ Measurable.iInf fun q ↦ ENNReal.continuous_ofReal.measurable.comp
      (hj_cont.comp (continuous_const.prodMk continuous_id)).measurable,
    fun n r φ hr ↦ ?_, fun φ ↦ ?_⟩
  · have hcont : Continuous fun s : ℝ ↦ ENNReal.ofReal (j s φ) :=
      ENNReal.continuous_ofReal.comp (hj_cont.comp (continuous_id.prodMk continuous_const))
    have hlt (k : ℕ) : r < r + 1 / ((k : ℝ) + 1) := by
      have : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
      linarith
    let rk (k : ℕ) : ℚ := Classical.choose (exists_rat_btwn (hlt k))
    have hrk (k : ℕ) : r < (rk k : ℝ) ∧ (rk k : ℝ) < r + 1 / ((k : ℝ) + 1) :=
      Classical.choose_spec (exists_rat_btwn (hlt k))
    have htop : Tendsto (fun k : ℕ ↦ r + 1 / ((k : ℝ) + 1)) atTop (𝓝 r) := by
      simpa using (tendsto_const_nhds (x := r)).add tendsto_one_div_add_atTop_nhds_zero_nat
    have hlim : Tendsto (fun k : ℕ ↦ ENNReal.ofReal (j (rk k : ℝ) φ))
        atTop (𝓝 (ENNReal.ofReal (j r φ))) :=
      hcont.continuousAt.tendsto.comp (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        htop (fun k ↦ (hrk k).1.le) (fun k ↦ (hrk k).2.le))
    refine ge_of_tendsto' hlim fun k ↦
      iInf_le (fun q : {q : ℚ // (n + 1 : ℝ) ≤ (q : ℝ)} ↦ ENNReal.ofReal (j (q : ℝ) φ))
        ⟨rk k, hr.trans (hrk k).1.le⟩
  · refine ENNReal.tendsto_nhds_top fun k ↦ ?_
    obtain ⟨R, hR⟩ := tendsto_atTop_atTop.mp (hj_top φ) ((k : ℝ) + 1)
    obtain ⟨N, hN⟩ := exists_nat_gt R
    refine eventually_atTop.mpr ⟨N, fun n hn ↦ ?_⟩
    have hNn : (N : ℝ) ≤ (n : ℝ) := Nat.cast_le.mpr hn
    have hle : ENNReal.ofReal ((k : ℝ) + 1) ≤
        ⨅ q : {q : ℚ // (n + 1 : ℝ) ≤ (q : ℝ)}, ENNReal.ofReal (j (q : ℝ) φ) := le_iInf fun q ↦
      ENNReal.ofReal_le_ofReal (hR _ (le_trans hN.le (le_trans hNn (by linarith [q.2]))))
    have hlt : (k : ENNReal) < ENNReal.ofReal ((k : ℝ) + 1) := by
      rw [← ENNReal.ofReal_natCast]
      exact (ENNReal.ofReal_lt_ofReal_iff (by positivity)).mpr (lt_add_one _)
    exact hlt.trans_le hle

/-- Equal-time distance between two distinct unit-speed rays from a point `p : UniversalCover x₀`
cannot remain uniformly bounded as `t → ∞`. -/
private theorem not_bdd_dist_two_rays
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (x₀ : M) (g : SmoothMetric B M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(g.universalCover x₀).toRiemannianMetric⟩
    letI : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B
        (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      instIsContMDiffRiemannianBundle (g.universalCover x₀)
    letI : IsContinuousRiemannianBundle B (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := 𝓘(ℝ, B)) (n := ∞)
    letI : LocallyCompactSpace (UniversalCover x₀) :=
      Manifold.locallyCompact_of_finiteDimensional 𝓘(ℝ, B)
    letI : MetricSpace (UniversalCover x₀) :=
      TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) (UniversalCover x₀)
    ∀ (p : UniversalCover x₀) (u₁ u₂ : TangentSpace 𝓘(ℝ, B) p),
      ‖u₁‖ = 1 → ‖u₂‖ = 1 → u₁ ≠ u₂ → ∀ C : ℝ,
      ¬ ∀ t : ℝ, 0 ≤ t →
        dist (riemannianExp 𝓘(ℝ, B) (UniversalCover x₀) p (t • u₁))
          (riemannianExp 𝓘(ℝ, B) (UniversalCover x₀) p (t • u₂)) ≤ C := by
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  let U := UniversalCover x₀
  let lifted := g.universalCover x₀
  let _ : RiemannianBundle (fun x : U ↦ TangentSpace I x) := ⟨lifted.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : U ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle lifted
  let _ : IsContinuousRiemannianBundle B (fun x : U ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := I) (n := ∞)
  let _ : LocallyCompactSpace U := Manifold.locallyCompact_of_finiteDimensional I
  let _ : MetricSpace U := TauCeti.MetricSpace.ofRiemannianMetric I U
  let _ : IsRiemannianManifold I U := ⟨fun _ _ ↦ rfl⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle g
  have hmin := _root_.GrassmannianYangyang.universalCoverMinimization g hg
    (UniversalCover.proj : U → M) (UniversalCover.isCoveringMap x₀)
    (g.isLocalRiemannianIsometry_universalCoverProj x₀)
  intro p u₁ u₂ hu₁ hu₂ hne C hbdd
  have hU := isNormalDomain_univ_universalCover x₀ g hg p
  obtain ⟨Φ⟩ := exists_linearIsometryEquiv_complex (V := TangentSpace I p)
    (Fact.out : finrank ℝ B = 2)
  obtain ⟨α₁, α₂, hα₁₂, hα₂₁, hca₁, hca₂⟩ := exists_unit_circle_angles
    (by rw [Φ.symm.norm_map, hu₁]) (by rw [Φ.symm.norm_map, hu₂])
    (fun h ↦ hne (Φ.symm.injective h))
  let j (r φ : ℝ) : ℝ := polarJacobian (I := I) p (Φ (circleMap 0 1 φ))
    (Φ (circleMap 0 1 φ * Complex.I)) r
  obtain ⟨hm_meas, hm_le, hm_top⟩ :=
    rat_tail_iInf_properties (j := j) (continuous_polarJacobian_frame p hU Φ)
    fun φ ↦ tendsto_polarJacobian_atTop x₀ g hg p (Φ (circleMap 0 1 φ))
      (Φ (circleMap 0 1 φ * Complex.I))
      (by rw [Φ.norm_map, norm_circleMap_zero, abs_one])
      (by rw [Φ.norm_map, norm_mul, norm_circleMap_zero, abs_one, Complex.norm_I, mul_one])
      (by rw [Φ.inner_map_map]; simp [Complex.inner]; ring)
  let m (n : ℕ) (φ : ℝ) : ENNReal :=
    ⨅ q : {q : ℚ // (n + 1 : ℝ) ≤ (q : ℝ)}, ENNReal.ofReal (j (q : ℝ) φ)
  let B₀ : ℝ := max C 0 + 1
  have hB₀ : 0 < B₀ := by positivity
  have hstep (n : ℕ) :
      min (∫⁻ φ in Icc α₁ α₂, m n φ) (∫⁻ φ in Icc α₂ (α₁ + 2 * π), m n φ) ≤
        ENNReal.ofReal B₀ :=
    arc_min_le_of_dist_lt hU (hmin.2.1 p) (hmin.2.2.1 p) Φ hu₁ hu₂ hα₁₂ hα₂₁ hca₁ hca₂
      (by positivity) hB₀ (hm_le n)
      ((hbdd _ (by positivity)).trans_lt (lt_of_le_of_lt (le_max_left _ _) (lt_add_one _)))
  have hlim_arc (a b : ℝ) (hab : a < b) :
      ∀ᶠ n in atTop, ENNReal.ofReal B₀ < ∫⁻ φ in Icc a b, m n φ := by
    have hfatou : ∫⁻ φ in Icc a b, liminf (fun n ↦ m n φ) atTop ≤
        liminf (fun n ↦ ∫⁻ φ in Icc a b, m n φ) atTop :=
      lintegral_liminf_le hm_meas
    have hlhs : ∫⁻ φ in Icc a b, liminf (fun n ↦ m n φ) atTop = ⊤ := by
      have htop : (fun φ ↦ liminf (fun n ↦ m n φ) atTop) = fun _ ↦ (⊤ : ENNReal) :=
        funext fun φ ↦ (hm_top φ).liminf_eq
      rw [htop, setLIntegral_const, Real.volume_Icc]
      exact ENNReal.top_mul (ENNReal.ofReal_pos.mpr (sub_pos.mpr hab)).ne'
    rw [hlhs, top_le_iff] at hfatou
    exact eventually_lt_of_lt_liminf (hfatou ▸ ENNReal.ofReal_lt_top)
  obtain ⟨n, hn1, hn2⟩ := ((hlim_arc α₁ α₂ hα₁₂).and (hlim_arc α₂ (α₁ + 2 * π) hα₂₁)).exists
  exact not_lt_of_ge (hstep n) (lt_min hn1 hn2)

/-! ### Part 3: Common ideal endpoint to bounded equal-time rays and main theorem -/

/-- A continuous lift of the base unit-tangent flow is a unit-speed geodesic. -/
private theorem isGeodesic_lift_unitFlow
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    {X : Type w} [TopologicalSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X]
    [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    (g : SmoothMetric B M) (q : X → M) (γ : C(ℝ, X)) (v : UnitSphere g)
    (hproj : ∀ t : ℝ, q (γ t) = baseProjection g (geodesicFlow g t v)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q →
      IsGeodesicCurve 𝓘(ℝ, B) γ ∧ ∀ t : ℝ, ‖curveVelocity 𝓘(ℝ, B) γ t‖ = 1 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    instIsContMDiffRiemannianBundle g
  intro hi
  have hp : q ∘ γ = fun t ↦ baseProjection g (geodesicFlow g t v) := funext hproj
  have hb : IsGeodesicCurveOn 𝓘(ℝ, B) (q ∘ γ) univ := by
    rw [hp]; exact (GrassmannianEquidistribution.UnitTangent.geodesic v).isGeodesicCurveOn
  have hs : ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) 2 γ univ :=
    ((hi.isLocalDiffeomorph (n := 2) (by norm_num) (by simp)).comp_contMDiffOn_iff
      γ.continuous.continuousOn).mp hb.contMDiffOn
  have hl := (hi.isGeodesicCurveOn_comp_iff hs).mp hb
  refine ⟨isGeodesicCurveOn_univ.mp hl, fun t ↦ ?_⟩
  have hm : ‖curveVelocity 𝓘(ℝ, B) (q ∘ γ) t‖ = ‖curveVelocity 𝓘(ℝ, B) γ t‖ := by
    rw [curveVelocity_map (hi.mdifferentiableAt (γ t))
        ((contMDiffOn_univ.mp hs).mdifferentiable (by norm_num) t)]
    exact hi.norm_mfderiv _ _
  rw [← hm, hp]
  have heq : (fun t ↦ baseProjection g (geodesicFlow g t v)) =
      maximalGeodesic 𝓘(ℝ, B) M v.val.proj v.val.snd :=
    funext fun s ↦ congrArg TotalSpace.proj
      (GrassmannianEquidistribution.UnitTangent.velocity_lift v s)
  rw [heq]
  exact (congrArg (fun z : TangentBundle 𝓘(ℝ, B) M ↦ ‖z.snd‖)
    (GrassmannianEquidistribution.UnitTangent.velocity_lift v t)).symm.trans
      (geodesicFlow g t v).property

/-- Reversing the time parameter of a unit-speed geodesic preserves unit speed and the geodesic
equation. -/
private theorem isGeodesic_comp_sign
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {X : Type w} [TopologicalSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X] [T2Space X]
    [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    {γ : ℝ → X} (hγ : IsGeodesicCurve 𝓘(ℝ, B) γ) (hsp : ∀ t, ‖curveVelocity 𝓘(ℝ, B) γ t‖ = 1)
    {ε : ℝ} (hε : ε = 1 ∨ ε = -1) :
    IsGeodesicCurve 𝓘(ℝ, B) (fun t ↦ γ (ε * t)) ∧
      ∀ t, ‖curveVelocity 𝓘(ℝ, B) (fun s ↦ γ (ε * s)) t‖ = 1 := by
  have hcomp : IsGeodesicCurveOn 𝓘(ℝ, B) (fun t ↦ γ (ε * t)) univ := by
    have ha := (isGeodesicCurveOn_univ.mpr hγ).comp_affine (a := ε) (b := 0) uniqueDiffOn_univ
      (mapsTo_univ _ _)
    simpa only [Function.comp_def, add_zero] using ha
  refine ⟨isGeodesicCurveOn_univ.mp hcomp, fun t ↦ ?_⟩
  have hd : HasDerivAt (fun s : ℝ ↦ ε * s) ε t := by simpa using (hasDerivAt_id t).const_mul ε
  have hmd : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, B) γ (ε * t) :=
    ((isGeodesicCurveOn_univ.mpr hγ).contMDiffOn.mdifferentiableOn (by norm_num) (ε * t)
      (mem_univ _)).mdifferentiableAt (isOpen_univ.mem_nhds (mem_univ _))
  change ‖curveVelocity 𝓘(ℝ, B) (γ ∘ fun s ↦ ε * s) t‖ = 1
  rw [curveVelocity_comp hd hmd, norm_smul, Real.norm_eq_abs, hsp, mul_one]
  rcases hε with rfl | rfl <;> norm_num

/-- A shared ideal endpoint of two intersecting lifts produces a uniform hyperbolic distance
matching between their chosen rays from the crossing point. -/
private theorem common_end_bdd_dh
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (x₀ : M) (g h : SmoothMetric B M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover x₀).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let dh : disk → disk → ℝ := fun z w ↦
      2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
    ∀ e : UniversalCover x₀ ≃ₜ disk,
      (∀ x y : UniversalCover x₀,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (dh (e x) (e y))) →
      ∀ (c₁ d₁ : C(ℝ, disk)) (v₁ w₁ : UnitSphere g),
        (∀ t : ℝ, UniversalCover.proj (e.symm (c₁ t)) = baseProjection g (geodesicFlow g t v₁)) →
        (∀ t : ℝ, UniversalCover.proj (e.symm (d₁ t)) = baseProjection g (geodesicFlow g t w₁)) →
        c₁ 0 = d₁ 0 →
        ∀ (a b a' b' zInf : circle) (ε₁ ε₂ : ℝ),
          (ε₁ = 1 ∨ ε₁ = -1) → (ε₂ = 1 ∨ ε₂ = -1) →
          (if ε₁ = 1 then b else a) = zInf → (if ε₂ = 1 then b' else a') = zInf →
          Tendsto (fun t ↦ (c₁ t).val) atBot (𝓝 a.val) →
          Tendsto (fun t ↦ (c₁ t).val) atTop (𝓝 b.val) →
          Tendsto (fun t ↦ (d₁ t).val) atBot (𝓝 a'.val) →
          Tendsto (fun t ↦ (d₁ t).val) atTop (𝓝 b'.val) →
          ∃ B_h : ℝ, 0 ≤ B_h ∧ ∀ t : ℝ, 0 ≤ t → ∃ s : ℝ, 0 ≤ s ∧
            dh (c₁ (ε₁ * t)) (d₁ (ε₂ * s)) ≤ B_h := by
  dsimp only
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  let disk : Set ℂ := Metric.ball 0 1
  let ray : Set ℝ := Ici 0
  let dh : disk → disk → ℝ := fun z w ↦
    2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
  intro e hdisk c₁ d₁ v₁ w₁ hc₁ hd₁ hc₁0 a b a' b' zInf ε₁ ε₂ hε₁ hε₂ hez₁ hez₂
    hca hcb hda' hdb'
  obtain ⟨scale, δ, hscale, hδ, -, htrack⟩ :=
    _root_.GrassmannianYangyang.uniformHyperbolicTracking x₀ h g (fun _ ↦ g) hg (fun _ ↦ hg)
      tendsto_const_nhds e hdisk
  let D : ℝ := 92 * scale ^ 2 * δ
  obtain ⟨-, a₁, b₁, -, ha₁, hb₁, -, hray₁⟩ := htrack g (mem_insert g _) v₁ c₁ hc₁
  obtain ⟨-, a₂, b₂, -, ha₂, hb₂, -, hray₂⟩ := htrack g (mem_insert g _) w₁ d₁ hd₁
  have ha₁_eq : a₁ = a := Subtype.ext (tendsto_nhds_unique ha₁ hca)
  have hb₁_eq : b₁ = b := Subtype.ext (tendsto_nhds_unique hb₁ hcb)
  have ha₂_eq : a₂ = a' := Subtype.ext (tendsto_nhds_unique ha₂ hda')
  have hb₂_eq : b₂ = b' := Subtype.ext (tendsto_nhds_unique hb₂ hdb')
  obtain ⟨l₁, hl₁0, hl₁_iso, hl₁_end, hl₁_to, -⟩ := hray₁ ε₁ hε₁
  obtain ⟨l₂, hl₂0, hl₂_iso, hl₂_end, -, hl₂_from⟩ := hray₂ ε₂ hε₂
  have hl₁_end' : Tendsto (fun t : ray ↦ (l₁ t).val) atTop (𝓝 zInf.val) := by
    rw [ha₁_eq, hb₁_eq] at hl₁_end
    rw [← hez₁]; split_ifs at hl₁_end ⊢ <;> exact hl₁_end
  have hl₂_end' : Tendsto (fun t : ray ↦ (l₂ t).val) atTop (𝓝 zInf.val) := by
    rw [ha₂_eq, hb₂_eq] at hl₂_end
    rw [← hez₂]; split_ifs at hl₂_end ⊢ <;> exact hl₂_end
  obtain ⟨⟨μd, -, -, hμd⟩, -, model, -, -, -, huniq⟩ := _root_.GrassmannianYangyang.diskGeometry
  have hl_eq : l₁ = l₂ := by
    ext t
    exact ((huniq (c₁ 0) l₁ hl₁0 hl₁_iso).2 zInf hl₁_end' t).trans
      ((huniq (c₁ 0) l₂ (hl₂0.trans hc₁0.symm) hl₂_iso).2 zInf hl₂_end' t).symm
  refine ⟨2 * D, by positivity, fun t ht ↦ ?_⟩
  obtain ⟨r, hr⟩ := hl₁_to ⟨t, ht⟩
  obtain ⟨s, hs⟩ := hl₂_from r
  refine ⟨s.val, s.property, ?_⟩
  have htri : @dist disk μd.toDist (c₁ (ε₁ * t)) (d₁ (ε₂ * s.val)) ≤
      @dist disk μd.toDist (c₁ (ε₁ * t)) (l₁ r) +
        @dist disk μd.toDist (l₁ r) (d₁ (ε₂ * s.val)) :=
    @dist_triangle disk μd.toPseudoMetricSpace _ _ _
  rw [hμd, hμd, hμd, hl_eq] at htri
  linarith [hl_eq ▸ hr]

/-- Convert hyperbolic matching of two lifted rays from a common crossing into a contradiction
with `not_bdd_dist_two_rays`. -/
private theorem false_of_bdd_dh_matching
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (x₀ : M) (g h : SmoothMetric B M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover x₀).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let dh : disk → disk → ℝ := fun z w ↦
      2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
    ∀ e : UniversalCover x₀ ≃ₜ disk,
      (∀ x y : UniversalCover x₀,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (dh (e x) (e y))) →
      ∀ (c₁ d₁ : C(ℝ, disk)) (v₁ w₁ : UnitSphere g) (ε₁ ε₂ B_h : ℝ),
        (ε₁ = 1 ∨ ε₁ = -1) → (ε₂ = 1 ∨ ε₂ = -1) →
        (∀ t : ℝ, UniversalCover.proj (e.symm (c₁ t)) = baseProjection g (geodesicFlow g t v₁)) →
        (∀ t : ℝ, UniversalCover.proj (e.symm (d₁ t)) = baseProjection g (geodesicFlow g t w₁)) →
        c₁ 0 = d₁ 0 → range c₁ ≠ range d₁ →
        (∀ t : ℝ, 0 ≤ t → ∃ s : ℝ, 0 ≤ s ∧ dh (c₁ (ε₁ * t)) (d₁ (ε₂ * s)) ≤ B_h) → False := by
  dsimp only
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  let U := UniversalCover x₀
  let disk : Set ℂ := Metric.ball 0 1
  let dh : disk → disk → ℝ := fun z w ↦
    2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
  intro e hdisk c₁ d₁ v₁ w₁ ε₁ ε₂ B_h hε₁ hε₂ hc₁ hd₁ hc₁0 hrange hdh_match
  obtain ⟨scale', hscale', hcomp⟩ :=
    _root_.GrassmannianYangyang.coverComparison x₀ h {g} isCompact_singleton
  let lifted := g.universalCover x₀
  let _ : RiemannianBundle (fun x : U ↦ TangentSpace I x) := ⟨lifted.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : U ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle lifted
  let _ : IsContinuousRiemannianBundle B (fun x : U ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := I) (n := ∞)
  let _ : LocallyCompactSpace U := Manifold.locallyCompact_of_finiteDimensional I
  let _ : MetricSpace U := TauCeti.MetricSpace.ofRiemannianMetric I U
  let _ : IsRiemannianManifold I U := ⟨fun _ _ ↦ rfl⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle g
  let γ₁₀ : C(ℝ, U) := ⟨fun t ↦ e.symm (c₁ t), e.symm.continuous.comp c₁.continuous⟩
  let γ₂₀ : C(ℝ, U) := ⟨fun t ↦ e.symm (d₁ t), e.symm.continuous.comp d₁.continuous⟩
  have hi := g.isLocalRiemannianIsometry_universalCoverProj x₀
  obtain ⟨hγ₁₀, hsp₁₀⟩ := isGeodesic_lift_unitFlow g UniversalCover.proj γ₁₀ v₁ hc₁ hi
  obtain ⟨hγ₂₀, hsp₂₀⟩ := isGeodesic_lift_unitFlow g UniversalCover.proj γ₂₀ w₁ hd₁ hi
  let γ₁ (t : ℝ) : U := γ₁₀ (ε₁ * t)
  let γ₂ (t : ℝ) : U := γ₂₀ (ε₂ * t)
  obtain ⟨hγ₁, hsp₁⟩ := isGeodesic_comp_sign hγ₁₀ hsp₁₀ hε₁
  obtain ⟨hγ₂, hsp₂⟩ := isGeodesic_comp_sign hγ₂₀ hsp₂₀ hε₂
  let p : U := γ₁ 0
  have hp2 : γ₂ 0 = p := by dsimp only [p, γ₁, γ₂, γ₁₀, γ₂₀]; simp [hc₁0]
  have hmin := (_root_.GrassmannianYangyang.universalCoverMinimization g hg
    (UniversalCover.proj : U → M) (UniversalCover.isCoveringMap x₀) hi).2.2.2
  have hdg_eq (t : ℝ) (ht : 0 ≤ t) : dist (γ₁ t) (γ₂ t) ≤ 2 * (scale' * B_h) := by
    obtain ⟨s, hs, hds⟩ := hdh_match t ht
    have hc_hi := ((hcomp g (mem_singleton g)).2 (γ₁ t) (γ₂ s)).2
    dsimp only at hc_hi
    have hdh_ed : (letI : RiemannianBundle (fun z : U ↦ TangentSpace I z) :=
        ⟨(h.universalCover x₀).toRiemannianMetric⟩
      Manifold.riemannianEDist I (γ₁ t) (γ₂ s)) =
        ENNReal.ofReal (dh (c₁ (ε₁ * t)) (d₁ (ε₂ * s))) := by
      simpa [γ₁, γ₂, γ₁₀, γ₂₀, dh] using hdisk (γ₁ t) (γ₂ s)
    rw [← IsRiemannianManifold.out (I := I), edist_dist, hdh_ed,
      ← ENNReal.ofReal_mul (zero_le_one.trans hscale'),
      ENNReal.ofReal_le_ofReal_iff (mul_nonneg (zero_le_one.trans hscale')
        (mul_nonneg (by norm_num) (Real.arsinh_nonneg_iff.mpr (by positivity))))] at hc_hi
    have hts : dist (γ₁ t) (γ₂ s) ≤ scale' * B_h :=
      hc_hi.trans (mul_le_mul_of_nonneg_left hds (zero_le_one.trans hscale'))
    have hd1 : dist (γ₁ t) p = t := by
      rw [dist_comm]; simpa [p, abs_of_nonneg ht] using hmin γ₁ hγ₁ hsp₁ 0 t
    have hd2 : dist (γ₂ s) p = s := by
      rw [dist_comm]; simpa [hp2, abs_of_nonneg hs] using hmin γ₂ hγ₂ hsp₂ 0 s
    have habs : |t - s| ≤ scale' * B_h :=
      (hd1 ▸ hd2 ▸ abs_dist_sub_le (γ₁ t) (γ₂ s) p).trans hts
    linarith [dist_triangle (γ₁ t) (γ₂ s) (γ₂ t), hmin γ₂ hγ₂ hsp₂ s t]
  have hray_at : ∀ {a b : U} (_ : a = b) (γ : ℝ → U),
      IsGeodesicCurve I γ → (∀ t, ‖curveVelocity I γ t‖ = 1) → γ 0 = a →
      ∃ u : TangentSpace I b, ‖u‖ = 1 ∧ ∀ t : ℝ, γ t = riemannianExp I U b (t • u) := by
    rintro a _ rfl γ hγ hsp rfl
    exact ⟨curveVelocity I γ 0, hsp 0, fun t ↦ by simpa using hγ.eq_riemannianExp_sub_smul 0 t⟩
  obtain ⟨u₁, hu₁, hγ₁_exp⟩ := hray_at rfl γ₁ hγ₁ hsp₁ rfl
  obtain ⟨u₂, hu₂, hγ₂_exp⟩ := hray_at hp2 γ₂ hγ₂ hsp₂ rfl
  have hu_ne : u₁ ≠ u₂ := fun heq ↦ by
    have hγ_eq (t : ℝ) : γ₁ t = γ₂ t := by rw [hγ₁_exp t, hγ₂_exp t, heq]
    apply hrange; ext z; constructor
    · rintro ⟨t, rfl⟩; refine ⟨ε₂ * (ε₁ * t), ?_⟩
      have hsq : ε₁ * (ε₁ * t) = t := by rcases hε₁ with rfl | rfl <;> ring
      simpa [γ₁, γ₂, γ₁₀, γ₂₀, hsq] using (congrArg e (hγ_eq (ε₁ * t))).symm
    · rintro ⟨t, rfl⟩; refine ⟨ε₁ * (ε₂ * t), ?_⟩
      have hsq : ε₂ * (ε₂ * t) = t := by rcases hε₂ with rfl | rfl <;> ring
      simpa [γ₁, γ₂, γ₁₀, γ₂₀, hsq] using congrArg e (hγ_eq (ε₂ * t))
  exact not_bdd_dist_two_rays x₀ g hg p u₁ u₂ hu₁ hu₂ hu_ne (2 * (scale' * B_h))
    (fun t ht ↦ by rw [← hγ₁_exp t, ← hγ₂_exp t]; exact hdg_eq t ht)

/-- Distinct intersecting lifted lines of a metric without conjugate points have
disjoint ideal endpoint sets in the fixed auxiliary hyperbolic disk. -/
theorem intersectingLinesDisjointEndpoints
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (x₀ : M) (g h : SmoothMetric B M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover x₀).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    ∀ e : UniversalCover x₀ ≃ₜ disk,
      (∀ x y : UniversalCover x₀,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      let isLift : UnitSphere g → C(ℝ, disk) → Prop := fun v c ↦
        ∀ t : ℝ, UniversalCover.proj (e.symm (c t)) = baseProjection g (geodesicFlow g t v)
      let hasEnds : C(ℝ, disk) → circle → circle → Prop := fun c a b ↦
        Tendsto (fun t ↦ (c t).val) atBot (𝓝 a.val) ∧
          Tendsto (fun t ↦ (c t).val) atTop (𝓝 b.val)
      ∀ (c d : C(ℝ, disk)) (v w : UnitSphere g),
        isLift v c → isLift w d → range c ≠ range d →
        (∃ s t : ℝ, c s = d t) →
        ∀ a b a' b' : circle, hasEnds c a b → hasEnds d a' b' →
          Disjoint ({a, b} : Set circle) {a', b'} := by
  dsimp only
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  let disk : Set ℂ := Metric.ball 0 1
  intro e hdisk c d v w hc hd hrange ⟨s₀, t₀, hmeet⟩ a b a' b' ⟨hca, hcb⟩ ⟨hda', hdb'⟩
  by_contra hnotdisj
  rw [Set.not_disjoint_iff] at hnotdisj
  obtain ⟨zInf, hz1, hz2⟩ := hnotdisj
  obtain ⟨ε₁, hε₁, hez₁⟩ : ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ (if ε = 1 then b else a) = zInf := by
    rcases hz1 with rfl | rfl
    · exact ⟨-1, Or.inr rfl, by norm_num⟩
    · exact ⟨1, Or.inl rfl, by norm_num⟩
  obtain ⟨ε₂, hε₂, hez₂⟩ : ∃ ε : ℝ, (ε = 1 ∨ ε = -1) ∧ (if ε = 1 then b' else a') = zInf := by
    rcases hz2 with rfl | rfl
    · exact ⟨-1, Or.inr rfl, by norm_num⟩
    · exact ⟨1, Or.inl rfl, by norm_num⟩
  let c₁ : C(ℝ, disk) :=
    ⟨fun t ↦ c (s₀ + t), c.continuous.comp (continuous_const.add continuous_id)⟩
  let d₁ : C(ℝ, disk) :=
    ⟨fun t ↦ d (t₀ + t), d.continuous.comp (continuous_const.add continuous_id)⟩
  have hc₁_lift (t : ℝ) : UniversalCover.proj (e.symm (c₁ t)) =
      baseProjection g (geodesicFlow g t (geodesicFlow g s₀ v)) := by
    have hfl : geodesicFlow g (s₀ + t) v = geodesicFlow g t (geodesicFlow g s₀ v) := by
      rw [add_comm, (geodesicFlow g).map_add]
    simpa [c₁, hfl] using hc (s₀ + t)
  have hd₁_lift (t : ℝ) : UniversalCover.proj (e.symm (d₁ t)) =
      baseProjection g (geodesicFlow g t (geodesicFlow g t₀ w)) := by
    have hfl : geodesicFlow g (t₀ + t) w = geodesicFlow g t (geodesicFlow g t₀ w) := by
      rw [add_comm, (geodesicFlow g).map_add]
    simpa [d₁, hfl] using hd (t₀ + t)
  have hc₁0 : c₁ 0 = d₁ 0 := by simpa [c₁, d₁] using hmeet
  have hrange₁ : range c₁ ≠ range d₁ := by
    intro heq; apply hrange; ext z; constructor
    · rintro ⟨t, rfl⟩
      have hz : c t ∈ range d₁ := heq ▸ ⟨t - s₀, by simp [c₁]⟩
      rcases hz with ⟨s, hs⟩; exact ⟨t₀ + s, hs⟩
    · rintro ⟨t, rfl⟩
      have hz : d t ∈ range c₁ := heq.symm ▸ ⟨t - t₀, by simp [d₁]⟩
      rcases hz with ⟨s, hs⟩; exact ⟨s₀ + s, hs⟩
  obtain ⟨B_h, -, hdh_match⟩ := common_end_bdd_dh x₀ g h hg e hdisk c₁ d₁ _ _ hc₁_lift hd₁_lift
    hc₁0 a b a' b' zInf ε₁ ε₂ hε₁ hε₂ hez₁ hez₂
    (hca.comp (tendsto_atBot_add_const_left atBot s₀ tendsto_id))
    (hcb.comp (tendsto_atTop_add_const_left atTop s₀ tendsto_id))
    (hda'.comp (tendsto_atBot_add_const_left atBot t₀ tendsto_id))
    (hdb'.comp (tendsto_atTop_add_const_left atTop t₀ tendsto_id))
  exact false_of_bdd_dh_matching x₀ g h hg e hdisk c₁ d₁ _ _ ε₁ ε₂ B_h hε₁ hε₂
    hc₁_lift hd₁_lift hc₁0 hrange₁ hdh_match

end GrassmannianYangyang.Provider
