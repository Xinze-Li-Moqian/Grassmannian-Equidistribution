module

public import Grassmannian.Geometry.Riemannian.Reference
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Jacobi.Index
import Grassmannian.Geometry.Jacobi.Persistence
import Grassmannian.Geometry.Jacobi.Invariance

@[expose] public noncomputable section

open Bundle Filter ContMDiffRiemannianMetric
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surfaces

open Grassmannian.SmoothMetric
open Grassmannian.Surfaces.Jacobi

universe u v

/-- A fixed negative index test persists under chart C² metric changes and
radially identified changes of direction. Existence of a negative test is
preserved by geodesic time maps and reversal. -/
theorem normalIndexPersistence
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) :
    let negative : UnitSphere g → Prop := fun z ↦
      ∃ (b : ℝ → ℝ), ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ Grassmannian.SmoothMetric.normalIndex g z b < 0
    (∀ (z : UnitSphere g) (b : ℝ → ℝ),
      ContDiff ℝ ∞ b → HasCompactSupport b → Grassmannian.SmoothMetric.normalIndex g z b < 0 →
      letI := chartC2Topology (I := 𝓘(ℝ, B)) (M := M)
      ∀ᶠ p : SmoothMetric B M × UnitSphere g in 𝓝 (g, z),
        Grassmannian.SmoothMetric.normalIndex p.1 (radial g p.1 p.2) b < 0) ∧
    (∀ (z : UnitSphere g) (t : ℝ), negative (geodesicFlow g t z) ↔ negative z) ∧
    (∀ (z : UnitSphere g), negative (reversal g z) ↔ negative z) := by
  exact ⟨fun z _ hb hs hn ↦ normalIndex_persists g z hb hs hn,
    negativeIndex_flow g, negativeIndex_reverse g⟩

end Grassmannian.Surfaces
