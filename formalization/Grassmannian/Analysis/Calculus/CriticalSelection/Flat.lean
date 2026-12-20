module

public import Mathlib.Analysis.Calculus.ContDiff.Basic
public import TauCeti.Analysis.Calculus.Sard.Oscillation
public import Mathlib.Analysis.Normed.Module.FiniteDimension
import TauCeti.Analysis.Calculus.IteratedFDeriv.Flat
import Mathlib.Analysis.Calculus.ContDiff.Comp
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Comp

/-!
# The flat stratum for a family of critical points

A selected critical value is increasing with the parameter on the set under
consideration, although every representing function is decreasing in the
parameter direction. Compare two points by first changing only the variables
along a level set of the parameter. Taylor's estimate in those variables then
bounds the entire increment. This is a scalar image estimate.
-/

@[expose] public noncomputable section

open Filter Metric MeasureTheory Module Set
open scoped Topology ContDiff

namespace Grassmannian.CriticalSelection

variable {D : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D] [FiniteDimensional ℝ D]
  {τ : D →L[ℝ] ℝ} {k : ℕ}


variable {A : D → ℝ} {S : Set D}

/-- The pure derivatives of order k in the level hyperplanes vanish. -/
def Flat (A : D → ℝ) (τ : D →L[ℝ] ℝ) (p : D) (k : ℕ) : Prop :=
  ∀ v : Fin k → D, (∀ i, τ (v i) = 0) → iteratedFDeriv ℝ k A p v = 0

/-- The differential is a strictly negative multiple of the parameter differential. -/
def Descending (A : D → ℝ) (τ : D →L[ℝ] ℝ) (p : D) : Prop :=
  ∃ c : ℝ, c < 0 ∧ ∀ v : D, fderiv ℝ A p v = c * τ v

/-- It suffices to check nullity of the scalar image on neighbourhoods. -/
theorem image_null_of_local (h : ∀ p ∈ S, ∃ U ∈ 𝓝 p, volume (A '' (S ∩ U)) = 0) :
    volume (A '' S) = 0 := by
  choose U hU hzero using (fun p : S ↦ h p p.property)
  obtain ⟨s, hs, he⟩ := TopologicalSpace.isOpen_iUnion_countable
    (fun p ↦ interior (U p)) (fun _ ↦ isOpen_interior)
  refine measure_mono_null (t := ⋃ p ∈ s, A '' (S ∩ U p)) ?_
    ((measure_biUnion_null_iff hs).mpr fun p _ ↦ hzero p)
  rintro _ ⟨x, hx, rfl⟩
  have hm : x ∈ ⋃ p ∈ s, interior (U p) := by
    rw [he]
    exact mem_iUnion.mpr ⟨⟨x, hx⟩, mem_interior_iff_mem_nhds.mpr (hU ⟨x, hx⟩)⟩
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.mp hm
  exact mem_iUnion₂.mpr ⟨p, hp, x, ⟨hx, interior_subset hxp⟩, rfl⟩

omit [FiniteDimensional ℝ D] in
private theorem taylor_horizontal (hA : ContDiff ℝ (k + 1 : ℕ) A)
    {P : D →L[ℝ] D} (hP : ∀ v, τ (P v) = 0) {x h : D}
    (hflat : ∀ i, 1 ≤ i → i ≤ k → Flat A τ x i)
    {M : ℝ} (hbound : ∀ z ∈ segment ℝ x (x + P h), ‖iteratedFDeriv ℝ (k+1) A z‖ ≤ M) :
    ‖A (x + P h) - A x‖ ≤ M * ‖P‖ ^ (k + 1) * ‖h‖ ^ (k + 1) := by
  let B := fun z ↦ A (x + z)
  have hB : ContDiff ℝ (k + 1 : ℕ) B := hA.comp (contDiff_const.add contDiff_id)
  have hb (z) (hz : z ∈ segment ℝ 0 h) :
      ‖iteratedFDeriv ℝ (k+1) (B ∘ P) z‖ ≤ M * ‖P‖ ^ (k + 1) := by
    have hm : x + P z ∈ segment ℝ x (x + P h) := by
      rw [segment_eq_image'] at hz ⊢
      obtain ⟨t, ht, rfl⟩ := hz
      exact ⟨t, ht, by simp⟩
    rw [P.iteratedFDeriv_comp_right hB z le_rfl]
    have heq : iteratedFDeriv ℝ (k + 1) B (P z) = iteratedFDeriv ℝ (k + 1) A (x + P z) :=
      iteratedFDeriv_comp_add_left _ _ _
    rw [heq]
    apply (ContinuousMultilinearMap.norm_compContinuousLinearMap_le _ _).trans
    simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin]
    exact mul_le_mul_of_nonneg_right (hbound _ hm) (by positivity)
  have hzero (i : ℕ) (hi : 1 ≤ i) (hik : i ≤ k) : iteratedFDeriv ℝ i (B ∘ P) 0 = 0 := by
    rw [P.iteratedFDeriv_comp_right hB 0 (by exact_mod_cast Nat.le_succ_of_le hik), map_zero]
    have heq : iteratedFDeriv ℝ i B 0 = iteratedFDeriv ℝ i A x := by
      simpa using iteratedFDeriv_comp_add_left (𝕜 := ℝ) (f := A) i x 0
    rw [heq]
    apply ContinuousMultilinearMap.ext
    intro v
    exact hflat i hi hik (fun j ↦ P (v j)) fun j ↦ hP _
  have hres := TauCeti.norm_sub_le_pow_of_iteratedFDeriv_eq_zero
    (fun _ _ ↦ (hB.comp P.contDiff).contDiffAt) (convex_segment _ _)
    (left_mem_segment ℝ 0 h) (right_mem_segment ℝ 0 h) hb hzero
  simpa [B] using hres

omit [FiniteDimensional ℝ D] in
private theorem antitone_segment (hA : Differentiable ℝ A) {z y v : D}
    {d : ℝ} (hd : 0 ≤ d) (he : y - z = d • v)
    (hneg : ∀ w ∈ segment ℝ z y, fderiv ℝ A w v < 0) : A y ≤ A z := by
  let L := fun t : ℝ ↦ z + t • (y - z)
  have hL (t) : HasDerivAt L (y - z) t := by
    simpa only [one_smul, id_eq, L] using ((hasDerivAt_id t).smul_const (y - z)).const_add z
  have hF (t) : HasDerivAt (A ∘ L) (fderiv ℝ A (L t) (y - z)) t :=
    (hA (L t)).hasFDerivAt.comp_hasDerivAt t (hL t)
  have h : AntitoneOn (A ∘ L) (Icc 0 1) := by
    refine antitoneOn_of_deriv_nonpos (convex_Icc _ _)
      (fun t _ ↦ (hF t).continuousAt.continuousWithinAt)
      (fun t _ ↦ (hF t).differentiableAt.differentiableWithinAt) ?_
    intro t ht
    have hm : L t ∈ segment ℝ z y := by
      rw [segment_eq_image']
      exact ⟨t, interior_subset ht, rfl⟩
    rw [(hF t).deriv, he, map_smul, smul_eq_mul]
    exact mul_nonpos_of_nonneg_of_nonpos hd (hneg _ hm).le
  simpa [L] using h (left_mem_Icc.mpr zero_le_one) (right_mem_Icc.mpr zero_le_one) zero_le_one


/-- The monotone part of the critical set on which all horizontal derivatives
through the dimension of the domain vanish has null image. -/
theorem image_null_flat (hA : ContDiff ℝ (k + 1 : ℕ) A)
    (hk : finrank ℝ D ≤ k)
    (hflat : ∀ p ∈ S, ∀ i, 1 ≤ i → i ≤ k → Flat A τ p i)
    (hdesc : ∀ p ∈ S, Descending A τ p)
    (hmono : ∀ x ∈ S, ∀ y ∈ S, τ x ≤ τ y → A x ≤ A y) :
    volume (A '' S) = 0 := by
  by_cases ht : τ = 0
  · by_cases hs : S.Nonempty
    · obtain ⟨p, hp⟩ := hs
      refine measure_mono_null (t := {A p}) ?_ (measure_singleton _)
      rintro _ ⟨x, hx, rfl⟩
      exact le_antisymm (hmono x hx p hp (by simp [ht])) (hmono p hp x hx (by simp [ht]))
    · simp [Set.not_nonempty_iff_eq_empty.mp hs]
  obtain ⟨v₀, hv₀⟩ : ∃ v, τ v ≠ 0 := by
    by_contra! h
    exact ht (ContinuousLinearMap.ext h)
  let v := (τ v₀)⁻¹ • v₀
  have hv : τ v = 1 := by simp [v, smul_eq_mul, inv_mul_cancel₀ hv₀]
  let P : D →L[ℝ] D := ContinuousLinearMap.id ℝ D - τ.smulRight v
  have hP (u : D) : τ (P u) = 0 := by simp [P, hv]
  apply image_null_of_local
  intro p hp
  obtain ⟨c, hc, hd⟩ := hdesc p hp
  have hdv : fderiv ℝ A p v < 0 := by simpa [hd, hv] using hc
  have hn : ((k + 1 : ℕ) : WithTop ℕ∞) ≠ 0 := by simp
  have hnb : {x | fderiv ℝ A x v < 0} ∈ 𝓝 p :=
    (isOpen_lt ((hA.continuous_fderiv hn).clm_apply continuous_const) continuous_const).mem_nhds hdv
  obtain ⟨r, hr, hrU⟩ := Metric.mem_nhds_iff.mp hnb
  let V := ball p r
  have hV : Convex ℝ V := convex_ball p r
  obtain ⟨M, hM⟩ := (isCompact_closedBall p r).exists_bound_of_continuousOn
    (hA.continuous_iteratedFDeriv (m := k + 1) le_rfl).continuousOn
  let π := fun q : D × D ↦ q.1 + P (q.2 - q.1)
  have hπ : Continuous π := continuous_fst.add (P.continuous.comp (continuous_snd.sub continuous_fst))
  have hπp : π ⁻¹' V ∈ 𝓝 (p,p) :=
    hπ.continuousAt.preimage_mem_nhds (by simpa [π, V] using ball_mem_nhds p hr)
  obtain ⟨U, hU, W, hW, hUW⟩ := mem_nhds_prod_iff.mp hπp
  let Z := V ∩ (U ∩ W)
  refine ⟨Z, inter_mem (ball_mem_nhds p hr) (inter_mem hU hW), ?_⟩
  let C := M * ‖P‖ ^ (k + 1)
  have hpoint (x) (hx : x ∈ S ∩ Z) (y) (hy : y ∈ S ∩ Z) (hxy : τ x ≤ τ y) :
      ‖A y - A x‖ ≤ C * ‖y - x‖ ^ (k + 1) := by
    let z := x + P (y - x)
    have hz : z ∈ V := hUW (show (x,y) ∈ U ×ˢ W from ⟨hx.2.2.1, hy.2.2.2⟩)
    have he : y - z = (τ y - τ x) • v := by
      change y - (x + ((y - x) - τ (y - x) • v)) = _
      rw [map_sub]
      abel
    have hdecr := antitone_segment (hA.differentiable hn) (sub_nonneg.mpr hxy) he
      (fun w hw ↦ hrU (hV.segment_subset hz hy.2.1 hw))
    rw [Real.norm_eq_abs, abs_of_nonneg (sub_nonneg.mpr (hmono x hx.1 y hy.1 hxy))]
    have hhor := taylor_horizontal hA hP (h := y - x) (hflat x hx.1) (M := M)
      (fun w hw ↦ hM w (ball_subset_closedBall (hV.segment_subset hx.2.1 hz hw)))
    exact (sub_le_sub_right hdecr _).trans ((le_abs_self _).trans hhor)
  refine TauCeti.addHaar_image_eq_zero_of_oscillation_pow volume (r := k)
    (isBounded_ball.subset (show S ∩ Z ⊆ ball p r from fun x hx ↦ hx.2.1))
    (by simpa using hk) ?_
  intro ε hε
  have hnn : 0 ≤ C := mul_nonneg
    ((norm_nonneg _).trans (hM p (mem_closedBall_self hr.le))) (by positivity)
  refine ⟨ε / (C + 1), by positivity, fun x hx y hy hdxy ↦ ?_⟩
  have hδε : C * ‖y - x‖ ≤ ε := by
    have h := (lt_div_iff₀ (by positivity : 0 < C + 1)).mp hdxy
    linarith [norm_nonneg (y - x)]
  have hbound : ‖A y - A x‖ ≤ C * ‖y - x‖ ^ (k + 1) := by
    rcases le_total (τ x) (τ y) with hxy | hyx
    · exact hpoint x hx y hy hxy
    · rw [norm_sub_rev, norm_sub_rev y x]
      exact hpoint y hy x hx hyx
  rw [pow_succ, mul_comm (_ ^ _), ← mul_assoc] at hbound
  exact hbound.trans (mul_le_mul_of_nonneg_right
    hδε (by positivity))

end Grassmannian.CriticalSelection
