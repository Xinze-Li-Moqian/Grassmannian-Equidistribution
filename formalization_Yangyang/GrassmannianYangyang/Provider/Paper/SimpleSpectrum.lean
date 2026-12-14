module

public import GrassmannianEquidistribution.Dynamics.Flow.IteratedReturn
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Library.Dynamics.SymplecticFlowBox

/-!
# Provider for GE-S2-spectrum (Simple iterates rule out roots of unity)

Adapts the symplectic reciprocal-multiplier and root-of-unity exclusion argument
natively inside `GrassmannianYangyang` using the Option B flow-box bridge
`Library.Dynamics.symplecticReturn_of_external` (conditional on
`GE-X-symplecticReturn`).
-/

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution
open GrassmannianEquidistribution.Planar

section SimpleSpectrumProof

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

/-- Two distinct Floquet multipliers of a periodic geodesic on a closed surface
have product `1` by area preservation of the linearized Poincaré return. -/
private theorem multiplier_product_eq_one (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) {z w : ℂ}
    (hz : HasMultiplier g γ.point γ.period z)
    (hw : HasMultiplier g γ.point γ.period w) (hne : z ≠ w) : z * w = 1 := by
  have hs := Library.Dynamics.symplecticReturn_of_external B M
  obtain ⟨e, he, hd⟩ := g.exists_area_return hs γ
  have hiff := g.hasMultiplier_iff (z := z) γ.apply_period he
  have hwiff := g.hasMultiplier_iff (z := w) γ.apply_period he
  simpa only [hd, Complex.ofReal_one] using
    Multiplier.product (hiff.mp hz) (hwiff.mp hw) hne

/-- Simplicity at a marked periodic orbit excludes the Floquet multiplier `1`. -/
private theorem nondegenerate_of_simple_orbit (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory)
    (hsim_γ : ∃ (a b : ℂ),
      HasMultiplier g γ.point γ.period a ∧
      HasMultiplier g γ.point γ.period b ∧ a ≠ b) :
    ¬ HasMultiplier g γ.point γ.period 1 := by
  obtain ⟨a, b, ha, hb, hab⟩ := hsim_γ
  intro h1
  have hall : ∀ z : ℂ, HasMultiplier g γ.point γ.period z → z = 1 := by
    intro z hz
    by_contra hne
    have hprod := multiplier_product_eq_one g γ hz h1 hne
    exact hne (by simpa only [mul_one] using hprod)
  exact hab ((hall a ha).trans (hall b hb).symm)

omit [Fact (finrank ℝ B = 2)] in
/-- Raising a periodic trajectory to its `k`-fold iterate raises every Floquet
multiplier to the `k`-th power. -/
private theorem hasMultiplier_iterate (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) {z : ℂ}
    (hz : HasMultiplier g γ.point γ.period z) (k : ℕ+) :
    HasMultiplier g (γ.iterate k).point (γ.iterate k).period (z ^ (k : ℕ)) := by
  obtain ⟨e, he, hmult⟩ := hz
  obtain ⟨hdiff, hpow⟩ := e.return_power γ.apply_period he.2 k.val
  rw [Flow.PeriodicTrajectory.point_iterate, Flow.PeriodicTrajectory.period_iterate]
  refine ⟨e, ⟨he.1, hdiff⟩, ?_⟩
  rw [hpow]
  exact Multiplier.pow hmult k.val

/-- If every marked periodic orbit has simple Floquet spectrum, no multiplier
is a root of unity. -/
private theorem nonresonant_of_simple_returns (g : SmoothMetric B M)
    (hsim : ∀ (γ : g.flow.PeriodicTrajectory),
      ∃ (a b : ℂ),
        HasMultiplier g γ.point γ.period a ∧
        HasMultiplier g γ.point γ.period b ∧ a ≠ b) :
    ∀ (γ : g.flow.PeriodicTrajectory) (z : ℂ),
      HasMultiplier g γ.point γ.period z →
      ∀ (n : ℕ), 0 < n → z ^ n ≠ 1 := by
  intro γ z hz n hn hpow
  have hm := hasMultiplier_iterate g γ hz ⟨n, hn⟩
  change HasMultiplier g (γ.iterate ⟨n, hn⟩).point (γ.iterate ⟨n, hn⟩).period (z ^ n) at hm
  rw [hpow] at hm
  exact nondegenerate_of_simple_orbit g (γ.iterate ⟨n, hn⟩) (hsim (γ.iterate ⟨n, hn⟩)) hm

/-- Nonresonance plus symplectic reciprocity forces every marked periodic orbit
to be either hyperbolic or irrationally elliptic. -/
private theorem dichotomy_of_nonresonant (g : SmoothMetric B M)
    (hnonres : ∀ (γ : g.flow.PeriodicTrajectory) (z : ℂ),
      HasMultiplier g γ.point γ.period z →
      ∀ (n : ℕ), 0 < n → z ^ n ≠ 1)
    (γ : g.flow.PeriodicTrajectory) :
    (∀ (z : ℂ), HasMultiplier g γ.point γ.period z → ‖z‖ ≠ 1) ∨
      (∀ (z : ℂ), HasMultiplier g γ.point γ.period z →
        z.im ≠ 0 ∧ ‖z‖ = 1 ∧ ∀ (n : ℕ), 0 < n → z ^ n ≠ 1) := by
  by_cases hh : ∀ (z : ℂ), HasMultiplier g γ.point γ.period z → ‖z‖ ≠ 1
  · exact Or.inl hh
  push Not at hh
  obtain ⟨z, hz, hunit⟩ := hh
  refine Or.inr fun w hw ↦ ?_
  have hw_unit : ‖w‖ = 1 := by
    by_cases hzw : z = w
    · exact hzw ▸ hunit
    · have hnorm := congrArg norm (multiplier_product_eq_one g γ hz hw hzw)
      simpa only [norm_mul, hunit, norm_one, one_mul] using hnorm
  refine ⟨?_, hw_unit, hnonres γ w hw⟩
  intro him
  apply hnonres γ w hw 2 (by decide)
  have hre : (w.re : ℂ) = w := Complex.ext rfl (by simp [him])
  have hsq := Complex.sq_norm_sub_sq_im w
  rw [him, hw_unit, zero_pow (by decide : 2 ≠ 0), sub_zero, one_pow] at hsq
  rw [← hre, ← Complex.ofReal_pow, ← hsq, Complex.ofReal_one]

end SimpleSpectrumProof

universe u v

/-- Native proof of `GE-S2-spectrum`, conditional only on `GE-X-symplecticReturn`. -/
theorem simpleReturns_spectrum
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M)
    (hsim : ∀ (γ : g.flow.PeriodicTrajectory),
      ∃ (a : ℂ) (b : ℂ),
        HasMultiplier g γ.point γ.period a ∧
        HasMultiplier g γ.point γ.period b ∧ a ≠ b) :
    (∀ (γ : g.flow.PeriodicTrajectory) (z : ℂ),
      HasMultiplier g γ.point γ.period z →
      ∀ (n : ℕ), 0 < n → z ^ n ≠ 1) ∧
    (∀ (γ : g.flow.PeriodicTrajectory),
      ((∀ (z : ℂ), HasMultiplier g γ.point γ.period z → ‖z‖ ≠ 1) ∨
        (∀ (z : ℂ), HasMultiplier g γ.point γ.period z →
          z.im ≠ 0 ∧ ‖z‖ = 1 ∧ ∀ (n : ℕ), 0 < n → z ^ n ≠ 1)) ∧
      ¬ HasMultiplier g γ.point γ.period 1) := by
  have hnonres := nonresonant_of_simple_returns g hsim
  exact ⟨hnonres, fun γ ↦
    ⟨dichotomy_of_nonresonant g hnonres γ, nondegenerate_of_simple_orbit g γ (hsim γ)⟩⟩

end GrassmannianYangyang.Provider
