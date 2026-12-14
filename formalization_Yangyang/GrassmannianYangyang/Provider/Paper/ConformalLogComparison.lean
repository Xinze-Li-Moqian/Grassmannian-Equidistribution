module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Paper.ConformalFamily
public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.CurrentLength
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.ClassMinimizer
import GrassmannianYangyang.Frozen.Paper.Crofton
import GrassmannianYangyang.Frozen.Paper.MinimizingPeriod
import TauCeti.Geometry.Manifold.Riemannian.ArcLength
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Length
import TauCeti.Geometry.Manifold.MFDeriv.Curve.Lift
import Mathlib.Topology.Algebra.Monoid

/-!
# Log comparison in a fixed conformal family (`GE-S5-log`)

Proves `GrassmannianYangyang.Provider.conformalLogComparison` from frozen
`GE-L5.1` (`minimizingPeriod`), `GE-S4-crofton` (`crofton`), and `GE-S5-exist`
(`classMinimizer`).
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private lemma contMDiffMap_sum_apply
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    {ι : Type*} (s : Finset ι) (u : ι → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (x : M) :
    (∑ i ∈ s, u i) x = ∑ i ∈ s, u i x := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => simp [Finset.sum_insert ha, ih]

private lemma conformalFamily_eq_conformal
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) {m : ℕ} [NeZero m]
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (a t : Fin m → ℝ) :
    conformalFamily g f t =
      (conformalFamily g f a).conformal (∑ i : Fin m, (t i - a i) • f i) := by
  rw [conformalFamily, conformalFamily, g.conformal_add]
  congr 1
  ext x
  rw [ContMDiffMap.coe_add, Pi.add_apply, contMDiffMap_sum_apply, contMDiffMap_sum_apply,
    contMDiffMap_sum_apply, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ ↦ ?_
  simp only [ContMDiffMap.coe_smul, Pi.smul_apply, smul_eq_mul]
  ring

private lemma traversal_contMDiff
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (h : SmoothMetric B M) (γ : MarkedOrbit h) :
    ContMDiff 𝓘(ℝ) 𝓘(ℝ, B) 1 (h.traversal γ) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨h.toRiemannianMetric⟩
  exact ((contMDiffOn_univ.mp
    (GrassmannianEquidistribution.UnitTangent.geodesic γ.point).isGeodesicCurveOn.contMDiffOn).comp
    (contDiff_id.mul contDiff_const).contMDiff).of_le (by norm_num)

private lemma conformal_traversal_length_le
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (h : SmoothMetric B M) (u : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    (γ : MarkedOrbit h) {K : ℝ} (hK : ∀ x : M, u x ≤ K) :
    (h.conformal u).loopLength (h.traversal γ) ≤
      ENNReal.ofReal (γ.period * Real.exp K) := by
  have hc : ContMDiff 𝓘(ℝ) 𝓘(ℝ, B) 1 (h.traversal γ) := traversal_contMDiff h γ
  have hspeed : ∀ s : ℝ,
      h.inner (h.traversal γ s) (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s)
        (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s) = γ.period ^ 2 := by
    intro s
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨h.toRiemannianMetric⟩
    let v := γ.period • γ.point.val.snd
    have ht : h.traversal γ = maximalGeodesic 𝓘(ℝ, B) M γ.point.val.proj v := by
      funext r
      rw [h.traversal_eq, mul_comm r]
      exact (h.geodesic_smul γ.point.val γ.period r).symm
    have hu := (isGeodesicallyCompleteAt_of_compactSpace (I := 𝓘(ℝ, B))
      γ.point.val.proj).geodesicInterval_eq_univ v
    change inner ℝ (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s)
      (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s) = _
    rw [real_inner_self_eq_norm_sq, ht, norm_curveVelocity_maximalGeodesic
      (p := γ.point.val.proj) (v := v) (hu.symm ▸ mem_univ _)]
    simp [v, norm_smul, γ.point.property, Real.norm_of_nonneg γ.period_pos.le]
  have hlen : (h.conformal u).loopLength (h.traversal γ) =
      ENNReal.ofReal (∫ s in (0 : ℝ)..1, γ.period * Real.exp (u (h.traversal γ s))) := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.conformal u).toRiemannianMetric⟩
    have := (h.conformal u).continuous_metric
    change Manifold.pathELength 𝓘(ℝ, B) (h.traversal γ) 0 1 = _
    rw [hc.contMDiffOn.pathELength_eq_ofReal_integral_norm_curveVelocityWithin (subset_univ _)]
    simp only [curveVelocityWithin_univ]
    congr 1
    refine intervalIntegral.integral_congr fun s _ ↦ ?_
    change Real.sqrt ((h.conformal u).inner (h.traversal γ s)
      (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s) (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s)) = _
    rw [h.conformal_inner, hspeed, two_mul, Real.exp_add, ← sq,
      Real.sqrt_mul (by positivity), Real.sqrt_sq (Real.exp_pos _).le,
      Real.sqrt_sq γ.period_pos.le, mul_comm]
  rw [hlen]
  apply ENNReal.ofReal_le_ofReal
  have hint : IntervalIntegrable
      (fun s : ℝ ↦ γ.period * Real.exp (u (h.traversal γ s))) volume 0 1 :=
    (continuous_const.mul
      (Real.continuous_exp.comp (u.property.continuous.comp hc.continuous))).intervalIntegrable 0 1
  calc (∫ s in (0 : ℝ)..1, γ.period * Real.exp (u (h.traversal γ s)))
      ≤ ∫ _ in (0 : ℝ)..1, γ.period * Real.exp K :=
        intervalIntegral.integral_mono_on zero_le_one hint intervalIntegrable_const fun s _ ↦
          mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (hK _)) γ.period_pos.le
    _ = γ.period * Real.exp K := by simp

private lemma period_log_comparison_of_conformal
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) {m : ℕ} [NeZero m]
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (a t : Fin m → ℝ)
    (ha : NoConjugatePoints (conformalFamily g f a))
    (ht : NoConjugatePoints (conformalFamily g f t))
    (δ : FundamentalGroup M o)
    (γa : MarkedOrbit (conformalFamily g f a)) (hγa : (conformalFamily g f a).represents δ γa)
    (γt : MarkedOrbit (conformalFamily g f t)) (hγt : (conformalFamily g f t).represents δ γt)
    {b : ℝ} (hb : 0 < b) :
    |Real.log (b * γt.period) - Real.log (b * γa.period)| ≤
      ⨆ x : M, |∑ i : Fin m, (t i - a i) * f i x| := by
  let ga := conformalFamily g f a
  let gt := conformalFamily g f t
  let K : ℝ := ⨆ x : M, |∑ i : Fin m, (t i - a i) * f i x|
  have hsum_cont : Continuous (fun x : M ↦ ∑ i : Fin m, (t i - a i) * f i x) := by
    have haux : ∀ s : Finset (Fin m),
        Continuous (fun x : M ↦ ∑ i ∈ s, (t i - a i) * f i x) := fun s ↦ by
      classical
      induction s using Finset.induction_on with
      | empty => simpa using continuous_const
      | insert j s hj ih =>
        simp only [Finset.sum_insert hj]
        exact (continuous_const.mul (f j).property.continuous).add ih
    exact haux Finset.univ
  have hBdd : BddAbove (range fun x : M ↦ |∑ i : Fin m, (t i - a i) * f i x|) :=
    (isCompact_univ.image (continuous_abs.comp hsum_cont)).bddAbove.mono
      (by rintro _ ⟨x, rfl⟩; exact ⟨x, mem_univ x, rfl⟩)
  have hu_le : ∀ x : M, (∑ i : Fin m, (t i - a i) • f i) x ≤ K := fun x ↦ by
    rw [contMDiffMap_sum_apply]
    simpa [ContMDiffMap.coe_smul] using
      (le_abs_self (∑ i : Fin m, (t i - a i) * f i x)).trans (le_ciSup hBdd x)
  have hnegu_le : ∀ x : M, (∑ i : Fin m, (a i - t i) • f i) x ≤ K := fun x ↦ by
    have heq : (∑ i : Fin m, (a i - t i) • f i) x = -(∑ i : Fin m, (t i - a i) * f i x) := by
      rw [contMDiffMap_sum_apply, ← Finset.sum_neg_distrib]
      refine Finset.sum_congr rfl fun i _ ↦ ?_
      simp only [ContMDiffMap.coe_smul, Pi.smul_apply, smul_eq_mul]
      ring
    rw [heq]; exact (neg_le_abs _).trans (le_ciSup hBdd x)
  have hle_ta : γt.period ≤ γa.period * Real.exp K := by
    have hpc : IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (ga.traversal γa) 0 1 :=
      IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one (traversal_contMDiff ga γa).contMDiffOn
    have h1 := GrassmannianYangyang.minimizingPeriod gt δ ht γt hγt (ga.traversal γa) ⟨hpc, hγa⟩
    have h2 : gt.loopLength (ga.traversal γa) ≤ ENNReal.ofReal (γa.period * Real.exp K) := by
      rw [show gt = ga.conformal (∑ i : Fin m, (t i - a i) • f i) from
        conformalFamily_eq_conformal g f a t]
      exact conformal_traversal_length_le ga _ γa hu_le
    exact (ENNReal.ofReal_le_ofReal_iff (mul_nonneg γa.period_pos.le (Real.exp_pos K).le)).mp
      (h1.trans h2)
  have hle_at : γa.period ≤ γt.period * Real.exp K := by
    have hpc : IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (gt.traversal γt) 0 1 :=
      IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one (traversal_contMDiff gt γt).contMDiffOn
    have h1 := GrassmannianYangyang.minimizingPeriod ga δ ha γa hγa (gt.traversal γt) ⟨hpc, hγt⟩
    have h2 : ga.loopLength (gt.traversal γt) ≤ ENNReal.ofReal (γt.period * Real.exp K) := by
      rw [show ga = gt.conformal (∑ i : Fin m, (a i - t i) • f i) from
        conformalFamily_eq_conformal g f t a]
      exact conformal_traversal_length_le gt _ γt hnegu_le
    exact (ENNReal.ofReal_le_ofReal_iff (mul_nonneg γt.period_pos.le (Real.exp_pos K).le)).mp
      (h1.trans h2)
  have hlog1 : Real.log (b * γt.period) - Real.log (b * γa.period) ≤ K := by
    have hmul : b * γt.period ≤ (b * γa.period) * Real.exp K := by
      rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hle_ta hb.le
    have hl := Real.log_le_log (mul_pos hb γt.period_pos) hmul
    rw [Real.log_mul (mul_pos hb γa.period_pos).ne' (Real.exp_pos K).ne', Real.log_exp] at hl
    linarith
  have hlog2 : Real.log (b * γa.period) - Real.log (b * γt.period) ≤ K := by
    have hmul : b * γa.period ≤ (b * γt.period) * Real.exp K := by
      rw [mul_assoc]; exact mul_le_mul_of_nonneg_left hle_at hb.le
    have hl := Real.log_le_log (mul_pos hb γa.period_pos) hmul
    rw [Real.log_mul (mul_pos hb γt.period_pos).ne' (Real.exp_pos K).ne', Real.log_exp] at hl
    linarith
  exact abs_le.mpr ⟨by linarith, hlog1⟩

/-- Provider proof for `GE-S5-log` (`GrassmannianYangyang.conformalLogComparison`). -/
theorem conformalLogComparison
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g hAux : SmoothMetric B M) (o : M)
    {m : ℕ} [NeZero m] (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    (a t : Fin m → ℝ)
    (ha : conformalFamily g f a ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (ht : conformalFamily g f t ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(hAux.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ u w : ℂ,
      ‖u‖ = 1 ∧ ‖w‖ = 1 ∧ u ≠ w ∧ (u + w, u * w) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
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
            (action δ q).val =
              ((boundary δ u).val + (boundary δ w).val,
                (boundary δ u).val * (boundary δ w).val)) →
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (δ : FundamentalGroup M o), δ ≠ 1 →
          ∀ (α Ca Ct : (geodesicCurrents action).1),
            (closedCurveCurrent g o boundary).1 δ α.val →
            ∀ (hCa : liouvilleCurrent (conformalFamily g f a) p hp Ca.val)
              (hCt : liouvilleCurrent (conformalFamily g f t) p hp Ct.val)
              (b : ℝ), (0 : ℝ) < b →
              |Real.log (b * currentLength (conformalFamily g f t) p hp action D α Ct hCt) -
                Real.log (b * currentLength (conformalFamily g f a) p hp action D α Ca hCa)| ≤
                ⨆ x : M, |∑ i : Fin m, (t i - a i) * f i x| := by
  intro _ _ _ _ e p hp hpe hdist deck boundary action hdeckE hdeckB hact
    D δ hδ α Ca Ct hα hCa hCt b hb
  obtain ⟨γa, hγa, _⟩ := GrassmannianYangyang.classMinimizer (conformalFamily g f a) δ hδ
  obtain ⟨γt, hγt, _⟩ := GrassmannianYangyang.classMinimizer (conformalFamily g f t) δ hδ
  have hcr_a := (GrassmannianYangyang.crofton (conformalFamily g f a) hAux (interior_subset ha) o
    e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Ca hCa).2.2 γa α
    ⟨δ, Or.inl hγa, hα⟩
  have hcr_t := (GrassmannianYangyang.crofton (conformalFamily g f t) hAux (interior_subset ht) o
    e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Ct hCt).2.2 γt α
    ⟨δ, Or.inl hγt, hα⟩
  rw [hcr_a.2, hcr_t.2]
  exact period_log_comparison_of_conformal g o f a t (interior_subset ha) (interior_subset ht)
    δ γa hγa γt hγt hb

end GrassmannianYangyang.Provider
