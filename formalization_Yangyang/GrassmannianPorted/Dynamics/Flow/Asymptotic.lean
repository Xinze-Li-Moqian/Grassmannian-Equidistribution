-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/Asymptotic.lean (last changed 7f9e95840, sha256 3608105db98f1f9560b496a4cf2af930845aa135f35cac91909a1a0f9e8b08c1).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Dynamics.Flow.ClosedOrbit
public import Mathlib.Topology.NhdsSet

/-! # Weak asymptotics to a flow orbit -/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}

/-- Approach to the entire orbit, without the choice of an asymptotic phase. -/
def Approaches (φ : Flow ℝ N) (p q : N) (l : Filter ℝ) : Prop :=
  Tendsto (fun t ↦ φ t q) l (𝓝ˢ (φ.orbit p))

theorem Approaches.map {l : Filter ℝ} (h : Approaches φ p q l) {U : Set N}
    (hu : ∀ z ∈ φ.orbit p, U ∈ 𝓝 z) : ∀ᶠ t in l, φ t q ∈ U :=
  h (mem_nhdsSet_iff_forall.mpr hu)

/-- A continuous first integral is constant on all approaching orbits. Only
continuity on the limiting orbit and invariance of the domain are needed. -/
theorem Approaches.value {F : Type*} [TopologicalSpace F] [T2Space F]
    {l : Filter ℝ} [l.NeBot] (h : Approaches φ p q l)
    {D : Set N} {f : N → F} (hp : p ∈ D) (hd : ∀ z t, φ t z ∈ D ↔ z ∈ D)
    (ho : IsOpen D) (hc : ∀ z ∈ D, ContinuousAt f z)
    (hi : ∀ z ∈ D, ∀ t, f (φ t z) = f z) :
    q ∈ D ∧ f q = f p := by
  have hsub : φ.orbit p ⊆ D := by
    rintro _ ⟨t,rfl⟩
    exact (hd _ t).mpr hp
  obtain ⟨t,ht⟩ := (h.map fun z hz ↦ ho.mem_nhds (hsub hz)).exists
  have hq := (hd _ t).mp ht
  refine ⟨hq, ?_⟩
  by_contra hn
  have hh : ∀ᶠ t in l, φ t q ∈ {z | f z ≠ f q} := by
    refine h.map fun z hz ↦ (hc z (hsub hz)).eventually_ne ?_
    obtain ⟨s,rfl⟩ := (φ.mem_orbit_iff).mp hz
    exact fun he ↦ hn (he.symm.trans (hi p hp s))
  obtain ⟨s,hs⟩ := hh.exists
  exact hs (hi q hq s)

/-- Every neighborhood of the marked point is visited at arbitrarily large
times. No phase convergence or estimate on the return times is assumed. -/
theorem Approaches.visits (h : Approaches φ p q atTop) (γ : φ.PeriodicTrajectory)
    (hp : γ.point = p) (U : Set N) (hu : U ∈ 𝓝 p) (T : ℝ) :
    ∃ s ≥ T, φ s q ∈ U := by
  subst p
  have hh : ∀ᶠ t in atTop, φ t q ∈ {z | ∃ s : ℝ, 0 ≤ s ∧ φ s z ∈ U} := by
    apply h.map
    rintro _ ⟨t,rfl⟩
    obtain ⟨n,hn⟩ := exists_nat_gt (t / γ.period)
    let s := n * γ.period - t
    have hs : 0 ≤ s := sub_nonneg.mpr ((div_lt_iff₀ γ.period_pos).mp hn).le
    have he : φ s (φ t γ.point) = γ.point := by
      rw [← φ.map_add,sub_add_cancel]
      simpa [nsmul_eq_mul] using (γ.periodic.nsmul n) 0
    have hcont : Continuous (φ s) := by fun_prop
    have hm : U ∈ 𝓝 (φ s (φ t γ.point)) := by rw [he]; exact hu
    filter_upwards [hcont.continuousAt.preimage_mem_nhds hm] with z hz
    exact ⟨s,hs,hz⟩
  obtain ⟨t,⟨s,hs,he⟩,ht⟩ := (hh.and (eventually_ge_atTop T)).exists
  exact ⟨s+t,by linarith,by rw [φ.map_add]; exact he⟩

/-- The positive tails vary continuously at the marked trajectory in the
topology of approach to the orbit. This is used to distinguish local
branches at a crossing of immersed stable and unstable manifolds. -/
def StableGerm (φ : Flow ℝ N) (p : N) (c : ℝ → N) : Prop :=
  ∀ U ∈ 𝓝ˢ (φ.orbit p), ∃ T : ℝ, ∀ᶠ a in 𝓝 0, ∀ t ≥ T, φ t (c a) ∈ U

/-- Along the immersed weak stable branch, convergence holds pointwise
and the tails enter any fixed tube uniformly as germs. -/
def StableBranch (φ : Flow ℝ N) (p : N) (c : ℝ → N) : Prop :=
  (∀ᶠ a in 𝓝 0, Approaches φ p (c a) atTop) ∧ StableGerm φ p c

theorem Approaches.unshift {s : ℝ} (h : Approaches φ p (φ s q) atTop) :
    Approaches φ p q atTop := by
  have he : Tendsto (fun t : ℝ ↦ t - s) atTop atTop := by
    simpa only [sub_eq_add_neg,id_eq] using tendsto_atTop_add_const_right atTop (-s) tendsto_id
  exact (Tendsto.comp h he).congr fun t ↦ by simp [← φ.map_add]


end GrassmannianEquidistribution
