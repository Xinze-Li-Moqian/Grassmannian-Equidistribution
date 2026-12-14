-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/AsymptoticPhase.lean (last changed 7f9e95840c, sha256 3326178e9bc1255ff818606352b835fa4b054c3fdb27c8ec27607abfe48a7864).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.Asymptotic

/-! # Asymptotic phases and approach to a closed orbit -/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N} {l : Filter ℝ}

/-- Asymptotic to some point on the orbit. On a compact metric space
convergence of the pair to the diagonal expresses convergence of its
distance to zero, without making a choice of compatible metric. -/
def AsymptoticPhase (φ : Flow ℝ N) (p q : N) (l : Filter ℝ) : Prop :=
  ∃ r ∈ φ.orbit p,
    Tendsto (fun t ↦ (φ t r,φ t q)) l (𝓝ˢ (diagonal N))

theorem compact_periodic_orbit (γ : φ.PeriodicTrajectory) :
    IsCompact (φ.orbit γ.point) := by
  rw [← γ.range_circleMap]
  exact isCompact_range γ.continuous_circleMap

theorem AsymptoticPhase.approaches (h : AsymptoticPhase φ p q l)
    (hc : IsClosed (φ.orbit p)) : Approaches φ p q l := by
  obtain ⟨_,⟨s,rfl⟩,ht⟩ := h
  intro U hu
  have hn : {x : N × N | x.1 ∈ φ.orbit p → x.2 ∈ U} ∈ 𝓝ˢ (diagonal N) := by
    apply mem_nhdsSet_iff_forall.mpr
    rintro ⟨x,y⟩ (hxy : x = y)
    subst y
    by_cases hx : x ∈ φ.orbit p
    · have hh := mem_nhdsSet_iff_forall.mp hu x hx
      exact mem_of_superset (continuousAt_snd.preimage_mem_nhds hh) fun _ ha _ ↦ ha
    · exact mem_of_superset (continuousAt_fst.preimage_mem_nhds
        (hc.isOpen_compl.mem_nhds hx)) fun _ ha hb ↦ (ha hb).elim
  change ∀ᶠ t in l, φ t q ∈ U
  have h : ∀ᶠ t in l, φ t (φ s p) ∈ φ.orbit p → φ t q ∈ U := ht hn
  exact h.mono fun t hm ↦ hm ⟨t+s,φ.map_add t s p⟩

end GrassmannianEquidistribution

