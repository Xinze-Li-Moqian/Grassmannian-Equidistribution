module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability
import GrassmannianYangyang.Provider.Paper.DiskLimit

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real TauCeti.Manifold
variable (g : SmoothMetric B M) (a : ℕ → MarkedOrbit g)
local notation "IB" => 𝓘(ℝ,B)
open GrassmannianEquidistribution (UnitTangent)
local notation "S" => UnitSphere g
local notation "Y" => TangentLines g
local notation "Λ" => (lineProbability g : Measure (TangentLines g))
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "A" => (area g : Measure M)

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
      Λ (frontier W) = 0 ∧ Tendsto (fun n : ℕ ↦
        (((fun n : ℕ ↦
      GrassmannianEquidistribution.weightedProbability (Finset.range (n+1)) (fun i ↦ (a i).period)
        (fun i _ ↦ (a i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (a i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (a i))) n).map (lineProjection g) : Measure Y).real W)
        atTop (𝓝 ((A).real D * (r-l) / (π * (A).real univ))) :=
  Provider.diskLimit g a h D hd hb l r hl hr J hj hk

end GrassmannianYangyang
