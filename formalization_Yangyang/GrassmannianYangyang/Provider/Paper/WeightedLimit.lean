module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Analysis.Asymptotics.SpecificAsymptotics

public section

open Asymptotics Filter Finset
open scoped Topology

namespace GrassmannianYangyang.Provider

/-- The scalar averaging step of Theorem 1.1 (§6). The weighted errors sum to
little-o of the total weight. -/
theorem weightedLimit {ℓ a : ℕ → ℝ} {L : ℝ}
    (hpos : ∀ j : ℕ, 0 < ℓ j)
    (hdiv : Tendsto (fun n : ℕ ↦ ∑ j ∈ Finset.range n, ℓ j) atTop atTop)
    (ha : Tendsto a atTop (𝓝 L)) :
    Tendsto (fun n : ℕ ↦ (∑ j ∈ Finset.range (n + 1), ℓ j * a j) /
      (∑ j ∈ Finset.range (n + 1), ℓ j)) atTop (𝓝 L) := by
  have herror : (fun j ↦ ℓ j * (a j - L)) =o[atTop] ℓ := by
    apply isLittleO_of_tendsto (fun j hz ↦ ((hpos j).ne' hz).elim)
    simpa only [mul_div_cancel_left₀ _ (hpos _).ne'] using tendsto_sub_nhds_zero_iff.mpr ha
  have hnormalized :=
    ((herror.sum_range (fun j ↦ (hpos j).le) hdiv).tendsto_div_nhds_zero).comp
      (tendsto_add_atTop_nat 1)
  rw [← tendsto_sub_nhds_zero_iff]
  apply hnormalized.congr
  intro n
  simp only [Function.comp_apply, mul_sub, sum_sub_distrib, ← sum_mul, sub_div]
  have htotal : 0 < ∑ j ∈ range (n + 1), ℓ j :=
    sum_pos (fun j _ ↦ hpos j) (nonempty_range_iff.mpr (Nat.succ_ne_zero n))
  rw [mul_div_cancel_left₀ _ htotal.ne']

end GrassmannianYangyang.Provider
