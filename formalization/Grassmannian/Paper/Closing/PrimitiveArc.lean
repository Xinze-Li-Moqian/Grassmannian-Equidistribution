module

public import Grassmannian.Paper.Closing.NormalBump
public import Grassmannian.Paper.Preliminaries.GeodesicIntersections

/-! Choose an interior arc of the primitive traversal of a periodic ray. -/

@[expose] public noncomputable section

open Module Set
open scoped ContDiff Manifold

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

/-- The base trace of a primitive trajectory has a singly visited interior
point in its closed time interval. -/
theorem exists_singly_visited_primitive_arc (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory) :
    let δ := γ.primitive
    let c := fun t ↦ g.base (g.flow t γ.point)
    ∃ t₀ ∈ Ioo 0 δ.period, ∀ t ∈ Icc 0 δ.period, c t = c t₀ → t = t₀ := by
  let δ := γ.primitive
  let c := fun t ↦ g.base (g.flow t γ.point)
  have hp : δ.point = γ.point := γ.point_primitive
  have hprim : δ.period = δ.primitive.period := by
    rw [δ.period_primitive, hp]
    exact γ.period_primitive
  have hper : Function.Periodic c δ.period := by
    intro t
    simpa only [c, hp] using congrArg g.base (δ.periodic t)
  apply exists_singly_visited_time c δ.period_pos hper
  simpa only [ne_self_iff_false, false_or, c, hp] using
    (Surfaces.Alternative.finite_intersection_pairs g (fun _ : Unit ↦ δ)
      (fun _ ↦ hprim) (fun _ _ _ ↦ Subsingleton.elim _ _) () ())

end Grassmannian
