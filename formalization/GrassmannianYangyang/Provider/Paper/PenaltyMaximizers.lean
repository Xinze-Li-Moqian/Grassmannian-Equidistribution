module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.ConformalFamily
public import GrassmannianYangyang.Frozen.Paper.CurrentLength
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.UniformLengthConvergence
import GrassmannianYangyang.Frozen.Paper.CurrentLengthBound
import GrassmannianYangyang.Frozen.Paper.Crofton
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Topology.Algebra.Monoid

/-!
# Interior maximizing parameters tend to zero (`GE-S5-penalty`)

Proves `GrassmannianYangyang.Provider.penaltyMaximizers` from frozen
`GE-S5-uniform`, `GE-L4.2`, and `GE-S4-crofton`.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private lemma exp_sub_abs_le' {B y₁ y₂ : ℝ}
    (h1 : Real.exp y₁ ≤ B) (h2 : Real.exp y₂ ≤ B) :
    |Real.exp y₁ - Real.exp y₂| ≤ B * |y₁ - y₂| := by
  have aux : ∀ a b : ℝ, a ≤ b → Real.exp b ≤ B → Real.exp b - Real.exp a ≤ B * (b - a) := by
    intro a b hab hb
    rcases eq_or_lt_of_le hab with rfl | hlt
    · simp
    · obtain ⟨c, hc, hslope⟩ := exists_hasDerivAt_eq_slope Real.exp (fun x ↦ Real.exp x) hlt
        Real.continuous_exp.continuousOn (fun x _ ↦ Real.hasDerivAt_exp x)
      have hdiff : Real.exp b - Real.exp a = Real.exp c * (b - a) :=
        (div_eq_iff (sub_ne_zero.mpr hlt.ne')).mp hslope.symm
      rw [hdiff]
      exact mul_le_mul_of_nonneg_right ((Real.exp_le_exp.mpr hc.2.le).trans hb) (sub_nonneg.mpr hab)
  rcases le_total y₁ y₂ with hle | hle
  · rw [abs_of_nonpos (sub_nonpos.mpr (Real.exp_le_exp.mpr hle)), neg_sub,
      abs_of_nonpos (sub_nonpos.mpr hle), neg_sub]
    exact aux y₁ y₂ hle h2
  · rw [abs_of_nonneg (sub_nonneg.mpr (Real.exp_le_exp.mpr hle)),
      abs_of_nonneg (sub_nonneg.mpr hle)]
    exact aux y₂ y₁ hle h1

private lemma continuous_exp_area_integral
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) {m : ℕ}
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) :
    Continuous (fun t : EuclideanSpace ℝ (Fin m) ↦
      ∫ x : M, Real.exp (∑ i : Fin m, t i * f i x) ∂(area g : Measure M)) := by
  have hBdd : ∀ i : Fin m, BddAbove (range fun x : M ↦ |f i x|) := fun i ↦
    (isCompact_univ.image (continuous_abs.comp (f i).property.continuous)).bddAbove.mono
      (by rintro _ ⟨x, rfl⟩; exact ⟨x, mem_univ x, rfl⟩)
  let Mf : ℝ := ∑ i : Fin m, ⨆ x : M, |f i x|
  have hMf : 0 ≤ Mf := Finset.sum_nonneg fun i _ ↦
    (abs_nonneg _).trans (le_ciSup (hBdd i) (Classical.arbitrary M))
  have hlin : ∀ (t a : EuclideanSpace ℝ (Fin m)) (x : M),
      |(∑ i : Fin m, t i * f i x) - (∑ i : Fin m, a i * f i x)| ≤ Mf * dist t a := by
    intro t a x
    rw [← Finset.sum_sub_distrib]
    calc |∑ i : Fin m, (t i * f i x - a i * f i x)|
        ≤ ∑ i : Fin m, |(t i - a i) * f i x| := by
          simpa only [sub_mul] using Finset.abs_sum_le_sum_abs _ _
      _ = ∑ i : Fin m, |t i - a i| * |f i x| := by simp_rw [abs_mul]
      _ ≤ ∑ i : Fin m, dist t a * ⨆ y : M, |f i y| := by
          refine Finset.sum_le_sum fun i _ ↦ mul_le_mul ?_ (le_ciSup (hBdd i) x) (abs_nonneg _)
            dist_nonneg
          simpa [Real.norm_eq_abs, dist_eq_norm] using PiLp.norm_apply_le (t - a) i
      _ = Mf * dist t a := by rw [← Finset.mul_sum, mul_comm]
  rw [continuous_iff_continuousAt]
  intro t₀
  rw [Metric.continuousAt_iff]
  intro ε hε
  let C : ℝ := Real.exp (Mf * (‖t₀‖ + 1)) * Mf * ((area g).mass : ℝ)
  have hC : 0 ≤ C := by positivity
  refine ⟨min 1 (ε / (C + 1)), lt_min zero_lt_one (by positivity), fun t ht ↦ ?_⟩
  have ht1 : dist t t₀ < 1 := lt_of_lt_of_le ht (min_le_left _ _)
  have ht2 : dist t t₀ < ε / (C + 1) := lt_of_lt_of_le ht (min_le_right _ _)
  have hint : ∀ u : EuclideanSpace ℝ (Fin m),
      Integrable (fun x : M ↦ Real.exp (∑ i : Fin m, u i * f i x)) (area g : Measure M) := by
    intro u
    have hsum_cont : Continuous (fun x : M ↦ ∑ i : Fin m, u i * f i x) := by
      have haux : ∀ s : Finset (Fin m), Continuous (fun x : M ↦ ∑ i ∈ s, u i * f i x) := fun s ↦ by
        classical
        induction s using Finset.induction_on with
        | empty => simpa using continuous_const
        | insert j s hj ih =>
          simp only [Finset.sum_insert hj]
          exact (continuous_const.mul (f j).property.continuous).add ih
      exact haux Finset.univ
    exact (Real.continuous_exp.comp hsum_cont).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  rw [Real.dist_eq, ← integral_sub (hint t) (hint t₀)]
  have hpt : ∀ x : M,
      ‖Real.exp (∑ i : Fin m, t i * f i x) - Real.exp (∑ i : Fin m, t₀ i * f i x)‖ ≤
        Real.exp (Mf * (‖t₀‖ + 1)) * (Mf * dist t t₀) := by
    intro x
    have hnorm : ‖t‖ ≤ ‖t₀‖ + 1 := by
      have : ‖t‖ - ‖t₀‖ ≤ ‖t - t₀‖ := norm_sub_norm_le t t₀
      rw [dist_eq_norm] at ht1; linarith
    have h1 : Real.exp (∑ i : Fin m, t i * f i x) ≤ Real.exp (Mf * (‖t₀‖ + 1)) := by
      apply Real.exp_le_exp.mpr
      have := hlin t 0 x
      simp only [PiLp.zero_apply, zero_mul, Finset.sum_const_zero, sub_zero,
        dist_zero_right] at this
      exact ((le_abs_self _).trans this).trans (mul_le_mul_of_nonneg_left hnorm hMf)
    have h2 : Real.exp (∑ i : Fin m, t₀ i * f i x) ≤ Real.exp (Mf * (‖t₀‖ + 1)) := by
      apply Real.exp_le_exp.mpr
      have := hlin t₀ 0 x
      simp only [PiLp.zero_apply, zero_mul, Finset.sum_const_zero, sub_zero,
        dist_zero_right] at this
      exact ((le_abs_self _).trans this).trans (mul_le_mul_of_nonneg_left (by linarith) hMf)
    rw [Real.norm_eq_abs]
    exact (exp_sub_abs_le' h1 h2).trans
      (mul_le_mul_of_nonneg_left (hlin t t₀ x) (Real.exp_pos _).le)
  have hle :=
    norm_integral_le_of_norm_le_const (μ := (area g : Measure M)) (Eventually.of_forall hpt)
  have hmass : ((area g : Measure M) univ).toReal = ((area g).mass : ℝ) := by
    rw [← FiniteMeasure.ennreal_mass]; rfl
  rw [Real.norm_eq_abs, Measure.real, hmass] at hle
  have hle' : |∫ x : M, (Real.exp (∑ i : Fin m, t i * f i x) -
      Real.exp (∑ i : Fin m, t₀ i * f i x)) ∂(area g : Measure M)| ≤ C * dist t t₀ := by
    calc _ ≤ Real.exp (Mf * (‖t₀‖ + 1)) * (Mf * dist t t₀) * ((area g).mass : ℝ) := hle
      _ = C * dist t t₀ := by dsimp [C]; ring
  have h3 : (C + 1) * dist t t₀ < ε := (lt_div_iff₀' (by linarith : (0 : ℝ) < C + 1)).mp ht2
  nlinarith [dist_nonneg (x := t) (y := t₀)]

private lemma penaltyMaximizers_aux {m : ℕ} {R : ℝ} (hR : 0 < R)
    {F : ℕ → EuclideanSpace ℝ (Fin m) → ℝ} {L E : EuclideanSpace ℝ (Fin m) → ℝ}
    (hContF : ∀ n : ℕ, ContinuousOn (F n) (Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R))
    (hContE : Continuous E)
    (hUnif : TendstoUniformlyOn F L atTop (Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R))
    (hLe : ∀ t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R, L t ≤ E t)
    (hZero : L 0 = E 0) :
    let K : Set (EuclideanSpace ℝ (Fin m)) := Metric.closedBall 0 R
    let Q : ℕ → EuclideanSpace ℝ (Fin m) → ℝ := fun n t ↦ F n t - E t - ‖t‖ ^ 2
    (∀ n : ℕ, ∃ x : EuclideanSpace ℝ (Fin m), x ∈ K ∧ IsMaxOn (Q n) K x) ∧
    ∀ t : ℕ → EuclideanSpace ℝ (Fin m),
      (∀ n : ℕ, t n ∈ K ∧ IsMaxOn (Q n) K (t n)) →
        Tendsto t atTop (𝓝 (0 : EuclideanSpace ℝ (Fin m))) ∧
        ∀ᶠ n : ℕ in atTop, ‖t n‖ < R := by
  intro K Q
  have h0K : (0 : EuclideanSpace ℝ (Fin m)) ∈ K := by simp [K, hR.le]
  have hContQ : ∀ n : ℕ, ContinuousOn (Q n) K := fun n ↦
    ((hContF n).sub hContE.continuousOn).sub (continuous_norm.pow 2).continuousOn
  have hMax : ∀ n : ℕ, ∃ x ∈ K, IsMaxOn (Q n) K x := fun n ↦
    (isCompact_closedBall (0 : EuclideanSpace ℝ (Fin m)) R).exists_isMaxOn ⟨0, h0K⟩ (hContQ n)
  refine ⟨hMax, fun t ht ↦ ?_⟩
  let Qlim : EuclideanSpace ℝ (Fin m) → ℝ := fun x ↦ L x - E x - ‖x‖ ^ 2
  have hUnifQ : TendstoUniformlyOn Q Qlim atTop K := by
    rw [Metric.tendstoUniformlyOn_iff] at hUnif ⊢
    intro ε hε
    filter_upwards [hUnif ε hε] with n hn x hx
    have hdiff : Qlim x - Q n x = L x - F n x := by dsimp [Qlim, Q]; ring
    simpa only [Real.dist_eq, hdiff] using hn x hx
  have hTend : Tendsto t atTop (𝓝 (0 : EuclideanSpace ℝ (Fin m))) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := eventually_atTop.mp (Metric.tendstoUniformlyOn_iff.mp hUnifQ (ε ^ 2 / 2)
      (by positivity))
    refine ⟨N, fun n hn ↦ ?_⟩
    have h0 := hN n hn 0 h0K
    have htn := hN n hn (t n) (ht n).1
    rw [Real.dist_eq] at h0 htn
    have hQ0 : Qlim 0 = 0 := by simp [Qlim, hZero]
    have hQtn : Qlim (t n) ≤ -‖t n‖ ^ 2 := by linarith [hLe (t n) (ht n).1]
    have hmax : Q n 0 ≤ Q n (t n) := (ht n).2 h0K
    have hsq : ‖t n‖ ^ 2 < ε ^ 2 := by linarith [(abs_lt.mp h0).2, (abs_lt.mp htn).1]
    rw [dist_zero_right]
    nlinarith [norm_nonneg (t n)]
  exact ⟨hTend, (Metric.tendsto_nhds.mp hTend R hR).mono fun n hn ↦ by
    simpa [dist_zero_right] using hn⟩

private lemma sum_smul_apply {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] {m : ℕ} (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    (t : EuclideanSpace ℝ (Fin m)) (x : M) :
    (∑ i : Fin m, t i • f i) x = ∑ i : Fin m, t i * f i x := by
  have haux : ∀ s : Finset (Fin m), (∑ i ∈ s, t i • f i) x = ∑ i ∈ s, t i * f i x := fun s ↦ by
    induction s using Finset.induction_on with
    | empty => simp
    | insert a s ha ih => simp [Finset.sum_insert ha, ih]
  exact haux Finset.univ

private lemma integral_one_area {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) {m : ℕ} (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) :
    ∫ x : M, Real.exp (∑ i : Fin m, (0 : EuclideanSpace ℝ (Fin m)) i * f i x)
      ∂(area g : Measure M) = ((area g).mass : ℝ) := by
  have hmass : ((area g : Measure M) univ).toReal = ((area g).mass : ℝ) := by
    rw [← FiniteMeasure.ennreal_mass]; rfl
  simp [Measure.real, hmass]

/-- Provider proof for `GE-S5-penalty` (`GrassmannianYangyang.penaltyMaximizers`). -/
theorem penaltyMaximizers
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
            (∀ t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R,
              ∃ Ct : (geodesicCurrents action).1,
                liouvilleCurrent (conformalFamily g f (fun i ↦ t i)) p hp Ct.val) →
            (∀ t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R,
              ∀ (Ct : (geodesicCurrents action).1)
                (hCt : liouvilleCurrent (conformalFamily g f (fun i ↦ t i)) p hp Ct.val) (n : ℕ),
                F n t = w n * currentLength (conformalFamily g f (fun i ↦ t i)) p hp action D
                  (c n) Ct hCt) →
            let K : Set (EuclideanSpace ℝ (Fin m)) := Metric.closedBall 0 R
            let Q : ℕ → EuclideanSpace ℝ (Fin m) → ℝ := fun n t ↦ F n t -
              (∫ x : M, Real.exp (∑ i : Fin m, t i * f i x) ∂(area g : Measure M)) - ‖t‖ ^ 2
            (∀ n : ℕ, ∃ x : EuclideanSpace ℝ (Fin m), x ∈ K ∧ IsMaxOn (Q n) K x) ∧
            ∀ t : ℕ → EuclideanSpace ℝ (Fin m), (∀ n : ℕ, t n ∈ K ∧ IsMaxOn (Q n) K (t n)) →
              Tendsto t atTop (𝓝 (0 : EuclideanSpace ℝ (Fin m))) ∧
              ∀ᶠ n : ℕ in atTop, ‖t n‖ < R := by
  intro _ _ _ _ e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg
    w δ c hw hδ hVag hLim F hEx hF
  classical
  have : Nonempty M := ⟨o⟩
  let K : Set (EuclideanSpace ℝ (Fin m)) := Metric.closedBall 0 R
  let L : EuclideanSpace ℝ (Fin m) → ℝ := fun t ↦ if ht : t ∈ K then currentLength
    (conformalFamily g f (fun i ↦ t i)) p hp action D Cg (hEx t ht).choose (hEx t ht).choose_spec
    else 0
  have hL : ∀ t ∈ K, ∀ (Ct : (geodesicCurrents action).1)
      (hCt : liouvilleCurrent (conformalFamily g f (fun i ↦ t i)) p hp Ct.val),
      L t = currentLength (conformalFamily g f (fun i ↦ t i)) p hp action D Cg Ct hCt :=
    fun t ht Ct hCt ↦ by
    have h1 := hLim _ (interior_subset (hBall t ht)) (hEx t ht).choose (hEx t ht).choose_spec
    have h2 := hLim _ (interior_subset (hBall t ht)) Ct hCt
    simp_rw [← hF t ht (hEx t ht).choose (hEx t ht).choose_spec] at h1
    simp_rw [← hF t ht Ct hCt] at h2; simpa [L, ht] using tendsto_nhds_unique h1 h2
  have hUnif := GrassmannianYangyang.uniformLengthConvergence g hAux o hg f h1 R hR hBall e p hp
    hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg w δ c hw hδ hVag hLim F L hEx
    (fun t ht Ct hCt ↦ ⟨hL t ht Ct hCt, hF t ht Ct hCt⟩)
  refine penaltyMaximizers_aux hR hUnif.1 (continuous_exp_area_integral g f) hUnif.2
    (fun t ht ↦ ?_) ?_
  · obtain ⟨Ct, hCt⟩ := hEx t ht; rw [hL t ht Ct hCt]
    simpa [sum_smul_apply] using (GrassmannianYangyang.currentLengthBound g _ hAux
      (interior_subset hg) (interior_subset (hBall t ht)) o e p hp hpe hdist deck boundary action
      hdeckE hdeckB hact D Cg Ct hCg hCt).2 (∑ i : Fin m, t i • f i) rfl
  · have h0K : (0 : EuclideanSpace ℝ (Fin m)) ∈ K := by simp [K, hR.le]
    have hg0 : conformalFamily g f (fun i ↦ (0 : EuclideanSpace ℝ (Fin m)) i) = g := by
      simp [conformalFamily]
    rw [hL 0 h0K Cg (hg0.symm ▸ hCg), (GrassmannianYangyang.crofton _ hAux (interior_subset
      (hBall 0 h0K)) o e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg
      (hg0.symm ▸ hCg)).2.1, hg0, integral_one_area]

end GrassmannianYangyang.Provider
