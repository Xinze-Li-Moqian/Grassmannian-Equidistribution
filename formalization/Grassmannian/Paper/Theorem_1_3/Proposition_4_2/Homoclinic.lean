module

public import Grassmannian.Dynamics.Flow.HomoclinicReturns
public import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Trapping
public import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.ZeroGerm

@[expose] public section

open Filter Set
open scoped Topology

namespace Grassmannian.Surfaces

local notation "Plane" => ℝ × ℝ

/-- A local first integral takes its central value at each point in the patch
approaching the center's orbit. Visits to any translate of a neighborhood
suffice. Neither a global extension nor an asymptotic phase is needed. -/
theorem local_return_value {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}
    {l : Filter ℝ} [l.NeBot] (h : Approaches φ p q l)
    {F : Type*} [TopologicalSpace F] [T2Space F] {f : N → F} {U : Set N}
    (hu : U ∈ 𝓝 p) (hq : q ∈ U) (hf : ContinuousAt f p)
    (hr : ∀ z ∈ U, ∀ t, φ t z ∈ U → f (φ t z) = f z) :
    f q = f p := by
  by_contra hn
  let V := U ∩ {z | f z ≠ f q}
  have hv : V ∈ 𝓝 p := inter_mem hu (hf.eventually_ne (Ne.symm hn))
  have ha : ∀ᶠ t in l, φ t q ∈ {y | ∃ s : ℝ, φ s y ∈ V} := by
    apply h.map
    rintro _ ⟨r, rfl⟩
    have ht : V ∈ 𝓝 (φ (-r) (φ r p)) := by
      rwa [← φ.map_add, neg_add_cancel, φ.map_zero_apply]
    filter_upwards [(φ.continuous_toFun (-r)).continuousAt.preimage_mem_nhds ht] with z hz
    exact ⟨-r, hz⟩
  obtain ⟨t, s, hs⟩ := ha.exists
  rw [← φ.map_add] at hs
  exact hs.2 (hr _ hq _ hs.1)

/-- Only separation of a continuous backward-asymptotic germ from the
forward stable branch is needed. No unstable parametrization is required. -/
theorem homoclinic_zero_germ {N : Type*} [TopologicalSpace N] [T2Space N] [RegularSpace N]
    {φ : Flow ℝ N} (γ : φ.PeriodicTrajectory) (e : FlowCoordinates φ γ.point Plane)
    (haxis : ∀ᶠ r in 𝓝[>] (0 : ℝ), ∀ᶠ y in 𝓝 (0 : Plane),
      y ∈ trappedStable (e.poincare γ.period) r ↔ y.2 = 0)
    {q : N} (ho : q ∉ φ.orbit γ.point) (hq : Approaches φ γ.point q atTop)
    {c : ℝ → N} (hc : c 0 = q) (hc' : ContinuousAt c 0)
    (hs : ¬ StableBranch φ γ.point c)
    (hb : ∀ᶠ a in 𝓝 0, Approaches φ γ.point (c a) atBot)
    {H : Plane → ℂ} (han : AnalyticAt ℝ H 0)
    (hz : ∀ᶠ y in 𝓝 (0 : Plane), Approaches φ γ.point (e.slice y) atBot → H y = 0) :
    ∀ᶠ y in 𝓝 (0 : Plane), H y = 0 := by
  obtain ⟨r, hr, hm, he⟩ := (haxis.and ((e.frequent_marks γ hq ho).and
    ((e.escape_of_not_stableBranch γ hs).filter_mono nhdsWithin_le_nhds))).exists
  have hp : Tendsto e.project (𝓝 γ.point) (𝓝 0) := by
    simpa only [e.project_center] using e.continuousAt_project.tendsto
  have hgood := (e.clock_ok γ).and (hp.eventually (hr.and hz))
  apply zeroGerm_of_crossings H han
  rw [frequently_nhdsWithin_iff]
  have hx : Tendsto (fun z ↦ (e.project z).1) (𝓝 γ.point) (𝓝 0) := continuous_fst.continuousAt.tendsto.comp hp
  apply hx.frequently
  refine (hm.and_eventually (hgood.eventually_nhds.and
    (e.toOpenPartialHomeomorph.open_source.eventually_mem e.mem))).mono ?_
  rintro z ⟨⟨hzq, ht, hne⟩, hg, hsrc⟩
  obtain ⟨t, rfl⟩ := φ.mem_orbit_iff.mp hzq
  have hpair : ((e.project (φ t q)).1, (0 : ℝ)) = e.project (φ t q) :=
    Prod.ext rfl (hg.self_of_nhds.2.1.mp ht).symm
  have hct : Tendsto (fun a ↦ φ t (c a)) (𝓝 0) (𝓝 (φ t q)) := by
    rw [← hc]; exact ((φ.continuous_toFun t).continuousAt.comp hc').tendsto
  have hnear := hct.eventually hg
  have hval : ∀ᶠ a in 𝓝 0, H (e.project (φ t (c a))) = 0 := by
    filter_upwards [hnear, hb] with a ha hba
    apply ha.2.2
    rw [e.slice_eq_shift γ ha.1.2]
    exact Crossings.approaches_atBot_shift (Crossings.approaches_atBot_shift hba)
  simp only [hpair]
  refine ⟨?_, fun h ↦ hne ?_⟩
  · have hproj : ContinuousAt e.project (φ t q) :=
      (e.toOpenPartialHomeomorph.continuousAt hsrc).snd
    apply mem_closure_of_frequently_of_tendsto _ (hproj.tendsto.comp hct)
    refine ((he t (hnear.mono fun _ hu ↦ hu.1)).and_eventually (hnear.and hval)).mono ?_
    exact fun _ ⟨hn, ha, hv⟩ ↦ ⟨fun h ↦ hn (ha.2.1.mpr h), hv⟩
  · exact hpair.symm.trans (Prod.ext h rfl)

end Grassmannian.Surfaces
