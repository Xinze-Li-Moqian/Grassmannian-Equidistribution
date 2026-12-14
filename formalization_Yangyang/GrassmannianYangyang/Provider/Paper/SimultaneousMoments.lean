module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.ConformalFamily
public import GrassmannianYangyang.Frozen.Paper.CurrentLength
public import GrassmannianYangyang.Frozen.Paper.Represents
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.PenaltyMaximizers
import GrassmannianYangyang.Frozen.Paper.ConformalLengthVariation
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Topology.Algebra.Monoid

/-!
# Simultaneous weighted moments (`GE-S5-moments`)

Proves `GrassmannianYangyang.Provider.simultaneousMoments` from frozen
`GE-S5-penalty` (`penaltyMaximizers`) and `GE-S5-variation` (`conformalLengthVariation`).
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private lemma sum_update_mul {m : ℕ} (t : EuclideanSpace ℝ (Fin m)) (i : Fin m) (s : ℝ)
    (v : Fin m → ℝ) :
    (∑ j : Fin m, Function.update (fun k ↦ t k) i (t i + s) j * v j) =
      (∑ j : Fin m, t j * v j) + s * v i := by
  have h1 : (∑ j : Fin m, Function.update (fun k ↦ t k) i (t i + s) j * v j) =
      ∑ j : Fin m, (t j * v j + if j = i then s * v i else 0) := by
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    by_cases hj : j = i
    · subst hj; simp [add_mul]
    · simp [hj]
  rw [h1, Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ i]
  simp

private lemma continuous_lincomb {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] {m : ℕ} (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    (t : EuclideanSpace ℝ (Fin m)) : Continuous (fun x : M ↦ ∑ j : Fin m, t j * f j x) := by
  have haux : ∀ s : Finset (Fin m), Continuous (fun x : M ↦ ∑ j ∈ s, t j * f j x) := fun s ↦ by
    induction s using Finset.induction_on with
    | empty => simpa using continuous_const
    | insert k s hk ih =>
      simp only [Finset.sum_insert hk]
      exact (continuous_const.mul (f k).property.continuous).add ih
  exact haux Finset.univ

private lemma hasDerivAt_exp_area_integral
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) {m : ℕ}
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (t : EuclideanSpace ℝ (Fin m)) (i : Fin m) :
    HasDerivAt
      (fun s : ℝ ↦
        ∫ x : M, Real.exp (∑ j : Fin m, Function.update (fun k ↦ t k) i (t i + s) j * f j x)
          ∂(area g : Measure M))
      (∫ x : M, f i x * Real.exp (∑ j : Fin m, t j * f j x) ∂(area g : Measure M)) 0 := by
  simp_rw [sum_update_mul]
  let A : M → ℝ := fun x ↦ ∑ j : Fin m, t j * f j x
  have hA_cont : Continuous A := continuous_lincomb f t
  obtain ⟨MA, hMA⟩ := isCompact_univ.exists_bound_of_continuousOn hA_cont.continuousOn
  obtain ⟨My, hMy⟩ :=
    isCompact_univ.exists_bound_of_continuousOn (f i).property.continuous.continuousOn
  have hMy0 : 0 ≤ max My 0 := le_max_right _ _
  let My' : ℝ := max My 0
  have hMy' : ∀ x : M, |f i x| ≤ My' := fun x ↦
    (show |f i x| ≤ My from hMy x (mem_univ x)).trans (le_max_left My 0)
  have hMA' : ∀ x : M, A x ≤ max MA 0 := fun x ↦
    (le_abs_self _).trans ((Real.norm_eq_abs _ ▸ hMA x (mem_univ x)).trans (le_max_left MA 0))
  have hint : ∀ s : ℝ, Integrable (fun x : M ↦ Real.exp (A x + s * f i x)) (area g : Measure M) :=
    fun s ↦
      (Real.continuous_exp.comp (hA_cont.add (continuous_const.mul (f i).property.continuous)))
      |>.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hintD : Integrable (fun x : M ↦ f i x * Real.exp (A x)) (area g : Measure M) :=
    ((f i).property.continuous.mul (Real.continuous_exp.comp hA_cont))
      |>.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  rw [hasDerivAt_iff_tendsto_slope_zero, Metric.tendsto_nhds]
  intro ε hε
  let C : ℝ := Real.exp (max MA 0) * My' ^ 2 * ((area g).mass : ℝ)
  have hC : 0 ≤ C := by positivity
  let δ : ℝ := min (1 / (My' + 1)) (ε / (C + 1))
  have hδ : 0 < δ := lt_min (by positivity) (by positivity)
  filter_upwards [nhdsWithin_le_nhds (Metric.ball_mem_nhds (0 : ℝ) hδ),
    self_mem_nhdsWithin] with s hs_dist hs_ne
  have hs0 : s ≠ 0 := hs_ne
  have hs_abs : |s| < δ := by simpa [Metric.mem_ball, Real.dist_eq] using hs_dist
  have hs_le1 : ∀ x : M, |s * f i x| ≤ 1 := fun x ↦ by
    rw [abs_mul]
    have h2 : |s| * (My' + 1) < 1 := (lt_div_iff₀ (by positivity : (0 : ℝ) < My' + 1)).mp
      (lt_of_lt_of_le hs_abs (min_le_left _ _))
    nlinarith [hMy' x, abs_nonneg s]
  have hpt : ∀ x : M,
      ‖(Real.exp (A x + s * f i x) - Real.exp (A x)) - s * (f i x * Real.exp (A x))‖ ≤
        Real.exp (max MA 0) * My' ^ 2 * s ^ 2 := fun x ↦ by
    have hfac : (Real.exp (A x + s * f i x) - Real.exp (A x)) - s * (f i x * Real.exp (A x)) =
        Real.exp (A x) * (Real.exp (s * f i x) - 1 - s * f i x) := by rw [Real.exp_add]; ring
    rw [Real.norm_eq_abs, hfac, abs_mul, abs_of_pos (Real.exp_pos _)]
    calc Real.exp (A x) * |Real.exp (s * f i x) - 1 - s * f i x|
        ≤ Real.exp (max MA 0) * (s * f i x) ^ 2 := mul_le_mul (Real.exp_le_exp.mpr (hMA' x))
          (Real.abs_exp_sub_one_sub_id_le (hs_le1 x)) (abs_nonneg _) (Real.exp_pos _).le
      _ = Real.exp (max MA 0) * (f i x) ^ 2 * s ^ 2 := by ring
      _ ≤ Real.exp (max MA 0) * My' ^ 2 * s ^ 2 := by
          have hf2 : (f i x) ^ 2 ≤ My' ^ 2 := by
            rw [← sq_abs (f i x)]
            exact sq_le_sq' (by linarith [abs_nonneg (f i x), hMy' x]) (hMy' x)
          gcongr
  have hint0 : Integrable (fun x : M ↦ Real.exp (A x)) (area g : Measure M) := by simpa using hint 0
  have hsub :
      s⁻¹ • ((∫ x, Real.exp (A x + s * f i x) ∂(area g : Measure M)) -
          ∫ x, Real.exp (A x) ∂(area g : Measure M)) -
        ∫ x, f i x * Real.exp (A x) ∂(area g : Measure M) =
      s⁻¹ * ∫ x, ((Real.exp (A x + s * f i x) - Real.exp (A x)) -
        s * (f i x * Real.exp (A x))) ∂(area g : Measure M) := by
    have hsub_int : Integrable (fun x : M ↦ Real.exp (A x + s * f i x) - Real.exp (A x))
        (area g : Measure M) := (hint s).sub hint0
    have hmul_int : Integrable (fun x : M ↦ s * (f i x * Real.exp (A x)))
        (area g : Measure M) := hintD.const_mul s
    rw [integral_sub hsub_int hmul_int, integral_sub (hint s) hint0, integral_const_mul,
      smul_eq_mul, mul_sub]
    field_simp [hs0]
  simp only [zero_add]
  rw [Real.dist_eq, show (∫ x, Real.exp (A x + 0 * f i x) ∂(area g : Measure M)) =
      ∫ x, Real.exp (A x) ∂(area g : Measure M) by simp, hsub, abs_mul, abs_inv]
  have hint_le :=
    norm_integral_le_of_norm_le_const (μ := (area g : Measure M)) (Eventually.of_forall hpt)
  have hmass : ((area g : Measure M) univ).toReal = ((area g).mass : ℝ) := by
    rw [← FiniteMeasure.ennreal_mass]; rfl
  rw [Real.norm_eq_abs, Measure.real, hmass] at hint_le
  have hprod : |s|⁻¹ * |∫ x, ((Real.exp (A x + s * f i x) - Real.exp (A x)) -
      s * (f i x * Real.exp (A x))) ∂(area g : Measure M)| ≤ C * |s| := by
    calc _ ≤ |s|⁻¹ * (Real.exp (max MA 0) * My' ^ 2 * s ^ 2 * ((area g).mass : ℝ)) :=
          mul_le_mul_of_nonneg_left hint_le (inv_nonneg.mpr (abs_nonneg s))
      _ = C * |s| := by
          dsimp [C]; rw [← sq_abs s]; have habs : |s| ≠ 0 := abs_ne_zero.mpr hs0; field_simp [habs]
  have hlt : |s| * (C + 1) < ε :=
    (lt_div_iff₀ (by linarith : (0 : ℝ) < C + 1)).mp (lt_of_lt_of_le hs_abs (min_le_right _ _))
  nlinarith [abs_nonneg s]

private lemma hasDerivAt_norm_sq_update {m : ℕ} (t : EuclideanSpace ℝ (Fin m)) (i : Fin m) :
    HasDerivAt
      (fun s : ℝ ↦
        ‖(WithLp.toLp 2 (Function.update (fun k ↦ t k) i (t i + s)) :
          EuclideanSpace ℝ (Fin m))‖ ^ 2)
      (2 * t i) 0 := by
  have hEq : (fun s : ℝ ↦
      ‖(WithLp.toLp 2 (Function.update (fun k ↦ t k) i (t i + s)) :
        EuclideanSpace ℝ (Fin m))‖ ^ 2) =
      fun s : ℝ ↦ ∑ j : Fin m, (Function.update (fun k ↦ t k) i (t i + s) j) ^ 2 := by
    funext s
    rw [EuclideanSpace.norm_sq_eq]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    simp [Real.norm_eq_abs, sq_abs]
  rw [hEq]
  have hd : ∀ j ∈ (Finset.univ : Finset (Fin m)),
      HasDerivAt (fun s : ℝ ↦ (Function.update (fun k ↦ t k) i (t i + s) j) ^ 2)
        (if j = i then 2 * t i else 0) 0 := by
    intro j _
    by_cases hj : j = i
    · subst hj
      simp only [Function.update_self, ↓reduceIte]
      have h1 : HasDerivAt (fun s : ℝ ↦ t j + s) 1 0 := (hasDerivAt_id 0).const_add (t j)
      simpa using h1.fun_pow 2
    · simp only [Function.update_of_ne hj, hj, ↓reduceIte]
      exact hasDerivAt_const 0 ((t j) ^ 2)
  simpa using HasDerivAt.fun_sum hd

private lemma tendsto_exp_mul_area_integral
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) {m : ℕ}
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (i : Fin m)
    {R : ℝ} {t : ℕ → EuclideanSpace ℝ (Fin m)}
    (ht_bdd : ∀ n, ‖t n‖ ≤ R) (ht_zero : Tendsto t atTop (𝓝 0)) :
    Tendsto
      (fun n : ℕ ↦
        ∫ x : M, f i x * Real.exp (∑ j : Fin m, t n j * f j x) ∂(area g : Measure M))
      atTop (𝓝 (∫ x : M, f i x ∂(area g : Measure M))) := by
  have hBdd : ∀ j : Fin m, BddAbove (range fun x : M ↦ |f j x|) := fun j ↦
    (isCompact_univ.image (continuous_abs.comp (f j).property.continuous)).bddAbove.mono
      (by rintro _ ⟨x, rfl⟩; exact ⟨x, mem_univ x, rfl⟩)
  let Mf : ℝ := ∑ j : Fin m, ⨆ x : M, |f j x|
  let Mi : ℝ := ⨆ x : M, |f i x|
  have hMi : 0 ≤ Mi := (abs_nonneg _).trans (le_ciSup (hBdd i) (Classical.arbitrary M))
  have hR0 : 0 ≤ R := (norm_nonneg (t 0)).trans (ht_bdd 0)
  refine tendsto_integral_of_dominated_convergence (fun _ : M ↦ Mi * Real.exp (R * Mf)) ?_ ?_ ?_ ?_
  · intro n
    exact ((f i).property.continuous.mul
      (Real.continuous_exp.comp (continuous_lincomb f (t n)))).aestronglyMeasurable
  · exact integrable_const _
  · intro n
    refine Eventually.of_forall fun x ↦ ?_
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (Real.exp_pos _)]
    have hexp : ∑ j : Fin m, t n j * f j x ≤ R * Mf := by
      calc ∑ j : Fin m, t n j * f j x
          ≤ |∑ j : Fin m, t n j * f j x| := le_abs_self _
        _ ≤ ∑ j : Fin m, |t n j * f j x| := Finset.abs_sum_le_sum_abs _ _
        _ = ∑ j : Fin m, |t n j| * |f j x| := by simp_rw [abs_mul]
        _ ≤ ∑ j : Fin m, R * ⨆ y : M, |f j y| := by
            refine Finset.sum_le_sum fun j _ ↦
              mul_le_mul ?_ (le_ciSup (hBdd j) x) (abs_nonneg _) hR0
            have hnj : |t n j| ≤ ‖t n‖ := by
              simpa [Real.norm_eq_abs] using PiLp.norm_apply_le (t n) j
            exact hnj.trans (ht_bdd n)
        _ = R * Mf := (Finset.mul_sum _ _ _).symm
    exact mul_le_mul (le_ciSup (hBdd i) x) (Real.exp_le_exp.mpr hexp) (Real.exp_pos _).le hMi
  · refine Eventually.of_forall fun x ↦ ?_
    have hsum : Tendsto (fun n : ℕ ↦ ∑ j : Fin m, t n j * f j x) atTop (𝓝 0) := by
      have hcoord : ∀ j : Fin m, Tendsto (fun n : ℕ ↦ t n j * f j x) atTop (𝓝 0) := fun j ↦ by
        have hj : Tendsto (fun n : ℕ ↦ t n j) atTop (𝓝 (0 : ℝ)) := by
          simpa [Function.comp_def] using
            (EuclideanSpace.proj j).continuous.tendsto 0 |>.comp ht_zero
        simpa using hj.mul_const (f j x)
      have haux : ∀ s : Finset (Fin m),
          Tendsto (fun n : ℕ ↦ ∑ j ∈ s, t n j * f j x) atTop (𝓝 0) := fun s ↦ by
        induction s using Finset.induction_on with
        | empty => simp
        | insert k s hk ih =>
          simp only [Finset.sum_insert hk]
          simpa using (hcoord k).add ih
      exact haux Finset.univ
    simpa using (Real.continuous_exp.tendsto 0 |>.comp hsum).const_mul (f i x)

private lemma simultaneousMoments_core
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) {m : ℕ} (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    {R : ℝ} {F : ℕ → EuclideanSpace ℝ (Fin m) → ℝ}
    {t : ℕ → EuclideanSpace ℝ (Fin m)} {I : ℕ → Fin m → ℝ}
    (ht : ∀ n : ℕ, t n ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R ∧
      IsMaxOn (fun x ↦ F n x - (∫ y : M, Real.exp (∑ i : Fin m, x i * f i y)
        ∂(area g : Measure M)) - ‖x‖ ^ 2) (Metric.closedBall 0 R) (t n))
    (ht_zero : Tendsto t atTop (𝓝 (0 : EuclideanSpace ℝ (Fin m))))
    (ht_int : ∀ᶠ n : ℕ in atTop, ‖t n‖ < R)
    (hF_deriv : ∀ n : ℕ, ‖t n‖ < R → ∀ i : Fin m,
      HasDerivAt (fun s : ℝ ↦ F n (WithLp.toLp 2 (Function.update (fun j ↦ t n j) i (t n i + s))))
        (I n i) 0) :
    (∀ᶠ n : ℕ in atTop, ∀ i : Fin m,
      I n i = (∫ x : M, f i x * Real.exp (∑ j : Fin m, t n j * f j x)
        ∂(area g : Measure M)) + 2 * t n i) ∧
    ∀ i : Fin m, Tendsto (fun n : ℕ ↦ I n i) atTop
      (𝓝 (∫ x : M, f i x ∂(area g : Measure M))) := by
  have hEq : ∀ᶠ n : ℕ in atTop, ∀ i : Fin m, I n i =
      (∫ x : M, f i x * Real.exp (∑ j : Fin m, t n j * f j x) ∂(area g : Measure M)) +
        2 * t n i := by
    filter_upwards [ht_int] with n hn i
    let u : ℝ → EuclideanSpace ℝ (Fin m) :=
      fun s ↦ WithLp.toLp 2 (Function.update (fun j ↦ t n j) i (t n i + s))
    have hu_cont : Continuous u := (PiLp.continuous_toLp 2 (fun _ : Fin m ↦ ℝ)).comp
      (continuous_pi fun j ↦ by
        by_cases hj : j = i
        · subst hj; simp only [Function.update_self]; exact continuous_const.add continuous_id
        · simp only [Function.update_of_ne hj]; exact continuous_const)
    have hu0 : u 0 = t n := by ext j; by_cases hj : j = i <;> simp [u, hj]
    have hu_mem : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), u s ∈ Metric.closedBall 0 R :=
      Filter.mem_of_superset (hu_cont.continuousAt (Metric.isOpen_ball.mem_nhds
        (by simpa [hu0] using hn))) fun _ hs ↦ Metric.ball_subset_closedBall hs
    have hQ_d := ((hF_deriv n hn i).sub (hasDerivAt_exp_area_integral g f (t n) i)).sub
      (hasDerivAt_norm_sq_update (t n) i)
    have hmax : IsLocalMax (fun s : ℝ ↦ F n (u s) -
        (∫ y : M, Real.exp (∑ j : Fin m, (u s) j * f j y) ∂(area g : Measure M)) - ‖u s‖ ^ 2) 0 :=
      hu_mem.mono fun s hs ↦ by simpa [hu0] using (ht n).2 hs
    linarith [hmax.hasDerivAt_eq_zero hQ_d]
  refine ⟨hEq, fun i ↦ ?_⟩
  have h1 := tendsto_exp_mul_area_integral g f i
    (fun n ↦ by simpa [Metric.mem_closedBall, dist_zero_right] using (ht n).1) ht_zero
  have h2 : Tendsto (fun n : ℕ ↦ 2 * t n i) atTop (𝓝 0) := by
    simpa [Function.comp_def] using
      ((EuclideanSpace.proj i).continuous.tendsto 0 |>.comp ht_zero).const_mul 2
  exact (by simpa using h1.add h2 : Tendsto _ atTop _).congr'
    (hEq.mono fun n hn ↦ (hn i).symm)

private lemma eventually_update_mem_closedBall {m : ℕ} {R : ℝ}
    (x : EuclideanSpace ℝ (Fin m)) (hx : ‖x‖ < R) (i : Fin m) :
    ∀ᶠ s : ℝ in 𝓝 (0 : ℝ),
      (WithLp.toLp 2 (Function.update (fun j ↦ x j) i (x i + s)) :
        EuclideanSpace ℝ (Fin m)) ∈ Metric.closedBall 0 R := by
  let u : ℝ → EuclideanSpace ℝ (Fin m) :=
    fun s ↦ WithLp.toLp 2 (Function.update (fun j ↦ x j) i (x i + s))
  have hu_cont : Continuous u := (PiLp.continuous_toLp 2 (fun _ : Fin m ↦ ℝ)).comp
    (continuous_pi fun j ↦ by
      by_cases hj : j = i
      · subst hj; simp only [Function.update_self]; exact continuous_const.add continuous_id
      · simp only [Function.update_of_ne hj]; exact continuous_const)
  exact Filter.mem_of_superset (hu_cont.continuousAt (Metric.isOpen_ball.mem_nhds
    (by simpa [show u 0 = x by ext j; by_cases hj : j = i <;> simp [u, hj]] using hx)))
    fun _ hs ↦ Metric.ball_subset_closedBall hs

/-- Provider proof for `GE-S5-moments` (`GrassmannianYangyang.simultaneousMoments`). -/
theorem simultaneousMoments
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g hAux : SmoothMetric B M) (o : M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    {m : ℕ} [NeZero m] (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    (h1 : ∃ i : Fin m, ∀ x : M, f i x = 1) (R : ℝ) (hR : (0 : ℝ) < R)
    (hBall : ∀ t : EuclideanSpace ℝ (Fin m),
      t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R →
        conformalFamily g f (fun i ↦ t i) ∈
          interior {k : SmoothMetric B M | NoConjugatePoints k}) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(hAux.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ u w : ℂ, ‖u‖ = 1 ∧ ‖w‖ = 1 ∧ u ≠ w ∧ (u + w, u * w) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o, let z : ℂ := (e x).val; let w : ℂ := (e y).val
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
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (u w : circle) (q : E),
          q.val = (u.val + w.val, u.val * w.val) →
            (action δ q).val = ((boundary δ u).val + (boundary δ w).val,
              (boundary δ u).val * (boundary δ w).val)) →
        letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (Cg : (geodesicCurrents action).1) (_hCg : liouvilleCurrent g p hp Cg.val)
          (w : ℕ → ℝ) (δ : ℕ → FundamentalGroup M o) (c : ℕ → (geodesicCurrents action).1),
          (∀ n : ℕ, (0 : ℝ) < w n) →
          (∀ n : ℕ, δ n ≠ 1 ∧ (closedCurveCurrent g o boundary).1 (δ n) (c n).val) →
          Tendsto (fun n : ℕ ↦ ENNReal.ofReal (w n) • (c n).val) atTop (𝓝 Cg.val) →
          (∀ (h : SmoothMetric B M), NoConjugatePoints h →
            ∀ (Ch : (geodesicCurrents action).1) (hCh : liouvilleCurrent h p hp Ch.val),
              Tendsto (fun n : ℕ ↦ w n * currentLength h p hp action D (c n) Ch hCh) atTop
                (𝓝 (currentLength h p hp action D Cg Ch hCh))) →
          ∀ (F : ℕ → EuclideanSpace ℝ (Fin m) → ℝ),
            (∀ t : EuclideanSpace ℝ (Fin m),
              t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R →
              ∃ Ct : (geodesicCurrents action).1,
                liouvilleCurrent (conformalFamily g f (fun i ↦ t i)) p hp Ct.val) →
            (∀ t : EuclideanSpace ℝ (Fin m),
              t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R →
              ∀ (Ct : (geodesicCurrents action).1)
                (hCt : liouvilleCurrent (conformalFamily g f (fun i ↦ t i)) p hp Ct.val) (n : ℕ),
                F n t = w n * currentLength (conformalFamily g f (fun i ↦ t i)) p hp action D
                  (c n) Ct hCt) →
            let K : Set (EuclideanSpace ℝ (Fin m)) :=
              Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R
            let Q : ℕ → EuclideanSpace ℝ (Fin m) → ℝ := fun n t ↦ F n t -
              (∫ x : M, Real.exp (∑ i : Fin m, t i * f i x) ∂(area g : Measure M)) - ‖t‖ ^ 2
            ∀ (t : ℕ → EuclideanSpace ℝ (Fin m)), (∀ n : ℕ, t n ∈ K ∧ IsMaxOn (Q n) K (t n)) →
              ∀ (a : ∀ n : ℕ, MarkedOrbit (conformalFamily g f (fun i ↦ t n i))),
                (∀ n : ℕ, Represents (conformalFamily g f (fun i ↦ t n i)) (δ n) (a n)) →
                let I : ℕ → Fin m → ℝ := fun n i ↦ w n * ∫ u in (0 : ℝ)..(a n).period,
                  f i (baseProjection (conformalFamily g f (fun j ↦ t n j))
                    (geodesicFlow (conformalFamily g f (fun j ↦ t n j)) u (a n).point))
                (∀ᶠ n : ℕ in atTop, ∀ i : Fin m, I n i =
                  (∫ x : M, f i x * Real.exp (∑ j : Fin m, t n j * f j x)
                    ∂(area g : Measure M)) + 2 * t n i) ∧
                ∀ i : Fin m, Tendsto (fun n : ℕ ↦ I n i) atTop
                  (𝓝 (∫ x : M, f i x ∂(area g : Measure M))) := by
  intro _ _ _ _ e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg
    w δ c hw hδ hVag hLim F hEx hF K Q t ht a ha I
  have : Nonempty M := ⟨o⟩
  obtain ⟨ht_zero, ht_int⟩ := (GrassmannianYangyang.penaltyMaximizers g hAux o hg f h1 R hR hBall
    e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg w δ c hw hδ hVag hLim F
    hEx hF).2 t ht
  refine simultaneousMoments_core g f ht ht_zero ht_int fun n hn i ↦ ?_
  let u : ℝ → EuclideanSpace ℝ (Fin m) :=
    fun s ↦ WithLp.toLp 2 (Function.update (fun j ↦ t n j) i (t n i + s))
  have hu_mem : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), u s ∈ K := eventually_update_mem_closedBall (t n) hn i
  have hL : HasDerivAt (fun s : ℝ ↦ (w n)⁻¹ * F n (u s))
      (∫ τ in (0 : ℝ)..(a n).period, f i (baseProjection _ (geodesicFlow _ τ (a n).point))) 0 :=
    GrassmannianYangyang.conformalLengthVariation g hAux o f (fun j ↦ t n j)
      (hBall (t n) (ht n).1) i e p hp hpe hdist deck boundary action hdeckE hdeckB hact D
      (δ n) (hδ n).1 (c n) (hδ n).2 (a n) (ha n) (fun s ↦ (w n)⁻¹ * F n (u s))
      (hu_mem.mono fun s hs Cs hCs ↦ by rw [hF (u s) hs Cs hCs n, inv_mul_cancel_left₀ (hw n).ne'])
      (hu_mem.mono fun s hs ↦ hEx (u s) hs)
  simpa [I, mul_inv_cancel_left₀ (hw n).ne'] using hL.const_mul (w n)

end GrassmannianYangyang.Provider
