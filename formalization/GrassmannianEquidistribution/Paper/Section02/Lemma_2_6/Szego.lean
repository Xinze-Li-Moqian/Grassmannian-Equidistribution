module

public import GrassmannianEquidistribution.Paper.Definitions.Fourier.Transport

/-!
# Projection and reality in `lem:positive-modes`

All identities are on tests. The two endpoints use the mode at zero
exactly once and the vanishing of the first mode.
-/

@[expose] public noncomputable section

open Finset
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

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {z : UnitTangent 𝓘(ℝ, B) M}
  {f g : UnitTangent 𝓘(ℝ, B) M → ℂ}

variable {u S : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

theorem IsDistribution.zero (hu : IsDistribution o u) : u (fun _ ↦ 0) = 0 := by
  simpa using hu.2.1 0 _ (smoothTest_const 0)

theorem IsRealDistribution.mode_conj (hr : IsRealDistribution o u) (k : ℤ)
    (hf : SmoothTest o (dualMode o k f)) :
    conj (u (dualMode o k f)) = u (dualMode o (-k) (fun z ↦ conj (f z))) := by
  rw [dualMode_conj, hr _ hf]

theorem negative_first_zero (hr : IsRealDistribution o u)
    (hπ : ∀ f k, SmoothTest o f → SmoothTest o (dualMode o k f))
    (h1 : HasMode o u 1 (fun _ ↦ 0)) : HasMode o u (-1) (fun _ ↦ 0) := by
  intro f hf
  have h := hr.mode_conj 1 (hπ _ _ hf.conj)
  rw [h1 _ hf.conj, map_zero] at h
  simpa using h.symm

theorem IsSzego.positive_part (h : IsSzego o u S) (hf : SmoothTest o f) :
    Tendsto (fun n : ℕ ↦ ∑ k ∈ range n, u (dualMode o ((k : ℤ)+1) f))
      atTop (𝓝 (S f - u (dualMode o 0 f))) := by
  have ht := ((h.2 f hf).comp (tendsto_add_atTop_nat 1)).sub_const (u (dualMode o 0 f))
  simpa only [Function.comp_def, sum_range_succ', Nat.cast_add, Nat.cast_one,
    Nat.cast_zero, add_sub_cancel_right] using ht

/-- Testing the Szegő sum against a single projected test has only
one nonzero summand. -/
theorem IsSzego.nonnegative_mode (h : IsSzego o u S) (hu : IsDistribution o u)
    (k : ℕ) (hf : SmoothTest o (dualMode o k f)) :
    S (dualMode o k f) = u (dualMode o k f) := by
  refine tendsto_nhds_unique (h.2 _ hf) (tendsto_const_nhds.congr' ?_)
  filter_upwards [eventually_gt_atTop k] with n hn
  rw [sum_eq_single_of_mem k (mem_range.mpr hn) (fun j _ hj ↦ ?_), dualMode_dualMode,
    ite_eq_left rfl]
  rw [dualMode_dualMode, ite_eq_right (by exact_mod_cast hj), hu.zero]

/-- Conjugate the positive partial sums before taking the two-sided
limit. The reality assumption is on the original distribution. -/
theorem IsSzego.reconstruct (h : IsSzego o u S) (hr : IsRealDistribution o u)
    (hπ : ∀ f k, SmoothTest o f → SmoothTest o (dualMode o k f))
    (hfull : ∀ f, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ u (dualMode o 0 f) + ∑ k ∈ range n,
        (u (dualMode o ((k : ℤ) + 1) f) + u (dualMode o (-((k : ℤ) + 1)) f)))
        atTop (𝓝 (u f))) (hf : SmoothTest o f) :
    S f + conj (S (fun z ↦ conj (f z))) = u f + u (dualMode o 0 f) := by
  have he (k : ℤ) : conj (u (dualMode o k (fun z ↦ conj (f z)))) =
      u (dualMode o (-k) f) := by
    simpa using hr.mode_conj k (hπ _ k hf.conj)
  have ht := h.positive_part hf
  have ht' := (Complex.continuous_conj.tendsto _).comp (h.positive_part (f := fun z ↦ conj (f z)) hf.conj)
  have hsum := (ht.add ht').const_add (u (dualMode o 0 f))
  simp only [Function.comp_def, map_sub, map_sum, he, neg_zero, ← sum_add_distrib] at hsum
  have hlim := tendsto_nhds_unique hsum (hfull _ hf)
  linear_combination hlim

end GrassmannianEquidistribution.Surface
