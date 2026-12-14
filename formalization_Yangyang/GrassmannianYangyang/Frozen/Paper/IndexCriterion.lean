module

public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Provider.Paper.IndexCriterion

@[expose] public noncomputable section

open Bundle Filter ContMDiffRiemannianMetric
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- The complete-line index criterion, its fixed-test stability, and the
openness and flow invariance consequences of Lemma 2.3. -/
theorem indexCriterion
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    [MeasurableSpace M] [BorelSpace M] :
    let conjugate : (g : SmoothMetric B M) → UnitSphere g → Prop := fun g z ↦
      HasConjugatePoints g (fun t : ℝ ↦ baseProjection g (geodesicFlow g t z))
    let negative : (g : SmoothMetric B M) → UnitSphere g → Prop := fun g z ↦
      ∃ (b : ℝ → ℝ), ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ normalIndex g z b < 0
    (∀ (g : SmoothMetric B M) (z : UnitSphere g), conjugate g z ↔ negative g z) ∧
    (∀ (g : SmoothMetric B M) (z : UnitSphere g) (b : ℝ → ℝ),
      ContDiff ℝ ∞ b → HasCompactSupport b → normalIndex g z b < 0 →
      letI := chartC2Topology (I := 𝓘(ℝ, B)) (M := M)
      ∀ᶠ p : SmoothMetric B M × UnitSphere g in 𝓝 (g, z),
        normalIndex p.1 (radial g p.1 p.2) b < 0) ∧
    (∀ (g : SmoothMetric B M),
      IsOpen {z : UnitSphere g | conjugate g z} ∧
      ∀ (z : UnitSphere g) (t : ℝ), conjugate g (geodesicFlow g t z) ↔ conjugate g z) ∧
    IsOpen {g : SmoothMetric B M | ¬NoConjugatePoints g} :=
  Provider.indexCriterion

end GrassmannianYangyang
