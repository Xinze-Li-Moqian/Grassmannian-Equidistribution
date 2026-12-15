module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.GeodesicCurrents.ClosedCurveCurrent
public import Grassmannian.Geometry.Riemannian.ConformalFamily
public import Grassmannian.Geometry.GeodesicCurrents.CurrentLength
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import Grassmannian.Paper.Theorem_1_4.Proposition_6_2.UniformLengthConvergence
import Grassmannian.Paper.Theorem_1_4.Lemma_5_2.Proof
import Grassmannian.Paper.Theorem_1_4.Currents.Crofton
import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Topology.Algebra.Monoid

/-!
# Interior maximizing parameters tend to zero (`GE-S5-penalty`)

Proves `Grassmannian.Surfaces.penaltyMaximizers` from
`GE-S5-uniform`, `GE-L4.2`, and `GE-S4-crofton`.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- Integrating any continuous test against a finite conformal family gives a
continuous moment. Joint continuity on the compact base suffices. -/
theorem continuous_conformal_moment {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] {μ : Measure X} [IsFiniteMeasure μ]
    {m : ℕ} {f : Fin m → X → ℝ} {b : X → ℝ} (hf : ∀ i, Continuous (f i)) (hb : Continuous b) :
    Continuous (fun t : EuclideanSpace ℝ (Fin m) ↦
      ∫ x, b x * Real.exp (∑ j : Fin m, t j * f j x) ∂μ) := by
  let F := fun (t : EuclideanSpace ℝ (Fin m)) (x : X) ↦
    b x * Real.exp (∑ j : Fin m, t j * f j x)
  have hc : Continuous F.uncurry :=
    (hb.comp continuous_snd).mul (Real.continuous_exp.comp (continuous_finsetSum _ fun j _ ↦
      ((EuclideanSpace.proj j).continuous.comp continuous_fst).mul ((hf j).comp continuous_snd)))
  simpa only [Measure.restrict_univ] using
    continuous_parametric_integral_of_continuous (μ := μ) hc isCompact_univ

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

/-- Proof of `GE-S5-penalty` (`Grassmannian.Surfaces.penaltyMaximizers`). -/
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
  have hUnif := Grassmannian.Surfaces.uniformLengthConvergence g hAux o hg f h1 R hR hBall e p hp
    hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg w δ c hw hδ hVag hLim F L hEx
    (fun t ht Ct hCt ↦ ⟨hL t ht Ct hCt, hF t ht Ct hCt⟩)
  have hE := continuous_conformal_moment (μ := (area g : Measure M)) (f := fun i x ↦ f i x)
    (b := fun _ ↦ 1) (fun i ↦ (f i).property.continuous) continuous_const
  simp only [one_mul] at hE
  refine penaltyMaximizers_aux hR hUnif.1 hE hUnif.2
    (fun t ht ↦ ?_) ?_
  · obtain ⟨Ct, hCt⟩ := hEx t ht; rw [hL t ht Ct hCt]
    simpa [sum_smul_apply] using (Grassmannian.Surfaces.currentLengthBound g _ hAux
      (interior_subset hg) (interior_subset (hBall t ht)) o e p hp hpe hdist deck boundary action
      hdeckE hdeckB hact D Cg Ct hCg hCt).2 (∑ i : Fin m, t i • f i) rfl
  · have h0K : (0 : EuclideanSpace ℝ (Fin m)) ∈ K := by simp [K, hR.le]
    have hg0 : conformalFamily g f (fun i ↦ (0 : EuclideanSpace ℝ (Fin m)) i) = g := by
      simp [conformalFamily]
    rw [hL 0 h0K Cg (hg0.symm ▸ hCg), (Grassmannian.Surfaces.crofton _ hAux (interior_subset
      (hBall 0 h0K)) o e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg
      (hg0.symm ▸ hCg)).2.1, hg0, integral_one_area]

end Grassmannian.Surfaces
