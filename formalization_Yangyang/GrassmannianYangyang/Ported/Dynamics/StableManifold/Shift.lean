-- Ported from formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Shift.lean (last changed 7f9e95840, sha256 f2a3c89efbe9224b78bec0148a50a8eb9f683641d3c4b799175ecf30c7a9e638).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.Asymptotic

/-! # Moving a branch germ a variable finite time along the flow -/

@[expose] public section

open Filter
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p : N}
  {c d : ℝ → N} {t : ℝ → ℝ}

theorem StableBranch.shift (h : StableBranch φ p c) (ht : ContinuousAt t 0)
    (he : ∀ᶠ a in 𝓝 0, d a = φ (t a) (c a)) : StableBranch φ p d := by
  constructor
  · filter_upwards [h.1,he] with a ha hda
    apply Approaches.unshift (s := -t a)
    rwa [hda,← φ.map_add,neg_add_cancel,φ.map_zero_apply]
  · intro U hU
    obtain ⟨L,hL⟩ := h.2 U hU
    refine ⟨L - t 0 + 1,?_⟩
    filter_upwards [he,hL,ht.eventually (eventually_gt_nhds (show t 0 - 1 < t 0 by linarith))]
      with a ha h' hb s hs
    rw [ha,← φ.map_add]
    exact h' _ (by linarith)

theorem stableBranch_iff_shift (ht : ContinuousAt t 0)
    (he : ∀ᶠ a in 𝓝 0, d a = φ (t a) (c a)) : StableBranch φ p c ↔ StableBranch φ p d := by
  refine ⟨fun h ↦ h.shift ht he,fun h ↦ h.shift ht.neg ?_⟩
  filter_upwards [he] with a ha
  rw [ha,Pi.neg_apply,← φ.map_add,neg_add_cancel,φ.map_zero_apply]

end GrassmannianEquidistribution
