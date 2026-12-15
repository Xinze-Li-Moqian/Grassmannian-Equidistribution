module

public import Grassmannian.Analysis.Fourier.Angles.CircleMeasure
public import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Complex.LocallyUniformLimit

/-!
# Uniqueness on an arc by finite rotations

Rotate the zero arc to cover the circle. The product of the rotated
functions then vanishes throughout the disk by the maximum principle.
If the original function were nonzero, its zeros would be isolated,
so the product could not vanish on a punctured neighborhood of zero.
-/

open Filter Set Metric Real
open scoped Topology

namespace Grassmannian.Surfaces

local notation "Θ" => AddCircle (2 * π)
local notation "𝔻" => ball (0 : ℂ) 1

/-- A disk-algebra function vanishing on an open arc vanishes everywhere. -/
public theorem disk_arc_unique {f : ℂ → ℂ} (hf : DiffContOnCl ℂ f 𝔻)
    (h0 : ∀ᶠ t : Θ in 𝓝 0, f (angularVector t) = 0) :
    EqOn f 0 (closedBall 0 1) := by
  classical
  let R (s : Θ) (z : ℂ) := angularVector (-s) * z
  have hn (s : Θ) (z : ℂ) : ‖R s z‖ = ‖z‖ := by
    dsimp only [R]
    rw [norm_mul, angularVector_norm, one_mul]
  have hu (s : Θ) : {t : Θ | f (R s (angularVector t)) = 0} ∈ 𝓝 s := by
    have h : Tendsto (fun t ↦ -s + t) (𝓝 s) (𝓝 0) := by
      simpa only [neg_add_cancel, id_eq] using (tendsto_const_nhds (x := -s)).add (tendsto_id (x := 𝓝 s))
    filter_upwards [h.eventually h0] with t ht
    simpa only [R, angularVector, ContinuousMap.coe_mk, AddCircle.toCircle_add,
      Circle.coe_mul, mem_ofPred_eq] using ht
  obtain ⟨S, hS⟩ := finite_cover_nhds hu
  have hd (s : Θ) : DiffContOnCl ℂ (f ∘ R s) 𝔻 := by
    refine hf.comp (differentiable_id.const_mul (angularVector (-s))).diffContOnCl ?_
    intro z hz
    simpa only [mem_ball, dist_zero_right, hn] using hz
  let P (z : ℂ) := ∏ s ∈ S, f (R s z)
  have hp : DiffContOnCl ℂ P 𝔻 :=
    ⟨DifferentiableOn.fun_finsetProd (f := fun s ↦ f ∘ R s) (fun s _ ↦ (hd s).1),
      continuousOn_finsetProd (f := fun s ↦ f ∘ R s) S (fun s _ ↦ (hd s).2)⟩
  have hz : EqOn P 0 𝔻 := by
    refine Complex.eqOn_of_eqOn_frontier isBounded_ball hp diffContOnCl_const ?_
    rw [frontier_ball _ one_ne_zero]
    intro z h
    obtain ⟨t,rfl⟩ := angularVector_surjective (show ‖z‖ = 1 by simpa using h)
    obtain ⟨s,hs,ht⟩ := mem_iUnion₂.mp (hS.symm ▸ mem_univ t)
    exact Finset.prod_eq_zero hs ht
  have ha := hf.1.analyticOnNhd isOpen_ball
  have hm : (0 : ℂ) ∈ 𝔻 := mem_ball_self one_pos
  rcases (ha _ hm).eventually_eq_zero_or_eventually_ne_zero with h | h
  · rw [← closure_ball _ one_ne_zero]
    exact (ha.eqOn_zero_of_preconnected_of_eventuallyEq_zero
      (convex_ball _ _).isPreconnected hm h).of_subset_closure
        hf.2 continuousOn_const subset_closure Subset.rfl
  have hr (s : Θ) : Tendsto (R s) (𝓝[≠] 0) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
    · simpa only [mul_zero, id_eq] using (tendsto_const_nhds (x := angularVector (-s))).mul
        (tendsto_id (x := 𝓝 (0 : ℂ)) |>.mono_left nhdsWithin_le_nhds)
    filter_upwards [eventually_mem_nhdsWithin] with z hz'
    exact mul_ne_zero (by rw [← norm_ne_zero_iff, angularVector_norm]; exact one_ne_zero) hz'
  have hne : ∀ᶠ z in 𝓝[≠] (0 : ℂ), ∀ s ∈ S, f (R s z) ≠ 0 :=
    (eventually_all_finset S).mpr fun s _ ↦ (hr s).eventually h
  obtain ⟨z, hne', hm'⟩ := (hne.and
    ((isOpen_ball.eventually_mem hm).filter_mono nhdsWithin_le_nhds)).exists
  exact ((Finset.prod_ne_zero_iff.mpr hne') (hz hm')).elim

/-- An absolutely summable strictly one-sided series constant on an arc
vanishes on the whole circle. The negative sign reflects the bilinear test pairing. -/
public theorem arc_unique {F : Θ → ℂ} {a : ℕ → ℂ} (ha : Summable a)
    (hs : ∀ θ, F θ = ∑' n : ℕ, AddCircle.fourier (-((n : ℤ) + 1)) θ * a n)
    {c : ℂ} (h0 : ∀ᶠ θ in 𝓝 0, F θ = c) : ∀ θ, F θ = 0 := by
  let g (n : ℕ) (z : ℂ) := z ^ (n + 1) * a n
  let f (z : ℂ) := ∑' n, g n z
  have hb (n : ℕ) (z : ℂ) (hz : z ∈ closedBall 0 1) : ‖g n z‖ ≤ ‖a n‖ := by
    dsimp only [g]
    rw [norm_mul, norm_pow]
    exact mul_le_of_le_one_left (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) (by simpa using hz))
  have hg (n : ℕ) : Differentiable ℂ (g n) :=
    by unfold g; fun_prop
  have hf : DiffContOnCl ℂ f 𝔻 := DiffContOnCl.mk_ball
    (Complex.differentiableOn_tsum_of_summable_norm (F := g) ha.norm
      (fun n ↦ (hg n).differentiableOn) isOpen_ball
      (fun n z hz ↦ hb n z (ball_subset_closedBall hz)))
    (continuousOn_tsum (f := g) (fun n ↦ (hg n).continuous.continuousOn) ha.norm hb)
  have he (t : Θ) : F t = f (angularVector (-t)) := by
    rw [hs]
    apply tsum_congr
    intro n
    simp only [g, angularVector, ContinuousMap.coe_mk, AddCircle.fourier_apply,
      neg_zsmul, ← Nat.cast_succ, natCast_zsmul, smul_neg, ← AddCircle.toCircle_nsmul,
      ← Circle.coe_pow]
  have hneg : Tendsto (fun t : Θ ↦ -t) (𝓝 0) (𝓝 0) := by
    simpa only [neg_zero, id_eq] using (tendsto_id (x := 𝓝 (0 : Θ))).neg
  have hv := disk_arc_unique (hf.sub_const c) (by
    filter_upwards [hneg.eventually h0] with t ht
    simpa only [he, neg_neg, sub_eq_zero] using ht)
  have hc : c = 0 := by
    have h := sub_eq_zero.mp (hv (mem_closedBall_self zero_le_one))
    simpa [f, g] using h.symm
  subst c
  intro t
  rw [he]
  exact sub_eq_zero.mp (hv (show angularVector (-t) ∈ closedBall 0 1 by
    simp only [mem_closedBall, dist_zero_right, angularVector_norm, le_refl]))

end Grassmannian.Surfaces
