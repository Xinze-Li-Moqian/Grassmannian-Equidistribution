-- Ported from formalization/GrassmannianEquidistribution/Analysis/Calculus/PeriodicImplicit.lean (last changed 7f9e95840, sha256 57390e48c642efda91b2b5ddbe209e76a50c26410f6503bb0a8a8f0ca0bc4586).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Analysis.Calculus.Deriv.MeanValue
public import Mathlib.Analysis.Calculus.ContDiff.RCLike
public import Mathlib.Algebra.Ring.Periodic
import Mathlib.Analysis.Calculus.ImplicitFunction.ProdDomain
import Mathlib.Analysis.Calculus.Deriv.Comp
import Mathlib.Analysis.Calculus.Deriv.Prod
import TauCeti.Analysis.Normed.Operator.Banach

/-! # A differentiable periodic zero graph in a strip -/

@[expose] public noncomputable section

open Function Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

theorem invertible_second_partial {f : ℝ × ℝ → ℝ} {x y : ℝ}
    (h : DifferentiableAt ℝ f (x,y)) (hd : deriv (fun t ↦ f (x,t)) y ≠ 0) :
    ((fderiv ℝ f (x,y)).comp (ContinuousLinearMap.inr ℝ ℝ ℝ)).IsInvertible := by
  let A := (fderiv ℝ f (x,y)).comp (ContinuousLinearMap.inr ℝ ℝ ℝ)
  have hA : A 1 ≠ 0 := by
    have he : HasDerivAt (fun t ↦ f (x,t)) (A 1) y :=
      h.hasFDerivAt.comp_hasDerivAt y
        ((hasDerivAt_const y x).prodMk (hasDerivAt_id' y))
    rwa [← he.deriv]
  have he (t : ℝ) : A t = t * A 1 := by
    simpa only [smul_eq_mul,mul_one] using A.map_smul t (1 : ℝ)
  apply ContinuousLinearMap.isInvertible_iff_bijective.mpr
  change Bijective A
  constructor
  · intro a b hab
    rw [he a,he b] at hab
    exact mul_right_cancel₀ hA hab
  · exact fun a ↦ ⟨a / A 1,(he _).trans (div_mul_cancel₀ _ hA)⟩

/-- Strict endpoint inequalities and a positive partial derivative on
each closed vertical segment. The graph is differentiable everywhere,
including across a chosen seam of the angular variable. -/
theorem periodic_zero_graph {f : ℝ × ℝ → ℝ} {a b p : ℝ} (hab : a < b)
    (h : ∀ x y, y ∈ Icc a b → ContDiffAt ℝ 1 f (x,y))
    (hd : ∀ x y, y ∈ Icc a b → 0 < deriv (fun t ↦ f (x,t)) y)
    (hs : ∀ x, f (x,a) < 0 ∧ 0 < f (x,b))
    (hp : ∀ x y, f (x+p,y) = f (x,y)) :
    ∃ g : ℝ → ℝ, Periodic g p ∧ Differentiable ℝ g ∧
      ∀ x, g x ∈ Ioo a b ∧ f (x,g x) = 0 := by
  have hc (x : ℝ) : ContinuousOn (fun t ↦ f (x,t)) (Icc a b) :=
    fun y hy ↦ ((h x y hy).continuousAt.comp_of_eq
      (continuousAt_const.prodMk continuousAt_id) rfl).continuousWithinAt
  have hm (x : ℝ) : StrictMonoOn (fun t ↦ f (x,t)) (Icc a b) :=
    strictMonoOn_of_deriv_pos (convex_Icc _ _) (hc x) (fun y hy ↦ hd x y (interior_subset hy))
  have hex (x : ℝ) := intermediate_value_Ioo hab.le (hc x) (show (0 : ℝ) ∈
    Ioo (f (x,a)) (f (x,b)) from hs x)
  choose g hg he using hex
  have uniq (x y : ℝ) (hy : y ∈ Ioo a b) (hz : f (x,y) = 0) : y = g x :=
    (hm x).injOn (Ioo_subset_Icc_self hy) (Ioo_subset_Icc_self (hg x)) (hz.trans (he x).symm)
  refine ⟨g,fun x ↦ uniq x _ (hg _) (by rw [← hp]; exact he _),?_,fun x ↦ ⟨hg x,he x⟩⟩
  intro x
  have hs' := (h x _ (Ioo_subset_Icc_self (hg x))).hasStrictFDerivAt_fderiv one_ne_zero
  have hi := invertible_second_partial hs'.hasFDerivAt.differentiableAt
    (hd x _ (Ioo_subset_Icc_self (hg x))).ne'
  apply (hs'.hasStrictFDerivAt_implicitFunctionOfProdDomain hi).hasFDerivAt.differentiableAt.congr_of_eventuallyEq
  filter_upwards [(hs'.tendsto_implicitFunctionOfProdDomain hi)
    (isOpen_Ioo.mem_nhds (hg x)),hs'.eventually_apply_implicitFunctionOfProdDomain hi] with y hy hy'
  exact (uniq _ _ hy (hy'.trans (he x))).symm

end GrassmannianEquidistribution

