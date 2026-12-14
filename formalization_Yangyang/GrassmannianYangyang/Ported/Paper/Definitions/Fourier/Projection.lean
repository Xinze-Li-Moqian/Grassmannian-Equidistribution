-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean (last changed 7f9e95840, sha256 1074920fd3bc94649d1bafa0ae6aa9d3e25ef987f927f6b9c0fc961945f3db39).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Fourier.Functional
import Mathlib.MeasureTheory.Group.Integral

/-!
# Transposed Fourier projection in `eq:fourier`

With bilinear pairing the kth component of a distribution acts by
applying the original distribution to the (−k)th component of a test.
-/

@[expose] public noncomputable section

open scoped ComplexConjugate

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent Microlocal

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {z : UnitTangent 𝓘(ℝ, B) M}
  {f g : UnitTangent 𝓘(ℝ, B) M → ℂ}

variable (o) in
def dualMode (k : ℤ) (f : SM → ℂ) (z : SM) : ℂ :=
  ∫ θ : Θ, AddCircle.fourier k θ * f (turn o θ z) ∂𝕙

theorem dualMode_conj (k : ℤ) (f : SM → ℂ) :
    dualMode o (-k) (fun z ↦ conj (f z)) = fun z ↦ conj (dualMode o k f z) := by
  ext z : 1
  unfold dualMode
  rw [← integral_conj]
  simp only [AddCircle.fourier_neg, map_mul]

theorem dualMode_turn (k : ℤ) (s : Θ) (f : SM → ℂ) (z : SM) :
    dualMode o k f (turn o s z) = AddCircle.fourier (-k) s * dualMode o k f z := by
  unfold dualMode
  conv_rhs =>
    rw [← integral_add_right_eq_self (fun t : Θ ↦ AddCircle.fourier k t *
      f (turn o t z)) s, ← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with t
  rw [← turn_add, fourier_translate]
  have he : AddCircle.fourier (-k) s * AddCircle.fourier k s = 1 := by
    rw [← AddCircle.fourier_add, neg_add_cancel, AddCircle.fourier_zero]
  linear_combination -(AddCircle.fourier k t * f (turn o (t+s) z)) * he

theorem dualMode_dualMode (j k : ℤ) (f : SM → ℂ) :
    dualMode o j (dualMode o k f) = if j = k then dualMode o k f else fun _ ↦ 0 := by
  funext z
  change (∫ θ : Θ, AddCircle.fourier j θ * dualMode o k f (turn o θ z) ∂𝕙) = _
  simp_rw [dualMode_turn, ← mul_assoc, ← AddCircle.fourier_add]
  rw [integral_mul_const]
  split_ifs with h
  · subst j
    simp only [add_neg_cancel, AddCircle.fourier_zero, integral_const, probReal_univ,
      one_smul, one_mul]
  · have h' := angularMoment_haar (-(j + -k)) (by omega)
    rw [angularMoment, neg_neg] at h'
    rw [h', zero_mul]

theorem dualMode_turn_pi {k : ℤ} (hk : Odd k) (f : SM → ℂ) (z : SM) :
    dualMode o k f (reversal IB M z) = -dualMode o k f z := by
  rw [← turn_pi o z, dualMode_turn, fourier_radians, angularVector_coe, Complex.exp_pi_mul_I,
    hk.neg.neg_one_zpow, neg_one_mul]

theorem dualMode_zero (f : SM → ℂ) (z : SM) :
    dualMode o 0 f z = ∫ θ : Θ, f (turn o θ z) ∂𝕙 := by
  simp only [dualMode, AddCircle.fourier_zero, one_mul]

end GrassmannianEquidistribution.Surface
