module

public import GrassmannianEquidistribution.Dynamics.Flow.HomoclinicReturns

/-! # Accumulating level crossings from separated asymptotic branches -/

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

variable [T2Space N] [RegularSpace N]

/-- The marked point approaches the periodic orbit, and the second curve
is not a stable germ. At every sufficiently small scale, arbitrarily late
marks are approached by level points outside the local stable set. -/
theorem level_crossings {A : Type*} {f : N → A} {d : A} {c : ℝ → N}
    (hq : Approaches φ γ.point q atTop) (ho : q ∉ φ.orbit γ.point)
    (h0 : c 0 = q) (hc : ContinuousAt c 0) (hn : ¬ StableBranch φ γ.point c)
    (hv : ∀ᶠ a in 𝓝 0, ∀ t, f (φ t (c a)) = d) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), ∃ᶠ y in 𝓝[≠] (0 : P), y ∈ trappedStable F r ∧
      y ∈ closure {v | v ∉ trappedStable F r ∧ f (e.slice v) = d} := by
  filter_upwards [e.frequent_marks γ hq ho,
    (e.escape_of_not_stableBranch γ hn).filter_mono nhdsWithin_le_nhds] with r hr he
  obtain ⟨W,hW,hopen,hp⟩ := _root_.mem_nhds_iff.mp (e.clock_ok γ)
  have ht : Tendsto e.project (𝓝 γ.point) (𝓝 0) := by
    simpa using e.continuousAt_project.tendsto
  rw [frequently_nhdsWithin_iff]
  apply ht.frequently
  refine (hr.and_eventually ((hopen.eventually_mem hp).and
    (e.toOpenPartialHomeomorph.open_source.eventually_mem e.mem))).mono ?_
  rintro z ⟨⟨hz,hz',hne⟩,hw,hs⟩
  refine ⟨⟨hz',?_⟩,hne⟩
  obtain ⟨s,rfl⟩ := (φ.mem_orbit_iff).mp hz
  have ht' : Tendsto (fun a ↦ φ s (c a)) (𝓝 0) (𝓝 (φ s q)) :=
    (φ.continuous_toFun s).continuousAt.tendsto.comp
      (show Tendsto c (𝓝 0) (𝓝 q) by simpa only [h0] using hc.tendsto)
  have hb := (ht'.eventually (hopen.eventually_mem hw)).mono fun _ h ↦ hW h
  have hproj : ContinuousAt e.project (φ s q) := (e.toOpenPartialHomeomorph.continuousAt hs).snd
  rw [mem_closure_iff_frequently]
  apply (hproj.tendsto.comp ht').frequently
  refine ((he s hb).and_eventually (hb.and hv)).mono ?_
  rintro a ⟨ha,⟨_,ha'⟩,hh⟩
  refine ⟨ha,?_⟩
  change f (e.slice (e.project (φ s (c a)))) = d
  rw [e.slice_eq_shift γ ha',← φ.map_add,hh]

end FlowCoordinates
end GrassmannianEquidistribution
