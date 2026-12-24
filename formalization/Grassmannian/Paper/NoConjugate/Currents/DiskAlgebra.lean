module

public import Grassmannian.Geometry.GeodesicCurrents.KleinDisk
public import Mathlib.Topology.Covering.Basic
public import Mathlib.Topology.MetricSpace.ProperSpace
import Mathlib.Analysis.SpecialFunctions.Artanh

/-!
# Axis counting in the Poincaré disk

We use the common algebra of ideal pairs to transport counting measures,
parametrize diameters and compare a group of deck transformations with
a subgroup of index two.
-/

@[expose] public noncomputable section

open Filter MeasureTheory Set
open scoped ENNReal Topology

namespace Grassmannian.Surfaces.OrientationCoverAxisCounting

export Grassmannian.Surfaces.Measures (
  Disk ClosedDisk Circle EndpointPair
  mkE mkE_eq_iff count_eq_encard diskDist
  mobMove mobBack norm_lt_one_of_mem_disk norm_le_one_of_mem_closedDisk
  norm_eq_one_of_mem_circle diskDist_nonneg one_sub_star_mul_ne_zero one_add_star_mul_ne_zero
  one_sub_norm_sq_mobMove mobMove_mem_disk mobMove_mem_circle mobBack_mem_disk
  mobMove_mobBack mobBack_mobMove diskDist_mobMove diskDist_mobBack
  exists_center_antipodal)

open Grassmannian.Surfaces.Measures (star_mul_eq_norm_sq norm_sq_cast_eq_mul_star)

/-- Pushing restricted counting measure forward by a homeomorphism maps the support set. -/
lemma map_count_restrict_homeomorph (f : EndpointPair ≃ₜ EndpointPair)
    (s : Set EndpointPair) :
    (Measure.count.restrict s).map f = Measure.count.restrict (f '' s) := by
  ext A hA
  rw [Measure.map_apply f.continuous.measurable hA,
    Measure.restrict_apply (f.continuous.measurable hA), Measure.restrict_apply hA,
    count_eq_encard, count_eq_encard]
  have himg : f '' (f ⁻¹' A ∩ s) = A ∩ f '' s := by
    ext x
    constructor
    · rintro ⟨y, ⟨hyA, hys⟩, rfl⟩
      exact ⟨hyA, y, hys, rfl⟩
    · rintro ⟨hxA, y, hys, rfl⟩
      exact ⟨y, ⟨hxA, hys⟩, rfl⟩
  rw [← himg, f.injective.encard_image]

/-- Restricted counting measure splits additively across disjoint sets. -/
lemma count_restrict_union_disjoint {s t : Set EndpointPair} (hd : Disjoint s t) :
    Measure.count.restrict (s ∪ t) = Measure.count.restrict s + Measure.count.restrict t := by
  ext A hA
  rw [add_apply, Measure.restrict_apply hA, Measure.restrict_apply hA,
    Measure.restrict_apply hA, inter_union_distrib_left, count_eq_encard, count_eq_encard,
    count_eq_encard]
  exact_mod_cast Set.encard_union_eq (hd.mono inter_subset_right inter_subset_right)

section DiskAlgebra

private lemma tanh_add_div_two (t τ : ℝ) :
    (Real.tanh (t / 2) + Real.tanh (τ / 2)) / (1 + Real.tanh (τ / 2) * Real.tanh (t / 2)) =
      Real.tanh ((t + τ) / 2) := by
  have h1 : Real.cosh (t / 2) ≠ 0 := (Real.cosh_pos _).ne'
  have h2 : Real.cosh (τ / 2) ≠ 0 := (Real.cosh_pos _).ne'
  have h3 : Real.cosh ((t + τ) / 2) ≠ 0 := (Real.cosh_pos _).ne'
  rw [Real.tanh_eq_sinh_div_cosh, Real.tanh_eq_sinh_div_cosh, Real.tanh_eq_sinh_div_cosh]
  have hsum : (t + τ) / 2 = t / 2 + τ / 2 := add_div t τ 2
  rw [hsum, Real.sinh_add, Real.cosh_add]
  have hden : 1 + Real.sinh (τ / 2) / Real.cosh (τ / 2) * (Real.sinh (t / 2) / Real.cosh (t / 2)) =
      (Real.cosh (t / 2) * Real.cosh (τ / 2) + Real.sinh (t / 2) * Real.sinh (τ / 2)) /
        (Real.cosh (t / 2) * Real.cosh (τ / 2)) := by
    field_simp [h1, h2]
  rw [hden]
  have h3' : Real.cosh (t / 2) * Real.cosh (τ / 2) + Real.sinh (t / 2) * Real.sinh (τ / 2) ≠ 0 := by
    rw [← Real.cosh_add, ← hsum]
    exact h3
  field_simp [h1, h2, h3']

/-- Möbius translation along a diameter adds the hyperbolic arc-length parameters. -/
lemma mobBack_tanh_mul_unit (u : Circle) (t τ : ℝ) :
    have hq : ((Real.tanh (τ / 2) : ℝ) : ℂ) * u.val ∈ Disk := by
      rw [Metric.mem_ball, dist_zero_right, norm_mul, Complex.norm_real,
        norm_eq_one_of_mem_circle u, mul_one, Real.norm_eq_abs]
      exact abs_lt.mpr ⟨Real.neg_one_lt_tanh _, Real.tanh_lt_one _⟩
    mobBack ⟨((Real.tanh (τ / 2) : ℝ) : ℂ) * u.val, hq⟩
        (((Real.tanh (t / 2) : ℝ) : ℂ) * u.val) =
      ((Real.tanh ((t + τ) / 2) : ℝ) : ℂ) * u.val := by
  have hu : star u.val * u.val = 1 := by
    rw [star_mul_eq_norm_sq, norm_eq_one_of_mem_circle u]
    norm_num
  have hden : (1 : ℂ) + star (((Real.tanh (τ / 2) : ℝ) : ℂ) * u.val) *
      (((Real.tanh (t / 2) : ℝ) : ℂ) * u.val) =
      ((1 + Real.tanh (τ / 2) * Real.tanh (t / 2) : ℝ) : ℂ) := by
    have hst : star (((Real.tanh (τ / 2) : ℝ) : ℂ) * u.val) =
        star u.val * ((Real.tanh (τ / 2) : ℝ) : ℂ) := by
      rw [star_mul', Complex.star_def, Complex.conj_ofReal, mul_comm]
    rw [hst]
    calc (1 : ℂ) + star u.val * (Real.tanh (τ / 2) : ℂ) * ((Real.tanh (t / 2) : ℂ) * u.val)
        = 1 + (Real.tanh (τ / 2) : ℂ) * (Real.tanh (t / 2) : ℂ) * (star u.val * u.val) := by ring
      _ = 1 + (Real.tanh (τ / 2) : ℂ) * (Real.tanh (t / 2) : ℂ) * 1 := by rw [hu]
      _ = ((1 + Real.tanh (τ / 2) * Real.tanh (t / 2) : ℝ) : ℂ) := by push_cast; ring
  simp only [mobBack, hden]
  rw [← add_mul, mul_div_right_comm]
  congr 1
  exact_mod_cast tanh_add_div_two t τ

/-- Two points at hyperbolic distance `1` from `0` at mutual distance `2` must be antipodal. -/
lemma eq_neg_of_diskDist_tanh_eq_two {w₁ w₂ : Circle}
    (h1 : ((Real.tanh (1 / 2) : ℝ) : ℂ) * w₁.val ∈ Disk)
    (h2 : ((Real.tanh (1 / 2) : ℝ) : ℂ) * w₂.val ∈ Disk)
    (hd : diskDist ⟨_, h1⟩ ⟨_, h2⟩ = 2) : w₂.val = -w₁.val := by
  set r : ℝ := Real.tanh (1 / 2)
  have hr_pos : 0 < r := by
    rw [show r = Real.sinh (1 / 2) / Real.cosh (1 / 2) from Real.tanh_eq_sinh_div_cosh _]
    exact div_pos (Real.sinh_pos_iff.mpr (by norm_num)) (Real.cosh_pos _)
  have hr_lt : r < 1 := Real.tanh_lt_one _
  have h1r2 : 0 < 1 - r ^ 2 := by nlinarith
  have hn1 : ‖((r : ℝ) : ℂ) * w₁.val‖ = r := by
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr_pos.le,
      norm_eq_one_of_mem_circle w₁, mul_one]
  have hn2 : ‖((r : ℝ) : ℂ) * w₂.val‖ = r := by
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr_pos.le,
      norm_eq_one_of_mem_circle w₂, mul_one]
  have hsinh : Real.sinh 1 = 2 * r / (1 - r ^ 2) := by
    have hch : Real.cosh (1 / 2) ≠ 0 := (Real.cosh_pos _).ne'
    have hch2 : Real.cosh (1 / 2) ^ 2 - Real.sinh (1 / 2) ^ 2 = 1 := Real.cosh_sq_sub_sinh_sq _
    have hsh : Real.sinh 1 = 2 * Real.sinh (1 / 2) * Real.cosh (1 / 2) := by
      have := Real.sinh_add (1 / 2 : ℝ) (1 / 2)
      norm_num at this
      linarith
    rw [hsh, show r = Real.sinh (1 / 2) / Real.cosh (1 / 2) from Real.tanh_eq_sinh_div_cosh _]
    field_simp [hch]
    nlinarith [hch2]
  have harg : ‖((r : ℝ) : ℂ) * w₁.val - ((r : ℝ) : ℂ) * w₂.val‖ / (1 - r ^ 2) = Real.sinh 1 := by
    have hars : Real.arsinh (‖((r : ℝ) : ℂ) * w₁.val - ((r : ℝ) : ℂ) * w₂.val‖ /
        Real.sqrt ((1 - ‖((r : ℝ) : ℂ) * w₁.val‖ ^ 2) *
          (1 - ‖((r : ℝ) : ℂ) * w₂.val‖ ^ 2))) = 1 := by
      unfold diskDist at hd
      linarith
    rw [hn1, hn2, ← sq, Real.sqrt_sq h1r2.le] at hars
    have hsh := congrArg Real.sinh hars
    rwa [Real.sinh_arsinh] at hsh
  rw [← mul_sub, norm_mul, Complex.norm_real, Real.norm_of_nonneg hr_pos.le, hsinh] at harg
  have hwn : ‖w₁.val - w₂.val‖ = 2 := by
    have hmul := congrArg (fun x ↦ x * (1 - r ^ 2)) harg
    rw [div_mul_cancel₀ _ h1r2.ne', div_mul_cancel₀ _ h1r2.ne'] at hmul
    nlinarith
  have hpar : ‖w₁.val + w₂.val‖ ^ 2 + ‖w₁.val - w₂.val‖ ^ 2 =
      2 * (‖w₁.val‖ ^ 2 + ‖w₂.val‖ ^ 2) := by
    apply Complex.ofReal_injective
    push_cast
    simp only [norm_sq_cast_eq_mul_star, star_add, star_sub]
    ring
  rw [hwn, norm_eq_one_of_mem_circle w₁, norm_eq_one_of_mem_circle w₂] at hpar
  have hzero : ‖w₁.val + w₂.val‖ = 0 := by nlinarith [norm_nonneg (w₁.val + w₂.val)]
  exact eq_neg_of_add_eq_zero_right (norm_eq_zero.mp hzero)

/-- If `mobMove q` sends `±u` to antipodal points, then `q` lies on the diameter `(-1, 1) * u`
and `mobMove q` fixes both `u` and `-u`. -/
lemma eq_real_mul_of_mobMove_neg_eq_neg (q : Disk) (u : Circle)
    (h : mobMove q (-u.val) = -mobMove q u.val) :
    ∃ s ∈ Ioo (-1 : ℝ) 1,
      q.val = (s : ℂ) * u.val ∧ mobMove q u.val = u.val ∧ mobMove q (-u.val) = -u.val := by
  have hu : ‖u.val‖ = 1 := norm_eq_one_of_mem_circle u
  have hdu1 : 1 - star q.val * u.val ≠ 0 := one_sub_star_mul_ne_zero q hu.le
  have hdu2 : 1 - star q.val * (-u.val) ≠ 0 :=
    one_sub_star_mul_ne_zero q (by rw [norm_neg]; exact hu.le)
  rw [mobMove, mobMove, eq_neg_iff_add_eq_zero] at h
  have hcross : (-u.val - q.val) * (1 - star q.val * u.val) +
      (u.val - q.val) * (1 - star q.val * (-u.val)) = 0 := by
    rw [div_add_div _ _ hdu2 hdu1, div_eq_zero_iff] at h
    linear_combination h.resolve_right (mul_ne_zero hdu2 hdu1)
  have hq_eq : q.val = star q.val * u.val ^ 2 := by
    have : 2 * (star q.val * u.val ^ 2 - q.val) = 0 := by
      calc 2 * (star q.val * u.val ^ 2 - q.val)
          = (-u.val - q.val) * (1 - star q.val * u.val) +
            (u.val - q.val) * (1 - star q.val * (-u.val)) := by ring
        _ = 0 := hcross
    have hsub : star q.val * u.val ^ 2 - q.val = 0 := by
      rcases mul_eq_zero.mp this with h2 | hsub
      · norm_num at h2
      · exact hsub
    exact (sub_eq_zero.mp hsub).symm
  have hus : star u.val * u.val = 1 := by rw [star_mul_eq_norm_sq, hu]; norm_num
  have hus' : u.val * star u.val = 1 := by rw [mul_comm]; exact hus
  let w : ℂ := q.val * star u.val
  have hw_star : star w = w := by
    rw [show w = q.val * star u.val from rfl, star_mul', star_star]
    calc star q.val * u.val = star q.val * u.val * (u.val * star u.val) := by rw [hus', mul_one]
      _ = (star q.val * u.val ^ 2) * star u.val := by ring
      _ = q.val * star u.val := by rw [← hq_eq]
  have hw_im : w.im = 0 := by
    have := congrArg Complex.im hw_star
    simp at this
    linarith
  let s : ℝ := w.re
  have hw_eq : w = (s : ℂ) := Complex.ext rfl (by simp [hw_im])
  have hq_su : q.val = (s : ℂ) * u.val := by
    calc q.val = q.val * (star u.val * u.val) := by rw [hus, mul_one]
      _ = w * u.val := by ring
      _ = (s : ℂ) * u.val := by rw [hw_eq]
  have hs_mem : s ∈ Ioo (-1 : ℝ) 1 := by
    have hn : ‖q.val‖ < 1 := norm_lt_one_of_mem_disk q
    rw [hq_su, norm_mul, Complex.norm_real, hu, mul_one, Real.norm_eq_abs] at hn
    exact abs_lt.mp hn
  have h1s : (1 - (s : ℂ)) ≠ 0 := by
    have : (1 - s : ℝ) ≠ 0 := by linarith [hs_mem.2]
    exact_mod_cast this
  have h1ps : (1 + (s : ℂ)) ≠ 0 := by
    have : (1 + s : ℝ) ≠ 0 := by linarith [hs_mem.1]
    exact_mod_cast this
  have hst_su : star ((s : ℂ) * u.val) = star u.val * (s : ℂ) := by
    rw [star_mul', Complex.star_def, Complex.conj_ofReal, mul_comm]
  have hmu : mobMove q u.val = u.val := by
    rw [mobMove, hq_su, hst_su]
    calc (u.val - (s : ℂ) * u.val) / (1 - star u.val * (s : ℂ) * u.val)
        = (1 - (s : ℂ)) * u.val / (1 - (s : ℂ) * (star u.val * u.val)) := by ring
      _ = (1 - (s : ℂ)) * u.val / (1 - (s : ℂ)) := by rw [hus, mul_one]
      _ = u.val := by field_simp [h1s]
  have hmneg : mobMove q (-u.val) = -u.val := by
    rw [mobMove, hq_su, hst_su]
    calc (-u.val - (s : ℂ) * u.val) / (1 - star u.val * (s : ℂ) * (-u.val))
        = (1 + (s : ℂ)) * (-u.val) / (1 + (s : ℂ) * (star u.val * u.val)) := by ring
      _ = (1 + (s : ℂ)) * (-u.val) / (1 + (s : ℂ)) := by rw [hus, mul_one]
      _ = -u.val := by field_simp [h1ps]
  exact ⟨s, hs_mem, hq_su, hmu, hmneg⟩

end DiskAlgebra

/-! ### Section 3: Proper discontinuity and index-two subgroup algebra -/

section ProperAndIndexTwo

/-- A free isometric deck action over a covering map of a `T1` space on a proper metric space
is properly discontinuous. -/
lemma finite_deck_translates_on_proper {X Y Γ : Type*}
    [MetricSpace X] [ProperSpace X] [TopologicalSpace Y] [T1Space Y]
    [Group Γ] (act : Γ →* Equiv.Perm X) (p : X → Y) (hp : IsCoveringMap p)
    (hproj : ∀ (a : Γ) (x : X), p (act a x) = p x)
    (hfree : ∀ (a : Γ) (x : X), act a x = x → a = 1)
    (hiso : ∀ a : Γ, Isometry (act a)) (o : X) {K : Set X} (hK : IsCompact K) :
    {a : Γ | ∃ x : X, x ∈ K ∧ act a x ∈ K}.Finite := by
  obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall o
  let fiber := p ⁻¹' {p o}
  have : DiscreteTopology fiber := (hp (p o)).discreteTopology_fiber
  have hfiber : IsDiscrete fiber := DiscreteTopology.isDiscrete
  have hclosed : IsClosed fiber := isClosed_singleton.preimage hp.continuous
  have hfinite : (Metric.closedBall o (R + R) ∩ fiber).Finite :=
    ((isCompact_closedBall _ _).inter_right hclosed).finite (hfiber.mono inter_subset_right)
  have hinj : Function.Injective (fun a : Γ ↦ act a o) := fun a₁ a₂ h ↦ by
    dsimp only at h
    have h1 : act (a₁⁻¹ * a₂) o = o := by
      rw [map_mul, Equiv.Perm.mul_apply, ← h, ← Equiv.Perm.mul_apply, ← map_mul,
        inv_mul_cancel, map_one, Equiv.Perm.one_apply]
    exact eq_of_inv_mul_eq_one (hfree _ _ h1)
  apply (hfinite.preimage hinj.injOn).subset
  rintro a ⟨x, hx, hax⟩
  refine ⟨?_, hproj a o⟩
  apply Metric.mem_closedBall.mpr
  calc dist (act a o) o
      ≤ dist (act a o) (act a x) + dist (act a x) o := dist_triangle _ _ _
    _ = dist o x + dist (act a x) o := by rw [(hiso a).dist_eq]
    _ ≤ R + R := add_le_add (dist_comm o x ▸ Metric.mem_closedBall.mp (hR hx))
      (Metric.mem_closedBall.mp (hR hax))

/-- In an index-two subgroup `range j` with coset `b * range j`, the square of any outside
element lies in `range j`. -/
lemma indexTwo_sq_mem {G H : Type*} [Group G] [Group H] {j : H →* G}
    {b : G} (hcoset : ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ)
    {c : G} (hc : c ∉ range j) : c ^ 2 ∈ range j := by
  by_contra hc2
  rcases hcoset (c ^ 2) with h | ⟨γ₁, h1⟩
  · exact hc2 h
  · rcases hcoset c with h | ⟨γ₂, h2⟩
    · exact hc h
    · have h3 : b * j γ₂ * c = b * j γ₁ := by rw [← h2, ← sq, h1]
      have h4 : j γ₂ * c = j γ₁ := mul_left_cancel (by rwa [mul_assoc] at h3)
      have h5 : c = j (γ₂⁻¹ * γ₁) := by
        rw [map_mul, map_inv]
        exact eq_inv_mul_of_mul_eq h4
      exact hc ⟨γ₂⁻¹ * γ₁, h5.symm⟩

/-- An index-two subgroup `range j` is closed under conjugation by any element outside `range j`. -/
lemma indexTwo_conj_mem {G H : Type*} [Group G] [Group H] {j : H →* G}
    {b : G} (hcoset : ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ)
    {c : G} (hc : c ∉ range j) (η : H) : c * j η * c⁻¹ ∈ range j := by
  by_contra hnot
  rcases hcoset (c * j η * c⁻¹) with h | ⟨γ₁, h1⟩
  · exact hnot h
  · rcases hcoset c with h | ⟨γ₂, h2⟩
    · exact hc h
    · have h3 : b * (j γ₂ * j η * c⁻¹) = b * j γ₁ := by
        rw [← mul_assoc, ← mul_assoc, ← h2, h1]
      have h4 : j γ₂ * j η * c⁻¹ = j γ₁ := mul_left_cancel h3
      have h5 : c = j (γ₁⁻¹ * (γ₂ * η)) := by
        have h6 : j (γ₂ * η) = j γ₁ * c := by
          rw [map_mul]
          exact eq_mul_of_mul_inv_eq h4
        rw [map_mul, map_inv, h6, inv_mul_cancel_left]
      exact hc ⟨γ₁⁻¹ * (γ₂ * η), h5.symm⟩

/-- For an index-two subgroup `range j` with coset `b * range j`, `b⁻¹ * a ∈ range j` whenever
`a ∉ range j`. -/
lemma indexTwo_left_mul_coset {G H : Type*} [Group G] [Group H] {j : H →* G}
    {b : G} (hcoset : ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ)
    {a : G} (ha : a ∉ range j) : b⁻¹ * a ∈ range j := by
  rcases hcoset a with h | ⟨γ, rfl⟩
  · exact absurd h ha
  · exact ⟨γ, by simp⟩

end ProperAndIndexTwo

end Grassmannian.Surfaces.OrientationCoverAxisCounting
