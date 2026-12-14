-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/StableTube.lean (last changed 7f9e95840, sha256 38de8752721d7a72d296d76a6e94580f29ee3bc67a9c87f3628308133a64f642).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.StableReturns

/-! # Uniform control of the orbit segments between successive returns -/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}
open Metric

namespace FlowCoordinates

local notation "P" => ℝ × ℝ
variable (γ : φ.PeriodicTrajectory) (e : FlowCoordinates φ γ.point P)
local notation "F" => e.poincare γ.period
local notation "τ" => e.returnTime γ.period

/-- A point of the trapped section set stays in the chosen open tube for
all positive times, not only at its returns. -/
theorem tube_of_trapped {U : Set N} (hu : U ∈ 𝓝ˢ (φ.orbit γ.point)) :
    ∀ᶠ r in 𝓝 (0 : ℝ), ∀ y ∈ trappedStable F r, ∀ t ≥ (0 : ℝ), φ t (e.slice y) ∈ U := by
  let D := Icc 0 (2 * γ.period)
  have hc : Continuous (fun w : ℝ × N ↦ φ w.1 w.2) := φ.cont'
  obtain ⟨U',ho,hsub,hle⟩ := mem_nhdsSet_iff_exists.mp hu
  have hcov : D ×ˢ {γ.point} ⊆ (fun w : ℝ × N ↦ φ w.1 w.2) ⁻¹' U' := by
    rintro ⟨t,x⟩ ⟨_,hx⟩
    exact hsub (φ.mem_orbit_of_mem_orbit t (hx.symm ▸ φ.mem_orbit_self γ.point))
  obtain ⟨A,V,_,hv,ht,hp,hbox⟩ :=
    generalized_tube_lemma (show IsCompact D from isCompact_Icc) isCompact_singleton
      (ho.preimage hc) hcov
  have hm := e.slice_tendsto (hv.mem_nhds (hp (mem_singleton γ.point)))
  filter_upwards [eventually_closedBall_subset (inter_mem hm (e.bounds_near γ))] with r hr
  have hi (n : ℕ) : ∀ y ∈ trappedStable F r, ∀ t : ℝ, 0 ≤ t → t ≤ n * (γ.period / 2) →
      φ t (e.slice y) ∈ U := by
    induction n with
    | zero =>
      intro y hy t ht₀ ht'
      have hy' := hr (mem_closedBall_zero_iff.mpr (hy.1 0))
      have htv : t ∈ D := ⟨ht₀, by push_cast at ht'; linarith [γ.period_pos]⟩
      exact hle (hbox (show (t,e.slice y) ∈ A ×ˢ V from ⟨ht htv,hy'.1⟩))
    | succ n ih =>
      intro y hy t ht₀ ht'
      have hy' := hr (mem_closedBall_zero_iff.mpr (hy.1 0))
      change e.slice y ∈ V ∧ e.slice (F y) = φ (τ y) (e.slice y) ∧
        γ.period / 2 < τ y ∧ τ y < 2 * γ.period at hy'
      by_cases h : t ≤ τ y
      · have htv : t ∈ D := ⟨ht₀,h.trans hy'.2.2.2.le⟩
        exact hle (hbox (show (t,e.slice y) ∈ A ×ˢ V from ⟨ht htv,hy'.1⟩))
      · have h' := ih _ (trappedStable.mapsTo hy) (t - τ y) (sub_nonneg.mpr (le_of_not_ge h))
          (by push_cast at ht'; linarith [hy'.2.2.1])
        rw [hy'.2.1,← φ.map_add,sub_add_cancel] at h'
        exact h'
  intro y hy t ht₀
  obtain ⟨n,hn⟩ := exists_nat_gt (t / (γ.period / 2))
  exact hi n y hy t ht₀ ((div_lt_iff₀ (half_pos γ.period_pos)).mp hn).le

/-- A germ not approaching the orbit locally uniformly must leave the
trapped set arbitrarily near the crossing at every late visit of the center
to the box. Bounds on the time shifts are needed only in this box. -/
theorem escape_of_not_stableGerm {c : ℝ → N} (h : ¬StableGerm φ γ.point c) :
    ∀ᶠ r in 𝓝 (0 : ℝ), ∀ s : ℝ,
      (∀ᶠ a in 𝓝 0, -1 < e.clock (φ s (c a)) ∧
        φ (e.clock (φ s (c a))) (e.slice (e.project (φ s (c a)))) = φ s (c a)) →
      ∃ᶠ a in 𝓝 0, e.project (φ s (c a)) ∉ trappedStable F r := by
  unfold StableGerm at h
  obtain ⟨U,hU⟩ := not_forall.mp h
  obtain ⟨hu,hn⟩ := not_imp.mp hU
  filter_upwards [e.tube_of_trapped γ hu] with r hr
  intro s he
  by_contra! hs
  have h' : ∀ᶠ a in 𝓝 0, ∀ t ≥ s+1, φ t (c a) ∈ U := by
    filter_upwards [he,hs] with a ha hmem t ht
    have hv := hr _ hmem (t-s+e.clock (φ s (c a))) (by linarith [ha.1])
    rw [φ.map_add,ha.2,← φ.map_add,sub_add_cancel] at hv
    exact hv
  exact hn ⟨s+1,h'⟩

/-- A trapped section orbit converging to the fixed point gives an orbit
approaching the periodic trajectory in continuous time. -/
theorem approaches_of_trapped :
    ∀ᶠ r in 𝓝 (0 : ℝ), ∀ y ∈ trappedStable F r, Approaches φ γ.point (e.slice y) atTop := by
  filter_upwards [eventually_closedBall_subset (e.poincare_flow γ.apply_period)] with r hr
  intro y hy U hu
  obtain ⟨d,hd,h⟩ := ((show ∀ᶠ d in 𝓝[>] (0 : ℝ), 0 < d from self_mem_nhdsWithin).and
    ((e.tube_of_trapped γ hu).filter_mono nhdsWithin_le_nhds)).exists
  obtain ⟨n,hn⟩ := eventually_atTop.1
    (show ∀ᶠ m : ℕ in atTop, F^[m] y ∈ closedBall (0 : P) d from
      hy.2 (closedBall_mem_nhds _ hd))
  have ht : F^[n] y ∈ trappedStable F d := by
    refine ⟨fun i ↦ ?_,?_⟩
    · rw [← Function.iterate_add_apply]
      exact mem_closedBall_zero_iff.mp (hn _ (Nat.le_add_left ..))
    · exact (hy.2.comp (tendsto_add_atTop_nat n)).congr fun m ↦
        Function.iterate_add_apply F m n y
  have hm (k : ℕ) : ∃ s, e.slice (F^[k] y) = φ s (e.slice y) := by
    induction k with
    | zero => exact ⟨0,(φ.map_zero_apply _).symm⟩
    | succ k ih =>
      obtain ⟨s,hs⟩ := ih
      refine ⟨τ (F^[k] y) + s,?_⟩
      have hk : e.slice (F (F^[k] y)) = φ (τ (F^[k] y)) (e.slice (F^[k] y)) :=
        hr (mem_closedBall_zero_iff.mpr (hy.1 k))
      rw [Function.iterate_succ_apply',hk,hs,φ.map_add]
  obtain ⟨s,hs⟩ := hm n
  refine eventually_atTop.2 ⟨s,fun t hts ↦ ?_⟩
  have ht' := h _ ht (t-s) (sub_nonneg.mpr hts)
  rw [hs,← φ.map_add,sub_add_cancel] at ht'
  exact ht'

/-- Both clauses of the immersed stable-branch condition follow from a
germ lying in one sufficiently small trapped set at a late passage.
-/
theorem escape_of_not_stableBranch {c : ℝ → N} (h : ¬StableBranch φ γ.point c) :
    ∀ᶠ r in 𝓝 (0 : ℝ), ∀ s : ℝ,
      (∀ᶠ a in 𝓝 0, -1 < e.clock (φ s (c a)) ∧
        φ (e.clock (φ s (c a))) (e.slice (e.project (φ s (c a)))) = φ s (c a)) →
      ∃ᶠ a in 𝓝 0, e.project (φ s (c a)) ∉ trappedStable F r := by
  by_cases hg : StableGerm φ γ.point c
  · filter_upwards [e.approaches_of_trapped γ] with r hr
    intro s he
    by_contra! hs
    refine h ⟨?_,hg⟩
    filter_upwards [he,hs] with a ha hmem
    have hv := hr _ hmem
    have hm := congrArg (φ (-e.clock (φ s (c a)))) ha.2
    rw [← φ.map_add,neg_add_cancel,φ.map_zero_apply] at hm
    rw [hm] at hv
    exact hv.unshift.unshift
  exact e.escape_of_not_stableGerm γ hg

end FlowCoordinates
end GrassmannianEquidistribution
