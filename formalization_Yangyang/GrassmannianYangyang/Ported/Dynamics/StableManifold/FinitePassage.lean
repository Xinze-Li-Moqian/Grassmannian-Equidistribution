-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/FinitePassage.lean (last changed 7f9e95840, sha256 01f508a248547cad6392fd1830eead9c00c463d48a45647ce14ac3084d1fe5b7).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.StableReturns

/-! # Finite passes from a marked section to a smaller trapping tube -/

@[expose] public section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution.FlowCoordinates

local notation "P" => ℝ × ℝ
variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N}
  {γ : φ.PeriodicTrajectory} {e : FlowCoordinates φ γ.point P}
  {c : ℝ → P} {r : ℝ}
local notation "F" => e.poincare γ.period

theorem finite_passage
    (hr : ∀ y : P, ‖y‖ ≤ r → ContinuousAt F y ∧
      ∃ t ∈ Icc (γ.period/2) (2*γ.period), e.slice (F y) = φ t (e.slice y))
    (hc : ContinuousAt c 0) (h0 : ∀ n : ℕ, ‖F^[n] (c 0)‖ < r) (n : ℕ) :
    ContinuousAt (fun a ↦ F^[n] (c a)) 0 ∧
      ∀ᶠ a in 𝓝 0, (∀ i ≤ n, ‖F^[i] (c a)‖ ≤ r) ∧
        ∃ t ∈ Icc (n * (γ.period/2)) (n * (2*γ.period)), e.slice (F^[n] (c a)) = φ t (e.slice (c a)) := by
  induction n with
  | zero =>
    refine ⟨hc,?_⟩
    filter_upwards [hc.norm.eventually (eventually_lt_nhds (h0 0))] with a ha
    refine ⟨fun i hi ↦ ?_,0,by simp,by simp⟩
    rw [Nat.eq_zero_of_le_zero hi,Function.iterate_zero_apply]; exact ha.le
  | succ n ih =>
    have he : ContinuousAt (fun a ↦ F^[n+1] (c a)) 0 := by
      simp only [Function.iterate_succ_apply']
      exact (hr _ (h0 n).le).1.comp_of_eq ih.1 rfl
    refine ⟨he,?_⟩
    filter_upwards [ih.2,he.norm.eventually (eventually_lt_nhds (h0 (n+1)))] with a ha h'
    obtain ⟨hh,t,⟨ht,ht'⟩,he'⟩ := ha
    obtain ⟨s,⟨hs,hs'⟩,hs''⟩ := (hr _ (hh n le_rfl)).2
    refine ⟨fun i hi ↦ ?_,s+t,⟨?_,?_⟩,?_⟩
    · rcases Nat.eq_or_lt_of_le hi with h|h
      · rw [h]; exact h'.le
      · exact hh i (Nat.le_of_lt_succ h)
    · push_cast; linarith
    · push_cast; linarith
    · rw [Function.iterate_succ_apply',hs'',he',φ.map_add]

variable [T2Space N] [RegularSpace N]

theorem trapped_germ_of_stable
    (hr : ∀ y : P, ‖y‖ ≤ r → ContinuousAt F y ∧
      ∃ t ∈ Icc (γ.period/2) (2*γ.period), e.slice (F y) = φ t (e.slice y))
    (hc : ContinuousAt c 0) (h0 : ∀ n : ℕ, ‖F^[n] (c 0)‖ < r)
    (hl : Tendsto (fun n : ℕ ↦ F^[n] (c 0)) atTop (𝓝 0))
    (hs : StableBranch φ γ.point (e.slice ∘ c)) :
    ∀ᶠ a in 𝓝 0, c a ∈ trappedStable F r := by
  have hr' := (norm_nonneg _).trans_lt (h0 0)
  obtain ⟨δ,⟨hδ,hδr⟩,L,hL⟩ := (((show ∀ᶠ r in 𝓝[>] (0 : ℝ), 0 < r from self_mem_nhdsWithin).and
    ((eventually_lt_nhds hr').filter_mono nhdsWithin_le_nhds)).and
      (e.trapped_of_stableBranch γ hs)).exists
  have ht : Tendsto (fun n : ℕ ↦ (n : ℝ) * (γ.period/2)) atTop atTop :=
    tendsto_natCast_atTop_atTop.atTop_mul_const (half_pos γ.period_pos)
  have hp : 0 < δ := hδ
  obtain ⟨n,hn,hn'⟩ := ((ht.eventually (eventually_ge_atTop L)).and
    (hl.norm.eventually (eventually_lt_nhds (by rw [norm_zero]; exact hp)))).exists
  obtain ⟨hd,hi⟩ := finite_passage hr hc h0 n
  filter_upwards [hL,hi,hd.norm.eventually (eventually_lt_nhds hn')] with a ha hm hna
  obtain ⟨hh,t,ht',he⟩ := hm
  have hb := ha t (hn.trans ht'.1) (F^[n] (c a)) hna.le he
  have key (m : ℕ) : F^[m+n] (c a) = F^[m] (F^[n] (c a)) :=
    Function.iterate_add_apply ..
  constructor
  · intro i
    rcases le_total i n with h|h
    · exact hh i h
    · have hf := (hb.1 (i-n)).trans hδr.le
      rwa [← key,Nat.sub_add_cancel h] at hf
  · exact (tendsto_add_atTop_iff_nat n).mp
      (hb.2.congr fun m ↦ (key m).symm)

end GrassmannianEquidistribution.FlowCoordinates
