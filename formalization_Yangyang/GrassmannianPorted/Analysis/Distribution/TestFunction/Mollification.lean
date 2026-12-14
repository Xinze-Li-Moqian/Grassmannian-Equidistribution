-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/TestFunction/Mollification.lean (last changed d40ad8a47, sha256 fcc2a118dc2c5d04d753a04813475d51c455d1ef97e61c76095768989f7388de).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Analysis.Distribution.TestFunction.Convolution
import TauCeti.Analysis.Calculus.ContDiff.Bounds
import TauCeti.Analysis.Distribution.TestFunction.PartitionOfUnity

/-!
# Repeated convolution in a Euclidean chart

The same plateaus are used for an angular Fourier estimate in one dimension
and for the analytic transport calculation in arbitrary dimension.
-/

@[expose] public section

noncomputable section

open MeasureTheory Metric Set TopologicalSpace
open scoped Distributions ContDiff Topology Pointwise

namespace GrassmannianEquidistribution.Microlocal.Mollification

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

local notation "AmbientTest" => 𝓓((⊤ : Opens E), ℂ)

/-- Iterate normalized convolution on the whole ambient space. -/
def repeated (ρ : ContDiffBump (0 : E)) (φ : AmbientTest) : ℕ → AmbientTest
  | 0 => φ
  | k + 1 => (repeated ρ φ k).mollify volume ρ (Set.subset_univ _)

private theorem repeated_derivatives (ρ : ContDiffBump (0 : E)) {φ : AmbientTest}
    {m : ℕ} {B : ℝ} (h : ∀ t, ‖iteratedFDeriv ℝ m (φ : E → ℂ) t‖ ≤ B) (k : ℕ) :
    ∀ t, ‖iteratedFDeriv ℝ m (repeated ρ φ k : E → ℂ) t‖ ≤ B := by
  induction k with
  | zero => exact h
  | succ k ih =>
    rw [repeated, TestFunction.iteratedFDeriv_mollify]
    exact ρ.norm_normed_convolution_le (.of_forall ih)

private theorem repeated_support (ρ : ContDiffBump (0 : E)) {φ : AmbientTest} {θ : E} {r : ℝ}
    (hs : tsupport φ ⊆ closedBall θ r) (k : ℕ) :
    tsupport (repeated ρ φ k) ⊆ closedBall θ (r + k * ρ.rOut) := by
  induction k with
  | zero => simpa [repeated] using hs
  | succ k ih =>
    rw [repeated, TestFunction.coe_mollify]
    refine ρ.tsupport_normed_convolution_subset.trans ?_
    rintro _ ⟨x, hx, y, hy, rfl⟩
    have h₁ := mem_closedBall.mp hx
    have h₂ := mem_closedBall.mp (ih hy)
    apply mem_closedBall.mpr
    have h₃ := dist_triangle (x + y) y θ
    rw [dist_add_self_left] at h₃
    rw [dist_zero_right] at h₁
    push_cast
    linarith

private theorem repeated_plateau (ρ : ContDiffBump (0 : E)) {φ : AmbientTest} {θ : E} {r : ℝ}
    (hp : ∀ y ∈ closedBall θ r, φ y = 1) (k : ℕ) :
    ∀ y, dist y θ + k * ρ.rOut ≤ r → repeated ρ φ k y = 1 := by
  induction k with
  | zero =>
    intro y hy
    exact hp y (mem_closedBall.mpr (by simpa using hy))
  | succ k ih =>
    intro y hy
    push_cast at hy
    have h : repeated ρ φ k y = 1 := ih y (by linarith [ρ.rOut_pos])
    rw [repeated, TestFunction.mollify_apply, ContDiffBump.normed_convolution_eq_right, h]
    intro x hx
    rw [h]
    exact ih x (by linarith [mem_ball.mp hx, dist_triangle x y θ])

/-- The radius consumed by n convolutions is at most R. Every fixed
derivative order has a bound independent of n. -/
theorem plateau (θ : E) {R : ℝ} (hR : 0 < R) :
    ∃ φ : AmbientTest,
      (∀ n, ∀ y ∈ closedBall θ R, repeated (ContDiffBump.shrinking hR n) φ n y = 1) ∧
      (∀ n, tsupport (repeated (ContDiffBump.shrinking hR n) φ n) ⊆ closedBall θ (4 * R)) ∧
      (∀ m : ℕ, ∃ B : ℝ, 0 ≤ B ∧ ∀ n y,
        ‖iteratedFDeriv ℝ m (repeated (ContDiffBump.shrinking hR n) φ n : E → ℂ) y‖ ≤ B) := by
  obtain ⟨φ, hφ, hs⟩ := TestFunction.exists_complex_cutoff_tsupport_subset
    (Ω := (⊤ : Opens E)) (n := ⊤) (isCompact_closedBall θ (2 * R)) isOpen_ball
    (closedBall_subset_ball (by linarith : 2 * R < 3 * R)) (Set.subset_univ _)
  let ρ (n : ℕ) := ContDiffBump.shrinking (c := (0 : E)) hR n
  have hrad (n : ℕ) : (n : ℝ) * (ρ n).rOut ≤ R := by
    rw [show (ρ n).rOut = R / ((n : ℝ) + 1) from ContDiffBump.rOut_shrinking hR n, ← mul_div_assoc,
      div_le_iff₀ (by positivity)]
    nlinarith
  refine ⟨φ, ?_, ?_, ?_⟩
  · intro n y hy
    apply repeated_plateau (ρ n) (r := 2 * R) (θ := θ) _ n y
    · linarith [mem_closedBall.mp hy, hrad n]
    · intro z hz
      exact (hφ.filter_mono (nhds_le_nhdsSet hz)).self_of_nhds
  · intro n
    exact (repeated_support (ρ n) (hs.trans ball_subset_closedBall) n).trans
      (closedBall_subset_closedBall (by linarith [hrad n]))
  · intro m
    obtain ⟨B, hB, hb⟩ := φ.hasCompactSupport.exists_bound_iteratedFDeriv_of_contDiff
      (φ.contDiff.of_le (m := m) (by simp))
    exact ⟨B, hB, fun n ↦ repeated_derivatives (ρ n) (hb m le_rfl) n⟩

end GrassmannianEquidistribution.Microlocal.Mollification
