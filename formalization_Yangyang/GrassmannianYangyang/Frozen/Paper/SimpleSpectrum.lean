module

public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
import GrassmannianYangyang.Provider.Paper.SimpleSpectrum

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Section 2 (`lem:kupka-smale`), spectral step: on a closed Riemannian
surface (`finrank ℝ B = 2`), if every marked periodic orbit (and hence every
positive iterate) has two distinct Floquet multipliers, then no multiplier is a
root of unity, every marked periodic orbit is hyperbolic or irrationally
elliptic, and every marked periodic orbit is nondegenerate. -/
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
      ¬ HasMultiplier g γ.point γ.period 1) :=
  Provider.simpleReturns_spectrum g hsim

end GrassmannianYangyang
