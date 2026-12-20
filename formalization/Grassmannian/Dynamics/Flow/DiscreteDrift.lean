module

public import Mathlib.Analysis.Fourier.AddCircle
public import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
public import Mathlib.MeasureTheory.Integral.DominatedConvergence
public import Mathlib.MeasureTheory.Integral.Prod
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import Mathlib.MeasureTheory.Function.LocallyIntegrable
public import Mathlib.MeasureTheory.Group.Integral
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring

/-!
# Discrete drift on an invariant family of slices

The dynamics enters only through a one-step increment D, the unperturbed
translations R, and an endpoint comparison. No ergodicity of the time-one
map, differentiation of an iterate, or measurable selection is required.
-/

open Filter MeasureTheory Set
open scoped Topology

@[expose] public noncomputable section

namespace Grassmannian.DiscreteDrift

variable {Θ E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Lifted displacement from the unperturbed iterate, with a constant step s.
The arguments of D are the parameter, the unperturbed phase and the full
displacement (including transverse displacement). -/
def drift (R : ℕ → Θ → Θ) (D : ℝ → Θ → E → E) (s : ℝ) (x : Θ) : ℕ → E
  | 0 => 0
  | k+1 => let w := drift R D s x k
           w + s • D s (R k x) w

/-- The unperturbed Cesàro average. It does not depend on the slow time L. -/
def avg (R : ℕ → Θ → Θ) (Z : Θ → E) (x : Θ) (n : ℕ) : E :=
  (n : ℝ)⁻¹ • ∑ k ∈ Finset.range n, Z (R k x)

/-- First variation with a small displacement. Only a neighbourhood of the zero
section is tested. There is no regularity requirement on D away from it. -/
def FirstOrder (D : ℝ → Θ → E → E) (Z : Θ → E) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧
    ∀ s : ℝ, 0 < s → s ≤ δ → ∀ x : Θ, ∀ w : E, ‖w‖ ≤ δ → ‖D s x w - Z x‖ ≤ ε

variable {R : ℕ → Θ → Θ} {D : ℝ → Θ → E → E} {Z : Θ → E}
  {s L K ε : ℝ} {n : ℕ}

/-- A finite error bound, including the bootstrap that keeps all iterates in the
domain of validity. A permissible ε is m(K L) plus a uniform error at step s. -/
theorem finite_error (R : ℕ → Θ → Θ) (x : Θ)
    (hs : 0 ≤ s) (hK : 0 ≤ K) (ht : (n : ℝ) * s = L)
    (hstep : ∀ y : Θ, ∀ w : E, ‖w‖ ≤ L * K →
      ‖D s y w‖ ≤ K ∧ ‖D s y w - Z y‖ ≤ ε) :
    ∀ k : ℕ, k ≤ n →
      ‖drift R D s x k‖ ≤ (k : ℝ) * s * K ∧
      ‖drift R D s x k - s • ∑ j ∈ Finset.range k, Z (R j x)‖ ≤ (k : ℝ) * s * ε := by
  intro k
  induction k with
  | zero =>
    intro _
    simp [drift]
  | succ k ih =>
    intro hk
    have hkn := Nat.le_of_succ_le hk
    obtain ⟨hw, he⟩ := ih hkn
    have hm : ‖drift R D s x k‖ ≤ L * K := by
      rw [← ht]
      exact hw.trans (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_right (by exact_mod_cast hkn) hs) hK)
    obtain ⟨hd, hz⟩ := hstep (R k x) _ hm
    rw [drift, Finset.sum_range_succ, smul_add, add_sub_add_comm]
    constructor
    · apply (norm_add_le _ _).trans
      rw [norm_smul, Real.norm_eq_abs, abs_of_nonneg hs, Nat.cast_succ]
      linarith only [hw, mul_le_mul_of_nonneg_left hd hs]
    · apply (norm_add_le _ _).trans
      rw [← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_nonneg hs, Nat.cast_succ]
      linarith only [he, mul_le_mul_of_nonneg_left hz hs]

/-- Normalizing the final displacement by L introduces no accumulated factor n. -/
theorem normalized_error (R : ℕ → Θ → Θ) (x : Θ)
    (hL : 0 < L) (hn : 0 < n) (hK : 0 ≤ K)
    (hstep : ∀ y : Θ, ∀ w : E, ‖w‖ ≤ L * K →
      ‖D (L / n) y w‖ ≤ K ∧ ‖D (L / n) y w - Z y‖ ≤ ε) :
    ‖L⁻¹ • drift R D (L / n) x n - avg R Z x n‖ ≤ ε := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have ht : (n : ℝ) * (L / n) = L := mul_div_cancel₀ L hn'.ne'
  have he := (finite_error R x (div_pos hL hn').le hK ht hstep n le_rfl).2
  rw [ht] at he
  have hsn : L⁻¹ * (L / n) = (n : ℝ)⁻¹ := by
    rw [div_eq_mul_inv, ← mul_assoc, inv_mul_cancel₀ hL.ne', one_mul]
  unfold avg
  rw [← hsn, ← smul_smul, ← smul_sub, norm_smul, Real.norm_eq_abs,
    abs_of_pos (inv_pos.mpr hL), inv_mul_le_iff₀ hL]
  exact he

/-- Choose the slow time small first. The estimate then holds for all positive
iteration counts, with step size L / n. -/
theorem FirstOrder.eventually_error (h : FirstOrder D Z) (R : ℕ → Θ → Θ)
    (hK : 0 ≤ K) (hZ : ∀ y, ‖Z y‖ ≤ K) (hε : 0 < ε) :
    ∀ᶠ L : ℝ in 𝓝[>] 0, ∀ x, ∀ n : ℕ, 0 < n →
      ‖L⁻¹ • drift R D (L / n) x n - avg R Z x n‖ ≤ ε := by
  obtain ⟨δ, hδ, hd⟩ := h ε hε
  have hp : 0 < K + ε := by positivity
  filter_upwards [Ioo_mem_nhdsGT (lt_min hδ (div_pos hδ hp))] with L hL
  intro x n hn
  have hsd : L ≤ δ := (lt_min_iff.mp hL.2).1.le
  have hbd : L * (K + ε) ≤ δ := ((lt_div_iff₀ hp).mp (lt_min_iff.mp hL.2).2).le
  have hs : 0 < L / n := div_pos hL.1 (by exact_mod_cast hn)
  have hu : L / n ≤ δ := (div_le_self hL.1.le (Nat.one_le_cast.mpr hn)).trans hsd
  refine normalized_error R x hL.1 hn hp.le (fun y w hw ↦ ?_)
  have hz := hd _ hs hu y w (hw.trans hbd)
  refine ⟨?_, hz⟩
  exact (norm_le_norm_sub_add _ (Z y)).trans ((add_le_add hz (hZ y)).trans_eq (add_comm _ _))

/-- Only a cofinal set of small positive L is required at each phase. -/
def EndpointsMeet (R : ℕ → Θ → Θ) (D₁ D₂ : ℝ → Θ → E → E) (x : Θ) : Prop :=
  ∃ᶠ L : ℝ in 𝓝[>] 0, Tendsto (fun n : ℕ ↦ drift R D₁ (L / n) x n -
    drift R D₂ (L / n) x n) atTop (𝓝 0)

variable {D₁ D₂ : ℝ → Θ → E → E} {Z₁ Z₂ : Θ → E}

/-- Comparison at the same phase. First choose a fixed L from the cofinal set.
The large-n limit is used only after that choice. -/
theorem avg_sub_tendsto_zero {x : Θ} {K₁ K₂ : ℝ}
    (h₁ : FirstOrder D₁ Z₁) (h₂ : FirstOrder D₂ Z₂)
    (hk₁ : 0 ≤ K₁) (hk₂ : 0 ≤ K₂) (hb₁ : ∀ y, ‖Z₁ y‖ ≤ K₁) (hb₂ : ∀ y, ‖Z₂ y‖ ≤ K₂)
    (h : EndpointsMeet R D₁ D₂ x) :
    Tendsto (fun n : ℕ ↦ avg R Z₁ x n - avg R Z₂ x n) atTop (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro η hη
  have he : 0 < η / 3 := by positivity
  obtain ⟨L, hL, ha, hb⟩ := (Filter.Frequently.and_eventually h
    ((h₁.eventually_error R hk₁ hb₁ he).and (h₂.eventually_error R hk₂ hb₂ he))).exists
  have hd := hL.const_smul L⁻¹
  simp only [smul_zero, smul_sub] at hd
  filter_upwards [Metric.tendsto_nhds.mp hd (η / 3) he, eventually_gt_atTop 0] with n hn hp
  rw [dist_zero_right, ← dist_eq_norm] at hn ⊢
  have ha' := ha x n hp
  have hb' := hb x n hp
  rw [← dist_eq_norm, dist_comm] at ha'
  rw [← dist_eq_norm] at hb'
  exact lt_of_le_of_lt (dist_triangle _ _ _) (lt_of_le_of_lt
    (add_le_add ha' (dist_triangle _ (L⁻¹ • drift R D₂ (L / n) x n) _)) (by linarith only [hn, hb']))

theorem norm_avg_le (R : ℕ → Θ → Θ) (x : Θ) (n : ℕ)
    (hk : 0 ≤ K) (hb : ∀ y, ‖Z y‖ ≤ K) : ‖avg R Z x n‖ ≤ K := by
  by_cases hn : n = 0
  · simpa [hn, avg] using hk
  have hp : 0 < (n : ℝ) := by exact_mod_cast Nat.pos_of_ne_zero hn
  unfold avg
  rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hp), inv_mul_le_iff₀ hp]
  have h := norm_sum_le_of_le (Finset.range n)
    (f := fun k ↦ Z (R k x)) (n := fun _ ↦ K) (fun k _ ↦ hb _)
  simpa only [Finset.sum_const, Finset.card_range, nsmul_eq_mul] using h

section Integration
variable [MeasurableSpace Θ] {μ : Measure Θ}

private theorem integral_preserved [CompleteSpace E] {T : Θ → Θ}
    (hT : MeasurePreserving T μ μ) (hz : Integrable Z μ) :
    (∫ x, Z (T x) ∂μ) = ∫ x, Z x ∂μ := by
  have hm : AEStronglyMeasurable Z (μ.map T) := hT.map_eq.symm ▸ hz.aestronglyMeasurable
  rw [← integral_map hT.measurable.aemeasurable hm, hT.map_eq]

theorem integrable_avg (hR : ∀ k, MeasurePreserving (R k) μ μ) (hz : Integrable Z μ)
    (n : ℕ) : Integrable (fun x ↦ avg R Z x n) μ := by
  exact (integrable_finsetSum (Finset.range n) (f := fun k x ↦ Z (R k x)) fun k _ ↦
    (hR k).integrable_comp_of_integrable hz).smul _

variable [CompleteSpace E]

theorem integral_avg (hR : ∀ k, MeasurePreserving (R k) μ μ) (hz : Integrable Z μ)
    (hn : 0 < n) : (∫ x, avg R Z x n ∂μ) = ∫ x, Z x ∂μ := by
  unfold avg
  rw [integral_smul, integral_finsetSum (Finset.range n) (f := fun k x ↦ Z (R k x))
    (fun k _ ↦ (hR k).integrable_comp_of_integrable hz)]
  simp_rw [fun k ↦ integral_preserved (hR k) hz]
  rw [Finset.sum_const, Finset.card_range, ← Nat.cast_smul_eq_nsmul ℝ, inv_smul_smul₀]
  exact_mod_cast hn.ne'

/-- Pairwise endpoint control almost everywhere suffices. The perturbations need
not be measurable. Only the unperturbed coefficients are integrated. -/
theorem equal_means [IsFiniteMeasure μ] {K₁ K₂ : ℝ}
    (hR : ∀ k, MeasurePreserving (R k) μ μ)
    (h₁ : FirstOrder D₁ Z₁) (h₂ : FirstOrder D₂ Z₂)
    (hk₁ : 0 ≤ K₁) (hk₂ : 0 ≤ K₂) (hb₁ : ∀ y, ‖Z₁ y‖ ≤ K₁) (hb₂ : ∀ y, ‖Z₂ y‖ ≤ K₂)
    (hi₁ : Integrable Z₁ μ) (hi₂ : Integrable Z₂ μ)
    (h : ∀ᵐ x ∂μ, EndpointsMeet R D₁ D₂ x) :
    (∫ x, Z₁ x ∂μ) = ∫ x, Z₂ x ∂μ := by
  have hi (n : ℕ) : Integrable (fun x ↦ avg R Z₁ x n - avg R Z₂ x n) μ :=
    (integrable_avg hR hi₁ n).sub (integrable_avg hR hi₂ n)
  have ht : Tendsto (fun n ↦ ∫ x, avg R Z₁ x n - avg R Z₂ x n ∂μ) atTop
      (𝓝 (∫ _ : Θ, (0 : E) ∂μ)) := by
    apply tendsto_integral_of_dominated_convergence (fun _ ↦ K₁ + K₂)
      (fun n ↦ (hi n).aestronglyMeasurable) (integrable_const _)
    · intro n
      exact ae_of_all _ fun x ↦ (norm_sub_le _ _).trans
        (add_le_add (norm_avg_le R x n hk₁ hb₁) (norm_avg_le R x n hk₂ hb₂))
    · exact h.mono fun _ hh ↦ avg_sub_tendsto_zero h₁ h₂ hk₁ hk₂ hb₁ hb₂ hh
  rw [integral_zero] at ht
  apply sub_eq_zero.mp
  apply tendsto_nhds_unique _ ht
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with n hn
  rw [integral_sub (integrable_avg hR hi₁ n) (integrable_avg hR hi₂ n),
    integral_avg hR hi₁ hn, integral_avg hR hi₂ hn]

end Integration

section Compact

variable [TopologicalSpace Θ] [CompactSpace Θ]

omit [NormedSpace ℝ E] in
/-- On each compact initial slice the uniform first-order hypothesis follows
from uniform convergence on an outer neighbourhood. The argument x + w is
represented by act x w, allowing arbitrary coordinates on the ambient space. -/
theorem firstOrder_of_uniform {X : Type*} [TopologicalSpace X]
    {U : Set X} {V : ℝ → X → E} {Z₀ : X → E} (act : Θ → E → X)
    (ha : ∀ x : Θ, ContinuousAt (Function.uncurry act) (x, 0))
    (hU : ∀ x, U ∈ 𝓝 (act x 0)) (hz : ContinuousOn Z₀ U)
    (hV : TendstoUniformlyOn V Z₀ (𝓝[>] 0) U) :
    FirstOrder (fun s x w ↦ V s (act x w)) (fun x ↦ Z₀ (act x 0)) := by
  intro ε hε
  let P := {p : Θ × E | act p.1 p.2 ∈ U ∧ dist (Z₀ (act p.1 p.2)) (Z₀ (act p.1 0)) < ε/2}
  have hsub : (univ : Set Θ) ×ˢ {(0 : E)} ⊆ interior P := by
    rintro ⟨x, w⟩ ⟨-, hw⟩
    change w = 0 at hw
    subst w
    have ha' : Tendsto (fun p : Θ × E ↦ act p.1 p.2) (𝓝 (x, 0)) (𝓝 (act x 0)) := ha x
    have hb' : Tendsto (fun p : Θ × E ↦ act p.1 0) (𝓝 (x, (0 : E))) (𝓝 (act x 0)) :=
      ha'.comp (show Tendsto (fun p : Θ × E ↦ (p.1, (0 : E))) (𝓝 (x, 0)) (𝓝 (x, 0)) from
        (continuous_fst.prodMk continuous_const).continuousAt)
    have hg := ((hz.continuousAt (hU x)).tendsto.comp ha').dist
      ((hz.continuousAt (hU x)).tendsto.comp hb')
    refine mem_interior_iff_mem_nhds.mpr ?_
    have hg' := hg.eventually_lt_const
      (show dist (Z₀ (act x 0)) (Z₀ (act x 0)) < ε / 2 from by rw [dist_self]; exact half_pos hε)
    have haU : ∀ᶠ p : Θ × E in 𝓝 (x, 0), act p.1 p.2 ∈ U := ha' (hU x)
    exact haU.and hg'
  obtain ⟨A, B, -, hB, hA, h0, hAB⟩ :=
    generalized_tube_lemma isCompact_univ isCompact_singleton isOpen_interior hsub
  obtain ⟨r, hr, hrB⟩ := Metric.mem_nhds_iff.mp (hB.mem_nhds (h0 (mem_singleton 0)))
  obtain ⟨u, hu, hu'⟩ := mem_nhdsGT_iff_exists_Ioc_subset.mp
    (Metric.tendstoUniformlyOn_iff.mp hV (ε/2) (half_pos hε))
  refine ⟨min u (r/2), lt_min hu (half_pos hr), fun s hs hsu x w hw ↦ ?_⟩
  have hwb : w ∈ B := hrB (by
    rw [Metric.mem_ball, dist_zero_right]
    exact lt_of_le_of_lt (hw.trans (min_le_right _ _)) (half_lt_self hr))
  have hp : (x, w) ∈ P := interior_subset (hAB ⟨hA (mem_univ x), hwb⟩)
  have hd := hu' (show s ∈ Ioc (0 : ℝ) u from ⟨hs, hsu.trans (min_le_left _ _)⟩)
    (act x w) hp.1
  rw [← dist_eq_norm]
  have hb := hp.2
  change dist (Z₀ (act x w)) (Z₀ (act x 0)) < ε / 2 at hb
  change dist (Z₀ (act x w)) (V s (act x w)) < ε / 2 at hd
  rw [dist_comm] at hd
  exact (dist_triangle _ (Z₀ (act x w)) _).trans (by linarith only [hb, hd])

variable [MeasurableSpace Θ] [BorelSpace Θ] {μ : Measure Θ} [IsFiniteMeasure μ]
  [CompleteSpace E]

/-- On a compact slice continuity supplies the bounds and integrability. -/
theorem equal_means_compact (hR : ∀ k, MeasurePreserving (R k) μ μ)
    (h₁ : FirstOrder D₁ Z₁) (h₂ : FirstOrder D₂ Z₂)
    (hc₁ : Continuous Z₁) (hc₂ : Continuous Z₂)
    (h : ∀ᵐ x ∂μ, EndpointsMeet R D₁ D₂ x) :
    (∫ x, Z₁ x ∂μ) = ∫ x, Z₂ x ∂μ := by
  obtain ⟨K₁, hK₁⟩ := isCompact_univ.exists_bound_of_continuousOn hc₁.continuousOn
  obtain ⟨K₂, hK₂⟩ := isCompact_univ.exists_bound_of_continuousOn hc₂.continuousOn
  exact equal_means hR h₁ h₂ (le_max_left 0 K₁) (le_max_left 0 K₂)
    (fun y ↦ (hK₁ y (mem_univ _)).trans (le_max_right _ _))
    (fun y ↦ (hK₂ y (mem_univ _)).trans (le_max_right _ _))
    (hc₁.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (hc₂.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)) h

variable [T2Space Θ] [SecondCountableTopology Θ]

/-- A time-one integral along the unperturbed flow has the same space integral
as the observable. The time-one map itself need not be ergodic. -/
theorem integral_time_one {φ : ℝ → Θ → Θ} {f : Θ → ℝ}
    (hc : Continuous (Function.uncurry φ)) (hp : ∀ t, MeasurePreserving (φ t) μ μ)
    (hf : Continuous f) :
    (∫ x, (∫ t in (0 : ℝ)..1, f (φ t x)) ∂μ) = ∫ x, f x ∂μ := by
  have hi : Integrable f μ := hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  let H := fun x t ↦ f (φ t x)
  have hF : Continuous (Function.uncurry H) := hf.comp (hc.comp continuous_swap)
  have hint : Integrable (Function.uncurry H) (μ.prod (volume.restrict (Ioc (0 : ℝ) 1))) := by
    have ht : IntegrableOn (Function.uncurry H) (univ ×ˢ Icc 0 1) (μ.prod volume) :=
      hF.continuousOn.integrableOn_compact (isCompact_univ.prod isCompact_Icc)
    have ht' := ht.mono_set (Set.prod_mono (Subset.rfl) Ioc_subset_Icc_self)
    rw [IntegrableOn, ← Measure.prod_restrict, Measure.restrict_univ] at ht'
    exact ht'
  simp_rw [intervalIntegral.integral_of_le (zero_le_one' ℝ)]
  rw [integral_integral_swap hint]
  simp_rw [H, fun t ↦ integral_preserved (hp t) hi]
  simp [Real.volume_real_Ioc]

end Compact

section Affine

variable [TopologicalSpace Θ] [CompactSpace Θ] [MeasurableSpace Θ] [BorelSpace Θ]
    {μ : Measure Θ} [IsFiniteMeasure μ] [CompleteSpace E]

/-- The mean displacement is constant on the chosen set of levels. -/
theorem common_mean {ι : Type*} {S : Set ι}
    {kick : ι → ℝ → Θ → E → E} {field : ι → Θ → E}
    (hR : ∀ k, MeasurePreserving (R k) μ μ)
    (hstep : ∀ i ∈ S, FirstOrder (kick i) (field i))
    (hc : ∀ i ∈ S, Continuous (field i))
    (hp : ∀ i ∈ S, ∀ j ∈ S, ∀ᵐ x ∂μ, EndpointsMeet R (kick i) (kick j) x) :
    ∃ b : E, ∀ i ∈ S, (∫ x, field i x ∂μ) = b := by
  by_cases h : S.Nonempty
  · obtain ⟨j, hj⟩ := h
    exact ⟨_, fun i hi ↦ equal_means_compact hR (hstep i hi) (hstep j hj)
      (hc i hi) (hc j hj) (hp i hi j hj)⟩
  · exact ⟨0, fun i hi ↦ (h ⟨i, hi⟩).elim⟩

variable {S : Set ℝ} {kick : ℝ → ℝ → Θ → E → E} {field : ℝ → Θ → E}
    {f : ℝ → Θ → ℝ} {β₀ β₁ : E →L[ℝ] ℝ}

/-- The contact identity is needed only after taking a space average. This form
also accommodates an extra radial term whose integral vanishes. -/
theorem affine_of_paired_mean
    (hR : ∀ k, MeasurePreserving (R k) μ μ)
    (hstep : ∀ i ∈ S, FirstOrder (kick i) (field i))
    (hc : ∀ i ∈ S, Continuous (field i))
    (hp : ∀ i ∈ S, ∀ j ∈ S, ∀ᵐ x ∂μ, EndpointsMeet R (kick i) (kick j) x)
    (hv : ∀ i ∈ S, (β₀ + i • β₁) (∫ x, field i x ∂μ) = -∫ x, f i x ∂μ) :
    ∃ a b : ℝ, ∀ i ∈ S, (∫ x, f i x ∂μ) = a + i * b := by
  obtain ⟨z, hz⟩ := common_mean hR hstep hc hp
  refine ⟨-(β₀ z), -(β₁ z), fun i hi ↦ ?_⟩
  have he := hv i hi
  rw [hz i hi] at he
  change β₀ z + i * β₁ z = -∫ x, f i x ∂μ at he
  linarith only [he]

variable [T2Space Θ] [SecondCountableTopology Θ] {φ : ℝ → Θ → Θ}

/-- A first-order formula for one step, integrated over the torus. -/
theorem paired_mean {β : E →L[ℝ] ℝ} {q : Θ → ℝ}
    (hφ : Continuous (Function.uncurry φ)) (hmp : ∀ t, MeasurePreserving (φ t) μ μ)
    (hZ : Continuous Z) (hq : Continuous q)
    (hv : ∀ᵐ x ∂μ, β (Z x) = -(∫ t in (0 : ℝ)..1, q (φ t x))) :
    β (∫ x, Z x ∂μ) = -∫ x, q x ∂μ := by
  rw [← β.integral_comp_comm
    (hZ.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)),
    integral_congr_ae hv, integral_neg, integral_time_one hφ hmp hq]

/-- Affinity from one-step displacement, endpoint comparison and the contact
identity. Neither unique ergodicity nor nonresonance of φ 1 is assumed. -/
theorem affine_of_discrete_drift
    (hφ : Continuous (Function.uncurry φ)) (hmp : ∀ t, MeasurePreserving (φ t) μ μ)
    (hstep : ∀ i ∈ S, FirstOrder (kick i) (field i))
    (hc : ∀ i ∈ S, Continuous (field i)) (hf : ∀ i ∈ S, Continuous (f i))
    (hp : ∀ i ∈ S, ∀ j ∈ S, ∀ᵐ x ∂μ,
      EndpointsMeet (fun k ↦ φ (k : ℝ)) (kick i) (kick j) x)
    (hv : ∀ i ∈ S, ∀ᵐ x ∂μ, (β₀ + i • β₁) (field i x) = -(∫ t in (0 : ℝ)..1, f i (φ t x))) :
    ∃ a b : ℝ, ∀ i ∈ S, (∫ x, f i x ∂μ) = a + i * b :=
  affine_of_paired_mean (β₀ := β₀) (β₁ := β₁) (R := fun k ↦ φ (k : ℝ))
    (fun k ↦ hmp k) hstep hc hp
    (fun i hi ↦ paired_mean hφ hmp (hc i hi) (hf i hi) (hv i hi))

end Affine

section Torus

abbrev Circle := AddCircle (1 : ℝ)
abbrev Torus := Circle × Circle
abbrev Model := (ℝ × ℝ) × ℝ
abbrev phaseLaw : Measure Torus :=
  (@AddCircle.haarAddCircle (1 : ℝ) _).prod (@AddCircle.haarAddCircle (1 : ℝ) _)

/-- Projection of the angular lift. -/
def cover (a : ℝ × ℝ) : Torus := ((a.1 : Circle), (a.2 : Circle))

/-- Fast translation. -/
def translate (ω : ℝ × ℝ) (t : ℝ) (x : Torus) := x + cover (t • ω)

/-- Addition of the displacement in the moving coordinates. -/
def move (i : ℝ) (x : Torus) (w : Model) : Torus × ℝ := (x + cover w.1, i + w.2)

theorem continuous_cover : Continuous cover :=
  ((AddCircle.continuous_mk' _).comp continuous_fst).prodMk
    ((AddCircle.continuous_mk' _).comp continuous_snd)

theorem continuous_translate (ω : ℝ × ℝ) : Continuous (Function.uncurry (translate ω)) :=
  continuous_snd.add (continuous_cover.comp (continuous_fst.smul continuous_const))

theorem move_zero (i : ℝ) (x : Torus) : move i x 0 = (x, i) := by
  simp [move, cover, show ((0 : ℝ) : Circle) = 0 from rfl, Prod.mk_zero_zero]

theorem continuous_move (i : ℝ) : Continuous (Function.uncurry (move i)) :=
  (continuous_fst.add (continuous_cover.comp continuous_snd.fst)).prodMk
    (continuous_const.add continuous_snd.snd)

variable {ω : ℝ × ℝ} {U : Set (Torus × ℝ)} {S : Set ℝ}
  {V : ℝ → Torus × ℝ → Model} {Z₀ : Torus × ℝ → Model}
  {β₀ β₁ : Model →L[ℝ] ℝ} {f : ℝ → Torus → ℝ}

/-- The literal recursion in the universal cover for the actual two-torus. -/
def offset (ω : ℝ × ℝ) (V : ℝ → Torus × ℝ → Model) (i : ℝ) (x : Torus) (L : ℝ)
    (n : ℕ) : Model :=
  drift (fun k ↦ translate ω k) (fun s y w ↦ V s (move i y w)) (L / n) x n

/-- The step is defined on an outer neighbourhood of every initial slice.
Haar measure is normalized and the two time scales are kept separate. -/
theorem affine_on_torus
    (hU : ∀ i ∈ S, ∀ x : Torus, U ∈ 𝓝 (x, i))
    (hz : ContinuousOn Z₀ U) (hV : TendstoUniformlyOn V Z₀ (𝓝[>] 0) U)
    (hf : ∀ i ∈ S, Continuous (f i))
    (hp : ∀ i ∈ S, ∀ j ∈ S, ∀ᵐ x ∂phaseLaw, ∃ᶠ L : ℝ in 𝓝[>] 0,
      Tendsto (fun n ↦ offset ω V i x L n - offset ω V j x L n) atTop (𝓝 0))
    (hv : ∀ i ∈ S, ∀ᵐ x ∂phaseLaw,
      (β₀ + i • β₁) (Z₀ (x,i)) = -(∫ t in (0 : ℝ)..1, f i (translate ω t x))) :
    ∃ a b : ℝ, ∀ i ∈ S, (∫ x, f i x ∂phaseLaw) = a + i * b := by
  let kick := fun (i s : ℝ) (x : Torus) (w : Model) ↦ V s (move i x w)
  let field := fun i (x : Torus) ↦ Z₀ (x,i)
  have hfirst (i) (hi : i ∈ S) : FirstOrder (kick i) (field i) := by
    have hmem (x : Torus) : U ∈ 𝓝 (move i x 0) := by rw [move_zero]; exact hU i hi x
    simpa only [kick, field, move_zero] using
      firstOrder_of_uniform (move i) (fun _ ↦ (continuous_move i).continuousAt) hmem hz hV
  have hfield (i) (hi : i ∈ S) : Continuous (field i) :=
    continuous_iff_continuousAt.mpr fun x ↦ (hz.continuousAt (hU i hi x)).comp
      (f := fun y ↦ (y,i)) (continuous_id.prodMk continuous_const).continuousAt
  exact affine_of_discrete_drift (β₀ := β₀) (β₁ := β₁) (continuous_translate ω)
    (fun t ↦ measurePreserving_add_right phaseLaw (cover (t • ω))) hfirst hfield hf hp hv

/-- The midpoint identity follows without any regularity assumption on the set of levels. -/
theorem midpoint_of_affine
    (ha : ∃ a b : ℝ, ∀ i ∈ S, (∫ x, f i x ∂phaseLaw) = a + i * b)
    {i j : ℝ} (hi : i ∈ S) (hj : j ∈ S) (hm : (i+j)/2 ∈ S) :
    2 * (∫ x, f ((i+j)/2) x ∂phaseLaw) =
      (∫ x, f i x ∂phaseLaw) + (∫ x, f j x ∂phaseLaw) := by
  obtain ⟨a, b, h⟩ := ha
  rw [h _ hm, h i hi, h j hj]
  ring

end Torus

end Grassmannian.DiscreteDrift
