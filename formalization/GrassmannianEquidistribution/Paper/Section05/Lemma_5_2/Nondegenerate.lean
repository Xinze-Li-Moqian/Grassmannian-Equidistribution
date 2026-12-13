module

public import GrassmannianEquidistribution.Paper.Section05.Lemma_5_2.Return
public import GrassmannianEquidistribution.LinearAlgebra.Planar.Rotation

/-! # Nondegeneracy of all returns in `lem:nondegenerate` -/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

open Planar

namespace SmoothMetric

variable (hs : External.SymplecticReturn B M) (hl : External.GreenLine B M)
  (hf : External.PrimeReturnPerturbation B M) {g : SmoothMetric B M}

include hs hl in
/-- The invariant Green line gives a real root of the return polynomial. -/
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

/-- Robust absence of conjugate points excludes unit multipliers on a
prime orbit, by perturbing its return in both rotation directions. -/
theorem prime_hyperbolic (hg : g ∈ interior N) (γ : g.flow.PeriodicTrajectory)
    (hp : γ.period = g.flow.minimalPeriod γ.point) :
    g.HyperbolicReturn γ.point γ.period := by
  obtain ⟨τ,κ,hτ,hr⟩ := hf g γ hp N (mem_interior_iff_mem_nhds.mp hg)
  have hn : τ ^ 2 ≠ 4 := by
    apply trace_sq_ne_four_of_small_rotations (κ := κ)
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
