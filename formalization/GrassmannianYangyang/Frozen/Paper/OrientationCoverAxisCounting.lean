module

public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.OrientationCoverAxisCounting

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold Topology

namespace GrassmannianYangyang

universe u v

/-- Project the closed curve from the orientation double cover with its full
multiplicity. The primitive axis stabilizer is cyclic. Its downstairs orbit
splits into two upstairs orbits for a two-sided primitive, while a one-sided
primitive gives the same upstairs count twice and has even multiplicity. -/
theorem orientationCoverAxisCounting
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [SecondCountableTopology (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    [ConnectedSpace (TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (h : SmoothMetric B M) (x : TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M) :
    let Cover := TauCeti.Manifold.OrientationCover 𝓘(ℝ, B) M
    letI : MeasurableSpace Cover := borel Cover
    letI : BorelSpace Cover := ⟨rfl⟩
    let projection := (orientationCover h).1
    let o := projection x
    let j := FundamentalGroup.map projection x
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ e : UniversalCover o ≃ₜ disk,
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
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        ∀ b : FundamentalGroup M o, b ∉ range j →
          (∀ a : FundamentalGroup M o, a ∈ range j ∨ ∃ γ : FundamentalGroup Cover x, a = b * j γ) →
          let upstreamBoundary := boundary.comp j
          let hhat := (orientationCover h).2.2.1
          ∀ (γ : FundamentalGroup Cover x) (up : Measure E),
            (closedCurveCurrent hhat x upstreamBoundary).1 γ up →
            ∃ down : Measure E,
              (closedCurveCurrent h o boundary).1 (j γ) down ∧
              down = up + up.map (action b) ∧
              ∃ (root : FundamentalGroup M o) (m : ℕ) (z : E),
                root ≠ 1 ∧ 0 < m ∧ (root ^ m = j γ ∨ root ^ m = (j γ)⁻¹) ∧
                (∀ δ : FundamentalGroup M o, action δ z = z ↔ ∃ n : ℤ, root ^ n = δ) ∧
                let orbit := range fun η : FundamentalGroup Cover x ↦ action (j η) z
                (root ∈ range j → Disjoint orbit (action b '' orbit)) ∧
                (root ∉ range j → Even m ∧ up.map (action b) = up) :=
  GrassmannianYangyang.Provider.orientationCoverAxisCounting h x

end GrassmannianYangyang
