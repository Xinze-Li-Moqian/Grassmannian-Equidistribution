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
import GrassmannianYangyang.Provider.Paper.SimultaneousMoments

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Section 5 (`prop:selection`, `paper/sections/05-selection.tex:171-177`, `eq:moments`),
differentiating the penalized length functional at interior maximizers `t_n → 0`
simultaneously matches all `m` weighted orbit integrals to
`∫ f_i exp(∑ (t_n)_j f_j) dA_g + 2(t_n)_i`,
which converge to `∫ f_i dA_g`. -/
theorem simultaneousMoments
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g hAux : SmoothMetric B M) (o : M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    {m : ℕ} [NeZero m] (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    (h1 : ∃ i : Fin m, ∀ x : M, f i x = 1)
    (R : ℝ) (hR : (0 : ℝ) < R)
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
        letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (Cg : (geodesicCurrents action).1) (_hCg : liouvilleCurrent g p hp Cg.val)
          (w : ℕ → ℝ) (δ : ℕ → FundamentalGroup M o)
          (c : ℕ → (geodesicCurrents action).1),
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
                (hCt : liouvilleCurrent (conformalFamily g f (fun i ↦ t i)) p hp Ct.val)
                (n : ℕ),
                F n t =
                  w n * currentLength (conformalFamily g f (fun i ↦ t i)) p hp action D
                    (c n) Ct hCt) →
            let K : Set (EuclideanSpace ℝ (Fin m)) :=
              Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R
            let Q : ℕ → EuclideanSpace ℝ (Fin m) → ℝ := fun n t ↦
              F n t -
                (∫ x : M, Real.exp (∑ i : Fin m, t i * f i x) ∂(area g : Measure M)) -
                ‖t‖ ^ 2
            ∀ (t : ℕ → EuclideanSpace ℝ (Fin m)),
              (∀ n : ℕ, t n ∈ K ∧ IsMaxOn (Q n) K (t n)) →
              ∀ (a : ∀ n : ℕ, MarkedOrbit (conformalFamily g f (fun i ↦ t n i))),
                (∀ n : ℕ, Represents (conformalFamily g f (fun i ↦ t n i)) (δ n) (a n)) →
                let I : ℕ → Fin m → ℝ := fun n i ↦
                  w n * ∫ u in (0 : ℝ)..(a n).period,
                    f i (baseProjection (conformalFamily g f (fun j ↦ t n j))
                      (geodesicFlow (conformalFamily g f (fun j ↦ t n j)) u (a n).point))
                (∀ᶠ n : ℕ in atTop, ∀ i : Fin m,
                  I n i =
                    (∫ x : M, f i x * Real.exp (∑ j : Fin m, t n j * f j x)
                      ∂(area g : Measure M)) + 2 * t n i) ∧
                ∀ i : Fin m,
                  Tendsto (fun n : ℕ ↦ I n i) atTop
                    (𝓝 (∫ x : M, f i x ∂(area g : Measure M))) :=
  Provider.simultaneousMoments g hAux o hg f h1 R hR hBall

end GrassmannianYangyang
