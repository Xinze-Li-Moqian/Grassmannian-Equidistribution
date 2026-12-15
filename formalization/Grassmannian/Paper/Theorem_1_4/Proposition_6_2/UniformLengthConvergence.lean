module

public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.GeodesicCurrents.ClosedCurveCurrent
public import Grassmannian.Geometry.Riemannian.ConformalFamily
public import Grassmannian.Geometry.GeodesicCurrents.CurrentLength
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.Topology.UniformSpace.UniformConvergence
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import Grassmannian.Paper.Theorem_1_4.Proposition_6_2.ConformalLogComparison
import Grassmannian.Paper.Theorem_1_4.Lemma_5_1.Proof
import Grassmannian.Paper.Theorem_1_4.Currents.Crofton
import Mathlib.Topology.UniformSpace.LocallyUniformConvergence

/-!
# Uniform convergence on compact conformal balls (`GE-S5-uniform`)

Proves `Grassmannian.Surfaces.uniformLengthConvergence` from
`GE-S5-log`, `GE-S5-exist`, and `GE-S4-crofton`.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

/-- Multiplicative comparison suffices for uniform convergence on any compact set.
The same two bounds survive the pointwise limit, including a possible zero limit. -/
theorem uniform_of_multiplicative_bounds {X : Type u} [PseudoMetricSpace X]
    {K : Set X} (hK : IsCompact K) {F : ℕ → X → ℝ} {L : X → ℝ} {C : ℝ}
    (hb : ∀ n, ∀ a ∈ K, ∀ t ∈ K,
      F n a * Real.exp (-(C * dist t a)) ≤ F n t ∧ F n t ≤ F n a * Real.exp (C * dist t a))
    (hp : ∀ t ∈ K, Tendsto (fun n ↦ F n t) atTop (𝓝 (L t))) :
    (∀ n, ContinuousOn (F n) K) ∧ TendstoUniformlyOn F L atTop K := by
  have squeeze {ι : Type u} {l : Filter ι} {x : ι → X} {a : X} {u v : ι → ℝ} {b : ℝ}
      (hx : Tendsto x l (𝓝 a)) (hu : Tendsto u l (𝓝 b))
      (h : ∀ᶠ i in l, u i * Real.exp (-(C * dist (x i) a)) ≤ v i ∧
        v i ≤ u i * Real.exp (C * dist (x i) a)) : Tendsto v l (𝓝 b) := by
    have hz : Tendsto (fun i ↦ C * dist (x i) a) l (𝓝 0) := by
      simpa using (hx.dist (tendsto_const_nhds (x := a))).const_mul C
    exact tendsto_of_tendsto_of_tendsto_of_le_of_le'
      (by simpa using hu.mul ((Real.continuous_exp.tendsto _).comp hz.neg))
      (by simpa using hu.mul ((Real.continuous_exp.tendsto _).comp hz))
      (h.mono fun _ hi ↦ hi.1) (h.mono fun _ hi ↦ hi.2)
  refine ⟨fun n a ha ↦ squeeze (x := id) (v := F n) (l := 𝓝[K] a) (u := fun _ ↦ F n a)
    (tendsto_id.mono_right nhdsWithin_le_nhds) tendsto_const_nhds ?_, ?_⟩
  · exact eventually_mem_nhdsWithin.mono fun t ht ↦ hb n a ha t ht
  rw [← tendstoLocallyUniformlyOn_iff_tendstoUniformlyOn_of_compact hK,
    tendstoLocallyUniformlyOn_iff_forall_tendsto]
  intro a ha
  have hs : Tendsto (fun p : ℕ × X ↦ p.2) (atTop ×ˢ 𝓝[K] a) (𝓝[K] a) := tendsto_snd
  have hx := hs.mono_right nhdsWithin_le_nhds
  have hL : Tendsto (fun p : ℕ × X ↦ L p.2) (atTop ×ˢ 𝓝[K] a) (𝓝 (L a)) := by
    refine squeeze (u := fun _ ↦ L a) hx tendsto_const_nhds ?_
    filter_upwards [hs.eventually eventually_mem_nhdsWithin] with p ht
    exact ⟨le_of_tendsto_of_tendsto ((hp a ha).mul_const _) (hp p.2 ht)
      (Eventually.of_forall fun n ↦ (hb n a ha _ ht).1),
      le_of_tendsto_of_tendsto (hp p.2 ht) ((hp a ha).mul_const _)
      (Eventually.of_forall fun n ↦ (hb n a ha _ ht).2)⟩
  refine (hL.prodMk_nhds (squeeze hx ((hp a ha).comp tendsto_fst) ?_)).mono_right
    (nhds_le_uniformity _)
  exact (hs.eventually eventually_mem_nhdsWithin).mono fun p ht ↦ hb p.1 a ha _ ht

private lemma uniform_of_logLip {X : Type u} [PseudoMetricSpace X]
    {K : Set X} (hK : IsCompact K) {F : ℕ → X → ℝ} {L : X → ℝ} {C : ℝ}
    (hPos : ∀ n, ∀ t ∈ K, 0 < F n t)
    (hLogLip : ∀ n, ∀ a ∈ K, ∀ t ∈ K, |Real.log (F n t) - Real.log (F n a)| ≤ C * dist t a)
    (hPt : ∀ t ∈ K, Tendsto (fun n ↦ F n t) atTop (𝓝 (L t))) :
    (∀ n, ContinuousOn (F n) K) ∧ TendstoUniformlyOn F L atTop K := by
  refine uniform_of_multiplicative_bounds (C := C) hK ?_ hPt
  intro n a ha t ht
  obtain ⟨hl, hu⟩ := abs_le.mp (hLogLip n a ha t ht)
  rw [← Real.exp_log (hPos n a ha), ← Real.exp_log (hPos n t ht),
    ← Real.exp_add, ← Real.exp_add, Real.exp_le_exp, Real.exp_le_exp]
  exact ⟨by rw [add_comm]; exact le_sub_iff_add_le.mp hl, sub_le_iff_le_add'.mp hu⟩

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

/-- Proof of `GE-S5-uniform` (`Grassmannian.Surfaces.uniformLengthConvergence`). -/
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
  refine uniform_of_logLip (C := ∑ i : Fin m, ⨆ x : M, |f i x|) (isCompact_closedBall 0 R) ?_ ?_ ?_
  · intro n t ht
    obtain ⟨Ct, hCt⟩ := hEx t ht
    obtain ⟨γ, hγ, _⟩ :=
      Grassmannian.Surfaces.classMinimizer (conformalFamily g f (fun i ↦ t i)) (δ n) (hδ n).1
    have hcr := (Grassmannian.Surfaces.crofton (conformalFamily g f (fun i ↦ t i)) hAux
      (interior_subset (hBall t ht)) o e p hp hpe hdist deck boundary action hdeckE hdeckB hact
      D Ct hCt).2.2 γ (c n) ⟨δ n, Or.inl hγ, (hδ n).2⟩
    rw [(hFL t ht Ct hCt).2 n, hcr.2]; exact mul_pos (hw n) γ.period_pos
  · intro n a ha t ht
    obtain ⟨Ca, hCa⟩ := hEx a ha; obtain ⟨Ct, hCt⟩ := hEx t ht
    have hlog := Grassmannian.Surfaces.conformalLogComparison g hAux o f (fun i ↦ a i)
      (fun i ↦ t i) (hBall a ha) (hBall t ht) e p hp hpe hdist deck boundary action hdeckE
      hdeckB hact D (δ n) (hδ n).1 (c n) Ca Ct (hδ n).2 hCa hCt (w n) (hw n)
    rw [← (hFL t ht Ct hCt).2 n, ← (hFL a ha Ca hCa).2 n] at hlog
    exact hlog.trans (sup_abs_linear_le f a t)
  · intro t ht
    obtain ⟨Ct, hCt⟩ := hEx t ht; obtain ⟨hLt, hFt⟩ := hFL t ht Ct hCt
    simpa only [hLt, hFt] using hLim _ (interior_subset (hBall t ht)) Ct hCt

end Grassmannian.Surfaces
