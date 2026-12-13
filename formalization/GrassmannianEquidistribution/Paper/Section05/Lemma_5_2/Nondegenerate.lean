module

public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Return
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-! # Nondegeneracy of all returns in `lem:nondegenerate` -/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

open Planar

/-- A trace on the boundary of the elliptic region cannot stay outside
under both positive and negative small rotations. -/
theorem trace_sq_ne_four {τ κ : ℝ}
    (h : ∀ᶠ r : ℝ × ℝ in 𝓝 (1,0), r.1 ^ 2 + r.2 ^ 2 = 1 →
      4 ≤ (r.1 * τ + r.2 * κ) ^ 2) : τ ^ 2 ≠ 4 := by
  intro hτ
  have ht : Tendsto (fun t : ℝ ↦ (Real.cos t, Real.sin t)) (𝓝 0) (𝓝 (1,0)) := by
    simpa using (Real.continuous_cos.prodMk Real.continuous_sin).tendsto 0
  have hp : ∀ᶠ t : ℝ in 𝓝 0, 4 ≤ τ * (Real.cos t * τ + Real.sin t * κ) := by
    have hpos : ∀ᶠ t : ℝ in 𝓝 0, 0 < τ * (Real.cos t * τ + Real.sin t * κ) :=
      (isOpen_lt (continuous_const (y := (0:ℝ)))
        (show Continuous (fun t : ℝ ↦ τ * (Real.cos t * τ + Real.sin t * κ)) by fun_prop)).eventually_mem
        (by simp only [mem_ofPred_eq, Real.cos_zero, Real.sin_zero, one_mul, zero_mul, add_zero]
            nlinarith)
    filter_upwards [ht.eventually h,hpos] with t h' h₁
    have h₂ : 4 ≤ (Real.cos t * τ + Real.sin t * κ) ^ 2 := h' (Real.cos_sq_add_sin_sq t)
    have h₃ : 4 ^ 2 ≤ (τ * (Real.cos t * τ + Real.sin t * κ)) ^ 2 := by
      rw [mul_pow,hτ]
      nlinarith
    nlinarith
  have hm : ∀ᶠ t : ℝ in 𝓝 0, 4 ≤ τ * (Real.cos (-t) * τ + Real.sin (-t) * κ) :=
    (show Tendsto (fun t : ℝ ↦ -t) (𝓝 0) (𝓝 0) by simpa using
      (continuous_neg.tendsto (0 : ℝ))).eventually hp
  obtain ⟨t,⟨ht₀,htπ⟩,h₁,h₂⟩ := ((show ∀ᶠ t : ℝ in 𝓝[>] 0, t ∈ Ioo 0 Real.pi from Ioo_mem_nhdsGT Real.pi_pos).and
    ((hp.and hm).filter_mono nhdsWithin_le_nhds)).exists
  rw [Real.cos_neg,Real.sin_neg] at h₂
  have hc := Real.cos_lt_cos_of_nonneg_of_le_pi le_rfl htπ.le ht₀
  rw [Real.cos_zero] at hc
  nlinarith [congrArg (fun x ↦ Real.cos t * x) hτ]

namespace SmoothMetric

variable (hs : External.SymplecticReturn B M) (hl : External.GreenLine B M)
  (hf : External.PrimeReturnPerturbation B M) {g : SmoothMetric B M}

include hs hl in
theorem real_return_root (hg : g.noConjugatePoints) {γ : g.flow.PeriodicTrajectory}
    {τ : ℝ} (ht : g.HasReturnTrace γ τ) :
    ∃ a : ℝ, g.HasMultiplier γ.point γ.period a ∧ a ^ 2 - τ * a + 1 = 0 := by
  obtain ⟨a,ha⟩ := hl g hg γ
  obtain ⟨e,he,rfl⟩ := ht
  refine ⟨a,ha,?_⟩
  have hu := (real_iff a).mp (multiplier_ofReal.mp ((g.hasMultiplier_iff γ.apply_period he).mp ha))
  rwa [g.det_return hs γ he] at hu

local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

include hs hl hf

theorem prime_hyperbolic (hg : g ∈ interior N) (γ : g.flow.PeriodicTrajectory)
    (hp : γ.period = g.flow.minimalPeriod γ.point) :
    g.HyperbolicReturn γ.point γ.period := by
  obtain ⟨τ,κ,hτ,hr⟩ := hf g γ hp N (mem_interior_iff_mem_nhds.mp hg)
  have hn : τ ^ 2 ≠ 4 := by
    apply trace_sq_ne_four (κ := κ)
    filter_upwards [hr] with r h
    intro hr'
    obtain ⟨g',hg',β,hβ⟩ := h hr'
    obtain ⟨b,_,hb⟩ := real_return_root hs hl hg' hβ
    nlinarith [sq_nonneg (2 * b - (r.1 * τ + r.2 * κ))]
  obtain ⟨a,ha,he⟩ := real_return_root hs hl (interior_subset hg) hτ
  intro z hz hu
  have hnorm : ‖(a : ℂ)‖ = 1 := by
    by_cases h : z = (a : ℂ)
    · rwa [← h]
    simpa [norm_mul,hu] using congrArg norm (g.multiplier_product hs γ hz ha h)
  rw [Complex.norm_real,Real.norm_eq_abs] at hnorm
  apply hn
  rcases (abs_eq (by norm_num : (0:ℝ) ≤ 1)).mp hnorm with h | h <;>
    rw [h] at he <;> nlinarith

/-- No primitivity restriction. This applies in particular at every
positive multiple of any given return time. -/
theorem nondegenerate_of_interior (hg : g ∈ interior N) (γ : g.flow.PeriodicTrajectory) :
    g.NondegenerateReturn γ.point γ.period := by
  let c := Flow.ClosedOrbit.mk γ
  have h := (g.hyperbolic_iterate_iff hs γ.primitive c.multiplicity).mpr
    (prime_hyperbolic hs hl hf hg γ.primitive (by simp))
  have he : (γ.primitive.iterate c.multiplicity).period = γ.period :=
    by simpa [c] using c.multiplicity_mul_minimalPeriod
  rw [he,Flow.PeriodicTrajectory.point_iterate,Flow.PeriodicTrajectory.point_primitive] at h
  intro hm
  exact h 1 hm norm_one

end SmoothMetric
end GrassmannianEquidistribution
