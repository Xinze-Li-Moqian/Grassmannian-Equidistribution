module

public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
import GrassmannianYangyang.Provider.Paper.Lemma212

@[expose] public noncomputable section

open Module
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Lemma 2.12 (`lem:kupka-smale`, §2): on a closed surface
(`finrank ℝ B = 2`), every smooth metric satisfying `GenericJets` and
`TransverseIntersections` (the generic set of Theorem 2.11) is Kupka–Smale,
every periodic orbit is hyperbolic or irrationally elliptic, and every marked
iterate is nondegenerate. -/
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
      g.NondegenerateReturn γ.point γ.period :=
  Provider.lemma212 g hjet ht

end GrassmannianYangyang
