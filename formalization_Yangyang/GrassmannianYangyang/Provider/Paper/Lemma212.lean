module

public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Paper.SimpleSpectrum

/-!
# Provider for GE-L2.12 (Lemma 2.12 · Generic metrics are Kupka–Smale)

Assembles `lemma212` directly from the frozen spectral step `GE-S2-spectrum`
(`GrassmannianYangyang.simpleReturns_spectrum`) and `TransverseIntersections`.
-/

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang.Provider

universe u v

/-- Native proof of Lemma 2.12 (`GE-L2.12`), composing frozen `GE-S2-spectrum`
with `TransverseIntersections`. -/
theorem lemma212
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M)
    (hjet : GenericJets g) (ht : g.TransverseIntersections) :
    KupkaSmale g ∧
    ∀ (γ : g.flow.PeriodicTrajectory),
      (g.HyperbolicReturn γ.point γ.period ∨ g.IrrationalElliptic γ.point γ.period) ∧
      g.NondegenerateReturn γ.point γ.period := by
  obtain ⟨hnonres, hdich⟩ := _root_.GrassmannianYangyang.simpleReturns_spectrum g hjet.1
  exact ⟨⟨hnonres, ht⟩, hdich⟩

end GrassmannianYangyang.Provider
