-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/LocalFamily.lean (last changed 7f9e95840c, sha256 03a9ccad510ab18766e22ba01e47851efe16b17277ce09c20826359ff23d9b32).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.SmoothMotion

/-!
# A smooth motion on a common rectangle

A family of time maps need only be defined on its natural open domain.
Take a time interval and a source neighbourhood simultaneously. The
inverse maps are smooth on an open tube, which need not be a product.
When the time-zero chart is unchanged, its identity germ can be represented
by the identity on the entire model space.
-/

@[expose] public section

open Filter Set TopologicalSpace Metric
open scoped ContDiff Topology

namespace GrassmannianEquidistribution.Microlocal.SmoothMotion

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {Ω : Opens E} {X : E → E}

/-- Complete the time representatives outside the chosen interval by
their central value. The completion is never used for differentiation. -/
theorem exists_localMotion (F : ℝ → OpenPartialHomeomorph E E)
    (hD : IsOpen {p : ℝ × E | p.2 ∈ (F p.1).source})
    (hR : IsOpen {p : ℝ × E | p.2 ∈ (F p.1).target})
    (hf : ∀ p : ℝ × E, p.2 ∈ (F p.1).source →
      ContDiffAt ℝ ∞ (fun q : ℝ × E ↦ F q.1 q.2) p)
    (hi : ∀ p : ℝ × E, p.2 ∈ (F p.1).target →
      ContDiffAt ℝ ∞ (fun q : ℝ × E ↦ (F q.1).symm q.2) p)
    (hm : ∀ s, MapsTo (F s) (F s).source Ω)
    (ho : ∀ s y, y ∈ (F s).source → HasDerivAt (fun r ↦ F r y) (X (F s y)) s)
    {t : ℝ} {x : E} (hx : x ∈ (F t).source)
    (h₀ : t = 0 → ∀ y ∈ (F 0).source, F 0 y = y) :
    ∃ (I : Opens ℝ), t ∈ I ∧ IsPreconnected (I : Set ℝ) ∧
      ∃ (U : Opens E), x ∈ U ∧ (∀ s ∈ I, (U : Set E) ⊆ (F s).source) ∧
        ∃ m : SmoothMotion I U Ω X, (t = 0 → m.e 0 = OpenPartialHomeomorph.refl E) ∧
          ∀ s ∈ I, EqOn (m.e s) (F s) U := by
  classical
  obtain ⟨T, W, hT, ht, hW, hw, hsub⟩ := mem_nhds_prod_iff'.mp
    (hD.mem_nhds (x := (t, x)) hx)
  obtain ⟨r, hr, hrT⟩ := Metric.mem_nhds_iff.mp (hT.mem_nhds ht)
  let I : Opens ℝ := ⟨ball t r, isOpen_ball⟩
  let U : Opens E := ⟨W, hW⟩
  have htI : t ∈ I := mem_ball_self hr
  have hu (s) (hs : s ∈ I) : (U : Set E) ⊆ (F s).source :=
    fun y hy ↦ hsub (a := (s,y)) ⟨hrT hs, hy⟩
  let k := fun s ↦ if s ∈ I then s else t
  have hk (s) : k s ∈ I := by unfold k; split <;> assumption
  let G := fun s ↦ if t = 0 ∧ k s = 0 then OpenPartialHomeomorph.refl E else F (k s)
  have hg (s) (hs : s ∈ I) : EqOn (G s) (F s) U := by
    intro y hy
    simp only [G, k, hs, ↓reduceIte]
    split
    · rename_i h
      have hy' := hu s hs hy
      rw [h.2] at hy' ⊢
      exact (h₀ h.1 y hy').symm
    · rfl
  have his (s) (hs : s ∈ I) : (F s).target ⊆ (G s).target ∧
      EqOn (G s).symm (F s).symm (F s).target := by
    simp only [G, k, hs, ↓reduceIte]
    split
    · rename_i h
      rw [h.2]
      refine ⟨subset_univ _, fun y hy ↦ ?_⟩
      exact ((F 0).right_inv hy).symm.trans (h₀ h.1 _ ((F 0).map_target hy))
    · exact ⟨Subset.rfl, fun _ _ ↦ rfl⟩
  let R := {p : ℝ × E | p.1 ∈ I ∧ p.2 ∈ (F p.1).target}
  have hRo : IsOpen R := (I.isOpen.preimage continuous_fst).inter hR
  refine ⟨I, htI, (convex_ball t r).isPreconnected, U, hw, hu, ?_⟩
  refine ⟨{ e := G, smooth := ?_, inverse := ?_, source := ?_, maps := ?_, joint := ?_,
            tube := R, isOpen := hRo, image := ?_, target := ?_, invJoint := ?_, ode := ?_ },
    ?_, hg⟩
  · intro s
    unfold G
    split
    · exact contDiffOn_id
    · exact fun y hy ↦ ((hf (k s, y) hy).comp y
        (contDiffAt_const.prodMk contDiffAt_id)).contDiffWithinAt
  · intro s
    unfold G
    split
    · exact contDiffOn_id
    · exact fun y hy ↦ ((hi (k s, y) hy).comp y
        (contDiffAt_const.prodMk contDiffAt_id)).contDiffWithinAt
  · intro s
    unfold G
    split
    · exact subset_univ _
    · exact hu _ (hk s)
  · intro s y hy
    have h := hm _ (hu _ (hk s) hy)
    unfold G
    split
    · rename_i hst
      have hh := hu _ (hk s) hy
      rw [hst.2] at h hh
      rwa [h₀ hst.1 y hh] at h
    · exact h
  · have h : ContDiffOn ℝ ∞ (fun p : ℝ × E ↦ F p.1 p.2) ((I : Set ℝ) ×ˢ (U : Set E)) :=
      fun p hp ↦ (hf p (hu _ hp.1 hp.2)).contDiffWithinAt
    exact h.congr fun p hp ↦ hg _ hp.1 hp.2
  · intro s hs y hy
    refine ⟨hs, ?_⟩
    rw [hg s hs hy]
    exact (F s).map_source (hu s hs hy)
  · exact fun p hp ↦ (his p.1 hp.1).1 hp.2
  · have h : ContDiffOn ℝ ∞ (fun p : ℝ × E ↦ (F p.1).symm p.2) R :=
      fun p hp ↦ (hi p hp.2).contDiffWithinAt
    exact h.congr fun p hp ↦ (his _ hp.1).2 hp.2
  · intro s hs y hy
    rw [hg s hs hy]
    exact (ho s y (hu s hs hy)).congr_of_eventuallyEq
      ((I.isOpen.eventually_mem hs).mono fun r hr ↦ hg r hr hy)
  · intro ht0
    have hi0 := ht0 ▸ htI
    change G 0 = _
    simp [G, k, ht0, hi0]

end GrassmannianEquidistribution.Microlocal.SmoothMotion
