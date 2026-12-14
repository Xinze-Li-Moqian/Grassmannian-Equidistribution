-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/TestFunction/DerivativeCutoff.lean (last changed d40ad8a47, sha256 9a2c999218a43a90b79ae5c9f8ee5ccf09b7a2ae5cd2ff5f95fff4a725691965).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Distribution.TestFunction.CutoffSequence
public import GrassmannianYangyang.Ported.Analysis.Distribution.TestFunction.Mollification
import TauCeti.Analysis.Calculus.BumpFunction.Rescale
import TauCeti.Analysis.Calculus.ContDiff.Bounds

/-!
# Growing-order bounds for a family of cutoffs

Differentiate each of N normalized kernels at most once. Each extra derivative
up to a fixed order m can be taken on the initial plateau. This gives control
through order N+m without a polynomial loss in N.
-/

public section

open MeasureTheory Metric Set TopologicalSpace
open scoped Distributions ContDiff Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E]

namespace Mollification

variable [MeasurableSpace E] [BorelSpace E]

/-- The L¹ norm of the first derivative grows exactly linearly in the
inverse length scale. The dimension cancels in the change of variables. -/
theorem integral_shrinking_derivative {R : ℝ} (hR : 0 < R) (n : ℕ) :
    (∫ x : E, ‖fderiv ℝ ((ContDiffBump.shrinking (c := (0 : E)) hR n).normed volume) x‖) =
      ((n : ℝ) + 1) * ∫ x : E,
        ‖fderiv ℝ ((ContDiffBump.shrinking (c := (0 : E)) hR 0).normed volume) x‖ := by
  let ρ (k : ℕ) := ContDiffBump.shrinking (c := (0 : E)) hR k
  let r := (n : ℝ) + 1
  have hr : 0 < r := by unfold r; positivity
  have hratio : (ρ 0).rIn / (ρ n).rIn = r := by
    simp only [ρ, r, ContDiffBump.rIn_shrinking, Nat.cast_zero]
    field_simp
    ring
  have heq : (ρ n).rOut / (ρ n).rIn = (ρ 0).rOut / (ρ 0).rIn := by
    simp only [ρ, ContDiffBump.rIn_shrinking, ContDiffBump.rOut_shrinking]
    field_simp
  have hd (x : E) : fderiv ℝ ((ρ n).normed volume) x =
      r ^ (Module.finrank ℝ E + 1) • fderiv ℝ ((ρ 0).normed volume) (r • x) := by
    ext v
    rw [ContDiffBump.fderiv_normed_apply_eq_of_rOut_div_rIn_eq _ _ heq, hratio]
    rfl
  change (∫ x : E, ‖fderiv ℝ ((ρ n).normed volume) x‖) =
    r * ∫ x : E, ‖fderiv ℝ ((ρ 0).normed volume) x‖
  simp_rw [hd, norm_smul, Real.norm_eq_abs, abs_of_pos (pow_pos hr _)]
  rw [integral_const_mul, Measure.integral_comp_smul_of_nonneg volume
    (fun x ↦ ‖fderiv ℝ ((ρ 0).normed volume) x‖) r (hR := hr.le),
    smul_eq_mul, pow_succ]
  field_simp

local notation "AmbientTest" => 𝓓((⊤ : Opens E), ℂ)

/-- Gain one derivative by differentiating the outermost kernel. -/
private theorem step (φ : AmbientTest) (ρ : ContDiffBump (0 : E))
    {i : ℕ} {A : ℝ} (h : ∀ y, ‖iteratedFDeriv ℝ i (φ : E → ℂ) y‖ ≤ A) (x : E) :
    ‖iteratedFDeriv ℝ (i + 1)
      (φ.mollify volume ρ (Set.subset_univ _) : E → ℂ) x‖ ≤
        A * ∫ y : E, ‖fderiv ℝ (ρ.normed volume) y‖ := by
  rw [← norm_fderiv_iteratedFDeriv, TestFunction.iteratedFDeriv_mollify]
  exact ρ.hasCompactSupport_normed.norm_fderiv_convolution_left_le
    ρ.contDiff_normed (φ.contDiff.continuous_iteratedFDeriv (by simp)).locallyIntegrable h x

private theorem growing (ρ : ContDiffBump (0 : E)) {φ : AmbientTest}
    {m : ℕ} {A D : ℝ} (hA : 0 ≤ A) (hD : 1 ≤ D)
    (hd : (∫ y : E, ‖fderiv ℝ (ρ.normed volume) y‖) ≤ D)
    (h : ∀ i ≤ m, ∀ x, ‖iteratedFDeriv ℝ i (φ : E → ℂ) x‖ ≤ A) (k : ℕ) :
    ∀ i ≤ k + m, ∀ x,
      ‖iteratedFDeriv ℝ i (repeated ρ φ k : E → ℂ) x‖ ≤ A * D ^ min i k := by
  induction k with
  | zero => simpa [repeated] using h
  | succ k ih =>
    intro i hi x
    have hD' : 0 ≤ D := zero_le_one.trans hD
    cases i with
    | zero =>
      rw [repeated, TestFunction.iteratedFDeriv_mollify]
      simpa using ρ.norm_normed_convolution_le (.of_forall (ih 0 (Nat.zero_le _))) x
    | succ i =>
      rw [repeated, show min (i + 1) (k + 1) = min i k + 1 by omega,
        pow_succ, ← mul_assoc]
      exact (step _ ρ (ih i (by omega)) x).trans (by gcongr)

theorem bounded_growing_order {R : ℝ} (hR : 0 < R) (φ : AmbientTest) (m : ℕ) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ N : ℕ, 1 ≤ N → ∀ i ≤ N + m, ∀ x,
      ‖iteratedFDeriv ℝ i (repeated (ContDiffBump.shrinking hR N) φ N : E → ℂ) x‖ ≤
        C * (C * N) ^ min i N := by
  obtain ⟨A, hA, h⟩ := φ.hasCompactSupport.exists_bound_iteratedFDeriv_of_contDiff
    (φ.contDiff.of_le (m := m) (by simp))
  let B := ∫ x : E,
    ‖fderiv ℝ ((ContDiffBump.shrinking (c := (0 : E)) hR 0).normed volume) x‖
  let C := max 1 (max A (2 * B))
  have hC : 1 ≤ C := le_max_left _ _
  have hAC : A ≤ C := (le_max_left _ _).trans (le_max_right _ _)
  have hBC : 2 * B ≤ C := (le_max_right _ _).trans (le_max_right _ _)
  refine ⟨C, hC, fun N hN ↦ ?_⟩
  have hn : 1 ≤ (N : ℝ) := by exact_mod_cast hN
  refine growing _ (zero_le_one.trans hC) (one_le_mul_of_one_le_of_one_le hC hn) ?_
    (fun i hi x ↦ (h i hi x).trans hAC) N
  rw [integral_shrinking_derivative]
  have hB : 0 ≤ B := integral_nonneg fun _ ↦ norm_nonneg _
  change ((N : ℝ) + 1) * B ≤ C * N
  nlinarith

end Mollification

/-- A single sequence, with a plateau and compact support inside the given
chart, works for every fixed excess order m. -/
theorem exists_weighted_cutoffs {Ω : Opens E} {p : E} (hp : p ∈ Ω)
    {U : Set E} (hU : U ∈ 𝓝 p) :
    ∃ s : CutoffSequence Ω p, (s.K : Set E) ⊆ U ∧ ∀ m : ℕ, ∃ C : ℝ, 1 ≤ C ∧
      ∀ N : ℕ, 1 ≤ N → ∀ i ≤ N + m, ∀ x,
        ‖iteratedFDeriv ℝ i (s.φ N : E → ℂ) x‖ ≤ C * (C * N) ^ min i N := by
  borelize E
  obtain ⟨r, hr, hr'⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (Filter.inter_mem (Ω.isOpen.mem_nhds hp) hU)
  have hrΩ := hr'.trans Set.inter_subset_left
  have hR : 0 < r / 4 := by positivity
  obtain ⟨φ, hplateau, hs, hb⟩ := Mollification.plateau p hR
  let ψ (n : ℕ) := Mollification.repeated (ContDiffBump.shrinking hR n) φ n
  have hs' (n : ℕ) : tsupport (ψ n) ⊆ closedBall p r := by
    simpa only [ψ, show 4 * (r / 4) = r by ring] using hs n
  let K : Compacts E := ⟨closedBall p r, isCompact_closedBall p r⟩
  let χ (n : ℕ) : 𝓓(Ω, ℂ) :=
    ⟨ψ n, (ψ n).contDiff, (ψ n).hasCompactSupport, (hs' n).trans hrΩ⟩
  have ht : ∀ᶠ z in 𝓝 p, ∀ n, χ n z = 1 := by
    filter_upwards [closedBall_mem_nhds p hR] with z hz
    exact fun n ↦ hplateau n z hz
  have hu (m : ℕ) : ∃ A : ℝ, 0 ≤ A ∧ ∀ n j, j ≤ m → ∀ x,
      ‖iteratedFDeriv ℝ j (χ n : E → ℂ) x‖ ≤ A := by
    choose A hA h using hb
    refine ⟨∑ i ∈ Finset.range (m + 1), A i, Finset.sum_nonneg (fun i _ ↦ hA i),
      fun n j hj x ↦ ?_⟩
    exact (h j n x).trans (Finset.single_le_sum (fun i _ ↦ hA i)
      (Finset.mem_range.mpr (Nat.lt_succ_of_le hj)))
  exact ⟨⟨K, hrΩ, χ, hs', ht, hu⟩, hr'.trans Set.inter_subset_right,
    Mollification.bounded_growing_order hR φ⟩

/-- The unweighted version bounds all derivatives through N+m at once. -/
theorem exists_derivative_cutoffs {Ω : Opens E} {p : E} (hp : p ∈ Ω) :
    ∃ s : CutoffSequence Ω p, ∀ m : ℕ, ∃ C : ℝ, 1 ≤ C ∧
      ∀ N : ℕ, 1 ≤ N → ∀ i ≤ N + m, ∀ x,
        ‖iteratedFDeriv ℝ i (s.φ N : E → ℂ) x‖ ≤ C * (C * N) ^ N := by
  obtain ⟨s, -, hs⟩ := exists_weighted_cutoffs hp (Ω.isOpen.mem_nhds hp)
  refine ⟨s, fun m ↦ ?_⟩
  obtain ⟨C, hC, hc⟩ := hs m
  refine ⟨C, hC, fun N hN i hi x ↦ (hc N hN i hi x).trans ?_⟩
  have ht := one_le_mul_of_one_le_of_one_le hC (show 1 ≤ (N : ℝ) by exact_mod_cast hN)
  exact mul_le_mul_of_nonneg_left (pow_le_pow_right₀ ht (min_le_right _ _)) (zero_le_one.trans hC)

end GrassmannianEquidistribution.Microlocal
