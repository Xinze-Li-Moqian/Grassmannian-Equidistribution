module

public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers
import GrassmannianYangyang.Frozen.Paper.PositiveTrace
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# A hyperbolic cycle in an arbitrary neighborhood

For sufficiently large returns, the uniform radius from the positive-trace
estimate confines every prefix of the closing orbit to the prescribed neighborhood.
-/

@[expose] public noncomputable section

open Filter Set Real Metric
open scoped Topology ContDiff

namespace GrassmannianYangyang.Provider

/-- Irrational elliptic twist yields a closing cycle with absolute trace greater than two. -/
theorem localHyperbolicCycle
    (F : ℂ → ℂ) (a b : ℝ) (D : Set ℂ) (hd : IsOpen D) (hz : 0 ∈ D)
    (hb : b ≠ 0) (ha : ∀ n : ℕ, 0 < n → Complex.exp (Complex.I * (n*a : ℝ)) ≠ 1)
    (hj : ∀ j : ℕ, j ≤ 3 → iteratedFDeriv ℝ j
      (F - fun z : ℂ ↦ Complex.exp (Complex.I * (a + b*‖z‖^2/2 : ℝ)) * z) (0 : ℂ) = 0)
    (hs : ∀ x : ℂ, x ∈ D → ContDiffAt ℝ ∞ F x ∧ (fderiv ℝ F x).det = 1) :
    let closes := fun (n : ℕ) (x : ℂ) ↦
      0 < n ∧ F^[n] x = x ∧ ∀ j : ℕ, j < n → F^[j] x ∈ D
    (∀ (n : ℕ) (x : ℂ), closes n x → ((fderiv ℝ (F^[n]) x) - 1).det ≠ 0) →
      ∀ U : Set ℂ, U ∈ 𝓝 (0 : ℂ) → ∃ (q : ℕ) (x : ℂ), x ≠ 0 ∧ closes q x ∧
        (∀ j : ℕ, j < q → F^[j] x ∈ U) ∧
        2 < |LinearMap.trace ℝ ℂ (fderiv ℝ (F^[q]) x).toLinearMap| := by
  intro closes hnon U hU
  obtain ⟨C, -, hC⟩ := GrassmannianYangyang.positiveTrace F a b D hd hz hb ha hj hs hnon
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
  have hscale : Tendsto (fun q : ℕ ↦ C / √(q : ℝ)) atTop (𝓝 0) :=
    (tendsto_sqrt_atTop.comp tendsto_natCast_atTop_atTop).const_div_atTop C
  obtain ⟨q, ⟨x, hx, hclose, htrace, hprefix⟩, hsmall⟩ :=
    (hC.and (hscale.eventually (Iio_mem_nhds hε))).exists
  refine ⟨q, x, hx, hclose, fun j hj' ↦ hball ?_, htrace.trans_le (le_abs_self _)⟩
  rw [mem_ball, dist_zero_right]
  exact (hprefix j hj').trans_lt hsmall

end GrassmannianYangyang.Provider
