module

public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.ConformalFamily
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
import GrassmannianYangyang.Frozen.Paper.BumpIndex
import GrassmannianYangyang.Frozen.Paper.FermiControls
import GrassmannianYangyang.Frozen.Paper.PeriodicIndex
import GrassmannianYangyang.Frozen.Paper.PeriodicJacobi
import GrassmannianYangyang.Frozen.Paper.SelfPairs
import GrassmannianYangyang.Library.Jacobi.ClosedGeodesics
import Mathlib.Algebra.Order.ToIntervalMod
import Mathlib.Analysis.Calculus.BumpFunction.Basic
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Difference
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Conformal

/-!
# Periodic nondegeneracy in the interior of metrics without conjugate points

Every marked periodic orbit of a smooth metric `g` in the `C^∞`-interior of the metrics
without conjugate points has nondegenerate return map (`¬ g.HasMultiplier γ.point γ.period 1`).
The proof places a positive curvature bump along a single isolated arc of the underlying
primitive orbit while keeping the metric and its first jet fixed along the geodesic, then
contrasts `periodicIndex` with `bumpIndex` on the twisted Jacobi field from `periodicJacobi`.
-/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric CovariantDerivative Filter MeasureTheory Module Set
open TopologicalSpace TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Metric TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

section Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

/-! ### Step 2 helpers: smooth periodic bump supported on an isolated primitive arc -/

/-- When `u - n • T₀ ∈ [0, T₀)`, `toIcoMod hT₀ 0 u = u - n • T₀`. -/
private theorem toIcoMod_zero_eq_sub_of_mem {T₀ u : ℝ} (hT₀ : 0 < T₀) {n : ℤ}
    (hmem : u - n • T₀ ∈ Ico 0 T₀) :
    toIcoMod hT₀ 0 u = u - n • T₀ := by
  have hdiv : toIcoDiv hT₀ 0 u = n :=
    toIcoDiv_eq_of_sub_zsmul_mem_Ico hT₀ (by rwa [zero_add])
  rw [toIcoMod, hdiv]

/-- A `ContDiffBump` supported strictly inside `(0, T₀)` extends `T₀`-periodically via `toIcoMod`
to a smooth nonnegative `T₀`-periodic function whose support in `[0, T₀)` stays inside the
bump's closed ball. -/
private theorem periodic_bump_properties {T₀ t₀ r : ℝ} (hT₀ : 0 < T₀) (hr : 0 < r)
    (hball : Metric.closedBall t₀ r ⊆ Ioo 0 T₀) :
    let b : ContDiffBump t₀ := ⟨r / 2, r, half_pos hr, half_lt_self hr⟩
    let χ : ℝ → ℝ := fun t ↦ b (toIcoMod hT₀ 0 t)
    Function.Periodic χ T₀ ∧ ContDiff ℝ ∞ χ ∧ (∀ t : ℝ, 0 ≤ χ t) ∧
      tsupport χ ∩ Ico 0 T₀ ⊆ Metric.closedBall t₀ r ∧ 0 < χ t₀ := by
  intro b χ
  have hlow : 0 < t₀ - r := (hball (Metric.mem_closedBall.mpr (by
    rw [Real.dist_eq, abs_of_nonpos (by linarith)]; linarith))).1
  have hhigh : t₀ + r < T₀ := (hball (Metric.mem_closedBall.mpr (by
    rw [Real.dist_eq, abs_of_nonneg (by linarith)]; linarith))).2
  have hper : Function.Periodic χ T₀ := fun t ↦ by
    dsimp only [χ]
    rw [toIcoMod_add_right]
  have hzero_near (n : ℤ) : χ =ᶠ[𝓝 (n • T₀)] fun _ ↦ (0 : ℝ) := by
    let η : ℝ := min (t₀ - r) (T₀ - (t₀ + r)) / 2
    have hη : 0 < η := half_pos (lt_min hlow (by linarith))
    have hlt1 : η < t₀ - r :=
      (half_lt_self (lt_min hlow (by linarith))).trans_le (min_le_left _ _)
    have hlt2 : η < T₀ - (t₀ + r) :=
      (half_lt_self (lt_min hlow (by linarith))).trans_le (min_le_right _ _)
    filter_upwards [Ioo_mem_nhds (sub_lt_self (n • T₀) hη) (lt_add_of_pos_right _ hη)] with u hu
    have hnot : toIcoMod hT₀ 0 u ∉ Metric.closedBall t₀ r := by
      rcases le_or_gt (n • T₀) u with hge | hlt
      · have hmod := toIcoMod_zero_eq_sub_of_mem hT₀ (n := n)
          ⟨sub_nonneg.mpr hge, by linarith [hu.2]⟩
        rw [hmod, Metric.mem_closedBall, Real.dist_eq, not_le]
        exact lt_of_lt_of_le (by linarith [hu.2]) (neg_le_abs _)
      · have hsub : u - (n - 1) • T₀ = u - n • T₀ + T₀ := by rw [sub_smul, one_smul]; ring
        have hmod := toIcoMod_zero_eq_sub_of_mem hT₀ (n := n - 1)
          (by rw [hsub]; exact ⟨by linarith [hu.1], by linarith⟩)
        rw [hmod, hsub, Metric.mem_closedBall, Real.dist_eq, not_le]
        exact lt_of_lt_of_le (by linarith [hu.1]) (le_abs_self _)
    dsimp only [χ]
    exact image_eq_zero_of_notMem_tsupport (f := b) (by rwa [b.tsupport_eq])
  have hsm : ContDiff ℝ ∞ χ := by
    rw [contDiff_iff_contDiffAt]
    intro t
    let n : ℤ := toIcoDiv hT₀ 0 t
    have hmem : toIcoMod hT₀ 0 t ∈ Ico 0 T₀ := toIcoMod_mem_Ico' hT₀ t
    rcases hmem.1.eq_or_lt with h0 | hpos
    · have ht : t = n • T₀ := by
        have h : t - n • T₀ = toIcoMod hT₀ 0 t := rfl
        linarith
      rw [ht]
      exact contDiffAt_const.congr_of_eventuallyEq (hzero_near n)
    · have hopen : ∀ᶠ u in 𝓝 t, u - n • T₀ ∈ Ioo 0 T₀ :=
        (isOpen_Ioo.preimage (continuous_id.sub continuous_const)).mem_nhds
          (show t - n • T₀ ∈ Ioo 0 T₀ from ⟨hpos, hmem.2⟩)
      have hev : χ =ᶠ[𝓝 t] fun u ↦ b (u - n • T₀) := by
        filter_upwards [hopen] with u hu
        dsimp only [χ]
        rw [toIcoMod_zero_eq_sub_of_mem hT₀ ⟨hu.1.le, hu.2⟩]
      exact (b.contDiff.comp (contDiff_id.sub contDiff_const)).contDiffAt.congr_of_eventuallyEq hev
  have hsupp : tsupport χ ∩ Ico 0 T₀ ⊆ Metric.closedBall t₀ r := by
    intro x ⟨hx_supp, hx_Ico⟩
    by_contra hx_not
    have hnot_supp : x ∉ tsupport χ := by
      rw [notMem_tsupport_iff_eventuallyEq]
      rcases hx_Ico.1.eq_or_lt with h0 | hpos
      · rw [← h0]
        change χ =ᶠ[𝓝 0] fun _ ↦ (0 : ℝ)
        simpa only [zero_smul] using hzero_near 0
      · have hopen : ∀ᶠ u in 𝓝 x, u ∈ Ioo 0 T₀ := isOpen_Ioo.mem_nhds ⟨hpos, hx_Ico.2⟩
        have hb0 : ∀ᶠ u in 𝓝 x, b u = 0 :=
          notMem_tsupport_iff_eventuallyEq.mp (by rwa [b.tsupport_eq])
        filter_upwards [hopen, hb0] with u hu hbu
        change b (toIcoMod hT₀ 0 u) = 0
        have hmem : u - (0 : ℤ) • T₀ ∈ Ico 0 T₀ := by
          rw [zero_smul, sub_zero]
          exact ⟨hu.1.le, hu.2⟩
        have hmod : toIcoMod hT₀ 0 u = u := by
          simpa only [zero_smul, sub_zero] using toIcoMod_zero_eq_sub_of_mem hT₀ hmem
        rw [hmod, hbu]
    exact hnot_supp hx_supp
  have ht₀_mod : toIcoMod hT₀ 0 t₀ = t₀ := by
    have h := hball (Metric.mem_closedBall_self hr.le)
    have hmem : t₀ - (0 : ℤ) • T₀ ∈ Ico 0 T₀ := by
      rw [zero_smul, sub_zero]
      exact ⟨h.1.le, h.2⟩
    simpa only [zero_smul, sub_zero] using toIcoMod_zero_eq_sub_of_mem hT₀ hmem
  have hpos : 0 < χ t₀ := by
    dsimp only [χ]
    rw [ht₀_mod, b.one_of_mem_closedBall (Metric.mem_closedBall_self (half_pos hr).le)]
    exact zero_lt_one
  exact ⟨hper, hsm, fun _ ↦ b.nonneg, hsupp, hpos⟩

/-- Given a positive period `T₀` and a finite set of excluded times `bad`, choose an open interval
`I ⊆ (0, T₀) \ bad` and a smooth nonnegative `T₀`-periodic bump `χ` positive at some `t₀ ∈ I`
with `tsupport χ ∩ [0, T₀) ⊆ I`. -/
private theorem exists_periodic_bump_of_finite {T₀ : ℝ} (hT₀ : 0 < T₀) {bad : Set ℝ}
    (hbad : bad.Finite) :
    ∃ (I : Set ℝ) (t₀ : ℝ) (χ : ℝ → ℝ),
      IsOpen I ∧ I ⊆ Ioo 0 T₀ ∧ Disjoint I bad ∧ t₀ ∈ I ∧
      Function.Periodic χ T₀ ∧ ContDiff ℝ ∞ χ ∧ (∀ t : ℝ, 0 ≤ χ t) ∧
      tsupport χ ∩ Ico 0 T₀ ⊆ I ∧ 0 < χ t₀ := by
  have hne : (Ioo 0 T₀ \ bad).Nonempty :=
    ((Set.Ioo_infinite hT₀).sdiff hbad).nonempty
  obtain ⟨t₀, ht₀_Ioo, ht₀_not⟩ := hne
  have hopen : IsOpen (Ioo 0 T₀ \ bad) := isOpen_Ioo.sdiff hbad.isClosed
  obtain ⟨δ, hδ, hball_sub⟩ := Metric.isOpen_iff.mp hopen t₀ ⟨ht₀_Ioo, ht₀_not⟩
  let r : ℝ := δ / 2
  have hr : 0 < r := half_pos hδ
  have hcb_sub : Metric.closedBall t₀ r ⊆ Ioo 0 T₀ \ bad :=
    (Metric.closedBall_subset_ball (half_lt_self hδ)).trans hball_sub
  obtain ⟨hper, hsm, hnn, hsupp, hpos⟩ :=
    periodic_bump_properties hT₀ hr (hcb_sub.trans Set.sdiff_subset)
  refine ⟨Metric.ball t₀ δ, t₀, _, Metric.isOpen_ball, hball_sub.trans Set.sdiff_subset,
    Set.disjoint_left.mpr fun x hx hxb ↦ (hball_sub hx).2 hxb,
    Metric.mem_ball_self hδ, hper, hsm, hnn,
    hsupp.trans (Metric.closedBall_subset_ball (half_lt_self hδ)), hpos⟩

/-! ### Step 3 helpers: vanishing conformal jet preserves covariant derivatives and geodesics -/

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- At a point where `mfderiv u = 0`, the Levi-Civita connections of `g.conformal u` and `g`
have the same covariant derivative along any differentiable curve. -/
private theorem conformal_alongCurve_eq (g : SmoothMetric B M) (u : Tests)
    {c : ℝ → M} (V : ∀ t : ℝ, TangentSpace IB (c t)) {t : ℝ}
    (hc : MDifferentiableAt 𝓘(ℝ) IB c t) (hdu : mfderiv IB 𝓘(ℝ) u (c t) = 0) :
    (letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) :=
        ⟨(g.conformal u).toRiemannianMetric⟩;
      alongCurve (leviCivitaConnection IB M) c V t) =
    (letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩;
      alongCurve (leviCivitaConnection IB M) c V t) := by
  let cov_h : CovariantDerivative IB B (fun x : M ↦ TangentSpace IB x) :=
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(g.conformal u).toRiemannianMetric⟩
    leviCivitaConnection IB M
  let cov_g : CovariantDerivative IB B (fun x : M ↦ TangentSpace IB x) :=
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    leviCivitaConnection IB M
  change alongCurve cov_h c V t = alongCurve cov_g c V t
  have hsub := CovariantDerivative.alongCurve_sub_alongCurve cov_h cov_g V hc
  have hdiff_zero : cov_h.difference cov_g (c t) = 0 := by
    refine VectorBundle.injective_eval_mdifferentiableAt_sec IB B
      (fun x : M ↦ TangentSpace IB x) _ (c t) ?_
    ext σ hσ v
    have hd := cov_h.isCovariantDerivativeOnUniv.difference_apply
      cov_g.isCovariantDerivativeOnUniv (x := c t) (hx := mem_univ _) hσ
    change (cov_h.difference cov_g (c t) (σ (c t))) v = 0
    rw [CovariantDerivative.difference, hd, sub_apply]
    have hresc := g.leviCivitaConnection_rescale_apply (n := ∞) (by simp)
      (f := fun y ↦ Real.exp (2 * u y))
      (Real.contDiff_exp.comp_contMDiff ((contMDiff_const (c := (2 : ℝ))).mul u.contMDiff))
      (fun _ ↦ Real.exp_pos _) hσ v
    change cov_h σ (c t) v = cov_g σ (c t) v +
      (letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩;
        conformalConnectionTensor IB (fun y ↦ Real.exp (2 * u y)) (c t) (σ (c t)) v) at hresc
    rw [hresc, add_sub_cancel_left]
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    rw [conformalConnectionTensor_exp_two_mul_apply]
    have hmvf : mvfderiv IB u (c t) = 0 := by
      ext w
      change mfderiv IB 𝓘(ℝ) u (c t) w = 0
      rw [hdu]
      rfl
    have hgrad : mgradient IB u (c t) = 0 := mgradient_eq_zero_iff.2 hmvf
    simp [hmvf, hgrad]
  rw [hdiff_zero] at hsub
  simp only [zero_apply] at hsub
  exact sub_eq_zero.mp hsub

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- If a conformal factor `u` has vanishing value and derivative along a marked `g`-orbit `γ`,
then the same base curve defines a marked orbit `β` of `h = g.conformal u` with the same period,
and any `g`-parallel unit normal `N` along `c` remains an `h`-parallel unit normal. -/
private theorem conformal_preserves_orbit_and_normal (g : SmoothMetric B M)
    (γ : MarkedOrbit g) (u : Tests)
    (N : ∀ t : ℝ, TangentSpace IB (baseProjection g (geodesicFlow g t γ.point)))
    (hjet : ∀ t : ℝ, let x := baseProjection g (geodesicFlow g t γ.point)
      u x = 0 ∧ mfderiv IB 𝓘(ℝ) u x = 0)
    (hN_par : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩;
      let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
      ∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c N t = 0 ∧
        inner ℝ (N t) (curveVelocity IB c t) = 0 ∧ inner ℝ (N t) (N t) = 1) :
    let h := g.conformal u
    let c := fun t : ℝ ↦ baseProjection g (geodesicFlow g t γ.point)
    ∃ β : MarkedOrbit h,
      β.period = γ.period ∧
      (fun t : ℝ ↦ baseProjection h (geodesicFlow h t β.point)) = c ∧
      (letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩;
        ∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c N t = 0 ∧
          inner ℝ (N t) (curveVelocity IB c t) = 0 ∧ inner ℝ (N t) (N t) = 1) := by
  intro h c
  have hcl_g : g.IsClosedGeodesic c γ.period := Library.Jacobi.trajectory_isClosedGeodesic g γ
  obtain ⟨hT_pos, hc_per, hc_geo_g, hc_unit_g⟩ := hcl_g
  have hc_mdiff (t : ℝ) : MDifferentiableAt 𝓘(ℝ) IB c t := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    exact (hc_geo_g.contMDiffOn.contMDiffAt (isOpen_univ.mem_nhds (mem_univ t))).mdifferentiableAt
      (by simp)
  have hinner_eq (t : ℝ) (v w : TangentSpace IB (c t)) :
      h.inner (c t) v w = g.inner (c t) v w := by
    rw [g.conformal_inner, (hjet t).1, mul_zero, Real.exp_zero, one_mul]
  have hc_geo_h : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩;
      IsGeodesicCurveOn IB c univ := by
    have hacc_g (t : ℝ) :
        (letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩;
          alongCurve (leviCivitaConnection IB M) c (curveVelocity IB c) t) = 0 := by
      let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      have h0 := hc_geo_g.accelerationWithin_eq_zero t (mem_univ t)
      rw [accelerationWithin_def, curveVelocityWithin_univ, alongCurveWithin_univ] at h0
      exact h0
    have hc_cm : ContMDiffOn 𝓘(ℝ, ℝ) IB 2 c univ := by
      let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      exact hc_geo_g.contMDiffOn
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩
    refine ⟨uniqueDiffOn_univ, hc_cm, fun t _ ↦ ?_⟩
    rw [accelerationWithin_def, curveVelocityWithin_univ, alongCurveWithin_univ]
    exact (conformal_alongCurve_eq g u (curveVelocity IB c) (hc_mdiff t) (hjet t).2).trans
      (hacc_g t)
  have hc_unit_h (t : ℝ) :
      (letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩;
        ‖curveVelocity IB c t‖ = 1) := by
    have hsq : (letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩;
        ‖curveVelocity IB c t‖ ^ 2) = 1 := by
      have h1 : h.inner (c t) (curveVelocity IB c t) (curveVelocity IB c t) = 1 := by
        rw [hinner_eq]
        let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
        change inner ℝ (curveVelocity IB c t) (curveVelocity IB c t) = 1
        rw [real_inner_self_eq_norm_sq, hc_unit_g t, one_pow]
      let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩
      rw [← real_inner_self_eq_norm_sq]
      exact h1
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩
    nlinarith [norm_nonneg (curveVelocity IB c t)]
  have hcl_h : h.IsClosedGeodesic c γ.period := ⟨hT_pos, hc_per, hc_geo_h, hc_unit_h⟩
  obtain ⟨β, hβ_per, hβ_base⟩ := Library.Jacobi.exists_trajectory_of_closed h hcl_h
  refine ⟨β, hβ_per, funext hβ_base, fun t ↦ ?_⟩
  have hpar_eq := conformal_alongCurve_eq g u N (hc_mdiff t) (hjet t).2
  refine ⟨hpar_eq.trans (hN_par t).1, ?_, ?_⟩
  · change h.inner (c t) (N t) (curveVelocity IB c t) = 0
    rw [hinner_eq]
    exact (hN_par t).2.1
  · change h.inner (c t) (N t) (N t) = 1
    rw [hinner_eq]
    exact (hN_par t).2.2

/-! ### Step 4 helper: transporting `periodicIndex` along curve and period equalities -/

/-- Apply `periodicIndex` to a marked orbit `β` after identifying its base curve and period
with given `c` and `T`. -/
private theorem periodicIndex_of_eq (h : SmoothMetric B M) (hh : NoConjugatePoints h)
    (β : MarkedOrbit h) {T : ℝ} (hT : β.period = T)
    {c : ℝ → M} (hc : (fun t : ℝ ↦ baseProjection h (geodesicFlow h t β.point)) = c)
    (σ : ℝ) (N : ∀ t : ℝ, TangentSpace IB (c t)) (y : ℝ → ℝ)
    (hdata : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨h.toRiemannianMetric⟩;
      (σ = -1 ∨ σ = 1) ∧
      ContMDiff 𝓘(ℝ) (IB).tangent ∞ (fun t : ℝ ↦ TotalSpace.mk' B (c t) (N t)) ∧
      (∀ t : ℝ, alongCurve (leviCivitaConnection IB M) c N t = 0 ∧
        inner ℝ (N t) (curveVelocity IB c t) = 0 ∧ inner ℝ (N t) (N t) = 1) ∧
      (∀ t : ℝ, ∃ ht : c (t + T) = c t, (ht ▸ N (t + T)) = σ • N t) ∧
      ContDiff ℝ ∞ y ∧
      (∀ t : ℝ, y (t + T) = σ * y t)) :
    0 ≤ ∫ t in (0 : ℝ)..T, (deriv y t) ^ 2 - h.scalarCurvature (c t) / 2 * y t ^ 2 := by
  subst hT
  subst hc
  exact GrassmannianYangyang.periodicIndex h hh β σ N y hdata

end Helpers

/-! ### Main theorem -/

/-- GE-S5-periodic. At every marked period, including every positive iterate,
the transverse return has no nonzero fixed vector. -/
theorem periodicNondegenerate
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (γ : MarkedOrbit g) :
    g.NondegenerateReturn γ.point γ.period := by
  intro h1
  let c : ℝ → M := fun t ↦ baseProjection g (geodesicFlow g t γ.point)
  -- Step 1: twisted scalar Jacobi solution at the full marked period.
  obtain ⟨σ, N, y, hσ, hN_sm, hN_par, hN_hol, hy_sm, hy_per, hy_init, hy_dper, hy_ode⟩ :=
    GrassmannianYangyang.periodicJacobi g γ h1
  -- Step 2: primitive marked orbit, isolated arc via `selfPairs`, and `T₀`-periodic bump `χ`.
  have hT₀_pos : 0 < (geodesicFlow g).minimalPeriod γ.point :=
    (geodesicFlow g).minimalPeriod_pos_iff.mpr
      ⟨γ.exists_apply_ne, γ.period, γ.period_pos.ne', γ.apply_period⟩
  let γ₀ : MarkedOrbit g :=
    { point := γ.point
      period := (geodesicFlow g).minimalPeriod γ.point
      period_pos := hT₀_pos
      apply_period := (geodesicFlow g).apply_minimalPeriod γ.point
      exists_apply_ne := γ.exists_apply_ne }
  have hT₀_le : γ₀.period ≤ γ.period :=
    (geodesicFlow g).minimalPeriod_le γ.apply_period γ.period_pos
  have hpairs_fin := (GrassmannianYangyang.selfPairs g γ₀ rfl).1
  let pairs : Set (ℝ × ℝ) := {p | p.1 ∈ Ico 0 γ₀.period ∧ p.2 ∈ Ico 0 γ₀.period ∧
    p.1 ≠ p.2 ∧ c p.1 = c p.2}
  obtain ⟨I, t₀, χ, hI_open, hI_sub, hI_disj, ht₀_I, hχ_per, hχ_sm, hχ_nn, hχ_supp, hχ_pos⟩ :=
    exists_periodic_bump_of_finite hT₀_pos (hpairs_fin.image Prod.fst)
  have hisol : ∀ s ∈ I, ∀ t ∈ Ico 0 γ₀.period, c s = c t → s = t := by
    intro s hs t ht hst
    by_contra hne
    have hmem : (s, t) ∈ pairs :=
      ⟨⟨(hI_sub hs).1.le, (hI_sub hs).2⟩, ht, hne, hst⟩
    exact Set.disjoint_left.mp hI_disj hs ⟨(s, t), hmem, rfl⟩
  -- Step 3: Fermi conformal control along `c` and small positive `ε` staying in the interior.
  obtain ⟨f, _, hf_jet⟩ := GrassmannianYangyang.fermiControls g γ₀ I hI_open hI_sub
    (fun _ : Fin 1 ↦ χ) (fun _ ↦ ⟨hχ_per, hχ_sm, hχ_nn, hχ_supp⟩) hisol
  have hcont_ray : Continuous (fun ε : ℝ ↦ g.conformal (ε • f 0)) :=
    g.continuous_conformal_ray (f 0)
  have hmem_nhds : (fun ε : ℝ ↦ g.conformal (ε • f 0)) ⁻¹'
      interior {k : SmoothMetric B M | NoConjugatePoints k} ∈ 𝓝 (0 : ℝ) := by
    refine hcont_ray.continuousAt.preimage_mem_nhds ?_
    simpa only [zero_smul, g.conformal_zero] using isOpen_interior.mem_nhds hg
  obtain ⟨δ, hδ, hδ_sub⟩ := Metric.nhds_basis_ball.mem_iff.mp hmem_nhds
  let ε : ℝ := δ / 2
  have hε : 0 < ε := half_pos hδ
  let h : SmoothMetric B M := conformalFamily g f (fun _ ↦ ε)
  have hh_eq : h = g.conformal (ε • f 0) := by
    simp [h, conformalFamily]
  have hh_nc : NoConjugatePoints h := by
    rw [hh_eq]
    exact interior_subset (hδ_sub (by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos hε]
      exact half_lt_self hδ))
  have hjet_t (t : ℝ) : (ε • f 0) (c t) = 0 ∧ mfderiv 𝓘(ℝ, B) 𝓘(ℝ) (ε • f 0) (c t) = 0 ∧
      h.scalarCurvature (c t) / 2 = g.scalarCurvature (c t) / 2 + ε * χ t := by
    have hj := hf_jet (fun _ ↦ ε) t
    dsimp only at hj
    have hsum_f : (∑ i : Fin 1, ε • f i) = ε • f 0 := by
      simp only [Finset.univ_unique, Fin.default_eq_zero, Finset.sum_singleton]
    have hsum_χ : (∑ i : Fin 1, ε * χ t) = ε * χ t := by
      simp only [Finset.univ_unique, Fin.default_eq_zero, Finset.sum_singleton]
    refine ⟨?_, ?_, ?_⟩
    · have h1 := hj.1; rw [hsum_f] at h1; exact h1
    · have h2 := hj.2.1; rw [hsum_f] at h2; exact h2
    · have h3 := hj.2.2.2.2; rw [hsum_χ] at h3; exact h3
  obtain ⟨β, hβ_per, hβ_base, hN_par_h⟩ :=
    conformal_preserves_orbit_and_normal g γ (ε • f 0) N
      (fun t ↦ ⟨(hjet_t t).1, (hjet_t t).2.1⟩) hN_par
  -- Step 4: nonnegative index from `periodicIndex` contradicts negative index from `bumpIndex`.
  have hnonneg : 0 ≤ ∫ t in (0 : ℝ)..γ.period,
      (deriv y t) ^ 2 - (g.scalarCurvature (c t) / 2 + ε * χ t) * y t ^ 2 := by
    have hidx := periodicIndex_of_eq (g.conformal (ε • f 0)) (hh_eq ▸ hh_nc) β hβ_per hβ_base
      σ N y ⟨hσ, hN_sm, hN_par_h, hN_hol, hy_sm, hy_per⟩
    refine hidx.trans_eq (intervalIntegral.integral_congr fun t _ ↦ ?_)
    rw [← hh_eq, (hjet_t t).2.2]
  have hc_cont : Continuous c := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    exact ((Library.Jacobi.trajectory_isClosedGeodesic g γ).2.2.1.contMDiffOn.continuousOn)
      |>.comp_continuous continuous_id (fun _ ↦ mem_univ _)
  have hK_cont : Continuous (fun t : ℝ ↦ g.scalarCurvature (c t) / 2) :=
    (g.continuous_scalarCurvature.comp hc_cont).div_const 2
  have hbump := GrassmannianYangyang.bumpIndex γ.period σ ε γ.period_pos hσ hε y
    (fun t ↦ g.scalarCurvature (c t) / 2) χ hy_sm hK_cont hχ_sm.continuous hy_init
    (by simpa only [zero_add] using hy_per 0)
    (by simpa only [zero_add] using hy_dper 0)
    hy_ode (fun t _ ↦ hχ_nn t)
    ⟨t₀, ⟨(hI_sub ht₀_I).1, (hI_sub ht₀_I).2.trans_le hT₀_le⟩, hχ_pos⟩
  linarith [hbump.1, hbump.2]

end GrassmannianYangyang.Provider
