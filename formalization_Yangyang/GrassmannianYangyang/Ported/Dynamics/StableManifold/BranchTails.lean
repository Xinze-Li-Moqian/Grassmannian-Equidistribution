-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/BranchTails.lean (last changed 7f9e95840c, sha256 88cd9afd84a1ab1b4f998af0511d3c552e9d44edf87f77cab68ee4dc2e5b3e3d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.StableManifold.FinitePassage
public import GrassmannianYangyang.Ported.Dynamics.Flow.StableTube

/-! # Recognizing stable branches by their return tails -/

@[expose] public section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution.FlowCoordinates

local notation "P" => ℝ × ℝ
variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N}
  {γ : φ.PeriodicTrajectory} {e : FlowCoordinates φ γ.point P}
  {c : ℝ → P} {r : ℝ}
local notation "F" => e.poincare γ.period

/-- Uniform entry into each sufficiently small section ball, with
convergence thereafter, implies uniform entry into each flow tube. -/
theorem stable_of_trapped_tails
    (hr : ∀ y : P, ‖y‖ ≤ r → ContinuousAt F y ∧
      ∃ t ∈ Icc (γ.period/2) (2*γ.period), e.slice (F y) = φ t (e.slice y))
    (hc : ContinuousAt c 0) (h0 : ∀ n : ℕ, ‖F^[n] (c 0)‖ < r)
    (hu : ∀ ε : ℝ, 0 < ε → ∃ n : ℕ, ∀ᶠ a in 𝓝 0, F^[n] (c a) ∈ trappedStable F ε) :
    StableBranch φ γ.point (e.slice ∘ c) := by
  have pos : ∀ᶠ ε in 𝓝[>] (0 : ℝ), 0 < ε := self_mem_nhdsWithin
  constructor
  · obtain ⟨δ,hδ,h⟩ := (pos.and
      ((e.approaches_of_trapped γ).filter_mono nhdsWithin_le_nhds)).exists
    obtain ⟨n,hn⟩ := hu δ hδ
    filter_upwards [hn,(finite_passage hr hc h0 n).2] with a ha hh
    obtain ⟨t,_,he⟩ := hh.2
    have ht := h _ ha
    rw [he] at ht
    exact ht.unshift
  · intro U hU
    obtain ⟨δ,hδ,h⟩ := (pos.and
      ((e.tube_of_trapped γ hU).filter_mono nhdsWithin_le_nhds)).exists
    obtain ⟨n,hn⟩ := hu δ hδ
    refine ⟨n * (2*γ.period),?_⟩
    filter_upwards [hn,(finite_passage hr hc h0 n).2] with a ha hh t ht
    obtain ⟨s,hs,he⟩ := hh.2
    have h' := h _ ha (t-s) (sub_nonneg.mpr (hs.2.trans ht))
    rw [he,← φ.map_add,sub_add_cancel] at h'
    exact h'

end GrassmannianEquidistribution.FlowCoordinates
