module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.AngularCoordinates

/-! # Connectedness of the unit tangent bundle of a closed connected surface -/

@[expose] public noncomputable section

open Bundle Set TauCeti Module Real
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution.UnitTangent

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ B H)
  (M : Type*) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]

theorem connected_fiber (x : M) : IsConnected ((footpoint I M) ⁻¹' {x}) := by
  let p : OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace I x) ℂ := ⟨x,frameAtPoint x⟩
  have h : (footpoint I M) ⁻¹' {x} = range (framedDirection p) := by
    apply Subset.antisymm (fun z hz ↦ framedDirection_range p z hz)
    rintro _ ⟨θ,rfl⟩
    exact rfl
  rw [h]
  exact isConnected_range (continuous_framedDirection_at p)

theorem connectedSpace [CompactSpace M] [ConnectedSpace M] [T2Space M]
    [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)] :
    ConnectedSpace (UnitTangent I M) := by
  have := compactSpace I M
  have hc := (footpoint I M).continuous
  have hs : Function.Surjective (footpoint I M) := fun x ↦ (connected_fiber I M x).nonempty
  have hq := (hc.isClosedMap.isQuotientMap hc hs).isCoinducing
  exact connectedSpace_iff_univ.mpr
    (hq.isConnected_preimage_of_isClosed (connected_fiber I M) isClosed_univ isConnected_univ)

end GrassmannianEquidistribution.UnitTangent

