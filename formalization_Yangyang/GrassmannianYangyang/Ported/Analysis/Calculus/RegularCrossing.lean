-- Ported from formalization/GrassmannianEquidistribution/Analysis/Calculus/RegularCrossing.lean (last changed 7f9e95840c, sha256 34c48b4d085082194d77598ba34244a5428e95c23da789d489273c375733c61f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Calculus.PeriodicImplicit
import Mathlib.Analysis.Calculus.ImplicitContDiff
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Prod

/-! # Persistence of a regular scalar zero with its nonzero derivative -/

@[expose] public section

open Filter
open scoped Topology

namespace GrassmannianEquidistribution

theorem regular_crossing {f : ℝ × ℝ → ℝ} {d : ℝ}
    (hf : ContDiffAt ℝ 1 f 0) (h0 : f 0 = 0)
    (hd : HasDerivAt (fun t ↦ f (0,t)) d 0) (hne : d ≠ 0) :
    ∃ r : ℝ → ℝ, r 0 = 0 ∧ ContDiffAt ℝ 1 r 0 ∧ ∀ᶠ s in 𝓝 0,
      f (s,r s) = 0 ∧ ∃ b : ℝ, b ≠ 0 ∧ HasDerivAt (fun a ↦ f (s,r s + a)) b 0 := by
  have hi := invertible_second_partial (x := 0) (y := 0) (hf.differentiableAt one_ne_zero)
    (hd.deriv ▸ hne)
  let r := hf.implicitFunction one_ne_zero hi
  have hr : r 0 = 0 := hf.implicitFunction_apply_self one_ne_zero hi
  have hc : ContDiffAt ℝ 1 r 0 := hf.contDiffAt_implicitFunction one_ne_zero hi
  have ht : Tendsto (fun s ↦ (s,r s)) (𝓝 0) (𝓝 0) := by
    simpa only [id_eq,hr,Prod.mk_zero_zero] using
      (tendsto_id.prodMk_nhds hc.continuousAt.tendsto)
  have he : fderiv ℝ f 0 (0,1) = d :=
    ((hf.differentiableAt one_ne_zero).hasFDerivAt.comp_hasDerivAt (0 : ℝ)
      ((hasDerivAt_const (0 : ℝ) (0 : ℝ)).prodMk (hasDerivAt_id' (0 : ℝ)))).unique hd
  have ha : ContinuousAt (fun u ↦ fderiv ℝ f u (0,1)) 0 :=
    (hf.continuousAt_fderiv one_ne_zero).clm_apply continuousAt_const
  have he' : fderiv ℝ f 0 (0,1) ≠ 0 := he.trans_ne hne
  refine ⟨r,hr,hc,?_⟩
  filter_upwards [hf.eventually_apply_implicitFunction one_ne_zero hi,
    ht.eventually (hf.eventually (by simp)),ht.eventually
      (ha.eventually (eventually_ne_nhds he'))] with s hs hs' hne'
  refine ⟨hs.trans h0,_,hne',?_⟩
  have hl : HasDerivAt (fun a : ℝ ↦ (s,r s+a)) (0,1) 0 :=
    (hasDerivAt_const (0 : ℝ) s).prodMk ((hasDerivAt_id' (0 : ℝ)).const_add _)
  exact (hs'.differentiableAt one_ne_zero).hasFDerivAt.comp_hasDerivAt_of_eq _ hl (by simp)

end GrassmannianEquidistribution
