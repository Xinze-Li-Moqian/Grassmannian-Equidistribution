module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.GeodesicCurrents.ClosedCurveCurrent
public import Grassmannian.Geometry.Riemannian.ConformalFamily
public import Grassmannian.Geometry.GeodesicCurrents.CurrentLength
public import Grassmannian.Geometry.GeodesicCurrents.Represents
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import Grassmannian.Paper.Theorem_1_4.Proposition_6_2.PenaltyMaximizers
import Grassmannian.Paper.Theorem_1_4.Proposition_6_2.ConformalLengthVariation
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Topology.Algebra.Monoid

/-!
# Simultaneous weighted moments (`GE-S5-moments`)

Proves `Grassmannian.Surfaces.simultaneousMoments` from
`GE-S5-penalty` (`penaltyMaximizers`) and `GE-S5-variation` (`conformalLengthVariation`).
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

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
  have hA : Continuous A :=
    continuous_finsetSum _ fun j _ ↦ continuous_const.mul (f j).property.continuous
  have hi := (f i).property.continuous
  let F := fun (s : ℝ) (x : M) ↦ Real.exp (A x + s * f i x)
  let G := fun (s : ℝ) (x : M) ↦ f i x * F s x
  have hc (s : ℝ) : Continuous (F s) :=
    Real.continuous_exp.comp (hA.add (continuous_const.mul hi))
  have hG : Continuous G.uncurry := (hi.comp continuous_snd).mul
    (Real.continuous_exp.comp ((hA.comp continuous_snd).add
      (continuous_fst.mul (hi.comp continuous_snd))))
  -- One compact product controls every nearby directional derivative.
  obtain ⟨C, hC⟩ := ((isCompact_closedBall (0 : ℝ) 1).prod isCompact_univ)
    |>.exists_bound_of_continuousOn hG.continuousOn
  have hd (x : M) (s : ℝ) : HasDerivAt (fun t ↦ F t x) (G s x) s := by
    simpa only [F, G, one_mul, mul_comm] using
      (((hasDerivAt_id' s).mul_const (f i x)).const_add (A x)).exp
  have h := (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (F := F) (F' := G) (μ := (area g : Measure M)) (x₀ := (0 : ℝ)) (bound := fun _ ↦ C)
    (Metric.closedBall_mem_nhds 0 zero_lt_one) (Eventually.of_forall fun s ↦
      (hc s).aestronglyMeasurable)
    ((hc 0).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (hi.mul (hc 0)).aestronglyMeasurable
    (Eventually.of_forall fun x s hs ↦ hC (s, x) ⟨hs, mem_univ x⟩)
    (integrable_const _) (Eventually.of_forall fun x s _ ↦ hd x s)).2
  simpa only [G, F, zero_mul, add_zero] using h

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
    have hu0 : u 0 = t n := by ext j; by_cases hj : j = i <;> simp [u, hj]
    have hu_mem : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), u s ∈ Metric.closedBall 0 R :=
      eventually_update_mem_closedBall (t n) hn i
    have hQ_d := ((hF_deriv n hn i).sub (hasDerivAt_exp_area_integral g f (t n) i)).sub
      (hasDerivAt_norm_sq_update (t n) i)
    have hmax : IsLocalMax (fun s : ℝ ↦ F n (u s) -
        (∫ y : M, Real.exp (∑ j : Fin m, (u s) j * f j y) ∂(area g : Measure M)) - ‖u s‖ ^ 2) 0 :=
      hu_mem.mono fun s hs ↦ by simpa [hu0] using (ht n).2 hs
    linarith [hmax.hasDerivAt_eq_zero hQ_d]
  refine ⟨hEq, fun i ↦ ?_⟩
  have hcont := continuous_conformal_moment (μ := (area g : Measure M)) (f := fun j x ↦ f j x)
    (b := fun x ↦ f i x) (fun j ↦ (f j).property.continuous) (f i).property.continuous
  have h1 := (hcont.tendsto 0).comp ht_zero
  simp only [Function.comp_def, PiLp.zero_apply, zero_mul, Finset.sum_const_zero, Real.exp_zero,
    mul_one] at h1
  have h2 : Tendsto (fun n : ℕ ↦ 2 * t n i) atTop (𝓝 0) := by
    simpa [Function.comp_def] using
      ((EuclideanSpace.proj i).continuous.tendsto 0 |>.comp ht_zero).const_mul 2
  exact (by simpa using h1.add h2 : Tendsto _ atTop _).congr'
    (hEq.mono fun n hn ↦ (hn i).symm)

/-- Proof of `GE-S5-moments` (`Grassmannian.Surfaces.simultaneousMoments`). -/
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
  obtain ⟨ht_zero, ht_int⟩ := (Grassmannian.Surfaces.penaltyMaximizers g hAux o hg f h1 R hR hBall
    e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg w δ c hw hδ hVag hLim F
    hEx hF).2 t ht
  refine simultaneousMoments_core g f ht ht_zero ht_int fun n hn i ↦ ?_
  let u : ℝ → EuclideanSpace ℝ (Fin m) :=
    fun s ↦ WithLp.toLp 2 (Function.update (fun j ↦ t n j) i (t n i + s))
  have hu_mem : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), u s ∈ K := eventually_update_mem_closedBall (t n) hn i
  have hL : HasDerivAt (fun s : ℝ ↦ (w n)⁻¹ * F n (u s))
      (∫ τ in (0 : ℝ)..(a n).period, f i (baseProjection _ (geodesicFlow _ τ (a n).point))) 0 :=
    Grassmannian.Surfaces.conformalLengthVariation g hAux o f (fun j ↦ t n j)
      (hBall (t n) (ht n).1) i e p hp hpe hdist deck boundary action hdeckE hdeckB hact D
      (δ n) (hδ n).1 (c n) (hδ n).2 (a n) (ha n) (fun s ↦ (w n)⁻¹ * F n (u s))
      (hu_mem.mono fun s hs Cs hCs ↦ by rw [hF (u s) hs Cs hCs n, inv_mul_cancel_left₀ (hw n).ne'])
      (hu_mem.mono fun s hs ↦ hEx (u s) hs)
  simpa [I, mul_inv_cancel_left₀ (hw n).ne'] using hL.const_mul (w n)

end Grassmannian.Surfaces
