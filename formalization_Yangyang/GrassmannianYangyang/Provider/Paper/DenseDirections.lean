module

public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.TangentLines

/-!
# Provider for `GE-S1-directions`: Density of periodic vectors

Proves `GrassmannianYangyang.Provider.denseDirections` natively in two steps:
- **Step 1**: Shows that `lineProjection g : UnitSphere g → TangentLines g` is an open map,
  because it is a continuous surjection from a compact space to a Hausdorff space (hence closed
  and a quotient map) whose fibers are `{z, reversal g z}`.
- **Step 2**: Lifts any periodic tangent line meeting `lineProjection g '' U` into `U`, using
  `SmoothMetric.flow_reverse` to show that the reversal of a periodic vector is periodic with
  the same positive return time.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle 𝓘(ℝ,B) M
local notation "Diff" => M ≃ₘ^∞⟮IB, IB⟯ M

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Step 1: The line projection `lineProjection g : UnitSphere g → TangentLines g` is an open map.
-/
private theorem isOpenMap_lineProjection : IsOpenMap (lineProjection g) := by
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  have hclosed : IsClosedMap (lineProjection g) := (lineProjection g).continuous.isClosedMap
  have hquot : Topology.IsQuotientMap (lineProjection g) :=
    hclosed.isQuotientMap (lineProjection g).continuous g.line_surjective
  intro U hU
  rw [← hquot.isOpen_preimage]
  have hpre : lineProjection g ⁻¹' (lineProjection g '' U) = U ∪ reversal g ⁻¹' U := by
    ext u
    simp only [mem_preimage, mem_image, mem_union]
    constructor
    · rintro ⟨v, hvU, hvu⟩
      rcases (g.line_eq_iff v u).mp hvu with rfl | rfl
      · exact Or.inl hvU
      · exact Or.inr (by simpa [reversal, g.reverse_involutive v] using hvU)
    · rintro (hu | hu)
      · exact ⟨u, hu, rfl⟩
      · exact ⟨reversal g u, hu, g.line_reverse u⟩
  rw [hpre]
  exact hU.union (hU.preimage (reversal g).continuous)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Step 2 helper: If `y : UnitSphere g` is periodic of period `t > 0`, then `reversal g y` is
also periodic of period `t`. -/
private theorem periodic_reversal {y : UnitSphere g} {t : ℝ}
    (hy : geodesicFlow g t y = y) : geodesicFlow g t (reversal g y) = reversal g y := by
  have hneg : geodesicFlow g (-t) y = y := by
    calc geodesicFlow g (-t) y
        = geodesicFlow g (-t) (geodesicFlow g t y) := by rw [hy]
      _ = geodesicFlow g (-t + t) y := (Flow.map_add (geodesicFlow g) (-t) t y).symm
      _ = geodesicFlow g 0 y := by rw [neg_add_cancel]
      _ = y := congrFun (Flow.map_zero (geodesicFlow g)) y
  calc geodesicFlow g t (reversal g y)
      = reversal g (geodesicFlow g (-t) y) := g.flow_reverse t y
    _ = reversal g y := by rw [hneg]

/-- GE-S1-directions. Reverse the other unit vector over a periodic line. -/
theorem denseDirections
    (h : Dense (lineProjection g '' {z : UnitSphere g | ∃ t : ℝ, 0 < t ∧ geodesicFlow g t z = z})) :
    Dense ({z : UnitSphere g | ∃ t : ℝ, 0 < t ∧ geodesicFlow g t z = z}) := by
  have _ := ‹Fact (finrank ℝ B = 2)›
  have _ := ‹SecondCountableTopology M›
  have _ := ‹BorelSpace M›
  have _ := ‹ConnectedSpace M›
  rw [dense_iff_inter_open]
  intro U hU ⟨z₀, hz₀⟩
  have hU_img_open : IsOpen (lineProjection g '' U) := isOpenMap_lineProjection g U hU
  have hU_img_ne : (lineProjection g '' U).Nonempty := ⟨lineProjection g z₀, z₀, hz₀, rfl⟩
  obtain ⟨_, ⟨u, huU, hqu⟩, ⟨y, ⟨t, ht, hyt⟩, hqy⟩⟩ :=
    dense_iff_inter_open.mp h (lineProjection g '' U) hU_img_open hU_img_ne
  have hline : g.line y = g.line u := hqy.trans hqu.symm
  refine ⟨u, huU, t, ht, ?_⟩
  rcases (g.line_eq_iff y u).mp hline with rfl | rfl
  · exact hyt
  · exact periodic_reversal g hyt

end GrassmannianYangyang.Provider
