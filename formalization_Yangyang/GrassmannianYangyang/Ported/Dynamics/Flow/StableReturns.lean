-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/StableReturns.lean (last changed 7f9e95840, sha256 22028bf2880aac77612017d27b2f28a9296fadf700e0c040a075bb502009cb9c).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.PeriodicSection
public import GrassmannianYangyang.Ported.Dynamics.Flow.Saddle

/-! # Local stable trapping of late returns

Convergence to the periodic orbit is not assumed to include convergence
of any chosen Poincaré iterates. We prove this using a fixed isolating
neighborhood and the positive lower bound for the local return time.
-/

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

theorem bounds_near :
    ∀ᶠ y in 𝓝 (0 : P), e.slice (F y) = φ (τ y) (e.slice y) ∧
      γ.period / 2 < τ y ∧ τ y < 2 * γ.period :=
  (e.poincare_flow γ.apply_period).and
    ((e.returnTime_tendsto γ.apply_period).eventually
      (Ioo_mem_nhds (by linarith [γ.period_pos]) (by linarith [γ.period_pos])))

variable [T2Space N] [RegularSpace N]

/-- Uniform trapping of a branch germ. Entry into the trapping tube
has a common time, while convergence inside the tube can be pointwise. -/
theorem trapped_of_stableBranch {c : ℝ → N} (hc : StableBranch φ γ.point c) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∃ L : ℝ, ∀ᶠ a in 𝓝 0, ∀ s ≥ L, ∀ y : P, ‖y‖ ≤ r →
      e.slice y = φ s (c a) → y ∈ trappedStable F r := by
  obtain ⟨V,hv,ht⟩ := e.trap γ
  have h : ∀ᶠ y in 𝓝 (0 : P),
      e.slice (F y) = φ (τ y) (e.slice y) ∧ γ.period / 2 < τ y ∧
      e.slice (F y) ∈ V ∧ e.project (e.slice (F y)) = F y := by
    filter_upwards [e.bounds_near γ,(e.poincare_tendsto γ.apply_period).eventually
      ((show ∀ᶠ x in 𝓝 (0 : P), e.slice x ∈ V from e.slice_tendsto hv).and
        e.project_slice)] with y hy hh
    exact ⟨hy.1,hy.2.1,hh⟩
  filter_upwards [(eventually_closedBall_subset h).filter_mono nhdsWithin_le_nhds,
      self_mem_nhdsWithin] with r hr hr'
  obtain ⟨L,h⟩ := hc.2 _ (ht _ (closedBall_mem_nhds _ hr'))
  refine ⟨L,?_⟩
  filter_upwards [h,hc.1] with a hL hq s hs y hy he
  let q := c a
  change ∀ t ≥ L, φ t q ∈ V → e.project (φ t q) ∈ closedBall (0 : P) r at hL
  have iter (n : ℕ) : ‖F^[n] y‖ ≤ r ∧
      ∃ t : ℝ, s + n * (γ.period / 2) ≤ t ∧ e.slice (F^[n] y) = φ t q := by
    induction n with
    | zero => exact ⟨hy,s,by simp,he⟩
    | succ n ih =>
      obtain ⟨hn,t,ht',hy'⟩ := ih
      obtain ⟨hret,hmin,hv',hpr⟩ := hr (mem_closedBall_zero_iff.mpr hn)
      rw [Function.iterate_succ_apply']
      have eq : e.slice (F (F^[n] y)) = φ (τ (F^[n] y) + t) q := by
        rw [hret,hy',← φ.map_add]
      have hp := γ.period_pos
      have ht'' : L ≤ τ (F^[n] y) + t := by
        have := mul_nonneg (Nat.cast_nonneg (α := ℝ) n) (half_pos hp).le
        linarith
      rw [eq] at hv' hpr
      exact ⟨mem_closedBall_zero_iff.mp (hpr ▸ hL _ ht'' hv'),_,
        by push_cast; linarith,eq⟩
  refine ⟨fun n ↦ (iter n).1,?_⟩
  intro W hw
  obtain ⟨K,hK⟩ := eventually_atTop.1 (show ∀ᶠ t in atTop,
    φ t q ∈ V → e.project (φ t q) ∈ W from hq (ht _ hw))
  have htend : Tendsto (fun n : ℕ ↦ s + n * (γ.period / 2)) atTop atTop :=
    tendsto_atTop_add_const_left _ _ (tendsto_natCast_atTop_atTop.atTop_mul_const
      (half_pos γ.period_pos))
  apply eventually_atTop.2
  obtain ⟨n,hn⟩ := eventually_atTop.1 (htend.eventually (eventually_ge_atTop K))
  refine ⟨n+1,?_⟩
  rintro (_|m) hm
  · omega
  obtain ⟨hm',t,hmt,heq⟩ := iter m
  obtain ⟨hret,hmin,hv',hpr⟩ := hr (mem_closedBall_zero_iff.mpr hm')
  rw [hret,heq,← φ.map_add] at hv' hpr
  have hk : K ≤ τ (F^[m] y) + t := by
    have hk := (hn m (by omega)).trans hmt
    linarith [γ.period_pos]
  change F^[m+1] y ∈ W
  rw [Function.iterate_succ_apply',← hpr]
  exact hK _ hk hv'

/-- All sufficiently late marks lying in one fixed small section ball have
their entire positive return orbit trapped there, with limit zero. -/
theorem trapped_of_approaches (hq : Approaches φ γ.point q atTop) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∃ L : ℝ, ∀ s ≥ L, ∀ y : P, ‖y‖ ≤ r →
      e.slice y = φ s q → y ∈ trappedStable F r := by
  have hc : StableBranch φ γ.point (fun _ ↦ q) := by
    refine ⟨Eventually.of_forall fun _ ↦ hq,fun U hU ↦ ?_⟩
    obtain ⟨L,hL⟩ := eventually_atTop.mp (hq hU)
    exact ⟨L,Eventually.of_forall fun _ ↦ hL⟩
  filter_upwards [e.trapped_of_stableBranch γ hc] with r hr
  obtain ⟨L,hL⟩ := hr
  exact ⟨L,hL.self_of_nhds⟩

end FlowCoordinates
end GrassmannianEquidistribution
