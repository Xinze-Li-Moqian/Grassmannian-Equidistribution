module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Jacobi.ParallelNormal
import GrassmannianYangyang.Library.Jacobi.ClosedGeodesics
import GrassmannianYangyang.Provider.Paper.PeriodicJacobi.NormalSliceFixed
import TauCeti.Geometry.Manifold.Riemannian.Basic
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Existence
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Reparametrization
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Smoothness
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Tangential
import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Uniqueness
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Metric
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Polarization

/-!
# Provider for `GE-S5-periodicJacobi`: Periodic normal Jacobi field from multiplier 1

Given a marked closed geodesic `γ` on a closed smooth surface `(M, g)` with Floquet multiplier `1`,
extracts a nonzero fixed normal initial-data pair `w₀` via `exists_fixed_normal_data` (Step 1),
builds a parallel unit normal frame `N` with holonomy sign `σ ∈ {-1, 1}` and a global normal
Jacobi field `J` along `c(t) = π(φ_t γ.point)` (Step 2), and projects `J` onto `N` to obtain the
smooth twisted-periodic scalar Jacobi solution `y(t) = ⟨J(t), N(t)⟩` (Step 3).
-/

@[expose] public noncomputable section

open Bundle CovariantDerivative Filter Module Set TauCeti TauCeti.Manifold
open ContMDiffRiemannianMetric
open scoped ContDiff Manifold Topology InnerProductSpace

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution
open GrassmannianYangyang.Library.Jacobi
open GrassmannianYangyang.Provider.PeriodicJacobi

section ScalarODE

/-- In a 2-dimensional real inner product space, any vector orthogonal to the first vector of an
orthonormal frame `(e₀, e₁)` is a scalar multiple of `e₁`. -/
private lemma eq_inner_smul_of_orthonormal_two {V : Type*} [NormedAddCommGroup V]
    [InnerProductSpace ℝ V] [FiniteDimensional ℝ V] (hdim : finrank ℝ V = 2)
    {e : Fin 2 → V} (he : Orthonormal ℝ e) {v : V} (hv : ⟪v, e 0⟫_ℝ = 0) :
    v = ⟪v, e 1⟫_ℝ • e 1 := by
  let b : OrthonormalBasis (Fin 2) ℝ V :=
    Basis.toOrthonormalBasis (basisOfOrthonormalOfCardEqFinrank he (by rw [Fintype.card_fin, hdim]))
      (by simpa using he)
  have hb : ∀ i, b i = e i := fun i ↦ by simp [b]
  have hsum := (b.sum_repr' v).symm
  rw [Fin.sum_univ_two, hb 0, hb 1] at hsum
  rw [real_inner_comm v (e 0), hv, zero_smul, zero_add, real_inner_comm v (e 1)] at hsum
  exact hsum

/-- A twice-differentiable function solving `y''(t) = -(K t * y t)` with `C^∞` coefficient `K`
is itself `C^∞`. -/
private lemma smooth_of_second_deriv_eq_neg_mul {K y : ℝ → ℝ} (hK : ContDiff ℝ ∞ K)
    (hy : Differentiable ℝ y) (hdy : Differentiable ℝ (deriv y))
    (heq : ∀ t : ℝ, deriv (deriv y) t = -(K t * y t)) : ContDiff ℝ ∞ y := by
  have hnat : ∀ n : ℕ, ContDiff ℝ (n : ℕ∞ω) y := by
    intro n
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      match n with
      | 0 => exact contDiff_zero.mpr hy.continuous
      | 1 => exact contDiff_one_iff_deriv.mpr ⟨hy, hdy.continuous⟩
      | k + 2 =>
        have hkk : ContDiff ℝ (k : ℕ∞ω) y := ih k (by omega)
        have hdd : ContDiff ℝ (k : ℕ∞ω) (deriv (deriv y)) := by
          have : deriv (deriv y) = fun t ↦ -(K t * y t) := funext heq
          rw [this]
          exact ((hK.of_le (by simp)).mul hkk).neg
        have hdy_c : ContDiff ℝ ((k + 1 : ℕ) : ℕ∞ω) (deriv y) :=
          (contDiff_succ_iff_deriv (n := (k : ℕ∞ω))).mpr ⟨hdy, by simp, by simpa using hdd⟩
        exact (contDiff_succ_iff_deriv (n := ((k + 1 : ℕ) : ℕ∞ω))).mpr
          ⟨hy, by simp, by simpa using hdy_c⟩
  exact contDiff_infty.mpr hnat

end ScalarODE

section TransportHelpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]

local notation "IB" => 𝓘(ℝ, B)

private lemma eqRec_eq_tangentSpaceCast {x y : M} (h : x = y) (v : TangentSpace IB x) :
    (h ▸ v : TangentSpace IB y) = tangentSpaceCast IB x y v := by
  subst h; rfl

private lemma eqRec_symm_eqRec {x y : M} (h : x = y) (v : TangentSpace IB y) :
    (h ▸ (h.symm ▸ v : TangentSpace IB x) : TangentSpace IB y) = v := by
  subst h; rfl

private lemma eqRec_zero {x y : M} (h : x = y) :
    (h ▸ (0 : TangentSpace IB x) : TangentSpace IB y) = 0 := by
  subst h; rfl

private lemma inner_eqRec [RiemannianBundle (fun z : M ↦ TangentSpace IB z)]
    {x y : M} (h : x = y) (u v : TangentSpace IB x) :
    inner ℝ (h ▸ u : TangentSpace IB y) (h ▸ v : TangentSpace IB y) = inner ℝ u v := by
  subst h; rfl

end TransportHelpers

section PeriodicJacobiHelpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
private lemma shifted_parallel_eq_zero [RiemannianBundle (fun x : M ↦ TangentSpace IB x)]
    [IsContMDiffRiemannianBundle IB 1 B (fun x : M ↦ TangentSpace IB x)]
    {c : ℝ → M} (hγ_on : IsGeodesicCurveOn IB c univ)
    {T : ℝ} (hc_per : ∀ t : ℝ, c (t + T) = c t)
    {N : ∀ t : ℝ, TangentSpace IB (c t)}
    (hN_smooth : ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ TotalSpace.mk' B (c t) (N t)))
    (hN_par : ∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c N t = 0) (t : ℝ) :
    alongCurve (leviCivitaConnection IB M) c (fun r ↦ (hc_per r) ▸ N (r + T)) t = 0 := by
  let Nsh : ∀ r : ℝ, TangentSpace IB (c r) := fun r ↦ (hc_per r) ▸ N (r + T)
  have hheq : ∀ r ∈ (univ : Set ℝ), HEq (Nsh r) (N (r + T)) :=
    fun r _ ↦ eqRec_heq (hc_per r) _
  have h1 := alongCurveWithin_congr_heq (leviCivitaConnection IB M) Nsh (s := univ)
    (Eventually.of_forall fun r ↦ (hc_per r).symm) (hc_per t).symm
    (Eventually.of_forall fun r ↦ hheq r (mem_univ r)) (hheq t (mem_univ t))
  have hφ : HasDerivWithinAt (fun r : ℝ ↦ r + T) 1 univ t :=
    ((hasDerivAt_id t).add_const T).hasDerivWithinAt
  have hsc : DifferentiableWithinAt ℝ (sectionCoord ℝ (F := B) c N (c (t + T))) univ (t + T) :=
    TauCeti.Manifold.differentiableWithinAt_sectionCoord c N
      ((hN_smooth.mdifferentiable (by simp) _).mdifferentiableWithinAt)
      (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) _)
  have h2 := alongCurveWithin_comp (leviCivitaConnection IB M) c N (fun r ↦ r + T)
    hφ.differentiableWithinAt (mapsTo_univ _ _)
    (hasDerivWithinAt_extChartAt_comp_curve (hasMFDerivWithinAt_curveVelocityWithin
      (hγ_on.mdifferentiableOn _ (mem_univ _)))).differentiableWithinAt hsc
  simp only [alongCurveWithin_univ, hN_par (t + T), smul_zero] at h2
  rw [← alongCurveWithin_univ]
  refine eq_of_heq (h1.trans ?_)
  change (leviCivitaConnection IB M).alongCurveWithin
    (c ∘ fun r ↦ r + T) (fun r ↦ N (r + T)) univ t ≍ (0 : TangentSpace IB (c t))
  rw [← alongCurveWithin_univ] at h2; rw [h2]
  exact (eqRec_heq (hc_per t) 0).symm.trans (heq_of_eq (eqRec_zero (hc_per t)))

/-- Parallel unit normal frame along a closed unit-speed surface geodesic `c`, together with its
holonomy sign `σ ∈ {-1, 1}` over one marked period `γ.period`. -/
private theorem parallel_normal_with_holonomy (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
    ∃ (σ : ℝ) (N : ∀ t : ℝ, TangentSpace IB (c t)),
      (σ = -1 ∨ σ = 1) ∧
      ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t : ℝ ↦ TotalSpace.mk' B (c t) (N t)) ∧
      (∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c N t = 0 ∧
        inner ℝ (N t) (curveVelocity IB c t) = 0 ∧ inner ℝ (N t) (N t) = 1) ∧
      (∀ t : ℝ, Orthonormal ℝ ![curveVelocity IB c t, N t]) ∧
      (∀ t : ℝ, ∃ ht : c (t + γ.period) = c t, (ht ▸ N (t + γ.period)) = σ • N t) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
  have hγ_on : IsGeodesicCurveOn IB c univ := (UnitTangent.geodesic γ.point).isGeodesicCurveOn
  have hγ : IsGeodesicCurve IB c := isGeodesicCurveOn_univ.mp hγ_on
  have hvel (t : ℝ) : ‖curveVelocity IB c t‖ = 1 := by
    have h := (geodesicFlow g t γ.point).property; rw [flow_is_velocity g] at h; exact h
  have hd : finrank ℝ B = 2 := Fact.out
  obtain ⟨P, hp, hpar, ho⟩ := parallel_tangent_frame hγ (hvel 0) hd
  let N : ∀ t : ℝ, TangentSpace IB (c t) := P 1
  have hN_smooth : ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t ↦ TotalSpace.mk' B (c t) (N t)) :=
    fun t ↦ (hpar 1 t).1
  have hN_orth (t : ℝ) : Orthonormal ℝ ![curveVelocity IB c t, N t] := by
    have heq : (![curveVelocity IB c t, N t] : Fin 2 → TangentSpace IB (c t)) =
        fun i ↦ P i t := by
      ext i; fin_cases i
      · exact (hp t).symm
      · rfl
    rw [heq]; exact ho t
  have hN_props (t : ℝ) : alongCurve (leviCivitaConnection IB M) c N t = 0 ∧
      inner ℝ (N t) (curveVelocity IB c t) = 0 ∧ inner ℝ (N t) (N t) = 1 := by
    have ho' := orthonormal_iff_ite.mp (hN_orth t)
    exact ⟨(hpar 1 t).2, by simpa using ho' 1 0, by simpa using ho' 1 1⟩
  have hper_flow (t : ℝ) :
      geodesicFlow g (t + γ.period) γ.point = geodesicFlow g t γ.point := by
    rw [(geodesicFlow g).map_add, γ.apply_period]
  have hc_per (t : ℝ) : c (t + γ.period) = c t := congrArg (baseProjection g) (hper_flow t)
  let Nsh : ∀ t : ℝ, TangentSpace IB (c t) := fun t ↦ (hc_per t) ▸ N (t + γ.period)
  have hvel_shift0 : (hc_per 0) ▸ curveVelocity IB c (0 + γ.period) = curveVelocity IB c 0 := by
    have h1 := congrArg Subtype.val (hper_flow 0)
    rw [flow_is_velocity g, flow_is_velocity g] at h1
    exact eq_of_heq ((eqRec_heq (hc_per 0) _).trans (TotalSpace.ext_iff.mp h1).2)
  have hNsh0_orth : inner ℝ (Nsh 0) (curveVelocity IB c 0) = 0 := by
    rw [← hvel_shift0, inner_eqRec]; exact (hN_props (0 + γ.period)).2.1
  have hNsh0_unit : inner ℝ (Nsh 0) (Nsh 0) = 1 := by
    rw [inner_eqRec]; exact (hN_props (0 + γ.period)).2.2
  let σ : ℝ := inner ℝ (Nsh 0) (N 0)
  have hNsh0_eq : Nsh 0 = σ • N 0 :=
    eq_inner_smul_of_orthonormal_two (by rw [TauCeti.finrank_tangentSpace, hd])
      (hN_orth 0) hNsh0_orth
  have hσ_sq : σ ^ 2 = 1 := by
    have h1 := hNsh0_unit
    rw [hNsh0_eq, inner_smul_left, inner_smul_right, (hN_props 0).2.2] at h1
    simp only [RCLike.conj_to_real] at h1; nlinarith
  have hNsh_lift : (fun t : ℝ ↦ TotalSpace.mk' B (c t) (Nsh t)) =
      fun t : ℝ ↦ TotalSpace.mk' B (c (t + γ.period)) (N (t + γ.period)) := by
    funext t; exact TotalSpace.ext (hc_per t).symm (eqRec_heq (hc_per t) _)
  have hNsh_md (t : ℝ) : MDifferentiableAt 𝓘(ℝ) (IB).tangent
      (fun r ↦ TotalSpace.mk' B (c r) (Nsh r)) t := by
    rw [hNsh_lift]
    exact (hN_smooth.comp (contDiff_id.add contDiff_const).contMDiff).mdifferentiable (by simp) t
  have hσN_md (t : ℝ) : MDifferentiableAt 𝓘(ℝ) (IB).tangent
      (fun r ↦ TotalSpace.mk' B (c r) (σ • N r)) t :=
    ((contMDiff_const (c := σ)).smul_totalSpace hN_smooth).mdifferentiable (by simp) t
  have hσN_par (t : ℝ) :
      alongCurve (leviCivitaConnection IB M) c (fun r ↦ σ • N r) t = 0 := by
    rw [← alongCurveWithin_univ, alongCurveWithin_const_smul, alongCurveWithin_univ,
      (hN_props t).1, smul_zero]
  have hNsh_eq (t : ℝ) : Nsh t = σ • N t :=
    (isMetricCompatible_leviCivitaConnection IB).eq_of_alongCurve_eq_zero_of_mdifferentiableAt
      (V := Nsh) (W := fun r ↦ σ • N r) isPreconnected_univ (fun r _ ↦ hNsh_md r)
      (fun r _ ↦ hσN_md r)
      (fun r _ ↦ shifted_parallel_eq_zero hγ_on hc_per hN_smooth (fun s ↦ (hN_props s).1) r)
      (fun r _ ↦ hσN_par r) (mem_univ 0) (mem_univ t) hNsh0_eq
  exact ⟨σ, N, (sq_eq_one_iff.mp hσ_sq).symm, hN_smooth, hN_props, hN_orth,
    fun t ↦ ⟨hc_per t, hNsh_eq t⟩⟩

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
private lemma scalarCurvature_div_two_smooth (g : SmoothMetric B M) {c : ℝ → M} :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    IsGeodesicCurveOn IB c univ → ContDiff ℝ ∞ (fun t : ℝ ↦ g.scalarCurvature (c t) / 2) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro hγ_on
  have hsc_md : ContMDiff IB 𝓘(ℝ) ∞ (fun x : M ↦ g.scalarCurvature x) := by
    simpa only [funext fun x ↦ (g.scalarCurvature_def x).symm] using
      (leviCivitaConnection IB M).contMDiff_scalarCurvature (n := (⊤ : ℕ∞))
  exact (contMDiff_iff_contDiff.mp
    (hsc_md.comp (isGeodesicCurveOn_univ.mp hγ_on).contMDiff_infty)).div_const 2

/-- Projecting a normal Jacobi field `J` along a unit-speed surface geodesic `c` onto a parallel
unit normal `N` yields a `C^∞` scalar function `y(t) = ⟨J(t), N(t)⟩` satisfying `J = yN`,
`DₜJ = y'N`, and `y'' + (scalarCurvature / 2) y = 0`. -/
private theorem normal_jacobi_scalar_projection (g : SmoothMetric B M) (γ : MarkedOrbit g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
    ∀ (N : ∀ t : ℝ, TangentSpace IB (c t)) (J : ∀ t : ℝ, TangentSpace IB (c t)),
      ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t : ℝ ↦ TotalSpace.mk' B (c t) (N t)) →
      (∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c N t = 0) →
      (∀ t : ℝ, Orthonormal ℝ ![curveVelocity IB c t, N t]) →
      IsJacobiFieldOn IB c J univ →
      inner ℝ (J 0) (curveVelocity IB c 0) = 0 →
      inner ℝ (alongCurve (leviCivitaConnection IB M) c J 0) (curveVelocity IB c 0) = 0 →
      let y : ℝ → ℝ := fun t ↦ inner ℝ (J t) (N t)
      (∀ t : ℝ, inner ℝ (curveVelocity IB c t) (J t) = 0) ∧
      (∀ t : ℝ, inner ℝ (curveVelocity IB c t)
        (alongCurve (leviCivitaConnection IB M) c J t) = 0) ∧
      (∀ t : ℝ, J t = y t • N t) ∧
      (∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c J t = deriv y t • N t) ∧
      ContDiff ℝ ∞ y ∧
      (∀ t : ℝ, deriv (deriv y) t + g.scalarCurvature (c t) / 2 * y t = 0) := by
  dsimp only
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro N J hN_sm hN_par hN_orth hJ hJ0_n hDJ0_n
  let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
  let y : ℝ → ℝ := fun t ↦ inner ℝ (J t) (N t)
  have hdim (t : ℝ) : finrank ℝ (TangentSpace IB (c t)) = 2 := by
    rw [TauCeti.finrank_tangentSpace, (Fact.out : finrank ℝ B = 2)]
  have hJn_all : ∀ t : ℝ, inner ℝ (J t) (curveVelocity IB c t) = 0 := by
    have h := (hJ.forall_inner_curveVelocityWithin_eq_zero_iff isPreconnected_univ (mem_univ 0)).mpr
      ⟨by simpa only [curveVelocityWithin_univ] using hJ0_n,
       by simpa only [alongCurveWithin_univ, curveVelocityWithin_univ] using hDJ0_n⟩
    intro t; simpa only [curveVelocityWithin_univ] using h t (mem_univ t)
  have hDJn_all (t : ℝ) :
      inner ℝ (alongCurve (leviCivitaConnection IB M) c J t) (curveVelocity IB c t) = 0 := by
    have h := (hJ.inner_alongCurveWithin_curveVelocityWithin_eq isPreconnected_univ
      (mem_univ 0) (mem_univ t)).symm
    simpa only [alongCurveWithin_univ, curveVelocityWithin_univ, hDJ0_n] using h
  have hJ_eq (t : ℝ) : J t = y t • N t :=
    eq_inner_smul_of_orthonormal_two (hdim t) (hN_orth t) (hJn_all t)
  have hmc := isMetricCompatible_leviCivitaConnection (I := IB) (M := M)
  have hN_par' (t : ℝ) : alongCurve (leviCivitaConnection IB M) c N t = 0 := hN_par t
  have hN_sc (t : ℝ) : DifferentiableAt ℝ (sectionCoord ℝ (F := B) c N (c t)) t :=
    (TauCeti.Manifold.differentiableWithinAt_sectionCoord c N
      ((hN_sm.mdifferentiable (by simp) t).mdifferentiableWithinAt)
      (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace IB) _)).differentiableAt univ_mem
  have hJ_sc (t : ℝ) : DifferentiableAt ℝ (sectionCoord ℝ (F := B) c J (c t)) t :=
    (hJ.differentiableWithinAt_sectionCoord (mem_univ t)).differentiableAt univ_mem
  have hDJ_fun : alongCurveWithin (leviCivitaConnection IB M) c J univ =
      alongCurve (leviCivitaConnection IB M) c J := funext fun r ↦ alongCurveWithin_univ _ _ _ r
  have hDJ_sc (t : ℝ) : DifferentiableAt ℝ
      (sectionCoord ℝ (F := B) c (alongCurve (leviCivitaConnection IB M) c J) (c t)) t := by
    rw [← hDJ_fun]
    exact (hJ.differentiableWithinAt_sectionCoord_alongCurveWithin (mem_univ t)).differentiableAt
      univ_mem
  have hc_md (t : ℝ) : MDifferentiableAt 𝓘(ℝ) IB c t :=
    (hJ.isGeodesicCurveOn.mdifferentiableOn t (mem_univ t)).mdifferentiableAt univ_mem
  have hdy_has (t : ℝ) :
      HasDerivAt y (inner ℝ (alongCurve (leviCivitaConnection IB M) c J t) (N t)) t := by
    simpa [y, hN_par' t] using hmc.hasDerivAt_inner_alongCurve (hc_md t) (hJ_sc t) (hN_sc t)
  have hdy_eq (t : ℝ) :
      deriv y t = inner ℝ (alongCurve (leviCivitaConnection IB M) c J t) (N t) :=
    (hdy_has t).deriv
  have hDJ_eq (t : ℝ) : alongCurve (leviCivitaConnection IB M) c J t = deriv y t • N t := by
    rw [hdy_eq t]; exact eq_inner_smul_of_orthonormal_two (hdim t) (hN_orth t) (hDJn_all t)
  have hddy_has (t : ℝ) : HasDerivAt (deriv y) (-(g.scalarCurvature (c t) / 2 * y t)) t := by
    have h1 := hmc.hasDerivAt_inner_alongCurve (hc_md t) (hDJ_sc t) (hN_sc t)
    simp only [hN_par' t, inner_zero_right, add_zero] at h1
    have h1' := h1.congr_of_eventuallyEq (Eventually.of_forall hdy_eq)
    have hjac := hJ.alongCurveWithin_alongCurveWithin_eq (mem_univ t)
    simp only [alongCurveWithin_univ, curveVelocityWithin_univ] at hjac
    have hjac' : alongCurve (leviCivitaConnection IB M) c
        (alongCurve (leviCivitaConnection IB M) c J) t =
        -(leviCivitaConnection IB M).curvatureTensor (c t) (J t)
          (curveVelocity IB c t) (curveVelocity IB c t) := by rw [← hDJ_fun]; exact hjac
    have hcurv := (leviCivitaConnection IB M).curvatureTensor_eq_scalarCurvature_div_two_smul
      hmc (hdim t) (J t) (curveVelocity IB c t) (curveVelocity IB c t)
    have ho' := orthonormal_iff_ite.mp (hN_orth t)
    have hcv1 : inner ℝ (curveVelocity IB c t) (curveVelocity IB c t) = 1 := by
      simpa using ho' 0 0
    have hN1 : inner ℝ (N t) (N t) = 1 := by simpa using ho' 1 1
    have hval : inner ℝ (alongCurve (leviCivitaConnection IB M) c
        (alongCurve (leviCivitaConnection IB M) c J) t) (N t) =
        -(g.scalarCurvature (c t) / 2 * y t) := by
      rw [hjac', inner_neg_left, hcurv, hcv1, hJn_all t, zero_smul, sub_zero, one_smul,
        inner_smul_left, hJ_eq t, inner_smul_left, hN1, mul_one, g.scalarCurvature_def]; simp
    rwa [hval] at h1'
  have hy_sm : ContDiff ℝ ∞ y := smooth_of_second_deriv_eq_neg_mul
    (scalarCurvature_div_two_smooth g hJ.isGeodesicCurveOn)
    (fun t ↦ (hdy_has t).differentiableAt) (fun t ↦ (hddy_has t).differentiableAt)
    (fun t ↦ (hddy_has t).deriv)
  exact ⟨fun t ↦ by rw [real_inner_comm]; exact hJn_all t,
    fun t ↦ by rw [real_inner_comm]; exact hDJn_all t, hJ_eq, hDJ_eq, hy_sm,
    fun t ↦ by rw [(hddy_has t).deriv]; ring⟩

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] in
private lemma jacobi_period_eq_of_return {c : ℝ → M} {T : ℝ} {p : M}
    [RiemannianBundle (fun x : M ↦ TangentSpace IB x)]
    [IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x)]
    {J : ∀ t : ℝ, TangentSpace IB (c t)} (hJ : IsJacobiFieldOn IB c J univ)
    (hc_per : ∀ t : ℝ, c (t + T) = c t) (h0 : c 0 = p) (ha : c T = p)
    (hJ_ret : (ha ▸ J T : TangentSpace IB p) = h0 ▸ J 0)
    (hDJ_ret : (ha ▸ alongCurve (leviCivitaConnection IB M) c J T : TangentSpace IB p) =
      h0 ▸ alongCurve (leviCivitaConnection IB M) c J 0)
    (t : ℝ) : (hc_per t) ▸ J (t + T) = J t := by
  have hc_per_1 (r : ℝ) : c (1 * r + T) = c r := by rw [one_mul]; exact hc_per r
  have hJsh : IsJacobiFieldOn IB c
      (fun r ↦ tangentSpaceCast IB (c (1 * r + T)) (c r) (J (1 * r + T))) univ :=
    hJ.comp_affine_of_eqOn 1 T uniqueDiffOn_univ (mapsTo_univ _ _) (fun r _ ↦ (hc_per_1 r).symm)
  have hJsh0 : tangentSpaceCast IB (c (1 * 0 + T)) (c 0) (J (1 * 0 + T)) = J 0 := by
    have h2 : HEq (J (1 * 0 + T)) (J 0) := by
      rw [mul_zero, zero_add]
      exact (eqRec_heq ha (J T)).symm.trans ((heq_of_eq hJ_ret).trans (eqRec_heq h0 (J 0)))
    exact eq_of_heq ((TauCeti.heq_tangentSpaceCast (hc_per_1 0) _).trans h2)
  have hDJsh0 : alongCurveWithin (leviCivitaConnection IB M) c
      (fun r ↦ tangentSpaceCast IB (c (1 * r + T)) (c r) (J (1 * r + T))) univ 0 =
      alongCurveWithin (leviCivitaConnection IB M) c J univ 0 := by
    rw [hJ.alongCurveWithin_comp_affine_of_eqOn 1 T uniqueDiffWithinAt_univ
      (mapsTo_univ _ _) (fun r _ ↦ (hc_per_1 r).symm) (mem_univ 0),
      one_smul, alongCurveWithin_univ, alongCurveWithin_univ]
    have h2 : HEq (alongCurve (leviCivitaConnection IB M) c J (1 * 0 + T))
        (alongCurve (leviCivitaConnection IB M) c J 0) := by
      rw [mul_zero, zero_add]
      exact (eqRec_heq ha _).symm.trans ((heq_of_eq hDJ_ret).trans (eqRec_heq h0 _))
    exact eq_of_heq ((TauCeti.heq_tangentSpaceCast (hc_per_1 0) _).trans h2)
  have h := hJsh.eq_of_eq_of_alongCurveWithin_eq hJ isPreconnected_univ (mem_univ 0)
    hJsh0 hDJsh0 (mem_univ t)
  have h1m : (1 : ℝ) * t + T = t + T := by ring
  exact eq_of_heq <| (eqRec_heq (hc_per t) _).trans <| by
    rw [← h1m]
    exact (TauCeti.heq_tangentSpaceCast (hc_per_1 t) _).symm.trans (heq_of_eq h)

end PeriodicJacobiHelpers

/-! ### Main provider theorem -/

/-- Provider proof for `GE-S5-periodicJacobi` (`GrassmannianYangyang.periodicJacobi`). -/
theorem periodicJacobi
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (γ : MarkedOrbit g)
    (h : g.HasMultiplier γ.point γ.period 1) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
    ∃ (σ : ℝ) (N : ∀ t : ℝ, TangentSpace 𝓘(ℝ, B) (c t)) (y : ℝ → ℝ),
      (σ = -1 ∨ σ = 1) ∧
      ContMDiff 𝓘(ℝ) (𝓘(ℝ, B)).tangent ∞ (fun t : ℝ ↦ TotalSpace.mk' B (c t) (N t)) ∧
      (∀ t : ℝ, alongCurve (leviCivitaConnection 𝓘(ℝ, B) M) c N t = 0 ∧
        inner ℝ (N t) (curveVelocity 𝓘(ℝ, B) c t) = 0 ∧ inner ℝ (N t) (N t) = 1) ∧
      (∀ t : ℝ, ∃ ht : c (t + γ.period) = c t, (ht ▸ N (t + γ.period)) = σ • N t) ∧
      ContDiff ℝ ∞ y ∧
      (∀ t : ℝ, y (t + γ.period) = σ * y t) ∧
      (y 0, deriv y 0) ≠ (0, 0) ∧
      (∀ t : ℝ, deriv y (t + γ.period) = σ * deriv y t) ∧
      ∀ t : ℝ, deriv (deriv y) t + g.scalarCurvature (c t) / 2 * y t = 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
  obtain ⟨w₀, hw₀_ne, hfix_jac⟩ := exists_fixed_normal_data g γ h
  obtain ⟨σ, N, hσ_pm, hN_sm, hN_props, hN_orth, hN_hol⟩ := parallel_normal_with_holonomy g γ
  have hγ_on : IsGeodesicCurveOn 𝓘(ℝ, B) c univ :=
    (UnitTangent.geodesic γ.point).isGeodesicCurveOn
  have h0 : c 0 = γ.point.val.proj := by
    change (g.flow 0 γ.point).val.proj = γ.point.val.proj; rw [Flow.map_zero_apply]
  have ha : c γ.period = γ.point.val.proj := by
    change (g.flow γ.period γ.point).val.proj = γ.point.val.proj; rw [γ.apply_period]
  obtain ⟨J, hJ, hJ0, hDJ0_w⟩ := hγ_on.exists_isJacobiFieldOn isPreconnected_univ (mem_univ 0)
    (h0.symm ▸ w₀.1.val) (h0.symm ▸ w₀.2.val)
  have hDJ0 : alongCurve (leviCivitaConnection 𝓘(ℝ, B) M) c J 0 = h0.symm ▸ w₀.2.val := by
    simpa only [alongCurveWithin_univ] using hDJ0_w
  have hvel0 : h0 ▸ curveVelocity 𝓘(ℝ, B) c 0 = γ.point.val.snd := by
    have h1 := flow_is_velocity g γ.point 0; rw [Flow.map_zero_apply] at h1
    exact eq_of_heq ((eqRec_heq h0 _).trans (TotalSpace.ext_iff.mp h1.symm).2)
  have hvela : ha ▸ curveVelocity 𝓘(ℝ, B) c γ.period = γ.point.val.snd := by
    have h1 := flow_is_velocity g γ.point γ.period; rw [γ.apply_period] at h1
    exact eq_of_heq ((eqRec_heq ha _).trans (TotalSpace.ext_iff.mp h1.symm).2)
  have hJ0_cast : h0 ▸ J 0 = w₀.1.val := by rw [hJ0, eqRec_symm_eqRec]
  have hDJ0_cast : h0 ▸ alongCurve (leviCivitaConnection 𝓘(ℝ, B) M) c J 0 = w₀.2.val := by
    rw [hDJ0, eqRec_symm_eqRec]
  have hJ0_orth : inner ℝ (J 0) (curveVelocity 𝓘(ℝ, B) c 0) = 0 := by
    rw [← inner_eqRec h0, hJ0_cast, hvel0, real_inner_comm]
    exact Submodule.mem_orthogonal_singleton_iff_inner_right.mp w₀.1.property
  have hDJ0_orth : inner ℝ (alongCurve (leviCivitaConnection 𝓘(ℝ, B) M) c J 0)
      (curveVelocity 𝓘(ℝ, B) c 0) = 0 := by
    rw [← inner_eqRec h0, hDJ0_cast, hvel0, real_inner_comm]
    exact Submodule.mem_orthogonal_singleton_iff_inner_right.mp w₀.2.property
  obtain ⟨hJn, hDJn, hJ_eq, hDJ_eq, hy_sm, hode⟩ :=
    normal_jacobi_scalar_projection g γ N J hN_sm (fun t ↦ (hN_props t).1) hN_orth hJ
      hJ0_orth hDJ0_orth
  let y : ℝ → ℝ := fun t ↦ inner ℝ (J t) (N t)
  let Nθ :=
    ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace 𝓘(ℝ, B) γ.point.val.proj)))ᗮ ×
    ↥(Submodule.span ℝ ({γ.point.val.snd} : Set (TangentSpace 𝓘(ℝ, B) γ.point.val.proj)))ᗮ
  let wₐ : Nθ :=
    (⟨ha ▸ J γ.period, Submodule.mem_orthogonal_singleton_iff_inner_right.mpr <| by
        rw [← hvela, inner_eqRec]; exact hJn γ.period⟩,
     ⟨ha ▸ alongCurve (leviCivitaConnection 𝓘(ℝ, B) M) c J γ.period,
      Submodule.mem_orthogonal_singleton_iff_inner_right.mpr <| by
        rw [← hvela, inner_eqRec]; exact hDJn γ.period⟩)
  have hw_eq : w₀ = wₐ := hfix_jac J hJ hJn wₐ h0 ha hJ0_cast hDJ0_cast rfl rfl
  have hc_per (t : ℝ) : c (t + γ.period) = c t :=
    congrArg (baseProjection g) (by rw [(geodesicFlow g).map_add, γ.apply_period])
  have hJ_per (t : ℝ) : (hc_per t) ▸ J (t + γ.period) = J t :=
    jacobi_period_eq_of_return hJ hc_per h0 ha
      (by rw [hJ0_cast]; exact (congrArg (fun z ↦ z.1.val) hw_eq).symm)
      (by rw [hDJ0_cast]; exact (congrArg (fun z ↦ z.2.val) hw_eq).symm) t
  have hy_per (t : ℝ) : y (t + γ.period) = σ * y t := by
    obtain ⟨ht, hNt⟩ := hN_hol t
    let vN : TangentSpace 𝓘(ℝ, B) (c (t + γ.period)) := N (t + γ.period)
    have hNt' : ((hc_per t) ▸ vN : TangentSpace 𝓘(ℝ, B) (c t)) =
        σ • (N t : TangentSpace 𝓘(ℝ, B) (c t)) :=
      eq_of_heq ((eqRec_heq (hc_per t) vN).trans ((eqRec_heq ht _).symm.trans (heq_of_eq hNt)))
    change inner ℝ (J (t + γ.period)) vN = σ * inner ℝ (J t) (N t)
    rw [← inner_eqRec (hc_per t), hJ_per t, hNt', inner_smul_right]
  have hdy_per (t : ℝ) : deriv y (t + γ.period) = σ * deriv y t := by
    have hd := (hy_sm.differentiable (by simp) (t + γ.period)).hasDerivAt
    have h1 := hd.comp t ((hasDerivAt_id t).add_const γ.period)
    simp only [Function.comp_def, id_eq, mul_one] at h1
    have h2 := ((hy_sm.differentiable (by simp) t).hasDerivAt).const_mul σ
    exact (h1.congr_of_eventuallyEq (Eventually.of_forall fun r ↦ (hy_per r).symm)).unique h2
  have hinit_ne : (y 0, deriv y 0) ≠ (0, 0) := by
    intro h00; apply hw₀_ne
    refine Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)
    · rw [← hJ0_cast, hJ_eq 0,
        show (fun t ↦ inner ℝ (J t) (N t)) 0 = 0 from congrArg Prod.fst h00,
        zero_smul, eqRec_zero]; rfl
    · rw [← hDJ0_cast, hDJ_eq 0,
        show deriv (fun t ↦ inner ℝ (J t) (N t)) 0 = 0 from congrArg Prod.snd h00,
        zero_smul, eqRec_zero]; rfl
  exact ⟨σ, N, y, hσ_pm, hN_sm, hN_props, hN_hol, hy_sm, hy_per, hinit_ne, hdy_per, hode⟩

end GrassmannianYangyang.Provider
