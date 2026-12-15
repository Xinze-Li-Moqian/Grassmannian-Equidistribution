module

public import Grassmannian.Geometry.UnitBundle
public import Grassmannian.Foundations.Geometry.SmoothMetric
public import Grassmannian.Dynamics.GenericJets
public import Grassmannian.Dynamics.KupkaSmale
public import Grassmannian.Dynamics.SimpleSpectrum

/-!
# Proof of GE-L2.12 (Lemma 2.12 · Generic metrics are Kupka–Smale)

Assembles `genericKupkaSmale` directly from the spectral step `GE-S2-spectrum`
(`Grassmannian.Surfaces.simpleReturns_spectrum`) and `TransverseIntersections`.
-/

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace Grassmannian.Surfaces

universe u v

/-- Native proof of Lemma 2.12 (`GE-L2.12`), composing `GE-S2-spectrum`
with `TransverseIntersections`. -/
theorem genericKupkaSmale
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
  obtain ⟨hnonres, hdich⟩ := _root_.Grassmannian.Surfaces.simpleReturns_spectrum g hjet.1
  exact ⟨⟨hnonres, ht⟩, hdich⟩

end Grassmannian.Surfaces
