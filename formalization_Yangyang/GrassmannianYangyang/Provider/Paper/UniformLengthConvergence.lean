module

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
public import Mathlib.Topology.UniformSpace.UniformConvergence
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.ConformalLogComparison
import GrassmannianYangyang.Frozen.Paper.ClassMinimizer
import GrassmannianYangyang.Frozen.Paper.Crofton
import Mathlib.Analysis.Calculus.MeanValue

/-!
# Uniform convergence on compact conformal balls (`GE-S5-uniform`)

Proves `GrassmannianYangyang.Provider.uniformLengthConvergence` from frozen
`GE-S5-log`, `GE-S5-exist`, and `GE-S4-crofton`.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private lemma exp_sub_abs_le {B y₁ y₂ : ℝ}
    (h1 : Real.exp y₁ ≤ B) (h2 : Real.exp y₂ ≤ B) :
    |Real.exp y₁ - Real.exp y₂| ≤ B * |y₁ - y₂| := by
  have aux : ∀ a b : ℝ, a ≤ b → Real.exp b ≤ B → Real.exp b - Real.exp a ≤ B * (b - a) := by
    intro a b hab hb
    rcases eq_or_lt_of_le hab with rfl | hlt
    · simp
    · obtain ⟨c, hc, hslope⟩ := exists_hasDerivAt_eq_slope Real.exp (fun x ↦ Real.exp x) hlt
        Real.continuous_exp.continuousOn (fun x _ ↦ Real.hasDerivAt_exp x)
      have hdiff : Real.exp b - Real.exp a = Real.exp c * (b - a) := by
        have hne : b - a ≠ 0 := sub_ne_zero.mpr hlt.ne'
        exact (div_eq_iff hne).mp hslope.symm
      rw [hdiff]
      exact mul_le_mul_of_nonneg_right ((Real.exp_le_exp.mpr hc.2.le).trans hb) (sub_nonneg.mpr hab)
  rcases le_total y₁ y₂ with hle | hle
  · rw [abs_of_nonpos (sub_nonpos.mpr (Real.exp_le_exp.mpr hle)), neg_sub,
      abs_of_nonpos (sub_nonpos.mpr hle), neg_sub]
    exact aux y₁ y₂ hle h2
  · rw [abs_of_nonneg (sub_nonneg.mpr (Real.exp_le_exp.mpr hle)),
      abs_of_nonneg (sub_nonneg.mpr hle)]
    exact aux y₂ y₁ hle h1

private lemma continuousOn_of_lipschitzOn {X : Type*} [PseudoMetricSpace X]
    {K : Set X} {g : X → ℝ} {C : ℝ} (hC : 0 ≤ C)
    (hLip : ∀ a ∈ K, ∀ t ∈ K, |g t - g a| ≤ C * dist t a) :
    ContinuousOn g K := by
  rw [Metric.continuousOn_iff]
  intro a ha ε hε
  refine ⟨ε / (C + 1), by positivity, fun t ht hdist ↦ ?_⟩
  rw [Real.dist_eq]
  have h1 : |g t - g a| ≤ C * dist t a := hLip a ha t ht
  have h2 : C * dist t a ≤ (C + 1) * dist t a := by nlinarith [dist_nonneg (x := t) (y := a)]
  have h3 : (C + 1) * dist t a < ε := by
    have hpos : (0 : ℝ) < C + 1 := by linarith
    exact (lt_div_iff₀' hpos).mp hdist
  linarith

private lemma tendstoUniformlyOn_of_lipschitz {X : Type*} [PseudoMetricSpace X]
    {K : Set X} (hK : IsCompact K) {F : ℕ → X → ℝ} {L : X → ℝ} {C : ℝ} (hC : 0 ≤ C)
    (hLipF : ∀ n, ∀ a ∈ K, ∀ t ∈ K, |F n t - F n a| ≤ C * dist t a)
    (hPt : ∀ t ∈ K, Tendsto (fun n ↦ F n t) atTop (𝓝 (L t))) :
    TendstoUniformlyOn F L atTop K := by
  have hLipL : ∀ a ∈ K, ∀ t ∈ K, |L t - L a| ≤ C * dist t a := fun a ha t ht ↦
    le_of_tendsto ((hPt t ht).sub (hPt a ha)).abs (Eventually.of_forall fun n ↦ hLipF n a ha t ht)
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  have hC1 : (0 : ℝ) < C + 1 := by linarith
  let δ : ℝ := ε / (3 * (C + 1))
  have hδ : 0 < δ := by positivity
  obtain ⟨S, hSK, hSfin, hScov⟩ := hK.elim_finite_subcover_image
    (fun (a : X) (_ : a ∈ K) ↦ Metric.isOpen_ball (x := a) (ε := δ))
    (fun x hx ↦ mem_biUnion hx (Metric.mem_ball_self hδ))
  have hN : ∀ a ∈ S, ∃ N : ℕ, ∀ n ≥ N, dist (L a) (F n a) < ε / 3 := by
    intro a ha
    obtain ⟨N, hNa⟩ := Metric.tendsto_atTop.mp (hPt a (hSK ha)) (ε / 3) (by positivity)
    exact ⟨N, fun n hn ↦ by rw [dist_comm]; exact hNa n hn⟩
  choose N hNa using hN
  let S' : Finset X := hSfin.toFinset
  let N₀ : ℕ := S'.attach.sup (fun a ↦ N a.val (hSfin.mem_toFinset.mp a.property))
  filter_upwards [eventually_ge_atTop N₀] with n hn t ht
  obtain ⟨a, haS, hta⟩ := mem_iUnion₂.mp (hScov ht)
  rw [Metric.mem_ball] at hta
  have haS' : a ∈ S' := hSfin.mem_toFinset.mpr haS
  have hNa' : N a haS ≤ n :=
    (Finset.le_sup (f := fun b : {x // x ∈ S'} ↦ N b.val (hSfin.mem_toFinset.mp b.property))
      (Finset.mem_attach S' ⟨a, haS'⟩)).trans hn
  have h1 : |L t - L a| ≤ C * dist t a := hLipL a (hSK haS) t ht
  have h2 : |L a - F n a| < ε / 3 := by simpa [Real.dist_eq] using hNa a haS n hNa'
  have h3 : |F n a - F n t| ≤ C * dist t a := by
    rw [abs_sub_comm]; exact hLipF n a (hSK haS) t ht
  have hCδ : C * dist t a < ε / 3 := by
    have hle : C * dist t a ≤ (C + 1) * dist t a := by nlinarith [dist_nonneg (x := t) (y := a)]
    have hlt : (C + 1) * dist t a < (C + 1) * δ := mul_lt_mul_of_pos_left hta hC1
    have heq : (C + 1) * δ = ε / 3 := by dsimp [δ]; field_simp [hC1.ne']
    linarith
  rw [Real.dist_eq]
  have htri : |L t - F n t| ≤ |L t - L a| + |L a - F n a| + |F n a - F n t| := by
    calc |L t - F n t|
        = |(L t - L a) + (L a - F n a) + (F n a - F n t)| := by ring_nf
      _ ≤ |(L t - L a) + (L a - F n a)| + |F n a - F n t| := abs_add_le _ _
      _ ≤ |L t - L a| + |L a - F n a| + |F n a - F n t| := by
        linarith [abs_add_le (L t - L a) (L a - F n a)]
  linarith

private lemma bounded_above_of_tendsto {u : ℕ → ℝ} {l : ℝ} (hu : Tendsto u atTop (𝓝 l)) :
    ∃ B : ℝ, 0 ≤ B ∧ ∀ n : ℕ, u n ≤ B := by
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hu 1 zero_lt_one
  let B₁ : ℝ := Finset.sup' (Finset.range (N + 1)) ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ N)⟩ u
  refine ⟨max 0 (max (l + 1) B₁), le_max_left _ _, fun n ↦ ?_⟩
  by_cases hn : n < N + 1
  · exact (Finset.le_sup' u (Finset.mem_range.mpr hn)).trans
      ((le_max_right _ _).trans (le_max_right _ _))
  · have hlt := hN n (by omega)
    rw [Real.dist_eq] at hlt
    exact (show u n ≤ l + 1 by linarith [(abs_lt.mp hlt).2]).trans
      ((le_max_left _ _).trans (le_max_right _ _))

private lemma uniform_of_logLip {m : ℕ} {R Mf : ℝ} (hR : 0 < R) (hMf : 0 ≤ Mf)
    {F : ℕ → EuclideanSpace ℝ (Fin m) → ℝ} {L : EuclideanSpace ℝ (Fin m) → ℝ}
    (hPos : ∀ n, ∀ t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R, 0 < F n t)
    (hLogLip : ∀ n, ∀ a ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R,
      ∀ t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R,
        |Real.log (F n t) - Real.log (F n a)| ≤ Mf * dist t a)
    (hPt : ∀ t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R,
      Tendsto (fun n ↦ F n t) atTop (𝓝 (L t))) :
    (∀ n : ℕ, ContinuousOn (F n) (Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R)) ∧
    TendstoUniformlyOn F L atTop (Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R) := by
  let K : Set (EuclideanSpace ℝ (Fin m)) := Metric.closedBall 0 R
  have h0K : (0 : EuclideanSpace ℝ (Fin m)) ∈ K := by simp [K, hR.le]
  obtain ⟨B₀, hB₀_nonneg, hB₀⟩ := bounded_above_of_tendsto (hPt 0 h0K)
  let B₁ : ℝ := B₀ * Real.exp (Mf * R)
  have hB₁_nonneg : 0 ≤ B₁ := by positivity
  have hF_le : ∀ n, ∀ t ∈ K, F n t ≤ B₁ := by
    intro n t ht
    have hdist : dist t 0 ≤ R := by simpa [K, Metric.mem_closedBall] using ht
    have hlog_le : Real.log (F n t) ≤ Real.log (F n 0) + Mf * R := by
      have h1 : Real.log (F n t) - Real.log (F n 0) ≤ Mf * dist t 0 :=
        (abs_le.mp (hLogLip n 0 h0K t ht)).2
      linarith [mul_le_mul_of_nonneg_left hdist hMf]
    calc F n t
        = Real.exp (Real.log (F n t)) := (Real.exp_log (hPos n t ht)).symm
      _ ≤ Real.exp (Real.log (F n 0) + Mf * R) := Real.exp_le_exp.mpr hlog_le
      _ = F n 0 * Real.exp (Mf * R) := by rw [Real.exp_add, Real.exp_log (hPos n 0 h0K)]
      _ ≤ B₁ := mul_le_mul_of_nonneg_right (hB₀ n) (Real.exp_pos _).le
  have hLipF : ∀ n, ∀ a ∈ K, ∀ t ∈ K, |F n t - F n a| ≤ (B₁ * Mf) * dist t a := by
    intro n a ha t ht
    have h1 := exp_sub_abs_le (B := B₁)
      (by rw [Real.exp_log (hPos n t ht)]; exact hF_le n t ht)
      (by rw [Real.exp_log (hPos n a ha)]; exact hF_le n a ha)
    rw [Real.exp_log (hPos n t ht), Real.exp_log (hPos n a ha)] at h1
    calc |F n t - F n a|
        ≤ B₁ * |Real.log (F n t) - Real.log (F n a)| := h1
      _ ≤ B₁ * (Mf * dist t a) := mul_le_mul_of_nonneg_left (hLogLip n a ha t ht) hB₁_nonneg
      _ = (B₁ * Mf) * dist t a := (mul_assoc _ _ _).symm
  exact ⟨fun n ↦ continuousOn_of_lipschitzOn (mul_nonneg hB₁_nonneg hMf) (hLipF n),
    tendstoUniformlyOn_of_lipschitz (isCompact_closedBall 0 R)
      (mul_nonneg hB₁_nonneg hMf) hLipF hPt⟩

private lemma sup_abs_linear_le {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [Nonempty M] {m : ℕ}
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (a t : EuclideanSpace ℝ (Fin m)) :
    (⨆ x : M, |∑ i : Fin m, (t i - a i) * f i x|) ≤
      (∑ i : Fin m, ⨆ x : M, |f i x|) * dist t a := by
  have hBdd : ∀ i : Fin m, BddAbove (range fun x : M ↦ |f i x|) := fun i ↦
    (isCompact_univ.image (continuous_abs.comp (f i).property.continuous)).bddAbove.mono
      (by rintro _ ⟨x, rfl⟩; exact ⟨x, mem_univ x, rfl⟩)
  refine ciSup_le fun x ↦ ?_
  calc |∑ i : Fin m, (t i - a i) * f i x|
      ≤ ∑ i : Fin m, |(t i - a i) * f i x| := Finset.abs_sum_le_sum_abs _ _
    _ = ∑ i : Fin m, |t i - a i| * |f i x| := by simp_rw [abs_mul]
    _ ≤ ∑ i : Fin m, dist t a * ⨆ y : M, |f i y| := by
        refine Finset.sum_le_sum fun i _ ↦ mul_le_mul ?_ (le_ciSup (hBdd i) x) (abs_nonneg _)
          dist_nonneg
        simpa [Real.norm_eq_abs, dist_eq_norm] using PiLp.norm_apply_le (t - a) i
    _ = (∑ i : Fin m, ⨆ y : M, |f i y|) * dist t a := by rw [← Finset.mul_sum, mul_comm]

private lemma sum_sup_abs_nonneg {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] (o : M) {m : ℕ}
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) :
    0 ≤ ∑ i : Fin m, ⨆ x : M, |f i x| :=
  Finset.sum_nonneg fun i _ ↦ (abs_nonneg (f i o)).trans
    (le_ciSup ((isCompact_univ.image (continuous_abs.comp (f i).property.continuous)).bddAbove.mono
      (by rintro _ ⟨x, rfl⟩; exact ⟨x, mem_univ x, rfl⟩)) o)

/-- Provider proof for `GE-S5-uniform` (`GrassmannianYangyang.uniformLengthConvergence`). -/
theorem uniformLengthConvergence
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g hAux : SmoothMetric B M) (o : M)
    (_hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    {m : ℕ} [NeZero m] (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    (_h1 : ∃ i : Fin m, ∀ x : M, f i x = 1) (R : ℝ) (hR : (0 : ℝ) < R)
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
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary δ z).val) →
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
          ∀ (F : ℕ → EuclideanSpace ℝ (Fin m) → ℝ) (L : EuclideanSpace ℝ (Fin m) → ℝ),
            (∀ t : EuclideanSpace ℝ (Fin m),
              t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R →
              ∃ Ct : (geodesicCurrents action).1,
                liouvilleCurrent (conformalFamily g f (fun i ↦ t i)) p hp Ct.val) →
            (∀ t : EuclideanSpace ℝ (Fin m),
              t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R →
              ∀ (Ct : (geodesicCurrents action).1)
                (hCt : liouvilleCurrent (conformalFamily g f (fun i ↦ t i)) p hp Ct.val),
                L t = currentLength (conformalFamily g f (fun i ↦ t i)) p hp action D Cg Ct hCt ∧
                ∀ n : ℕ, F n t =
                  w n * currentLength (conformalFamily g f (fun i ↦ t i)) p hp action D
                    (c n) Ct hCt) →
            (∀ n : ℕ, ContinuousOn (F n)
              (Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R)) ∧
            TendstoUniformlyOn F L atTop
              (Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R) := by
  intro _ _ _ _ e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg _hCg
    w δ c hw hδ _hVag hLim F L hEx hFL
  have : Nonempty M := ⟨o⟩
  refine uniform_of_logLip hR (sum_sup_abs_nonneg o f) ?_ ?_ ?_
  · intro n t ht
    obtain ⟨Ct, hCt⟩ := hEx t ht
    obtain ⟨γ, hγ, _⟩ :=
      GrassmannianYangyang.classMinimizer (conformalFamily g f (fun i ↦ t i)) (δ n) (hδ n).1
    have hcr := (GrassmannianYangyang.crofton (conformalFamily g f (fun i ↦ t i)) hAux
      (interior_subset (hBall t ht)) o e p hp hpe hdist deck boundary action hdeckE hdeckB hact
      D Ct hCt).2.2 γ (c n) ⟨δ n, Or.inl hγ, (hδ n).2⟩
    rw [(hFL t ht Ct hCt).2 n, hcr.2]; exact mul_pos (hw n) γ.period_pos
  · intro n a ha t ht
    obtain ⟨Ca, hCa⟩ := hEx a ha; obtain ⟨Ct, hCt⟩ := hEx t ht
    have hlog := GrassmannianYangyang.conformalLogComparison g hAux o f (fun i ↦ a i)
      (fun i ↦ t i) (hBall a ha) (hBall t ht) e p hp hpe hdist deck boundary action hdeckE
      hdeckB hact D (δ n) (hδ n).1 (c n) Ca Ct (hδ n).2 hCa hCt (w n) (hw n)
    rw [← (hFL t ht Ct hCt).2 n, ← (hFL a ha Ca hCa).2 n] at hlog
    exact hlog.trans (sup_abs_linear_le f a t)
  · intro t ht
    obtain ⟨Ct, hCt⟩ := hEx t ht; obtain ⟨hLt, hFt⟩ := hFL t ht Ct hCt
    simpa only [hLt, hFt] using hLim _ (interior_subset (hBall t ht)) Ct hCt

end GrassmannianYangyang.Provider
