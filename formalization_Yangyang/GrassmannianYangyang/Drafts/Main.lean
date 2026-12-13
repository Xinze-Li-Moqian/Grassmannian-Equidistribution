import GrassmannianYangyang.Drafts.Support
import GrassmannianYangyang.Frozen.Geometry.AngularLaw
import GrassmannianYangyang.Frozen.Geometry.LineProbability
import GrassmannianYangyang.Frozen.Geometry.LineProjection
import GrassmannianYangyang.Frozen.Geometry.ClosedGeodesic
import GrassmannianYangyang.Frozen.Geometry.Area
import GrassmannianYangyang.Frozen.Geometry.Admissible
import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
import GrassmannianYangyang.Frozen.Geometry.Liouville
import GrassmannianYangyang.Frozen.Geometry.AreaProbability
import GrassmannianYangyang.Frozen.Geometry.Radial
import GrassmannianYangyang.Frozen.Geometry.OrbitProbability
import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel

noncomputable section
open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
set_option maxHeartbeats 1000000

open Bundle Real TauCeti.Manifold
open GrassmannianEquidistribution (UnitTangent)
namespace GrassmannianYangyang.Drafts.Main
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M) (a : ℕ → MarkedOrbit g)
local notation "IB" => 𝓘(ℝ,B)
local notation "S" => UnitSphere g
local notation "Y" => TangentLines g
local notation "A" => (area g : Measure M)
local notation "Λ" => (lineProbability g : Measure (TangentLines g))
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

/-- GE-S1-generic. One simultaneous sequence per generic metric. -/
theorem genericBase
    : ∀ᶠ h : SmoothMetric B M in residual (SmoothMetric B M), ∃ γ : ℕ → MarkedOrbit h,
      ProjectedEquidistributed γ (baseProjection h) (areaProbability h) := by sorry

/-- GE-S1-smooth. Preserve the sequence under uniform approximation. -/
theorem extendTests
    (h : ∀ f : M → ℝ, ContMDiff IB 𝓘(ℝ) ∞ f →
      Tendsto (fun n : ℕ ↦
        (∑ j ∈ Finset.range (n+1), ∫ t in (0:ℝ)..(a j).period,
          f (baseProjection g (geodesicFlow g t (a j).point))) /
          (∑ j ∈ Finset.range (n+1), (a j).period)) atTop
        (𝓝 (∫ x, f x ∂(areaProbability g : Measure M)))) :
    ProjectedEquidistributed a (baseProjection g) (areaProbability g) := by sorry

/-- GE-S1-curves. Arclength parametrization with the specified period. -/
theorem curves
    : letI : R := ⟨g.toRiemannianMetric⟩
      ∀ (c : ℝ → M) (T : ℝ), IsClosedGeodesic g c T ↔
      ∃ γ : MarkedOrbit g, γ.period = T ∧
        (∀ t, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧
        (∀ f : C(M,ℝ), (∫ t in (0:ℝ)..T, f (c t)*‖curveVelocity IB c t‖) =
          ∫ t in (0:ℝ)..T, f (baseProjection g (geodesicFlow g t γ.point))) := by sorry

/-- GE-S1-even. Symmetrized averages and descent of even tests. -/
theorem evenTests
    (h : ProjectedEquidistributed a (lineProjection g) (lineProbability g)) :
    Tendsto (Support.average g a) atTop (𝓝 (liouville g)) ∧
    ∀ f : C(S,ℝ), ∃ F : C(Y,ℝ), (∀ z, F (lineProjection g z) = (f z + f (reversal g z))/2) ∧
      (∫ y, F y ∂Λ) = ∫ z, f z ∂(liouville g : Measure S) := by sorry

/-- GE-S1-frame. Every orthonormal frame gives the same line law. -/
theorem halfTurn
    : letI : R := ⟨g.toRiemannianMetric⟩
      (∀ U : Set Y, IsOpen U → U.Nonempty → 0 < Λ U) ∧
      ∀ (x : M) (e : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x) (f : C(Y,ℝ)),
        let h := fun t : ℝ ↦ f (lineProjection g (UnitTangent.framedDirection
          (I := IB) (M := M) ⟨x,e⟩ t))
        (∫ t in (0:ℝ)..2*π, h t)/(2*π) = (∫ t in (0:ℝ)..π, h t)/π ∧
        (∫ t in (0:ℝ)..π, h t)/π =
          ∫ z, f (lineProjection g z) ∂(angularLaw g x : Measure S) := by sorry

/-- GE-S1-disk. A framed continuity domain and any endpoint convention. -/
theorem diskLimit
    (h : ProjectedEquidistributed a (lineProjection g) (lineProbability g))
    (D : Set M) (hd : MeasurableSet D) (hb : A (frontier D) = 0)
    (l r : ℝ) (hl : l ≤ r) (hr : r-l ≤ π) (J : Set ℝ) (hj : Ioo l r ⊆ J) (hk : J ⊆ Icc l r) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ e : ∀ x : M, ℂ ≃ₗᵢ[ℝ] TangentSpace IB x,
      let H := fun q : M × ℝ ↦ lineProjection g (UnitTangent.framedDirection
        (I := IB) (M := M) ⟨q.1,e q.1⟩ q.2)
      ContinuousOn H (D ×ˢ univ) →
      let W := H '' (D ×ˢ J)
      Λ (frontier W) = 0 ∧ Tendsto (fun n ↦
        ((Support.average g a n).map (lineProjection g) : Measure Y).real W)
        atTop (𝓝 ((A).real D * (r-l) / (π * (A).real univ))) := by sorry
end GrassmannianYangyang.Drafts.Main
