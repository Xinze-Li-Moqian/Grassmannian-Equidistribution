module

public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.Reference
public import Grassmannian.Geometry.Jacobi.Index
import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Grassmannian.Paper.Preliminaries.NegativeIndex
import Grassmannian.Geometry.Jacobi.NormalIndexPersistence

@[expose] public noncomputable section

open Bundle Filter ContMDiffRiemannianMetric
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.Surfaces

universe u v

/-- Assemble the complete-line index criterion, fixed-test persistence and
openness consequences from the index form criterion. -/
theorem indexCriterion
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    [MeasurableSpace M] [BorelSpace M] :
    let conjugate : (g : SmoothMetric B M) → UnitSphere g → Prop := fun g z ↦
      HasConjugatePoints g (fun t : ℝ ↦ baseProjection g (geodesicFlow g t z))
    let negative : (g : SmoothMetric B M) → UnitSphere g → Prop := fun g z ↦
      ∃ (b : ℝ → ℝ), ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ Grassmannian.SmoothMetric.normalIndex g z b < 0
    (∀ (g : SmoothMetric B M) (z : UnitSphere g), conjugate g z ↔ negative g z) ∧
    (∀ (g : SmoothMetric B M) (z : UnitSphere g) (b : ℝ → ℝ),
      ContDiff ℝ ∞ b → HasCompactSupport b → Grassmannian.SmoothMetric.normalIndex g z b < 0 →
      letI := chartC2Topology (I := 𝓘(ℝ, B)) (M := M)
      ∀ᶠ p : SmoothMetric B M × UnitSphere g in 𝓝 (g, z),
        Grassmannian.SmoothMetric.normalIndex p.1 (radial g p.1 p.2) b < 0) ∧
    (∀ (g : SmoothMetric B M),
      IsOpen {z : UnitSphere g | conjugate g z} ∧
      ∀ (z : UnitSphere g) (t : ℝ), conjugate g (geodesicFlow g t z) ↔ conjugate g z) ∧
    IsOpen {g : SmoothMetric B M | ¬NoConjugatePoints g} := by
  dsimp only
  refine ⟨_root_.Grassmannian.Surfaces.conjugateDirection_iff_negativeIndex,
    fun g ↦ (_root_.Grassmannian.Surfaces.normalIndexPersistence g).1, ?_, ?_⟩
  · intro g
    refine ⟨isOpen_iff_mem_nhds.mpr ?_, ?_⟩
    · intro z hz
      obtain ⟨b, hb, hs, hn⟩ :=
        (_root_.Grassmannian.Surfaces.conjugateDirection_iff_negativeIndex g z).mp hz
      have htest := (_root_.Grassmannian.Surfaces.normalIndexPersistence g).1 z b hb hs hn
      have hsection : @Continuous (UnitSphere g) (SmoothMetric B M × UnitSphere g)
          _ (@instTopologicalSpaceProd _ _ chartC2Topology _) (fun w ↦ (g, w)) :=
        @Continuous.prodMk _ _ _ chartC2Topology _ _ (fun _ ↦ g) id
          (@continuous_const _ _ _ chartC2Topology g) continuous_id
      have htendsto := @Continuous.tendsto _ _ _
        (@instTopologicalSpaceProd _ _ chartC2Topology _) _ hsection z
      filter_upwards [htendsto.eventually htest] with w hw
      apply (_root_.Grassmannian.Surfaces.conjugateDirection_iff_negativeIndex g w).mpr
      refine ⟨b, hb, hs, ?_⟩
      simpa only [radial, Grassmannian.SmoothMetric.radial_self] using hw
    · intro z t
      exact (_root_.Grassmannian.Surfaces.conjugateDirection_iff_negativeIndex g
        (geodesicFlow g t z)).trans
        (((_root_.Grassmannian.Surfaces.normalIndexPersistence g).2.1 z t).trans
          (_root_.Grassmannian.Surfaces.conjugateDirection_iff_negativeIndex g z).symm)
  · exact _root_.Grassmannian.Surfaces.closedNoConjugate.isOpen_compl

end Grassmannian.Surfaces
