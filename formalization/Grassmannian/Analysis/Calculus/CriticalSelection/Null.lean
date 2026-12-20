module

public import Grassmannian.Analysis.Calculus.CriticalSelection.Flat
import Grassmannian.Analysis.Calculus.CriticalSelection.Chart
import Mathlib.Analysis.Calculus.ContDiff.Comp
import TauCeti.Analysis.Calculus.BumpFunction.FiniteDimension

/-!
# The image of a monotone selection of descending critical values is null

At a nonflat point a horizontal derivative of one order lower than the first
nonzero horizontal jet cuts out a hypersurface. Use a graph preserving the
parameter to repeat the argument in smaller dimension. The order of smoothness
reserved in the induction is a convenient upper bound.
-/

@[expose] public noncomputable section

open Filter Metric MeasureTheory Module Set
open scoped Topology ContDiff

namespace Grassmannian.CriticalSelection

variable {D : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D] [FiniteDimensional ℝ D]
  {τ : D →L[ℝ] ℝ} {k : ℕ}


variable {A : D → ℝ} {S : Set D} {m : ℕ}

/-- On a nonflat stratum one horizontal jet can be used as a defining function. -/
private theorem stratum_graph {p : D} (hk : 1 ≤ k)
    (hA : ContDiff ℝ (k + m : ℕ) A) (hp : ¬ Flat A τ p (m + 1)) :
    ∃ (E : Submodule ℝ D) (G : E → D), E ≠ ⊤ ∧ ContDiff ℝ k G ∧
      (∀ y, τ (G y) = τ y) ∧ ∀ᶠ x in 𝓝 p, Flat A τ x m → x ∈ range G := by
  unfold Flat at hp
  push Not at hp
  obtain ⟨v, hv, hne⟩ := hp
  let T := ContinuousMultilinearMap.apply ℝ (fun _ : Fin m ↦ D) ℝ (Fin.tail v)
  let w := T ∘ iteratedFDeriv ℝ m A
  have hj : ContDiff ℝ k (iteratedFDeriv ℝ m A) :=
    hA.iteratedFDeriv_right (by simp)
  have hw : ContDiff ℝ k w := T.contDiff.comp hj
  have hd : fderiv ℝ w p (v 0) ≠ 0 := by
    have hn : (k : WithTop ℕ∞) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hk
    rw [iteratedFDeriv_succ_apply_left] at hne
    unfold w
    rw [fderiv_comp p T.differentiableAt ((hj.differentiable hn) p), T.hasFDerivAt.fderiv]
    exact hne
  obtain ⟨E, G, hE, hG, hτ, h⟩ := exists_parameter_graph hk hw (hv 0) hd
  refine ⟨E, G, hE, hG, hτ, ?_⟩
  filter_upwards [h] with x hx hflat
  exact hx (hflat (Fin.tail v) (fun i ↦ hv i.succ))

omit [FiniteDimensional ℝ D] in
private theorem Descending.comp {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {σ : E →L[ℝ] ℝ} {G : E → D} {y : E} (h : Descending A τ (G y))
    (hA : DifferentiableAt ℝ A (G y)) (hG : DifferentiableAt ℝ G y)
    (hσ : ∀ x, τ (G x) = σ x) : Descending (A ∘ G) σ y := by
  have hcomp : τ ∘ G = σ := funext hσ
  have he := congrArg (fun f : E → ℝ ↦ fderiv ℝ f y) hcomp
  rw [fderiv_comp y τ.differentiableAt hG, τ.hasFDerivAt.fderiv, σ.hasFDerivAt.fderiv] at he
  obtain ⟨c, hc, hd⟩ := h
  refine ⟨c, hc, fun v ↦ ?_⟩
  rw [fderiv_comp y hA hG, ContinuousLinearMap.comp_apply, hd,
    ← ContinuousLinearMap.comp_apply, he]

/-- A family of critical representations ordered by the linear parameter has
null value set if its parameter derivatives all have the opposite sign. -/
theorem image_null_of_descending_aux (hk : finrank ℝ D ≤ k)
    (hA : ContDiff ℝ ((k + 1)^2 : ℕ) A)
    (hdesc : ∀ p ∈ S, Descending A τ p)
    (hmono : ∀ x ∈ S, ∀ y ∈ S, τ x ≤ τ y → A x ≤ A y) :
    volume (A '' S) = 0 := by
  induction k generalizing D with
  | zero =>
    exact image_null_flat (hA.of_le (by norm_num)) hk
      (fun _ _ _ hi hi' ↦ by omega) hdesc hmono
  | succ n ih =>
    let F := {p ∈ S | ∀ i, 1 ≤ i → i ≤ n + 1 → Flat A τ p i}
    let R := fun m ↦ {p ∈ S | 1 ≤ m ∧ m ≤ n ∧ Flat A τ p m ∧ ¬ Flat A τ p (m+1)}
    have hF : volume (A '' F) = 0 := by
      exact image_null_flat (hA.of_le (by exact_mod_cast
        (show n + 1 + 1 ≤ (n + 1 + 1)^2 by nlinarith))) hk
        (fun _ hp ↦ hp.2) (fun p hp ↦ hdesc p hp.1)
        (fun x hx y hy ↦ hmono x hx.1 y hy.1)
    have hR (m : ℕ) : volume (A '' R m) = 0 := by
      apply image_null_of_local
      intro p hp
      have hm : m ≤ n := hp.2.2.1
      let r := (n + 1)^2
      have hr : 1 ≤ r := Nat.one_le_iff_ne_zero.mpr (by unfold r; positivity)
      have hrn : (r : WithTop ℕ∞) ≠ 0 := by exact_mod_cast Nat.ne_of_gt hr
      have hAm : ContDiff ℝ (r + m : ℕ) A :=
        hA.of_le (by exact_mod_cast (show r + m ≤ (n + 1 + 1)^2 by unfold r; nlinarith))
      obtain ⟨E, G, hE, hG, hτ, hgr⟩ := stratum_graph hr hAm hp.2.2.2.2
      let σ := τ.comp E.subtypeL
      let B := A ∘ G
      have hAr : ContDiff ℝ r A := hAm.of_le (by exact_mod_cast Nat.le_add_right r m)
      have hdim : finrank ℝ E ≤ n := Nat.lt_succ_iff.mp ((Submodule.finrank_lt hE).trans_le hk)
      have hD (y) (hy : y ∈ G ⁻¹' S) : Descending B σ y :=
        (hdesc _ hy).comp ((hAr.differentiable hrn) _) ((hG.differentiable hrn) _) hτ
      have hM (x) (hx : x ∈ G ⁻¹' S) (y) (hy : y ∈ G ⁻¹' S) (h : σ x ≤ σ y) :
          B x ≤ B y :=
        hmono _ hx _ hy (by rw [hτ x, hτ y]; exact h)
      have hsmall := ih hdim (hAr.comp hG) hD hM
      refine ⟨{x | Flat A τ x m → x ∈ range G}, hgr, measure_mono_null ?_ hsmall⟩
      rintro _ ⟨x, ⟨hx, hx'⟩, rfl⟩
      obtain ⟨y, rfl⟩ := hx' hx.2.2.2.1
      exact ⟨y, hx.1, rfl⟩
    refine measure_mono_null (t := (A '' F) ∪ ⋃ m, A '' R m) ?_
      (measure_union_null hF (measure_iUnion_null hR))
    rintro _ ⟨p, hp, rfl⟩
    by_cases h : p ∈ ⋃ m, R m
    · obtain ⟨m, hm⟩ := mem_iUnion.mp h
      exact Or.inr (mem_iUnion.mpr ⟨m, p, hm, rfl⟩)
    left
    refine ⟨p, ⟨hp, ?_⟩, rfl⟩
    intro i hi
    induction i, hi using Nat.le_induction with
    | base =>
      intro _ v hv
      obtain ⟨c, _, hd⟩ := hdesc p hp
      rw [iteratedFDeriv_one_apply, hd, hv, mul_zero]
    | succ i hi hprev =>
      intro hle
      by_contra hne
      exact h (mem_iUnion.mpr ⟨i, hp, hi, by omega, hprev (by omega), hne⟩)

/-- Smooth version, with no measurability assumption on the selected set. -/
theorem image_null_of_descending (hA : ContDiff ℝ ∞ A)
    (hdesc : ∀ p ∈ S, Descending A τ p)
    (hmono : ∀ x ∈ S, ∀ y ∈ S, τ x ≤ τ y → A x ≤ A y) :
    volume (A '' S) = 0 :=
  image_null_of_descending_aux le_rfl (hA.of_le (by simp)) hdesc hmono


/-- It is enough to assume smoothness at the selected points. Local extensions
only require the finite differentiability order used by the induction. -/
theorem image_null_of_descendingAt (hA : ∀ p ∈ S, ContDiffAt ℝ ∞ A p)
    (hdesc : ∀ p ∈ S, Descending A τ p)
    (hmono : ∀ x ∈ S, ∀ y ∈ S, τ x ≤ τ y → A x ≤ A y) :
    volume (A '' S) = 0 := by
  apply image_null_of_local
  intro p hp
  let n : ℕ := (finrank ℝ D + 1)^2
  obtain ⟨V, hV, hAV⟩ := (hA p hp).contDiffOn (m := (n : ℕ)) (by simp) (by simp)
  obtain ⟨W, hWV, hW, hpW⟩ := _root_.mem_nhds_iff.mp hV
  obtain ⟨B, hB, -, he⟩ := (hAV.mono hWV).exists_contDiff_eventuallyEq_of_finiteDimensional
    (hW.mem_nhds hpW)
  let U := {x | B =ᶠ[𝓝 x] A}
  have hU : U ∈ 𝓝 p := eventually_eventually_nhds.mpr he
  have hd (x) (hx : x ∈ S ∩ U) : Descending B τ x := by
    unfold Descending
    rw [(show B =ᶠ[𝓝 x] A from hx.2).fderiv_eq]
    exact hdesc x hx.1
  have heq (x) (hx : x ∈ S ∩ U) : B x = A x :=
    (show B =ᶠ[𝓝 x] A from hx.2).eq_of_nhds
  have hm (x) (hx : x ∈ S ∩ U) (y) (hy : y ∈ S ∩ U) (h : τ x ≤ τ y) : B x ≤ B y := by
    rw [heq x hx, heq y hy]
    exact hmono x hx.1 y hy.1 h
  refine ⟨U, hU, ?_⟩
  rw [← Set.image_congr heq]
  exact image_null_of_descending_aux le_rfl hB hd hm

end Grassmannian.CriticalSelection
