module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
import Mathlib.MeasureTheory.Measure.OpenPos
import Mathlib.Topology.UrysohnsLemma

public noncomputable section

open Filter MeasureTheory Module Set
open scoped ContDiff Manifold Topology GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

/-- Full support of the line law makes the lifts of the given sequence dense. -/
theorem denseLineLifts
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    {g : SmoothMetric B M} {γ : ℕ → MarkedOrbit g}
    (h : ProjectedEquidistributed γ (lineProjection g) (lineProbability g)) :
    Dense (⋃ j : ℕ, lineProjection g '' (geodesicFlow g).orbit (γ j).point) := by
  have : Measure.IsOpenPosMeasure (lineProbability g : Measure (TangentLines g)) :=
    g.grassmannian_open_pos
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  obtain ⟨H, hzero, hone, hunit⟩ := exists_continuous_zero_one_of_isClosed
    hU.isClosed_compl (isClosed_singleton (x := x)) (by simpa using hx)
  have hxne : H x ≠ 0 := by
    rw [show H x = 1 from hone (mem_singleton x)]
    exact one_ne_zero
  have hpos : 0 < ∫ z, H z ∂(lineProbability g : Measure (TangentLines g)) :=
    integral_pos_of_integrable_nonneg_ne_zero H.continuous
      (H.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      (fun z ↦ (hunit z).1) hxne
  by_contra hmiss
  have horbit (j : ℕ) (t : ℝ) :
      H (lineProjection g (geodesicFlow g t (γ j).point)) = 0 := by
    apply hzero
    intro hmem
    have hlift : lineProjection g (geodesicFlow g t (γ j).point) ∈
        lineProjection g '' (geodesicFlow g).orbit (γ j).point :=
      ⟨_, (geodesicFlow g).mem_orbit_iff.mpr ⟨t, rfl⟩, rfl⟩
    exact hmiss ⟨_, hmem, mem_iUnion.mpr ⟨j, hlift⟩⟩
  have htest := h H
  simp only [horbit, intervalIntegral.integral_zero, Finset.sum_const_zero, zero_div] at htest
  exact hpos.ne (tendsto_nhds_unique tendsto_const_nhds htest)

end GrassmannianYangyang.Provider
