-- Ported from formalization/GrassmannianEquidistribution/Analysis/Calculus/PeriodicMinimum.lean (last changed 7f9e95840, sha256 d2b2bfeab67d87e529a3d24263b362ae60e5ee69c536965b1cc01480fb233c4e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Algebra.Field.Periodic
public import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Topology.Order.Compact

/-! # A minimum of a periodic primitive with prescribed derivative -/

@[expose] public section

open Function Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

theorem periodic_minimum {f g : ℝ → ℝ} {p : ℝ} (hp : 0 < p) (hf : Periodic f p)
    (hg : ∀ x, HasDerivAt f (g x) x) :
    ∃ x : ℝ, g x = 0 ∧ ∀ d, HasDerivAt g d x → 0 ≤ d := by
  have hc : Continuous f := continuous_iff_continuousAt.mpr fun x ↦ (hg x).continuousAt
  obtain ⟨x,hx,hmin⟩ := isCompact_Icc.exists_isMinOn
    (nonempty_Icc.mpr hp.le) hc.continuousOn
  have h (y : ℝ) : f x ≤ f y := by
    obtain ⟨t,ht,he⟩ := hf.exists_mem_Ico₀ hp y
    rw [he]
    exact hmin (Ico_subset_Icc_self ht)
  have hloc : IsLocalMin f x := Eventually.of_forall h
  have hz := hloc.hasDerivAt_eq_zero (hg x)
  refine ⟨x,hz,?_⟩
  intro d hd
  by_contra! hneg
  have hn := (hasDerivAt_iff_tendsto_slope_left_right.mp hd).2
  obtain ⟨b,hb,hb'⟩ := mem_nhdsGT_iff_exists_Ioo_subset.mp
    (hn.eventually (gt_mem_nhds hneg))
  obtain ⟨t,ht,he⟩ := exists_hasDerivAt_eq_slope f g hb hc.continuousOn (fun y _ ↦ hg y)
  have ht' : slope g x t < 0 := hb' ht
  rw [slope_def_field,hz,sub_zero,he] at ht'
  exact (not_lt_of_ge (div_nonneg (div_nonneg (sub_nonneg.mpr (h b))
    (sub_nonneg.mpr hb.le)) (sub_nonneg.mpr ht.1.le))) ht'

end GrassmannianEquidistribution

