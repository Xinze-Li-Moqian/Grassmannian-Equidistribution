module

public import GrassmannianYangyang.Provider.Paper.StripQuotient.CoverMetric
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.FirstVariation
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Gauss.Polar.Basic
public import Mathlib.Analysis.Convex.Deriv
public import Mathlib.Analysis.Calculus.ContDiff.Deriv
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts

/-!
# Convexity of distance, radial contraction, and Busemann functions without focal points (Step 2A)

Step 2A of `GE-S6-quotient` on the universal cover `(UniversalCover x₀, p^* g)`:

* `busemann`: the Busemann function `B_c(x) = lim_{T → ∞} (dist x (c T) - T)` of a unit-speed
  minimizing geodesic `c`, with its convergence (`tendsto_busemann`), 1-Lipschitzness
  (`busemann_lipschitz`), normalization (`busemann_self`), and isometry naturality.
* `polarJacobian_smul_right`, `polarJacobian_deriv_nonneg`, `polarJacobian_mono`: homogeneity and
  monotonicity of the polar Jacobian under the no-focal-points hypothesis.
* `convexOn_dist_geodesic`: for any point `x` and unit-speed geodesic `γ`, `u ↦ dist x (γ u)` is
  convex on `ℝ`.
* `radialContract` and `dist_radialContract_le`: moving points toward a center `x` by distance
  `s ≥ 0` (stopping at `x`) is 1-Lipschitz.
* `hasDerivAt_dist_along_curve`: directional derivative of `t ↦ dist (α t) q` along a curve `α`.
* `dist_le_dist_zero_of_stable`: if `b` is a unit-speed geodesic with `B_c (b u) = -u` for all
  `u : ℝ`, then `dist (b s) (c s) ≤ dist (b 0) (c 0)` for all `s ≥ 0`.
-/

public noncomputable section

open Bundle CovariantDerivative Filter Manifold MeasureTheory Metric Module Set
open TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal InnerProductSpace Manifold TauCeti TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.StripQuotient

section BusemannBasic

variable {X : Type*} [MetricSpace X]

/-- The Busemann function `B_c(x) = lim_{T → ∞} (dist x (c T) - T)`. -/
def busemann (c : ℝ → X) (x : X) : ℝ :=
  limUnder atTop (fun T : ℝ ↦ dist x (c T) - T)

/-- For a minimizing unit-speed geodesic `c`, `T ↦ dist x (c T) - T` is antitone. -/
theorem antitone_dist_sub_of_isometry {c : ℝ → X} (hc : ∀ s t : ℝ, dist (c s) (c t) = |s - t|)
    (x : X) : Antitone (fun T : ℝ ↦ dist x (c T) - T) := by
  intro T₁ T₂ hle
  have htri : dist x (c T₂) ≤ dist x (c T₁) + dist (c T₁) (c T₂) := dist_triangle _ _ _
  have h12 : dist (c T₁) (c T₂) = T₂ - T₁ := by
    rw [hc, abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr hle)]
  linarith

/-- For a minimizing unit-speed geodesic `c`, `T ↦ dist x (c T) - T` is bounded below. -/
theorem bddBelow_dist_sub_of_isometry {c : ℝ → X} (hc : ∀ s t : ℝ, dist (c s) (c t) = |s - t|)
    (x : X) : BddBelow (range (fun T : ℝ ↦ dist x (c T) - T)) := by
  refine ⟨-dist x (c 0), ?_⟩
  rintro _ ⟨T, rfl⟩
  by_cases hT : 0 ≤ T
  · have htri : dist (c 0) (c T) ≤ dist (c 0) x + dist x (c T) := dist_triangle _ _ _
    have h0T : dist (c 0) (c T) = T := by
      rw [hc, zero_sub, abs_neg, abs_of_nonneg hT]
    rw [dist_comm (c 0) x] at htri
    linarith
  · push Not at hT
    have htri : dist x (c 0) ≤ dist x (c T) + dist (c T) (c 0) := dist_triangle _ _ _
    have hT0 : dist (c T) (c 0) = -T := by
      rw [hc, sub_zero, abs_of_neg hT]
    dsimp only
    linarith [dist_nonneg (x := x) (y := c T), dist_nonneg (x := x) (y := c 0)]

/-- Convergence of `dist x (c T) - T` to `busemann c x` as `T → ∞`. -/
theorem tendsto_busemann {c : ℝ → X} (hc : ∀ s t : ℝ, dist (c s) (c t) = |s - t|) (x : X) :
    Tendsto (fun T : ℝ ↦ dist x (c T) - T) atTop (𝓝 (busemann c x)) := by
  have ht := tendsto_atTop_ciInf (antitone_dist_sub_of_isometry hc x)
    (bddBelow_dist_sub_of_isometry hc x)
  simpa only [busemann, ht.limUnder_eq] using ht

/-- Uniqueness of the Busemann limit value. -/
theorem busemann_eq_of_tendsto {c : ℝ → X} {x : X} {L : ℝ}
    (h : Tendsto (fun T : ℝ ↦ dist x (c T) - T) atTop (𝓝 L)) : busemann c x = L :=
  h.limUnder_eq

/-- Every Busemann function is 1-Lipschitz. -/
theorem busemann_lipschitz {c : ℝ → X} (hc : ∀ s t : ℝ, dist (c s) (c t) = |s - t|) (x y : X) :
    |busemann c x - busemann c y| ≤ dist x y := by
  have hsub := (tendsto_busemann hc x).sub (tendsto_busemann hc y)
  have habs := hsub.abs
  refine le_of_tendsto habs (Eventually.of_forall fun T ↦ ?_)
  have heq : (dist x (c T) - T) - (dist y (c T) - T) = dist x (c T) - dist y (c T) := by ring
  rw [heq]
  exact abs_dist_sub_le x y (c T)

/-- Every Busemann function is continuous. -/
theorem continuous_busemann {c : ℝ → X} (hc : ∀ s t : ℝ, dist (c s) (c t) = |s - t|) :
    Continuous (busemann c) :=
  LipschitzWith.continuous (LipschitzWith.of_dist_le_mul (K := 1) fun x y ↦ by
    simpa only [NNReal.coe_one, one_mul, Real.dist_eq] using busemann_lipschitz hc x y)

/-- Normalization of a Busemann function along its own geodesic: `B_c (c u) = -u`. -/
theorem busemann_self {c : ℝ → X} (hc : ∀ s t : ℝ, dist (c s) (c t) = |s - t|) (u : ℝ) :
    busemann c (c u) = -u := by
  apply busemann_eq_of_tendsto
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop u] with T hT
  rw [hc, abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr hT)]
  ring

/-- Naturality of Busemann functions under distance-preserving maps. -/
theorem busemann_comp_isometry {c : ℝ → X} {h : X → X}
    (hh : ∀ x y : X, dist (h x) (h y) = dist x y) (x : X) :
    busemann (h ∘ c) (h x) = busemann c x := by
  simp only [busemann, Function.comp_apply, hh]

end BusemannBasic

section SurfaceCoverGeometry

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

omit [Fact (finrank ℝ B = 2)] in
/-- `polarJacobian` is positively homogeneous in its angular vector `w`. -/
theorem polarJacobian_smul_right {N : Type*} [TopologicalSpace N] [ChartedSpace B N]
    [T2Space N] [IsManifold IB ∞ N] [RiemannianBundle (fun x : N ↦ TangentSpace IB x)]
    [IsContMDiffRiemannianBundle IB ∞ B (fun x : N ↦ TangentSpace IB x)]
    (x : N) (v w : TangentSpace IB x) (c r : ℝ) :
    polarJacobian (I := IB) x v (c • w) r = |c| * polarJacobian (I := IB) x v w r := by
  rw [polarJacobian_eq_norm, polarJacobian_eq_norm]
  let L : TangentSpace IB x →L[ℝ] TangentSpace IB (riemannianExp IB N x (r • v)) :=
    mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB N x) (r • v)
  have h1 : r • (c • w) = c • (r • w) := smul_comm r c w
  change ‖L (r • (c • w))‖ = |c| * ‖L (r • w)‖
  rw [h1, L.map_smul, norm_smul, Real.norm_eq_abs]

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- For any orthogonal `w ⊥ v` (possibly zero), `r ↦ polarJacobian x v w r` is nondecreasing
with nonnegative derivative on `(0, ∞)`. -/
theorem polarJacobian_deriv_nonneg (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (x : UniversalCover x₀) (v w : TangentSpace IB x), ‖v‖ = 1 → ⟪v, w⟫_ℝ = 0 →
      ∀ r : ℝ, 0 < r → 0 ≤ deriv (polarJacobian (I := IB) x v w) r := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro x v w hv hvw r hr
  by_cases hw : w = 0
  · subst hw
    have hz : polarJacobian (I := IB) x v 0 = fun _ ↦ 0 := by
      ext t
      rw [polarJacobian_eq_norm]
      let L : TangentSpace IB x →L[ℝ]
          TangentSpace IB (riemannianExp IB (UniversalCover x₀) x (t • v)) :=
        mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB (UniversalCover x₀) x) (t • v)
      change ‖L (t • 0)‖ = 0
      rw [smul_zero, L.map_zero, norm_zero]
    rw [hz, deriv_const]
  · set u : TangentSpace IB x := ‖w‖⁻¹ • w
    have hu_norm : ‖u‖ = 1 := by
      simp only [u, norm_smul, norm_inv, norm_norm]
      exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr hw)
    have hvu : ⟪v, u⟫_ℝ = 0 := by simp only [u, real_inner_smul_right, hvw, mul_zero]
    have hscale :
        polarJacobian (I := IB) x v w = fun t ↦ ‖w‖ * polarJacobian (I := IB) x v u t := by
      ext t
      have hw' : w = ‖w‖ • u := (smul_inv_smul₀ (norm_ne_zero_iff.mpr hw) w).symm
      conv_lhs => rw [hw']
      rw [polarJacobian_smul_right, abs_of_nonneg (norm_nonneg w)]
    rw [hscale, deriv_const_mul_field']
    exact mul_nonneg (norm_nonneg w)
      (polarJacobian_pos_and_deriv_pos g x₀ hf x v u hv hu_norm hvu r hr).2.le

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Monotonicity of `polarJacobian` on `[0, ∞)` for any orthogonal `w ⊥ v`. -/
theorem polarJacobian_mono (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (x : UniversalCover x₀) (v w : TangentSpace IB x), ‖v‖ = 1 → ⟪v, w⟫_ℝ = 0 →
      ∀ r₁ r₂ : ℝ, 0 ≤ r₁ → r₁ ≤ r₂ →
        polarJacobian (I := IB) x v w r₁ ≤ polarJacobian (I := IB) x v w r₂ := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro x v w hv hvw r₁ r₂ hr₁ hle
  rcases eq_or_lt_of_le hr₁ with rfl | hr₁_pos
  · rw [polarJacobian_zero]; exact polarJacobian_nonneg _ _ _ _
  have hN := (isNormalDomain_univ_universalCover g x₀ hf x).2
  have hC : ContDiffOn ℝ ∞ (polarJacobian (I := IB) x v w) (Ioi 0) := by
    simpa only [mem_univ, and_true, Ioi_def] using hN.contDiffOn_polarJacobian (v := v) (w := w)
  exact monotoneOn_of_deriv_nonneg (convex_Ioi 0)
    hC.continuousOn
    (fun t ht ↦ ((hC.contDiffAt (isOpen_Ioi.mem_nhds (interior_subset ht))).differentiableAt
      (by simp)).differentiableWithinAt)
    (fun t ht ↦ polarJacobian_deriv_nonneg g x₀ hf x v w hv hvw t
      (by simpa using interior_subset ht))
    hr₁_pos (hr₁_pos.trans_le hle) hle

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem radial_variation_polar_speed (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (x : UniversalCover x₀) {r φ : ℝ → ℝ}
    {e : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ℝ → TangentSpace IB x}
    (hr_Cinf : ContDiff ℝ ∞ r) (hφ_Cinf : ContDiff ℝ ∞ φ)
    (he_Cinf : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ContDiff ℝ ∞ e)
    (he_norm : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ∀ u, ‖e u‖ = 1)
    (he_orth : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ∀ u, ⟪e u, deriv e u⟫_ℝ = 0) (s u : ℝ) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    ‖curveVelocity IB
      (fun t ↦ riemannianExp IB (UniversalCover x₀) x ((r t + s * φ t) • e t)) u‖ ^ 2 =
      (deriv r u + s * deriv φ u) ^ 2 +
        polarJacobian (I := IB) x (e u) (deriv e u) (r u + s * φ u) ^ 2 := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have hN := (isNormalDomain_univ_universalCover g x₀ hf x).2
  have hρu : HasDerivAt (fun t ↦ r t + s * φ t) (deriv r u + s * deriv φ u) u :=
    (hr_Cinf.differentiable (by simp) u).hasDerivAt.add
      ((hφ_Cinf.differentiable (by simp) u).hasDerivAt.const_mul s)
  have hvu : HasDerivAt (fun t ↦ (r t + s * φ t) • e t)
      ((deriv r u + s * deriv φ u) • e u + (r u + s * φ u) • deriv e u) u :=
    (hρu.smul (he_Cinf.differentiable (by simp) u).hasDerivAt).congr_deriv (add_comm _ _)
  have hvel := curveVelocity_riemannianExp_comp hvu (hN.subset_expDomain (mem_univ _))
  have hpol := inner_mfderiv_riemannianExp_polar (I := IB) (p := x) (r := r u + s * φ u)
    (v := e u) (w := deriv e u) (hN.subset_expDomain (mem_univ _)) (he_norm u) (he_orth u)
    (deriv r u + s * deriv φ u) 1 (deriv r u + s * deriv φ u) 1
  simp only [one_smul, mul_one] at hpol
  change ‖curveVelocity IB
    (riemannianExp IB (UniversalCover x₀) x ∘ fun t ↦ (r t + s * φ t) • e t) u‖ ^ 2 = _
  rw [← real_inner_self_eq_norm_sq, hvel, hpol]; ring

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem radial_variation_fderiv_formula (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (x : UniversalCover x₀) {r φ : ℝ → ℝ}
    {e : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ℝ → TangentSpace IB x}
    (hr_pos : ∀ u, 0 < r u) (hr_Cinf : ContDiff ℝ ∞ r) (hφ_Cinf : ContDiff ℝ ∞ φ)
    (he_Cinf : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ContDiff ℝ ∞ e)
    (he_norm : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ∀ u, ‖e u‖ = 1)
    (he_orth : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ∀ u, ⟪e u, deriv e u⟫_ℝ = 0)
    {a b : ℝ} (hab : a < b) (hφ_a : φ a = 0) (hφ_b : φ b = 0)
    (hγ_geo : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      IsGeodesicCurve IB (fun u ↦ riemannianExp IB (UniversalCover x₀) x (r u • e u))) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    let F : ℝ → ℝ → UniversalCover x₀ :=
      fun s u ↦ riemannianExp IB (UniversalCover x₀) x ((r u + s * φ u) • e u)
    let G : ℝ × ℝ → ℝ := fun z ↦ ‖curveVelocity IB (F z.1) z.2‖ ^ 2
    IntervalIntegrable (fun u ↦ fderiv ℝ G (0, u) (1, 0)) volume a b ∧
    (∫ u in a..b, fderiv ℝ G (0, u) (1, 0) = 0) ∧
    ∀ u ∈ Icc a b, fderiv ℝ G (0, u) (1, 0) =
      2 * deriv r u * deriv φ u +
      2 * polarJacobian (I := IB) x (e u) (deriv e u) (r u) *
        deriv (polarJacobian (I := IB) x (e u) (deriv e u)) (r u) * φ u := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  intro F G
  have hN := (isNormalDomain_univ_universalCover g x₀ hf x).2
  let ρ : ℝ × ℝ → ℝ := fun z ↦ r z.2 + z.1 * φ z.2
  have hF0 : F 0 = fun u ↦ riemannianExp IB (UniversalCover x₀) x (r u • e u) :=
    funext fun u ↦ by simp only [F, zero_mul, add_zero]
  have hF_Cinf : ContMDiff 𝓘(ℝ, ℝ × ℝ) IB ∞ (fun z : ℝ × ℝ ↦ F z.1 z.2) := by
    have hexp_Cinf : ContMDiff 𝓘(ℝ, TangentSpace IB x) IB ∞
        (riemannianExp IB (UniversalCover x₀) x) :=
      contMDiffOn_univ.mp ((contMDiffOn_riemannianExp (I := IB) x).mono hN.subset_expDomain)
    have hρ_Cinf : ContDiff ℝ ∞ ρ :=
      (hr_Cinf.comp contDiff_snd).add (contDiff_fst.mul (hφ_Cinf.comp contDiff_snd))
    exact hexp_Cinf.comp (hρ_Cinf.smul (he_Cinf.comp contDiff_snd)).contMDiff
  have hE0 : HasDerivAt (fun s ↦ energy IB (F s) a b) 0 0 := by
    have hfv := TauCeti.Manifold.hasDerivAt_energy (I := IB) (F := F) (a := a) (b := b)
      (fun t _ ↦ (hF_Cinf.contMDiffAt).of_le (by simp))
    have hVa : variationField IB F a = 0 :=
      TauCeti.Manifold.variationField_eq_zero
        (Eventually.of_forall fun s ↦ by simp only [F, hφ_a, mul_zero])
    have hVb : variationField IB F b = 0 :=
      TauCeti.Manifold.variationField_eq_zero
        (Eventually.of_forall fun s ↦ by simp only [F, hφ_b, mul_zero])
    have hacc : ∫ t in a..b, inner ℝ (variationField IB F t)
        (acceleration (leviCivitaConnection IB (UniversalCover x₀)) (F 0) t) = 0 := by
      rw [hF0]
      exact (isGeodesicCurveOn_univ.mpr hγ_geo).integral_inner_acceleration_eq_zero
        (subset_univ _) (variationField IB F)
    simpa only [hVa, hVb, inner_zero_left, sub_self, hacc, sub_zero] using hfv
  obtain ⟨U, V, hUo, hVo, h0U, hV, -, hGC1⟩ :=
    TauCeti.Manifold.exists_isOpen_prod_contDiffOn_norm_sq_curveVelocity (I := IB) (m := 1) (n := 2)
      (by norm_num) (by simp) (a := a) (b := b) (fun t _ ↦ (hF_Cinf.contMDiffAt).of_le (by simp))
  obtain ⟨_, hGint⟩ := TauCeti.hasDerivAt_intervalIntegral_of_contDiffOn (hUo.prod hVo) hGC1
    (prod_mono (singleton_subset_iff.mpr h0U) hV)
  have hE_eq : (fun s ↦ energy IB (F s) a b) = fun s ↦ (∫ t in a..b, G (s, t)) / 2 :=
    funext fun s ↦ energy_def (I := IB) (F s) a b
  refine ⟨?_, ?_, fun u hu ↦ ?_⟩
  · refine ContinuousOn.intervalIntegrable ?_
    exact (((hGC1.continuousOn_fderiv_of_isOpen (hUo.prod hVo) le_rfl).comp
      (continuous_const.prodMk continuous_id).continuousOn fun u hu ↦ ⟨h0U, hu⟩).clm_apply
      continuousOn_const).mono hV
  · linarith [(hGint.div_const 2).unique (hE_eq ▸ hE0)]
  · have hGs : HasDerivAt (fun s ↦ G (s, u)) (fderiv ℝ G (0, u) (1, 0)) 0 := by
      have hG0 : HasFDerivAt G (fderiv ℝ G (0, u)) (0, u) :=
        ((hGC1.differentiableOn one_ne_zero (0, u) ⟨h0U, hV (by rwa [uIcc_of_le hab.le])⟩
          ).differentiableAt ((hUo.prod hVo).mem_nhds ⟨h0U, hV (by rwa [uIcc_of_le hab.le])⟩)
          ).hasFDerivAt
      have hpair :=
        (hasDerivAt_id' (0 : ℝ)).hasFDerivAt.prodMk (hasDerivAt_const (0 : ℝ) u).hasFDerivAt
      simpa [Function.comp_def] using (hG0.comp (0 : ℝ) hpair).hasDerivAt
    have hA_Cinf : ContDiffAt ℝ ∞ (polarJacobian (I := IB) x (e u) (deriv e u)) (r u) :=
      (hN.contDiffOn_polarJacobian (v := e u) (w := deriv e u)).contDiffAt
        (by
          have hO : IsOpen {t : ℝ | 0 < t ∧ t • e u ∈ (univ : Set (TangentSpace IB x))} := by
            simpa only [mem_univ, and_true, ← Ioi_def] using isOpen_Ioi
          exact hO.mem_nhds ⟨hr_pos u, mem_univ _⟩)
    have h1 : HasDerivAt (fun s : ℝ ↦ (deriv r u + s * deriv φ u) ^ 2)
        (2 * deriv r u * deriv φ u) 0 :=
      ((((hasDerivAt_id' (0 : ℝ)).mul_const (deriv φ u)).const_add (deriv r u)).congr_deriv
        (by ring) |>.pow 2).congr_deriv (by ring)
    have hρs : HasDerivAt (fun s : ℝ ↦ ρ (s, u)) (φ u) 0 :=
      (((hasDerivAt_id' (0 : ℝ)).mul_const (φ u)).const_add (r u)).congr_deriv (by ring)
    have hA_at0 : HasDerivAt (polarJacobian (I := IB) x (e u) (deriv e u))
        (deriv (polarJacobian (I := IB) x (e u) (deriv e u)) (r u)) (ρ (0, u)) := by
      simpa only [ρ, zero_mul, add_zero] using (hA_Cinf.differentiableAt (by simp)).hasDerivAt
    have hAcomp : HasDerivAt
        (fun s : ℝ ↦ polarJacobian (I := IB) x (e u) (deriv e u) (ρ (s, u)) ^ 2)
        (2 * polarJacobian (I := IB) x (e u) (deriv e u) (r u) *
          deriv (polarJacobian (I := IB) x (e u) (deriv e u)) (r u) * φ u) 0 :=
      ((hA_at0.comp (0 : ℝ) hρs).pow 2).congr_deriv (by
        simp only [Function.comp_apply, ρ, zero_mul, add_zero]; ring)
    exact hGs.unique ((h1.add hAcomp).congr_of_eventuallyEq (Eventually.of_forall fun s ↦
      radial_variation_polar_speed g x₀ hf x hr_Cinf hφ_Cinf he_Cinf he_norm he_orth s u))

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem deriv2_nonneg_of_polar_geodesic (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (x : UniversalCover x₀) {r : ℝ → ℝ}
    {e : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ℝ → TangentSpace IB x}
    (hr_pos : ∀ u, 0 < r u) (hr_Cinf : ContDiff ℝ ∞ r)
    (he_Cinf : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ContDiff ℝ ∞ e)
    (he_norm : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ∀ u, ‖e u‖ = 1)
    (he_orth : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ∀ u, ⟪e u, deriv e u⟫_ℝ = 0)
    (hγ_geo : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      IsGeodesicCurve IB (fun u ↦ riemannianExp IB (UniversalCover x₀) x (r u • e u)))
    (u₀ : ℝ) : 0 ≤ deriv (deriv r) u₀ := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  by_contra hneg
  push Not at hneg
  have hr'_Cinf : ContDiff ℝ ∞ (deriv r) := (contDiff_infty_iff_deriv.mp hr_Cinf).2
  have hr''_cont : Continuous (deriv (deriv r)) :=
    (contDiff_infty_iff_deriv.mp hr'_Cinf).2.continuous
  obtain ⟨δ, hδ, hδ_neg⟩ := Metric.continuousAt_iff.mp hr''_cont.continuousAt
    (-(deriv (deriv r) u₀) / 2) (by linarith)
  set a := u₀ - δ / 2
  set b := u₀ + δ / 2
  have hab : a < b := by dsimp only [a, b]; linarith
  have hneg_on : ∀ u ∈ Icc a b, deriv (deriv r) u < 0 := fun u hu ↦ by
    have hdist : dist u u₀ < δ := by
      rw [Real.dist_eq, abs_lt]; dsimp only [a, b] at hu; constructor <;> linarith [hu.1, hu.2]
    have := hδ_neg hdist; rw [Real.dist_eq, abs_lt] at this; linarith
  set φ : ℝ → ℝ := fun u ↦ (u - a) * (b - u)
  have hφ_Cinf : ContDiff ℝ ∞ φ :=
    (contDiff_id.sub contDiff_const).mul (contDiff_const.sub contDiff_id)
  have hφ'_Cinf : ContDiff ℝ ∞ (deriv φ) := (contDiff_infty_iff_deriv.mp hφ_Cinf).2
  have hφ_a : φ a = 0 := by simp [φ]
  have hφ_b : φ b = 0 := by simp [φ]
  have hφ_nonneg : ∀ u ∈ Icc a b, 0 ≤ φ u := fun u hu ↦
    mul_nonneg (sub_nonneg.mpr hu.1) (sub_nonneg.mpr hu.2)
  have hφ_pos : ∀ u ∈ Ioo a b, 0 < φ u := fun u hu ↦
    mul_pos (sub_pos.mpr hu.1) (sub_pos.mpr hu.2)
  obtain ⟨hG_int, hderiv_zero, hfderiv_G⟩ := radial_variation_fderiv_formula g x₀ hf x
    hr_pos hr_Cinf hφ_Cinf he_Cinf he_norm he_orth hab hφ_a hφ_b hγ_geo
  have h1_int : IntervalIntegrable (fun u ↦ 2 * deriv r u * deriv φ u) volume a b :=
    ContinuousOn.intervalIntegrable
      ((continuous_const.mul hr'_Cinf.continuous).mul hφ'_Cinf.continuous).continuousOn
  have hibp : ∫ u in a..b, 2 * deriv r u * deriv φ u =
      -(∫ u in a..b, 2 * deriv (deriv r) u * φ u) := by
    have h := intervalIntegral.integral_mul_deriv_eq_deriv_mul (a := a) (b := b)
      (u := fun u ↦ 2 * deriv r u) (u' := fun u ↦ 2 * deriv (deriv r) u)
      (v := φ) (v' := deriv φ)
      (fun u _ ↦ (hr'_Cinf.differentiable (by simp) u).hasDerivAt.const_mul 2)
      (fun u _ ↦ (hφ_Cinf.differentiable (by simp) u).hasDerivAt)
      (continuous_const.mul hr''_cont).continuousOn.intervalIntegrable
      hφ'_Cinf.continuous.continuousOn.intervalIntegrable
    simp only [hφ_a, hφ_b, mul_zero, sub_self] at h; linarith
  have hang_nonneg : 0 ≤ ∫ u in a..b, (fderiv ℝ (fun z : ℝ × ℝ ↦
      ‖curveVelocity IB (fun u ↦ riemannianExp IB (UniversalCover x₀) x
        ((r u + z.1 * φ u) • e u)) z.2‖ ^ 2) (0, u) (1, 0) - 2 * deriv r u * deriv φ u) := by
    apply intervalIntegral.integral_nonneg hab.le
    intro u hu
    rw [hfderiv_G u hu]
    have h0 : 0 ≤ 2 * polarJacobian (I := IB) x (e u) (deriv e u) (r u) *
        deriv (polarJacobian (I := IB) x (e u) (deriv e u)) (r u) * φ u :=
      mul_nonneg (mul_nonneg (mul_nonneg two_pos.le (polarJacobian_nonneg _ _ _ _))
        (polarJacobian_deriv_nonneg g x₀ hf x (e u) (deriv e u) (he_norm u) (he_orth u)
          (r u) (hr_pos u))) (hφ_nonneg u hu)
    linarith
  rw [intervalIntegral.integral_sub hG_int h1_int, hderiv_zero, zero_sub, hibp,
    neg_neg] at hang_nonneg
  have hneg_int : 0 < ∫ u in a..b, -(2 * deriv (deriv r) u * φ u) :=
    intervalIntegral.integral_pos hab
      (((continuous_const.mul hr''_cont).mul hφ_Cinf.continuous).neg.continuousOn)
      (fun u hu ↦ by
        have h1 := hneg_on u (Ioc_subset_Icc_self hu)
        have h2 := hφ_nonneg u (Ioc_subset_Icc_self hu)
        nlinarith)
      ⟨u₀, ⟨by dsimp only [a]; linarith, by dsimp only [b]; linarith⟩, by
        have h1 := hneg_on u₀ ⟨by dsimp only [a]; linarith, by dsimp only [b]; linarith⟩
        have h2 := hφ_pos u₀ ⟨by dsimp only [a]; linarith, by dsimp only [b]; linarith⟩
        nlinarith⟩
  rw [intervalIntegral.integral_neg] at hneg_int
  linarith

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- **Convexity of distance along geodesics.** For any point `x` and unit-speed geodesic `γ` on
`UniversalCover x₀`, the function `u ↦ dist x (γ u)` is convex on `ℝ`. -/
theorem convexOn_dist_geodesic (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    ∀ (x y : UniversalCover x₀) (v : TangentSpace IB y), ‖v‖ = 1 →
      ConvexOn ℝ univ (fun u : ℝ ↦ dist x (riemannianExp IB (UniversalCover x₀) y (u • v))) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  have hcomp := completeSpace_universalCover_of_compact g x₀
  intro x y v hv
  set γ : ℝ → UniversalCover x₀ := fun u ↦ riemannianExp IB (UniversalCover x₀) y (u • v)
  have hγ_iso : ∀ s t, dist (γ s) (γ t) = |s - t| := dist_geodesic_universalCover g x₀ hf y v hv
  by_cases hhit : ∃ u₀ : ℝ, γ u₀ = x
  · obtain ⟨u₀, hu₀⟩ := hhit
    have hfun : (fun u : ℝ ↦ dist x (γ u)) = fun u : ℝ ↦ |u - u₀| :=
      funext fun u ↦ by rw [← hu₀, dist_comm, hγ_iso]
    change ConvexOn ℝ univ (fun u : ℝ ↦ dist x (γ u))
    rw [hfun]
    refine ⟨convex_univ, fun a _ b _ s t hs ht hst ↦ ?_⟩
    simp only [smul_eq_mul]
    have : s * a + t * b - u₀ = s * (a - u₀) + t * (b - u₀) := by
      have h1 : s * u₀ + t * u₀ = u₀ := by rw [← add_mul, hst, one_mul]
      linarith
    rw [this]
    calc |s * (a - u₀) + t * (b - u₀)|
        ≤ |s * (a - u₀)| + |t * (b - u₀)| := abs_add_le _ _
      _ = s * |a - u₀| + t * |b - u₀| := by
          rw [abs_mul, abs_mul, abs_of_nonneg hs, abs_of_nonneg ht]
  push Not at hhit
  have hN := (isNormalDomain_univ_universalCover g x₀ hf x).2
  have hbij := (isNormalDomain_univ_universalCover g x₀ hf x).1
  have hdom : geodesicInterval IB (UniversalCover x₀) y v = univ :=
    (isGeodesicallyCompleteAt_of_completeSpace (I := IB) y).geodesicInterval_eq_univ v
  have hγ_geo : IsGeodesicCurve IB γ := by
    simpa only [γ, riemannianExp_smul] using
      isGeodesicCurveOn_univ.mp
        (hdom ▸ (isGeodesicCurveOnFrom_maximalGeodesic y v).isGeodesicCurveOn)
  set w : ℝ → TangentSpace IB x := fun u ↦ riemannianLog IB (UniversalCover x₀) x univ (γ u)
  set r : ℝ → ℝ := fun u ↦ ‖w u‖
  have hγ_mem : ∀ u, γ u ∈ riemannianExp IB (UniversalCover x₀) x '' univ := fun u ↦ by
    rw [image_univ, hbij.2.range_eq]; trivial
  have hw_exp : ∀ u, riemannianExp IB (UniversalCover x₀) x (w u) = γ u := fun u ↦
    riemannianExp_riemannianLog (hγ_mem u)
  have hr_eq : ∀ u, r u = dist x (γ u) := fun u ↦ by
    rw [← hw_exp u, dist_riemannianExp_universalCover g x₀ hf x (w u)]
  have hw_ne : ∀ u, w u ≠ 0 := fun u hz ↦ hhit u (by rw [← hw_exp u, hz, riemannianExp_zero])
  have hr_pos : ∀ u, 0 < r u := fun u ↦ norm_pos_iff.mpr (hw_ne u)
  have hw_Cinf : ContDiff ℝ ∞ w := by
    have hlog : ContMDiff IB 𝓘(ℝ, TangentSpace IB x) ∞
        (riemannianLog IB (UniversalCover x₀) x univ) := by
      rw [← contMDiffOn_univ, ← hbij.2.range_eq, ← image_univ]
      exact hN.contMDiffOn_riemannianLog
    exact contMDiff_iff_contDiff.mp (hlog.comp hγ_geo.contMDiff_infty)
  have hr_Cinf : ContDiff ℝ ∞ r :=
    contDiff_iff_contDiffAt.mpr fun u ↦ (contDiffAt_norm ℝ (hw_ne u)).comp u hw_Cinf.contDiffAt
  have hr'_Cinf : ContDiff ℝ ∞ (deriv r) := (contDiff_infty_iff_deriv.mp hr_Cinf).2
  set e : ℝ → TangentSpace IB x := fun u ↦ (r u)⁻¹ • w u
  have he_Cinf : ContDiff ℝ ∞ e := (hr_Cinf.inv fun u ↦ (hr_pos u).ne').smul hw_Cinf
  have he_norm : ∀ u, ‖e u‖ = 1 := fun u ↦ by
    simp only [e, norm_smul, norm_inv, Real.norm_of_nonneg (hr_pos u).le]
    exact inv_mul_cancel₀ (hr_pos u).ne'
  have he_orth : ∀ u, ⟪e u, deriv e u⟫_ℝ = 0 := fun u ↦ by
    have hd := ((he_Cinf.differentiable (by simp) u).hasDerivAt).inner ℝ
      ((he_Cinf.differentiable (by simp) u).hasDerivAt)
    have hconst : (fun t ↦ ⟪e t, e t⟫_ℝ) = fun _ ↦ (1 : ℝ) := funext fun t ↦ by
      rw [real_inner_self_eq_norm_sq, he_norm t, one_pow]
    rw [hconst] at hd
    have h0 := hd.unique (hasDerivAt_const u (1 : ℝ))
    rw [real_inner_comm (e u) (deriv e u)] at h0; linarith
  have hγ_re : (fun u ↦ riemannianExp IB (UniversalCover x₀) x (r u • e u)) = γ := funext fun u ↦ by
    rw [smul_inv_smul₀ (hr_pos u).ne' (w u), hw_exp u]
  have hfun : (fun u : ℝ ↦ dist x (γ u)) = r := funext fun u ↦ (hr_eq u).symm
  change ConvexOn ℝ univ (fun u : ℝ ↦ dist x (γ u))
  rw [hfun]
  exact convexOn_of_deriv2_nonneg convex_univ hr_Cinf.continuous.continuousOn
    (hr_Cinf.differentiable (by simp)).differentiableOn
    (hr'_Cinf.differentiable (by simp)).differentiableOn
    fun u _ ↦ deriv2_nonneg_of_polar_geodesic g x₀ hf x hr_pos hr_Cinf he_Cinf he_norm he_orth
      (hγ_re.symm ▸ hγ_geo) u

/-- Radial contraction toward `x` by distance `s ≥ 0` on `UniversalCover x₀`. -/
def radialContract (g : SmoothMetric B M) (x₀ : M)
    (x : UniversalCover x₀) (s : ℝ) (y : UniversalCover x₀) : UniversalCover x₀ :=
  letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  letI : MetricSpace (UniversalCover x₀) :=
    haveI := g.continuous_metric
    haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  if dist x y ≤ s then x
  else riemannianExp IB (UniversalCover x₀) x
    (((dist x y - s) / dist x y) • riemannianLog IB (UniversalCover x₀) x univ y)

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Distance from the center `x` after radial contraction by `s ≥ 0`. -/
theorem dist_self_radialContract (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    ∀ (x y : UniversalCover x₀) {s : ℝ}, 0 ≤ s →
      dist x (radialContract g x₀ x s y) = max (dist x y - s) 0 := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  intro x y s hs
  unfold radialContract
  split_ifs with h
  · rw [dist_self, max_eq_right (sub_nonpos.mpr h)]
  · push Not at h
    have hpos : 0 < dist x y := hs.trans_lt h
    have hN := (isNormalDomain_univ_universalCover g x₀ hf x).2
    have hlog : ‖riemannianLog IB (UniversalCover x₀) x univ y‖ = dist x y :=
      (hN.dist_eq_norm_riemannianLog (r := dist x y + 1) (subset_univ _)
        (mem_closedBall'.mpr (by linarith))).symm
    rw [dist_riemannianExp_universalCover g x₀ hf, norm_smul, hlog,
      Real.norm_of_nonneg (div_nonneg (sub_nonneg.mpr h.le) hpos.le),
      div_mul_cancel₀ _ hpos.ne', max_eq_left (sub_nonneg.mpr h.le)]

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem radialContract_edist_le_of_hit (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (x y₁ y₂ : UniversalCover x₀) {s : ℝ} (hs : 0 ≤ s) {γ : ℝ → UniversalCover x₀}
    (hγ0 : γ 0 = y₁) (hγ1 : γ 1 = y₂) (hγ : ContMDiffOn 𝓘(ℝ, ℝ) IB 1 γ (Icc 0 1))
    (hhit : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      ∃ t ∈ Icc (0 : ℝ) 1, dist x (γ t) ≤ s) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    edist (radialContract g x₀ x s y₁) (radialContract g x₀ x s y₂) ≤ pathELength IB γ 0 1 := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  set T := radialContract g x₀ x s
  obtain ⟨t, ht, hxt⟩ := hhit
  by_cases htop : pathELength IB γ 0 1 = ⊤
  · rw [htop]; exact le_top
  have hadd : pathELength IB γ 0 t + pathELength IB γ t 1 = pathELength IB γ 0 1 :=
    pathELength_add ht.1 ht.2
  have hfin0 : pathELength IB γ 0 t ≠ ⊤ := fun h ↦ htop (by rw [← hadd, h, top_add])
  have hfin1 : pathELength IB γ t 1 ≠ ⊤ := fun h ↦ htop (by rw [← hadd, h, add_top])
  have h0 : dist (T (γ 0)) x ≤ (pathELength IB γ 0 t).toReal := by
    rw [dist_comm, dist_self_radialContract g x₀ hf x (γ 0) hs]
    have hlen : dist (γ 0) (γ t) ≤ (pathELength IB γ 0 t).toReal :=
      TauCeti.IsRiemannianManifold.dist_le_toReal_pathELength IB
        (hγ.mono (Icc_subset_Icc le_rfl ht.2)) rfl rfl ht.1 hfin0
    have htri : dist x (γ 0) - s ≤ dist (γ 0) (γ t) := by
      have := dist_triangle x (γ t) (γ 0); rw [dist_comm (γ t) (γ 0)] at this; linarith
    exact max_le (htri.trans hlen) ENNReal.toReal_nonneg
  have h1 : dist x (T (γ 1)) ≤ (pathELength IB γ t 1).toReal := by
    rw [dist_self_radialContract g x₀ hf x (γ 1) hs]
    have hlen : dist (γ t) (γ 1) ≤ (pathELength IB γ t 1).toReal :=
      TauCeti.IsRiemannianManifold.dist_le_toReal_pathELength IB
        (hγ.mono (Icc_subset_Icc ht.1 le_rfl)) rfl rfl ht.2 hfin1
    have htri : dist x (γ 1) - s ≤ dist (γ t) (γ 1) := by
      have := dist_triangle x (γ t) (γ 1); linarith
    exact max_le (htri.trans hlen) ENNReal.toReal_nonneg
  have hdist : dist (T y₁) (T y₂) ≤ (pathELength IB γ 0 1).toReal := by
    rw [← hγ0, ← hγ1, ← hadd, ENNReal.toReal_add hfin0 hfin1]
    exact (dist_triangle (T (γ 0)) x (T (γ 1))).trans (add_le_add h0 h1)
  rw [edist_dist]
  exact (ENNReal.ofReal_le_iff_le_toReal htop).mpr hdist

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem radialContract_speed_le (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (x : UniversalCover x₀) {s : ℝ} (hs : 0 ≤ s) {γ : ℝ → UniversalCover x₀}
    {r : ℝ → ℝ}
    {e : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ℝ → TangentSpace IB x}
    (hr_gt : ∀ t ∈ Icc (0 : ℝ) 1, s < r t)
    (hr_C1 : ContDiffOn ℝ 1 r (Icc 0 1))
    (he_C1 : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ContDiffOn ℝ 1 e (Icc 0 1))
    (he_unit : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ∀ t ∈ Icc (0 : ℝ) 1, ‖e t‖ = 1)
    (hγ_eq : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ∀ t ∈ Icc (0 : ℝ) 1, γ t = riemannianExp IB (UniversalCover x₀) x (r t • e t))
    {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    ‖curveVelocity IB (fun u ↦ riemannianExp IB (UniversalCover x₀) x ((r u - s) • e u)) t‖ ≤
      ‖curveVelocity IB γ t‖ := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have hN := (isNormalDomain_univ_universalCover g x₀ hf x).2
  have ht_icc : t ∈ Icc (0 : ℝ) 1 := Ioo_subset_Icc_self ht
  have hnhds : Icc (0 : ℝ) 1 ∈ 𝓝 t := Icc_mem_nhds ht.1 ht.2
  have hrd : HasDerivAt r (deriv r t) t :=
    ((hr_C1.differentiableOn one_ne_zero t ht_icc).differentiableAt hnhds).hasDerivAt
  have hed : HasDerivAt e (deriv e t) t :=
    ((he_C1.differentiableOn one_ne_zero t ht_icc).differentiableAt hnhds).hasDerivAt
  have he_orth : ⟪e t, deriv e t⟫_ℝ = 0 := by
    have hd := hed.inner ℝ hed
    have hconst : (fun u ↦ ⟪e u, e u⟫_ℝ) =ᶠ[𝓝 t] fun _ ↦ (1 : ℝ) :=
      Filter.eventually_of_mem hnhds fun u hu ↦ by
        dsimp only; rw [real_inner_self_eq_norm_sq, he_unit u hu, one_pow]
    have h0 := (hd.congr_of_eventuallyEq hconst.symm).unique (hasDerivAt_const t (1 : ℝ))
    rw [real_inner_comm (e t) (deriv e t)] at h0; linarith
  have hγ_loc : γ =ᶠ[𝓝 t] fun u ↦ riemannianExp IB (UniversalCover x₀) x (r u • e u) :=
    Filter.eventually_of_mem hnhds fun u hu ↦ hγ_eq u hu
  have hre_d : HasDerivAt (fun u ↦ r u • e u) (deriv r t • e t + r t • deriv e t) t :=
    (hrd.smul hed).congr_deriv (add_comm _ _)
  have hre_d2 : HasDerivAt (fun u ↦ (r u - s) • e u)
      (deriv r t • e t + (r t - s) • deriv e t) t :=
    ((hrd.sub_const s).smul hed).congr_deriv (add_comm _ _)
  have hv1 := curveVelocity_riemannianExp_comp hre_d (hN.subset_expDomain (mem_univ _))
  have hv2 := curveVelocity_riemannianExp_comp hre_d2 (hN.subset_expDomain (mem_univ _))
  have hp1 := inner_mfderiv_riemannianExp_polar (I := IB) (p := x) (r := r t)
    (v := e t) (w := deriv e t) (hN.subset_expDomain (mem_univ _)) (he_unit t ht_icc) he_orth
    (deriv r t) 1 (deriv r t) 1
  have hp2 := inner_mfderiv_riemannianExp_polar (I := IB) (p := x) (r := r t - s)
    (v := e t) (w := deriv e t) (hN.subset_expDomain (mem_univ _)) (he_unit t ht_icc) he_orth
    (deriv r t) 1 (deriv r t) 1
  simp only [one_smul, mul_one] at hp1 hp2
  have hsq1 : ‖curveVelocity IB γ t‖ ^ 2 =
      deriv r t ^ 2 + polarJacobian (I := IB) x (e t) (deriv e t) (r t) ^ 2 := by
    rw [hγ_loc.norm_curveVelocity_eq]
    change ‖curveVelocity IB
      (riemannianExp IB (UniversalCover x₀) x ∘ fun u ↦ r u • e u) t‖ ^ 2 = _
    rw [← real_inner_self_eq_norm_sq, hv1, hp1]; ring
  have hsq2 : ‖curveVelocity IB
      (fun u ↦ riemannianExp IB (UniversalCover x₀) x ((r u - s) • e u)) t‖ ^ 2 =
      deriv r t ^ 2 + polarJacobian (I := IB) x (e t) (deriv e t) (r t - s) ^ 2 := by
    change ‖curveVelocity IB
      (riemannianExp IB (UniversalCover x₀) x ∘ fun u ↦ (r u - s) • e u) t‖ ^ 2 = _
    rw [← real_inner_self_eq_norm_sq, hv2, hp2]; ring
  have hmono := polarJacobian_mono g x₀ hf x (e t) (deriv e t) (he_unit t ht_icc) he_orth
    (r t - s) (r t) (sub_nonneg.mpr (hr_gt t ht_icc).le) (by linarith)
  have hle_sq : polarJacobian (I := IB) x (e t) (deriv e t) (r t - s) ^ 2 ≤
      polarJacobian (I := IB) x (e t) (deriv e t) (r t) ^ 2 :=
    pow_le_pow_left₀ (polarJacobian_nonneg _ _ _ _) hmono 2
  nlinarith [norm_nonneg (curveVelocity IB γ t),
    norm_nonneg (curveVelocity IB
      (fun u ↦ riemannianExp IB (UniversalCover x₀) x ((r u - s) • e u)) t)]

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- **Radial contraction is 1-Lipschitz** on `(UniversalCover x₀, p^* g)`. -/
theorem dist_radialContract_le (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    ∀ (x y₁ y₂ : UniversalCover x₀) {s : ℝ}, 0 ≤ s →
      dist (radialContract g x₀ x s y₁) (radialContract g x₀ x s y₂) ≤ dist y₁ y₂ := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  intro x y₁ y₂ s hs
  set T := radialContract g x₀ x s
  have hN := (isNormalDomain_univ_universalCover g x₀ hf x).2
  have hbij := (isNormalDomain_univ_universalCover g x₀ hf x).1
  suffices hed : edist (T y₁) (T y₂) ≤ riemannianEDist IB y₁ y₂ by
    change dist (T y₁) (T y₂) ≤ dist y₁ y₂
    rw [dist_edist, dist_edist, _root_.IsRiemannianManifold.out (I := IB)]
    exact ENNReal.toReal_mono (TauCeti.Manifold.riemannianEDist_ne_top IB y₁ y₂) hed
  refine le_riemannianEDist_of_forall_le_pathELength fun γ hγ0 hγ1 hγ ↦ ?_
  by_cases hhit : ∃ t ∈ Icc (0 : ℝ) 1, dist x (γ t) ≤ s
  · exact radialContract_edist_le_of_hit g x₀ hf x y₁ y₂ hs hγ0 hγ1 hγ hhit
  push Not at hhit
  set w : ℝ → TangentSpace IB x := fun t ↦ riemannianLog IB (UniversalCover x₀) x univ (γ t)
  set r : ℝ → ℝ := fun t ↦ ‖w t‖
  set e : ℝ → TangentSpace IB x := fun t ↦ (r t)⁻¹ • w t
  have hlog_Cinf : ContMDiff IB 𝓘(ℝ, TangentSpace IB x) ∞
      (riemannianLog IB (UniversalCover x₀) x univ) := by
    rw [← contMDiffOn_univ, ← hbij.2.range_eq, ← image_univ]
    exact hN.contMDiffOn_riemannianLog
  have hw_C1 : ContDiffOn ℝ 1 w (Icc 0 1) :=
    contMDiffOn_iff_contDiffOn.mp ((hlog_Cinf.of_le (by simp)).comp_contMDiffOn hγ)
  have hγ_mem : ∀ t, γ t ∈ riemannianExp IB (UniversalCover x₀) x '' univ := fun t ↦ by
    rw [image_univ, hbij.2.range_eq]; trivial
  have hr_eq : ∀ t, r t = dist x (γ t) := fun t ↦ by
    have h1 := dist_riemannianExp_universalCover g x₀ hf x (w t)
    rw [riemannianExp_riemannianLog (hγ_mem t)] at h1; exact h1.symm
  have hr_gt : ∀ t ∈ Icc (0 : ℝ) 1, s < r t := fun t ht ↦ by rw [hr_eq t]; exact hhit t ht
  have hr_pos : ∀ t ∈ Icc (0 : ℝ) 1, 0 < r t := fun t ht ↦ hs.trans_lt (hr_gt t ht)
  have hr_C1 : ContDiffOn ℝ 1 r (Icc 0 1) := fun t ht ↦
    (contDiffAt_norm ℝ (norm_pos_iff.mp (hr_pos t ht))).comp_contDiffWithinAt t (hw_C1 t ht)
  have he_C1 : ContDiffOn ℝ 1 e (Icc 0 1) :=
    (hr_C1.inv fun t ht ↦ (hr_pos t ht).ne').smul hw_C1
  have he_unit : ∀ t ∈ Icc (0 : ℝ) 1, ‖e t‖ = 1 := fun t ht ↦ by
    simp only [e, norm_smul, norm_inv, Real.norm_of_nonneg (hr_pos t ht).le]
    exact inv_mul_cancel₀ (hr_pos t ht).ne'
  have hγ_eq : ∀ t ∈ Icc (0 : ℝ) 1, γ t = riemannianExp IB (UniversalCover x₀) x (r t • e t) :=
    fun t ht ↦ by
      rw [smul_inv_smul₀ (hr_pos t ht).ne' (w t), riemannianExp_riemannianLog (hγ_mem t)]
  have hTγ_eq : EqOn (T ∘ γ) (fun t ↦ riemannianExp IB (UniversalCover x₀) x ((r t - s) • e t))
      (Icc 0 1) := fun t ht ↦ by
    have hnot : ¬ dist x (γ t) ≤ s := not_le.mpr (hhit t ht)
    simp only [Function.comp_apply, T, radialContract, hnot, ↓reduceIte]
    rw [← hr_eq t]; congr 1; simp only [e, smul_smul, div_eq_mul_inv]; rfl
  have hexp_Cinf : ContMDiff 𝓘(ℝ, TangentSpace IB x) IB ∞
      (riemannianExp IB (UniversalCover x₀) x) :=
    contMDiffOn_univ.mp ((contMDiffOn_riemannianExp (I := IB) x).mono hN.subset_expDomain)
  have hTγ_C1 : ContMDiffOn 𝓘(ℝ, ℝ) IB 1
      (fun t ↦ riemannianExp IB (UniversalCover x₀) x ((r t - s) • e t)) (Icc 0 1) :=
    (hexp_Cinf.of_le (by simp)).comp_contMDiffOn
      (contMDiffOn_iff_contDiffOn.mpr ((hr_C1.sub contDiffOn_const).smul he_C1))
  have hed_le : edist (T y₁) (T y₂) ≤
      pathELength IB (fun u ↦ riemannianExp IB (UniversalCover x₀) x ((r u - s) • e u)) 0 1 := by
    have h0 : riemannianExp IB (UniversalCover x₀) x ((r 0 - s) • e 0) = T y₁ :=
      (hTγ_eq (left_mem_Icc.mpr zero_le_one)).symm.trans (by simp [hγ0])
    have h1 : riemannianExp IB (UniversalCover x₀) x ((r 1 - s) • e 1) = T y₂ :=
      (hTγ_eq (right_mem_Icc.mpr zero_le_one)).symm.trans (by simp [hγ1])
    rw [← h0, ← h1]
    exact TauCeti.IsRiemannianManifold.edist_le_pathELength hTγ_C1 zero_le_one
  refine hed_le.trans ?_
  rw [pathELength_eq_lintegral_mfderiv_Ioo, pathELength_eq_lintegral_mfderiv_Ioo]
  refine MeasureTheory.setLIntegral_mono' measurableSet_Ioo fun t ht ↦ ?_
  have hst := radialContract_speed_le g x₀ hf x hs hr_gt hr_C1 he_C1 he_unit hγ_eq ht
  rw [TauCeti.Manifold.curveVelocity_apply, TauCeti.Manifold.curveVelocity_apply] at hst
  have hbridge : ∀ {y : UniversalCover x₀} (v : TangentSpace IB y),
      @eNorm (TangentSpace IB y) (@ContinuousENorm.toENorm (TangentSpace IB y) _ _) v =
        ENNReal.ofReal ‖v‖ := fun v ↦ (ofReal_norm v).symm
  rw [hbridge, hbridge]
  exact ENNReal.ofReal_le_ofReal hst

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Derivative of `t ↦ dist (α t) q` along a differentiable curve `α` at a point `α τ ≠ q`. -/
theorem hasDerivAt_dist_along_curve (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    ∀ {α : ℝ → UniversalCover x₀} {τ : ℝ} {q : UniversalCover x₀},
      MDifferentiableAt 𝓘(ℝ, ℝ) IB α τ → 0 < dist (α τ) q →
      HasDerivAt (fun t ↦ dist (α t) q)
        (-⟪(dist (α τ) q)⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ q,
          curveVelocity IB α τ⟫_ℝ) τ := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  intro α τ q hαd hq
  have hNq := (isNormalDomain_univ_universalCover g x₀ hf q).2
  have hNα := (isNormalDomain_univ_universalCover g x₀ hf (α τ)).2
  have hα_ball : α τ ∈ Metric.ball q (dist q (α τ) + 1) := by
    rw [Metric.mem_ball, dist_comm]; linarith
  have hdist_diff : MDifferentiableAt IB 𝓘(ℝ) (fun z ↦ dist q z) (α τ) :=
    (hNq.contMDiffAt_dist (r := dist q (α τ) + 1) (subset_univ _) hα_ball
      (dist_pos.mp hq)).mdifferentiableAt (by simp)
  have hsq_mvf := hNq.mvfderiv_dist_sq_apply (r := dist q (α τ) + 1) (subset_univ _)
    hNα (subset_univ _) (by linarith) (curveVelocity IB α τ)
  have hmul := DFunLike.congr_fun (mvfderiv_mul hdist_diff hdist_diff) (curveVelocity IB α τ)
  simp only [Pi.mul_def, add_apply, smul_apply, smul_eq_mul] at hmul
  have hmvf : mvfderiv IB (fun z ↦ dist q z) (α τ) (curveVelocity IB α τ) =
      -⟪(dist (α τ) q)⁻¹ • riemannianLog IB (UniversalCover x₀) (α τ) univ q,
        curveVelocity IB α τ⟫_ℝ := by
    have hsq_eq : (fun z ↦ dist q z ^ 2) = fun z ↦ dist q z * dist q z :=
      funext fun z ↦ pow_two _
    rw [hsq_eq] at hsq_mvf
    have h1 : 2 * dist q (α τ) *
        mvfderiv IB (fun z ↦ dist q z) (α τ) (curveVelocity IB α τ) =
        -2 * ⟪riemannianLog IB (UniversalCover x₀) (α τ) univ q, curveVelocity IB α τ⟫_ℝ := by
      linarith [hmul, hsq_mvf]
    rw [dist_comm q (α τ)] at h1
    rw [real_inner_smul_left]
    field_simp [hq.ne']
    linarith
  have hfun_eq : (fun t ↦ dist (α t) q) = fun t ↦ dist q (α t) := funext fun t ↦ dist_comm _ _
  rw [hfun_eq]
  exact (TauCeti.Manifold.hasDerivAt_comp_curve hdist_diff
    (TauCeti.Manifold.hasMFDerivAt_curveVelocity hαd)).congr_deriv hmvf

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem radialContract_eq_exp_unit_log (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (x y : UniversalCover x₀) {s : ℝ} (hs : 0 ≤ s)
    (hdist : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      s < dist x y) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    radialContract g x₀ y s x =
      riemannianExp IB (UniversalCover x₀) x
        (s • ((dist x y)⁻¹ • riemannianLog IB (UniversalCover x₀) x univ y)) := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  have hcomp := completeSpace_universalCover_of_compact g x₀
  unfold radialContract
  have hnot : ¬ dist y x ≤ s := not_le.mpr (by rwa [dist_comm])
  simp only [hnot, ↓reduceIte]
  have hNy := (isNormalDomain_univ_universalCover g x₀ hf y).2
  set L := dist x y
  set u : TangentSpace IB x := L⁻¹ • riemannianLog IB (UniversalCover x₀) x univ y
  have hL : 0 < L := hs.trans_lt hdist
  have hL_eq : L • u = riemannianLog IB (UniversalCover x₀) x univ y := by
    simp only [u, smul_inv_smul₀ hL.ne']
  have hgeod_fwd :
      IsGeodesicCurve IB (fun t : ℝ ↦ riemannianExp IB (UniversalCover x₀) x (t • u)) := by
    have hdom := (isGeodesicallyCompleteAt_of_completeSpace (I := IB) x).geodesicInterval_eq_univ u
    simpa only [riemannianExp_smul] using
      isGeodesicCurveOn_univ.mp
        (hdom ▸ (isGeodesicCurveOnFrom_maximalGeodesic x u).isGeodesicCurveOn)
  set γ_rev : ℝ → UniversalCover x₀ :=
    fun t ↦ riemannianExp IB (UniversalCover x₀) x ((L - t) • u)
  have hgeod_rev : IsGeodesicCurve IB γ_rev := by
    have hfeq : (fun t : ℝ ↦ riemannianExp IB (UniversalCover x₀) x (((-1) * t + L) • u)) =
        γ_rev := funext fun t ↦ by dsimp only [γ_rev]; congr 2; ring
    rw [← hfeq]
    exact isGeodesicCurveOn_univ.mp ((isGeodesicCurveOn_univ.mpr hgeod_fwd).comp_affine (-1) L
      uniqueDiffOn_univ (mapsTo_univ _ _))
  have h0_rev : γ_rev 0 = y := by
    dsimp only [γ_rev]; rw [sub_zero, hL_eq]
    have hm : y ∈ riemannianExp IB (UniversalCover x₀) x '' univ := by
      rw [image_univ, (isNormalDomain_univ_universalCover g x₀ hf x).1.2.range_eq]; trivial
    exact riemannianExp_riemannianLog hm
  set wT : TangentSpace IB y := curveVelocity IB γ_rev 0
  have hgeo_shift : ∀ {z : UniversalCover x₀} (hz : γ_rev 0 = z) (t : ℝ),
      riemannianExp IB (UniversalCover x₀) z (t • (curveVelocity IB γ_rev 0)) = γ_rev t := by
    intro z hz t
    subst hz
    simpa only [sub_zero] using (hgeod_rev.eq_riemannianExp_sub_smul 0 t).symm
  have hre : ∀ t, riemannianExp IB (UniversalCover x₀) y (t • wT) = γ_rev t := fun t ↦
    hgeo_shift h0_rev t
  have hlog : riemannianLog IB (UniversalCover x₀) y univ x = L • wT := by
    have h1 : riemannianExp IB (UniversalCover x₀) y (L • wT) = x := by rw [hre L]; simp [γ_rev]
    rw [← h1, hNy.riemannianLog_riemannianExp (mem_univ _)]
  rw [hlog, dist_comm y x, smul_smul, div_mul_cancel₀ _ hL.ne', hre (L - s)]
  simp only [γ_rev, sub_sub_cancel]

private theorem tendsto_of_convex_busemann_deriv {f : ℝ → ℝ → ℝ} {d : ℝ → ℝ}
    (hconv : ∀ T, ConvexOn ℝ univ (f T))
    (hderiv : ∀ᶠ T in atTop, HasDerivAt (f T) (d T) 0)
    (hm1 : Tendsto (fun T ↦ f T (-1)) atTop (𝓝 1))
    (h0 : Tendsto (fun T ↦ f T 0) atTop (𝓝 0))
    (h1 : Tendsto (fun T ↦ f T 1) atTop (𝓝 (-1))) :
    Tendsto d atTop (𝓝 (-1)) := by
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le'
    (by simpa only [zero_sub] using h0.sub hm1)
    (by simpa only [sub_zero] using h1.sub h0) ?_ ?_
  · filter_upwards [hderiv] with T hTd
    have hsec := (hconv T).slope_le_deriv (mem_univ (-1)) (mem_univ 0) (by norm_num)
      hTd.differentiableAt
    rw [hTd.deriv] at hsec
    simpa only [slope_def_field, sub_neg_eq_add, zero_add, div_one] using hsec
  · filter_upwards [hderiv] with T hTd
    have hsec := (hconv T).deriv_le_slope (mem_univ 0) (mem_univ 1) (by norm_num)
      hTd.differentiableAt
    rw [hTd.deriv] at hsec
    simpa only [slope_def_field, sub_zero, div_one] using hsec

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem tendsto_unit_log_of_stable (g : SmoothMetric B M) (x₀ : M)
    (hf : ∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)
    (x_b x_c : UniversalCover x₀)
    (v_b : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      TangentSpace IB x_b)
    (v_c : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      TangentSpace IB x_c)
    (hvb : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖v_b‖ = 1)
    (hvc : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      ‖v_c‖ = 1)
    (hstab : letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      ∀ u : ℝ, busemann (fun t ↦ riemannianExp IB (UniversalCover x₀) x_c (t • v_c))
        (riemannianExp IB (UniversalCover x₀) x_b (u • v_b)) = -u) :
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    letI : MetricSpace (UniversalCover x₀) :=
      haveI := g.continuous_metric
      haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
      TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
    let c : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x_c (t • v_c)
    Tendsto (fun T ↦ (dist x_b (c T))⁻¹ • riemannianLog IB (UniversalCover x₀) x_b univ (c T))
      atTop (𝓝 v_b) := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  have hcomp := completeSpace_universalCover_of_compact g x₀
  intro c
  set b : ℝ → UniversalCover x₀ := fun t ↦ riemannianExp IB (UniversalCover x₀) x_b (t • v_b)
  have hc_iso := dist_geodesic_universalCover g x₀ hf x_c v_c hvc
  have hNb := (isNormalDomain_univ_universalCover g x₀ hf x_b).2
  let u : ℝ → TangentSpace IB x_b :=
    fun T ↦ (dist x_b (c T))⁻¹ • riemannianLog IB (UniversalCover x₀) x_b univ (c T)
  have hdist_large : Tendsto (fun T ↦ dist x_b (c T)) atTop atTop := by
    have htri : ∀ T ≥ 0, T - dist x_b x_c ≤ dist x_b (c T) := fun T hT ↦ by
      have h1 : dist x_c (c T) = T := by
        simpa only [c, zero_smul, riemannianExp_zero, zero_sub, abs_neg, abs_of_nonneg hT] using
          hc_iso 0 T
      have h2 := dist_triangle x_c x_b (c T); rw [dist_comm x_c x_b] at h2; linarith
    exact tendsto_atTop_mono' atTop (Filter.eventually_atTop.mpr ⟨0, htri⟩)
      (tendsto_id.atTop_add tendsto_const_nhds)
  let f : ℝ → ℝ → ℝ := fun T t ↦ dist (b t) (c T) - T
  have hf_conv : ∀ T, ConvexOn ℝ univ (f T) := fun T ↦ by
    have heq : (fun t ↦ dist (c T) (b t) - T) = f T := funext fun t ↦ by simp [f, dist_comm]
    rw [← heq]
    exact (convexOn_dist_geodesic g x₀ hf (c T) x_b v_b hvb).sub (concaveOn_const T convex_univ)
  have hb_diff : MDifferentiableAt 𝓘(ℝ, ℝ) IB b 0 := by
    have hdom :=
      (isGeodesicallyCompleteAt_of_completeSpace (I := IB) x_b).geodesicInterval_eq_univ v_b
    exact (isGeodesicCurveOn_univ.mp (by
      simpa only [b, riemannianExp_smul] using
        (hdom ▸ (isGeodesicCurveOnFrom_maximalGeodesic x_b v_b).isGeodesicCurveOn))
      ).contMDiff_infty.mdifferentiable (by simp) 0
  have hf_deriv : ∀ᶠ T in atTop, HasDerivAt (f T) (-⟪u T, v_b⟫_ℝ) 0 := by
    filter_upwards [hdist_large.eventually_gt_atTop 0] with T hT
    have hb0 : b 0 = x_b := by simp [b]
    have hbv0 : curveVelocity IB b 0 = v_b := by
      simpa only [b] using curveVelocity_riemannianExp_smul_zero x_b v_b
    have haux : ∀ {y : UniversalCover x₀} (hy : b 0 = y), 0 < dist y (c T) →
        HasDerivAt (fun t ↦ dist (b t) (c T))
          (-⟪(dist y (c T))⁻¹ • riemannianLog IB (UniversalCover x₀) y univ (c T),
            tangentSpaceCast IB (b 0) y (curveVelocity IB b 0)⟫_ℝ) 0 := by
      intro y hy hd; subst hy; exact hasDerivAt_dist_along_curve g x₀ hf hb_diff hd
    have hcomp' := haux hb0 hT
    have hcast : tangentSpaceCast IB (b 0) x_b (curveVelocity IB b 0) = v_b := by rw [hbv0]; rfl
    rw [hcast] at hcomp'; exact hcomp'.sub_const T
  have hinner_tendsto : Tendsto (fun T ↦ -⟪u T, v_b⟫_ℝ) atTop (𝓝 (-1)) :=
    tendsto_of_convex_busemann_deriv hf_conv hf_deriv
      (by have ht := tendsto_busemann hc_iso (b (-1)); rwa [hstab (-1), neg_neg] at ht)
      (by have ht := tendsto_busemann hc_iso (b 0); rwa [hstab 0, neg_zero] at ht)
      (by have ht := tendsto_busemann hc_iso (b 1); rwa [hstab 1] at ht)
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have hsq : Tendsto (fun T ↦ ‖u T - v_b‖ ^ 2) atTop (𝓝 0) := by
    refine (show Tendsto (fun T ↦ 2 + 2 * (-⟪u T, v_b⟫_ℝ)) atTop (𝓝 0) by
      simpa only [mul_neg_one, add_neg_cancel] using (tendsto_const_nhds (x := (2 : ℝ))).add
        ((tendsto_const_nhds (x := (2 : ℝ))).mul hinner_tendsto)).congr' ?_
    filter_upwards [hdist_large.eventually_gt_atTop 0] with T hT
    have hu_norm : ‖u T‖ = 1 := by
      have hlog := (hNb.dist_eq_norm_riemannianLog (r := dist x_b (c T) + 1) (subset_univ _)
        (mem_closedBall'.mpr (by linarith))).symm
      simp only [u, norm_smul, norm_inv, Real.norm_of_nonneg hT.le, hlog]
      exact inv_mul_cancel₀ hT.ne'
    rw [norm_sub_sq_real, hu_norm, hvb]; ring
  simpa only [Real.sqrt_zero] using
    (Real.continuous_sqrt.continuousAt.tendsto.comp hsq).congr fun T ↦ Real.sqrt_sq (norm_nonneg _)

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- **Step 2A (forward stability).** If `b` and `c` are unit-speed geodesics on `UniversalCover x₀`
and `B_c (b u) = -u` for every `u : ℝ`, then `dist (b s) (c s) ≤ dist (b 0) (c 0)` for all
`s ≥ 0`. -/
theorem dist_le_dist_zero_of_stable (g : SmoothMetric B M) (x₀ : M)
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
      ∀ s : ℝ, 0 ≤ s → dist (b s) (c s) ≤ dist (b 0) (c 0) := by
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  have hcomp := completeSpace_universalCover_of_compact g x₀
  intro x_b x_c v_b v_c hvb hvc b c hstab s hs
  have hc_iso : ∀ t₁ t₂, dist (c t₁) (c t₂) = |t₁ - t₂| :=
    dist_geodesic_universalCover g x₀ hf x_c v_c hvc
  let u : ℝ → TangentSpace IB x_b :=
    fun T ↦ (dist x_b (c T))⁻¹ • riemannianLog IB (UniversalCover x₀) x_b univ (c T)
  have hu_tendsto : Tendsto u atTop (𝓝 v_b) :=
    tendsto_unit_log_of_stable g x₀ hf x_b x_c v_b v_c hvb hvc hstab
  have hdist_large : Tendsto (fun T ↦ dist x_b (c T)) atTop atTop := by
    have htri : ∀ T ≥ 0, T - dist x_b x_c ≤ dist x_b (c T) := fun T hT ↦ by
      have h1 : dist x_c (c T) = T := by
        simpa only [c, zero_smul, riemannianExp_zero, zero_sub, abs_neg, abs_of_nonneg hT] using
          hc_iso 0 T
      have h2 := dist_triangle x_c x_b (c T); rw [dist_comm x_c x_b] at h2; linarith
    exact tendsto_atTop_mono' atTop (Filter.eventually_atTop.mpr ⟨0, htri⟩)
      (tendsto_id.atTop_add tendsto_const_nhds)
  have hle_T : ∀ᶠ T in atTop,
      dist (riemannianExp IB (UniversalCover x₀) x_b (s • u T)) (c s) ≤ dist x_b x_c := by
    filter_upwards [hdist_large.eventually_gt_atTop s, eventually_gt_atTop s] with T hT1 hT2
    have hTpos : 0 < T := hs.trans_lt hT2
    have hd_xc : dist x_c (c T) = T := by
      simpa only [c, zero_smul, riemannianExp_zero, zero_sub, abs_neg, abs_of_pos hTpos] using
        hc_iso 0 T
    have hTc : radialContract g x₀ (c T) s x_c = c s := by
      rw [radialContract_eq_exp_unit_log g x₀ hf x_c (c T) hs (by rw [hd_xc]; exact hT2)]
      have hNc := (isNormalDomain_univ_universalCover g x₀ hf x_c).2
      rw [hd_xc, hNc.riemannianLog_riemannianExp (mem_univ (T • v_c)), smul_smul, smul_smul]
      congr 1; rw [show s * T⁻¹ * T = s by field_simp [hTpos.ne']]
    have hTb : radialContract g x₀ (c T) s x_b =
        riemannianExp IB (UniversalCover x₀) x_b (s • u T) :=
      radialContract_eq_exp_unit_log g x₀ hf x_b (c T) hs hT1
    have hlip := dist_radialContract_le g x₀ hf (c T) x_b x_c hs
    rwa [hTb, hTc] at hlip
  have hexp_cont : Continuous (riemannianExp IB (UniversalCover x₀) x_b) := by
    rw [← continuousOn_univ, ← expDomain_eq_univ_of_completeSpace (I := IB) x_b]
    exact continuousOn_riemannianExp x_b
  have hlim : Tendsto (fun T ↦ dist (riemannianExp IB (UniversalCover x₀) x_b (s • u T)) (c s))
      atTop (𝓝 (dist (b s) (c s))) :=
    ((hexp_cont.comp (continuous_const_smul s)).continuousAt.tendsto.comp hu_tendsto).dist
      tendsto_const_nhds
  simpa only [b, c, zero_smul, riemannianExp_zero] using le_of_tendsto hlim hle_T

end SurfaceCoverGeometry

end GrassmannianYangyang.Provider.StripQuotient
