module

public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.GeodesicCurrents.ClosedCurveCurrent
public import Grassmannian.Geometry.Riemannian.ConformalFamily
public import Grassmannian.Geometry.GeodesicCurrents.CurrentLength
public import Grassmannian.Geometry.GeodesicCurrents.Represents
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import Grassmannian.Paper.NoConjugate.MarkedLengths.MarkedLength
import Grassmannian.Paper.NoConjugate.Currents.Crofton

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

private lemma contMDiffMap_sum_apply_var
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    {ι : Type*} (s : Finset ι) (u : ι → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (x : M) :
    (∑ i ∈ s, u i) x = ∑ i ∈ s, u i x := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => simp [Finset.sum_insert ha, ih]

private lemma conformalFamily_update_eq
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) {m : ℕ} [NeZero m]
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (t : Fin m → ℝ) (i : Fin m) (s : ℝ) :
    conformalFamily g f (Function.update t i (t i + s)) =
      (conformalFamily g f t).conformal (s • f i) := by
  rw [conformalFamily, conformalFamily, g.conformal_add]
  congr 1
  ext x
  rw [ContMDiffMap.coe_add, Pi.add_apply, contMDiffMap_sum_apply_var, contMDiffMap_sum_apply_var]
  simp only [ContMDiffMap.coe_smul, Pi.smul_apply, smul_eq_mul]
  have h1 : (∑ j : Fin m, Function.update t i (t i + s) j * f j x) =
      ∑ j : Fin m, (t j * f j x + if j = i then s * f i x else 0) := by
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    by_cases hj : j = i
    · subst hj; simp [add_mul]
    · simp [hj]
  rw [h1, Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ i]
  simp

/-- Proof of `GE-S5-variation` (`Grassmannian.Surfaces.conformalLengthVariation`). -/
theorem conformalLengthVariation
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g hAux : SmoothMetric B M) (o : M)
    {m : ℕ} [NeZero m] (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (t : Fin m → ℝ)
    (ht : conformalFamily g f t ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (i : Fin m) :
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
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (δ : FundamentalGroup M o), δ ≠ 1 →
          ∀ (α : (geodesicCurrents action).1), (closedCurveCurrent g o boundary).1 δ α.val →
            ∀ (γ : MarkedOrbit (conformalFamily g f t)), Represents (conformalFamily g f t) δ γ →
              ∀ (L : ℝ → ℝ),
                (∀ᶠ s : ℝ in 𝓝 (0 : ℝ), ∀ (Cs : (geodesicCurrents action).1)
                  (hCs : liouvilleCurrent
                    (conformalFamily g f (Function.update t i (t i + s))) p hp Cs.val),
                  L s = currentLength (conformalFamily g f (Function.update t i (t i + s)))
                    p hp action D α Cs hCs) →
                (∀ᶠ s : ℝ in 𝓝 (0 : ℝ), ∃ Cs : (geodesicCurrents action).1, liouvilleCurrent
                  (conformalFamily g f (Function.update t i (t i + s))) p hp Cs.val) →
                HasDerivAt L (∫ u in (0 : ℝ)..γ.period,
                  f i (baseProjection (conformalFamily g f t)
                    (geodesicFlow (conformalFamily g f t) u γ.point))) 0 := by
  intro _ _ _ _ e p hp hpe hdist deck boundary action hdeckE hdeckB hact D δ hδ α hα γ hγ L hL hEx
  simp_rw [conformalFamily_update_eq g f t i] at hL hEx
  refine Grassmannian.hasDerivAt_markedLength ht hδ hγ (f i) (L := L) ?_
  have hk := ((conformalFamily g f t).continuous_conformal_ray (f i)).tendsto 0
  rw [zero_smul, Grassmannian.SmoothMetric.conformal_zero] at hk
  filter_upwards [hL, hEx, hk.eventually (isOpen_interior.eventually_mem ht)]
    with s hsL ⟨Cs, hCs⟩ hs
  intro β hb
  rw [hsL Cs hCs]
  exact ((Grassmannian.Surfaces.crofton _ hAux (interior_subset hs)
    o e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cs hCs).2.2
      β α ⟨δ, hb, hα⟩).2

end Grassmannian.Surfaces
