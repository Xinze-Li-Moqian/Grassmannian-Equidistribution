module

public import TauCeti.Dynamics.Flow.ClosedOrbit

/-!
# Passing from lines to oriented periodic directions in `cor:smooth-closing`
-/

@[expose] public section

open Set

namespace GrassmannianEquidistribution

variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
  {φ : Flow ℝ Y} {q : C(Y, Z)} {R : C(Y, Y)}

theorem isOpenMap_of_two_directions [CompactSpace Y] [T2Space Z]
    (hs : Function.Surjective q) (he : ∀ u v, q u = q v ↔ v = u ∨ v = R u) :
    IsOpenMap q := by
  intro U hU
  apply (q.continuous.isClosedMap.isQuotientMap q.continuous hs).isCoinducing.isOpen_preimage.mp
  rw [show q ⁻¹' (q '' U) = U ∪ R ⁻¹' U by
    ext u
    simp only [mem_preimage, mem_image, mem_union]
    constructor
    · rintro ⟨v, hv, h⟩
      rcases (he u v).mp h.symm with rfl | rfl
      · exact Or.inl hv
      · exact Or.inr hv
    · rintro (h | h)
      · exact ⟨u, h, rfl⟩
      · exact ⟨R u, h, ((he u _).mpr (Or.inr rfl)).symm⟩]
  exact hU.union (hU.preimage R.continuous)

theorem dense_periodic_of_dense_lines [CompactSpace Y] [T2Space Z]
    (hs : Function.Surjective q) (he : ∀ u v, q u = q v ↔ v = u ∨ v = R u)
    (hr : ∀ t y, φ t (R y) = R (φ (-t) y))
    {γ : ℕ → φ.PeriodicTrajectory} (hd : Dense (⋃ j, q '' φ.orbit (γ j).point)) :
    Dense {y | ∃ T : ℝ, 0 < T ∧ φ T y = y} := by
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨_, ⟨u, hu, rfl⟩, hm⟩ := dense_iff_inter_open.mp hd _
    (isOpenMap_of_two_directions hs he U hU) (hne.image q)
  obtain ⟨j, y, hy, heq⟩ := mem_iUnion.mp hm
  obtain ⟨t, rfl⟩ := φ.mem_orbit_iff.mp hy
  have hp : φ (γ j).period (φ t (γ j).point) = φ t (γ j).point := by
    rw [← φ.map_add, add_comm, φ.map_add, (γ j).apply_period]
  refine ⟨u, hu, (γ j).period, (γ j).period_pos, ?_⟩
  rcases (he _ _).mp heq with rfl | rfl
  · exact hp
  · rw [hr, show φ (-(γ j).period) (φ t (γ j).point) = φ t (γ j).point by
      calc
        _ = φ (-(γ j).period) (φ (γ j).period (φ t (γ j).point)) := congrArg _ hp.symm
        _ = _ := by rw [← φ.map_add, neg_add_cancel, φ.map_zero_apply]]

end GrassmannianEquidistribution
