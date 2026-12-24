/-
Copyright 2026 Google DeepMind.
SPDX-License-Identifier: Apache-2.0

Adapted from google-deepmind/formal-papers, revision 7f25530861ff70bbdf0eaaf1e2710275dd63c378:
https://github.com/google-deepmind/formal-papers/blob/7f25530861ff70bbdf0eaaf1e2710275dd63c378/PaperLib/Geometry/GeometricFlowsMinMax/MinMaxWidth.lean

The port retains the real-valued sweepout and min-max calculus in the
Grassmannian namespace and uses the pinned version of Mathlib.
See formalization/licenses/Apache-2.0.txt for the full license.
-/
module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Tactic.Linarith

/-! # Real-valued sweepout suprema and min-max widths -/

@[expose] public noncomputable section

open Set

namespace Grassmannian

variable {K X : Type*}

/-- The *sweepout supremum* `Grassmannian.sweepoutSup φ γ := sSup (Set.range (φ ∘ γ))`. -/
def sweepoutSup (φ : X → ℝ) (γ : K → X) : ℝ := sSup (range (φ ∘ γ))

/-- Every slice energy `φ (γ t)` is at most `sweepoutSup φ γ` when `φ ∘ γ` is bounded above. -/
theorem le_sweepoutSup {φ : X → ℝ} {γ : K → X} (hbdd : BddAbove (range (φ ∘ γ))) (t : K) :
    φ (γ t) ≤ sweepoutSup φ γ := le_csSup hbdd (mem_range_self t)

/-- On nonempty `K`, `sweepoutSup φ γ ≤ c` whenever `φ (γ t) ≤ c` for all `t : K`. -/
theorem sweepoutSup_le [Nonempty K] {φ : X → ℝ} {γ : K → X} {c : ℝ} (h : ∀ t : K, φ (γ t) ≤ c) :
    sweepoutSup φ γ ≤ c := csSup_le (range_nonempty (φ ∘ γ)) (forall_mem_range.mpr h)

@[simp] theorem sweepoutSup_const_left [Nonempty K] (c : ℝ) (γ : K → X) :
    sweepoutSup (fun _ : X ↦ c) γ = c := by
  obtain ⟨t₀⟩ := ‹Nonempty K›
  exact le_antisymm (sweepoutSup_le fun _ ↦ le_rfl)
    (le_sweepoutSup (φ := fun _ : X ↦ c) (γ := γ) ⟨c, forall_mem_range.mpr fun _ ↦ le_rfl⟩ t₀)

/-- The *min-max width* `Grassmannian.minMaxWidth φ P := sInf (Grassmannian.sweepoutSup φ '' P)`. -/
def minMaxWidth (φ : X → ℝ) (P : Set (K → X)) : ℝ := sInf (sweepoutSup φ '' P)

theorem minMaxWidth_def (φ : X → ℝ) (P : Set (K → X)) :
    minMaxWidth φ P = sInf (sweepoutSup φ '' P) := rfl

/-- Every `γ ∈ P` bounds `minMaxWidth φ P` from above when `sweepoutSup φ '' P` is bounded below. -/
theorem minMaxWidth_le_sweepoutSup {φ : X → ℝ} {P : Set (K → X)} {γ : K → X} (hγ : γ ∈ P)
    (hbdd : BddBelow (sweepoutSup φ '' P)) : minMaxWidth φ P ≤ sweepoutSup φ γ :=
  csInf_le hbdd (mem_image_of_mem _ hγ)

/-- On nonempty `P`, `c ≤ minMaxWidth φ P` whenever `c ≤ sweepoutSup φ γ` for all `γ ∈ P`. -/
theorem le_minMaxWidth {φ : X → ℝ} {P : Set (K → X)} (hP : P.Nonempty) {c : ℝ}
    (h : ∀ γ ∈ P, c ≤ sweepoutSup φ γ) : c ≤ minMaxWidth φ P :=
  le_csInf (hP.image _) (forall_mem_image.mpr h)

/-- A bounded sweepout of nonnegative values has nonnegative supremum. -/
theorem sweepoutSup_nonneg [Nonempty K] {φ : X → ℝ} {γ : K → X}
    (hφ : ∀ x, 0 ≤ φ x) (hbdd : BddAbove (range (φ ∘ γ))) : 0 ≤ sweepoutSup φ γ := by
  obtain ⟨t⟩ := ‹Nonempty K›
  exact (hφ (γ t)).trans (le_sweepoutSup hbdd t)

/-- Nonnegative slice values give a common lower bound for the sweepout suprema. -/
theorem bddBelow_image_sweepoutSup [Nonempty K] {φ : X → ℝ} {P : Set (K → X)}
    (hφ : ∀ x, 0 ≤ φ x) (hbdd : ∀ γ ∈ P, BddAbove (range (φ ∘ γ))) :
    BddBelow (sweepoutSup φ '' P) :=
  ⟨0, forall_mem_image.mpr fun γ hγ ↦ sweepoutSup_nonneg hφ (hbdd γ hγ)⟩

/-- Multiplying a bounded sweepout by a nonnegative scalar preserves its upper boundedness. -/
theorem bddAbove_range_const_mul {φ : X → ℝ} {γ : K → X} {b : ℝ}
    (hbdd : BddAbove (range (φ ∘ γ))) (hb : 0 ≤ b) :
    BddAbove (range ((fun x ↦ b * φ x) ∘ γ)) := by
  obtain ⟨a, ha⟩ := hbdd
  exact ⟨b * a, forall_mem_range.mpr fun t ↦ mul_le_mul_of_nonneg_left (ha (mem_range_self t)) hb⟩

/-- Pointwise monotonicity `φ₁ ≤ φ₂` implies `sweepoutSup φ₁ γ ≤ sweepoutSup φ₂ γ`. -/
theorem sweepoutSup_mono [Nonempty K] {φ₁ φ₂ : X → ℝ} {γ : K → X} (hφ : ∀ x, φ₁ x ≤ φ₂ x)
    (hbdd : BddAbove (range (φ₂ ∘ γ))) : sweepoutSup φ₁ γ ≤ sweepoutSup φ₂ γ :=
  sweepoutSup_le fun t ↦ (hφ (γ t)).trans (le_sweepoutSup hbdd t)

/-- Shifting `φ` by `a` shifts `sweepoutSup φ γ` by `a` when `φ ∘ γ` is bounded above. -/
theorem sweepoutSup_add_const [Nonempty K] {φ : X → ℝ} {γ : K → X}
    (hbdd : BddAbove (range (φ ∘ γ))) (a : ℝ) :
    sweepoutSup (fun x ↦ φ x + a) γ = sweepoutSup φ γ + a := by
  obtain ⟨B, hB⟩ := hbdd
  have hbdd_add : BddAbove (range ((fun x ↦ φ x + a) ∘ γ)) :=
    ⟨B + a, forall_mem_range.mpr fun t ↦ by
      have hBt : φ (γ t) ≤ B := hB (mem_range_self t); change φ (γ t) + a ≤ B + a; linarith⟩
  refine le_antisymm (sweepoutSup_le fun t ↦ add_le_add (le_sweepoutSup ⟨B, hB⟩ t) le_rfl) ?_
  have hsub : sweepoutSup φ γ ≤ sweepoutSup (fun x ↦ φ x + a) γ - a := sweepoutSup_le fun t ↦ by
    have ht : φ (γ t) + a ≤ sweepoutSup (fun x ↦ φ x + a) γ := le_sweepoutSup hbdd_add t; linarith
  linarith

/-- Scaling `φ` by `b ≥ 0` scales `sweepoutSup φ γ` by `b` when `φ ∘ γ` is bounded above. -/
theorem sweepoutSup_const_mul [Nonempty K] {φ : X → ℝ} {γ : K → X}
    (hbdd : BddAbove (range (φ ∘ γ))) {b : ℝ} (hb : 0 ≤ b) :
    sweepoutSup (fun x ↦ b * φ x) γ = b * sweepoutSup φ γ := by
  rcases hb.eq_or_lt with rfl | hb_pos
  · simp only [zero_mul, sweepoutSup_const_left]
  · have hbdd_mul := bddAbove_range_const_mul hbdd hb_pos.le
    refine le_antisymm
      (sweepoutSup_le fun t ↦ mul_le_mul_of_nonneg_left (le_sweepoutSup hbdd t) hb_pos.le) ?_
    have hdiv : sweepoutSup φ γ ≤ b⁻¹ * sweepoutSup (fun x ↦ b * φ x) γ := sweepoutSup_le fun t ↦ by
      have ht := mul_le_mul_of_nonneg_left (le_sweepoutSup hbdd_mul t) (inv_pos.mpr hb_pos).le
      simpa only [Function.comp_apply, inv_mul_cancel_left₀ hb_pos.ne'] using ht
    simpa only [mul_inv_cancel_left₀ hb_pos.ne'] using mul_le_mul_of_nonneg_left hdiv hb_pos.le

/-- Pointwise monotonicity of `Grassmannian.minMaxWidth` in the functional `φ`. -/
theorem minMaxWidth_mono [Nonempty K] {φ₁ φ₂ : X → ℝ} {P : Set (K → X)} (hP : P.Nonempty)
    (hφ : ∀ x, φ₁ x ≤ φ₂ x) (hbdd₂ : ∀ γ ∈ P, BddAbove (range (φ₂ ∘ γ)))
    (hbdd₁ : BddBelow (sweepoutSup φ₁ '' P)) : minMaxWidth φ₁ P ≤ minMaxWidth φ₂ P :=
  le_minMaxWidth hP fun γ hγ ↦
    (minMaxWidth_le_sweepoutSup hγ hbdd₁).trans (sweepoutSup_mono hφ (hbdd₂ γ hγ))

/-- Anti-monotonicity of `Grassmannian.minMaxWidth`: enlarging `P₁` to `P₂` decreases the width. -/
theorem minMaxWidth_anti {φ : X → ℝ} {P₁ P₂ : Set (K → X)} (hP₁ : P₁.Nonempty) (hsub : P₁ ⊆ P₂)
    (hbdd₂ : BddBelow (sweepoutSup φ '' P₂)) : minMaxWidth φ P₂ ≤ minMaxWidth φ P₁ :=
  csInf_le_csInf hbdd₂ (hP₁.image _) (image_mono hsub)

/-- Additive-shift covariance `minMaxWidth (φ + a) P = minMaxWidth φ P + a`. -/
theorem minMaxWidth_add_const [Nonempty K] {φ : X → ℝ} {P : Set (K → X)} (hP : P.Nonempty)
    (hbdd_sup : ∀ γ ∈ P, BddAbove (range (φ ∘ γ))) (hbdd_inf : BddBelow (sweepoutSup φ '' P))
    (a : ℝ) : minMaxWidth (fun x ↦ φ x + a) P = minMaxWidth φ P + a := by
  obtain ⟨L, hL⟩ := hbdd_inf
  have hbdd_inf_add : BddBelow (sweepoutSup (fun x ↦ φ x + a) '' P) := ⟨L + a, by
    rintro _ ⟨γ, hγ, rfl⟩; rw [sweepoutSup_add_const (hbdd_sup γ hγ) a]
    exact add_le_add (hL (mem_image_of_mem _ hγ)) le_rfl⟩
  refine le_antisymm ?_ (le_minMaxWidth hP fun γ hγ ↦ by
    rw [sweepoutSup_add_const (hbdd_sup γ hγ) a]
    exact add_le_add (minMaxWidth_le_sweepoutSup hγ ⟨L, hL⟩) le_rfl)
  have hle : minMaxWidth (fun x ↦ φ x + a) P - a ≤ minMaxWidth φ P :=
    le_minMaxWidth hP fun γ hγ ↦ by
      have h := minMaxWidth_le_sweepoutSup hγ hbdd_inf_add
      rw [sweepoutSup_add_const (hbdd_sup γ hγ) a] at h; linarith
  linarith

/-- Nonnegative scalar covariance `minMaxWidth (b • φ) P = b * minMaxWidth φ P` for `b ≥ 0`. -/
theorem minMaxWidth_const_mul [Nonempty K] {φ : X → ℝ} {P : Set (K → X)} (hP : P.Nonempty)
    (hbdd_sup : ∀ γ ∈ P, BddAbove (range (φ ∘ γ))) (hbdd_inf : BddBelow (sweepoutSup φ '' P))
    {b : ℝ} (hb : 0 ≤ b) : minMaxWidth (fun x ↦ b * φ x) P = b * minMaxWidth φ P := by
  rcases hb.eq_or_lt with rfl | hb_pos
  · have hzero : sweepoutSup (fun _ : X ↦ (0 : ℝ)) '' P = {0} := by
      ext y; simp only [mem_image, sweepoutSup_const_left, mem_singleton_iff]
      exact ⟨fun ⟨_, _, hy⟩ ↦ hy.symm, fun hy ↦ by obtain ⟨γ, hγ⟩ := hP; exact ⟨γ, hγ, hy.symm⟩⟩
    rw [zero_mul, show (fun x : X ↦ (0 : ℝ) * φ x) = fun _ ↦ 0 from funext fun _ ↦ zero_mul _,
      minMaxWidth_def, hzero, csInf_singleton]
  · obtain ⟨L, hL⟩ := hbdd_inf
    have hbdd_inf_mul : BddBelow (sweepoutSup (fun x ↦ b * φ x) '' P) := ⟨b * L, by
      rintro _ ⟨γ, hγ, rfl⟩; rw [sweepoutSup_const_mul (hbdd_sup γ hγ) hb_pos.le]
      exact mul_le_mul_of_nonneg_left (hL (mem_image_of_mem _ hγ)) hb_pos.le⟩
    refine le_antisymm ?_ (le_minMaxWidth hP fun γ hγ ↦ by
      rw [sweepoutSup_const_mul (hbdd_sup γ hγ) hb_pos.le]
      exact mul_le_mul_of_nonneg_left (minMaxWidth_le_sweepoutSup hγ ⟨L, hL⟩) hb_pos.le)
    have hdiv : b⁻¹ * minMaxWidth (fun x ↦ b * φ x) P ≤ minMaxWidth φ P :=
      le_minMaxWidth hP fun γ hγ ↦ by
        have h := mul_le_mul_of_nonneg_left
          (minMaxWidth_le_sweepoutSup hγ hbdd_inf_mul) (inv_pos.mpr hb_pos).le
        rwa [sweepoutSup_const_mul (hbdd_sup γ hγ) hb_pos.le,
          inv_mul_cancel_left₀ hb_pos.ne'] at h
    simpa only [mul_inv_cancel_left₀ hb_pos.ne'] using mul_le_mul_of_nonneg_left hdiv hb_pos.le

end Grassmannian
