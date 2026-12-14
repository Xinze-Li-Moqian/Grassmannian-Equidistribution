-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/LiftTransversality.lean (last changed 7f9e95840, sha256 bccf8cfb911b7628a4e47511a68b6264ad4a3b86286db0047c47e6b62289b24c).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.LiftBranch
public import GrassmannianYangyang.Ported.Dynamics.Flow.WeakTransversality
public import Mathlib.Topology.IsLocalHomeomorph

/-! # Lifting a transverse intersection between specified branches -/

@[expose] public noncomputable section

open Filter Set
open scoped Manifold Topology

namespace GrassmannianEquidistribution

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {φ : Flow ℝ X} {ψ : Flow ℝ Y} {π : X → Y}
variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup E'] [NormedSpace ℝ E']
    {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
    {I : ModelWithCorners ℝ E H} {J : ModelWithCorners ℝ E' H'}
    {Z Z' : Type*} [TopologicalSpace Z] [TopologicalSpace Z']
    [ChartedSpace H Z] [ChartedSpace H' Z'] {j : X → Z} {k : Y → Z'}
    {P : Z → Z'} {Q : Z' → Z}

variable {p q z : X}

theorem BranchCurve.project {c : ℝ → X} (h : BranchCurve I j φ p z c)
    (hc : Continuous π) (hf : ∀ t x, π (φ t x) = ψ t (π x))
    (hP : MDifferentiableAt I J P (j z)) (h₁ : ∀ x, P (j x) = k (π x)) :
    BranchCurve J k ψ (π p) (π z) (π ∘ c) := by
  refine ⟨congrArg π h.1,hc.continuousAt.comp h.2.1,?_,h.2.2.2.project hc hf⟩
  have hh : k ∘ π ∘ c = P ∘ j ∘ c := funext fun a ↦ (h₁ (c a)).symm
  rw [hh]
  exact hP.comp_of_eq _ h.2.2.1 (congrArg j h.1)

/-- The unstable curve is lifted through the given crossing. This
requires asymptotics to the specified second orbit upstairs. -/
theorem lift_branch_curve [T2Space X] [CompactSpace X] [T2Space Y]
    {r : X} {c : ℝ → Y} (h : BranchCurve J k ψ (π q) (π z) c)
    (hl : IsLocalHomeomorph π) (hf : ∀ t x, π (φ t x) = ψ t (π x))
    (hq : IsCompact (φ.orbit q)) (hr : IsCompact (φ.orbit r))
    (hfib : π ⁻¹' ψ.orbit (π q) ⊆ φ.orbit q ∪ φ.orbit r)
    (ha : Approaches φ q z atTop)
    (hQ : MDifferentiableAt J I Q (k (π z)))
    (h₂ : ∀ᶠ x in 𝓝 z, Q (k (π x)) = j x) :
    ∃ b, BranchCurve I j φ q z b ∧ π ∘ b =ᶠ[𝓝 0] c := by
  obtain ⟨e,he,hπ⟩ := hl z
  let b := e.symm ∘ c
  have h0 : c 0 = e z := by rw [h.1,hπ]
  have hb : b 0 = z := by simp [b,h0,e.left_inv he]
  have hcont : ContinuousAt b 0 :=
    (e.symm.continuousAt (e.map_source he)).comp_of_eq h.2.1 h0
  have hmap : π ∘ b =ᶠ[𝓝 0] c := by
    have hmem : c 0 ∈ e.target := h0.symm ▸ e.map_source he
    filter_upwards [h.2.1.preimage_mem_nhds (e.open_target.mem_nhds hmem)] with a ha'
    rw [hπ]
    exact e.right_inv ha'
  refine ⟨b,⟨hb,hcont,?_,lift_stable_branch hl.continuous hf hq hr hfib
    (by rwa [hb]) hcont hmap h.2.2.2⟩,hmap⟩
  apply (hQ.comp_of_eq 0 h.2.2.1 (congrArg k h.1)).congr_of_eventuallyEq
  have ht : Tendsto b (𝓝 0) (𝓝 z) := hb ▸ hcont.tendsto
  filter_upwards [ht.eventually h₂,hmap] with t ht' he'
  change j (b t) = Q (k (c t))
  rw [← show π (b t) = c t from he',ht']

/-- The separating differential pulls back. Every stable velocity
projects, while one unstable velocity must be lifted. -/
theorem TransverseBranches.lift [T2Space X] [CompactSpace X] [T2Space Y]
    {r : X} (h : TransverseBranches J k ψ (π p) (π q) (π z))
    (hl : IsLocalHomeomorph π) (hf : ∀ t x, π (φ t x) = ψ t (π x))
    (hq : IsCompact (φ.orbit q)) (hr : IsCompact (φ.orbit r))
    (hfib : π ⁻¹' ψ.orbit (π q) ⊆ φ.orbit q ∪ φ.orbit r)
    (ha : Approaches φ q z atBot)
    (hP : MDifferentiableAt I J P (j z)) (h₁ : ∀ x, P (j x) = k (π x))
    (hQ : MDifferentiableAt J I Q (k (π z)))
    (h₂ : ∀ᶠ x in 𝓝 z, Q (P (j x)) = j x) :
    TransverseBranches I j φ p q z := by
  obtain ⟨F,hF,hs,c,hc,d,hd,hv⟩ := h
  refine ⟨F ∘ P,hF.comp_of_eq _ hP (h₁ z),?_,?_⟩
  · intro a hac
    have he : (F ∘ P) ∘ j ∘ a = F ∘ k ∘ π ∘ a :=
      funext fun t ↦ congrArg F (h₁ _)
    rw [he]
    exact hs _ (hac.project hl.continuous hf hP h₁)
  · have hb : Approaches φ.reverse q z atTop := by
      unfold Approaches
      rw [Flow.orbit_reverse]
      exact (Tendsto.comp ha tendsto_neg_atTop_atBot).congr fun t ↦ by simp [Flow.reverse_apply]
    have hrev : ∀ t x, π (φ.reverse t x) = ψ.reverse t (π x) := by
      intro t x
      simp only [Flow.reverse_apply,hf]
    obtain ⟨b,hb',he⟩ := lift_branch_curve (j := j) (r := r) hc hl hrev
      (by rwa [Flow.orbit_reverse]) (by rwa [Flow.orbit_reverse])
      (by simpa only [Flow.orbit_reverse] using hfib) hb hQ
      (h₂.mono fun x hx ↦ by rw [← h₁]; exact hx)
    refine ⟨b,hb',d,hd,hv.congr_of_eventuallyEq ?_⟩
    filter_upwards [he] with t ht
    exact congrArg F ((h₁ (b t)).trans (congrArg k ht))

end GrassmannianEquidistribution

