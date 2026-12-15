module

public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Riemannian.SmoothMetric
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.TransportPositivity
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.LiftSupport
import Grassmannian.Geometry.OrientationCover.DoubleCover

/-!
# Lemma 3.1: Support on conjugate directions (`GE-L3.1`)

Provides `Grassmannian.Surfaces.supportInclusion`: for every smooth
metric `g` on a closed connected surface `M` and every admissible probability
`μ ∈ admissible g`, every direction whose complete geodesic has conjugate points
lies in the closed support of `μ`.
-/

noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
open scoped Grassmannian.OrientationLift

namespace Grassmannian.Surfaces

section Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]

/-- Step 2 helper: extract a `Fin 2`-indexed orientation from `TauCeti.Orientable`. -/
private theorem exists_orientation_fin2
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (ho : TauCeti.Orientable 𝓘(ℝ, B) M) :
    Nonempty (Orientation 𝓘(ℝ, B) M (Fin 2)) := by
  have hdim : finrank ℝ B = 2 := Fact.out
  obtain ⟨o⟩ := ho
  rw [← hdim]
  exact o

omit [Fact (finrank ℝ B = 2)] in
/-- Step 3 helper: the orientation double cover of a connected surface is nonempty. -/
private theorem orientationCover_nonempty
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [ConnectedSpace M] :
    Nonempty (OrientationCover 𝓘(ℝ, B) M) := by
  obtain ⟨x, _⟩ := (Grassmannian.OrientationLift.twoSheeted B M).surjective
    (Classical.arbitrary M)
  exact ⟨x⟩

end Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
variable (μ : ProbabilityMeasure (UnitSphere g))

/-- Proof of `Grassmannian.Surfaces.supportInclusion` (`GE-L3.1`). -/
public theorem supportInclusion
    (h : μ ∈ admissible g) :
    {z | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))} ⊆
      (μ : Measure S).support := by
  by_cases ho : TauCeti.Orientable 𝓘(ℝ, B) M
  · obtain ⟨o⟩ := exists_orientation_fin2 (B := B) (M := M) ho
    exact Transport.oriented g o μ h
  · have _ : Nonempty (OrientationCover 𝓘(ℝ, B) M) :=
      orientationCover_nonempty (B := B) (M := M)
    have _ : ConnectedSpace (OrientationCover 𝓘(ℝ, B) M) :=
      Grassmannian.OrientationLift.connected ho
    have hLift := Grassmannian.Surfaces.liftSupport g μ ho h
    have hAdm : (orientationCover g).2.2.2.2.2 μ ∈ admissible (orientationCover g).2.2.1 :=
      ((Grassmannian.Surfaces.orientationDoubleCover g).1 μ h).1
    intro z hz
    obtain ⟨w, rfl⟩ :=
      (Grassmannian.OrientationLift.sphereTwoSheeted g).surjective z
    have hwConj := hLift.1 w hz
    have hwSupp := Transport.oriented (orientationCover g).2.2.1
      (Grassmannian.OrientationLift.canonical B M)
      ((orientationCover g).2.2.2.2.2 μ) hAdm hwConj
    exact hLift.2 ⟨w, hwSupp, rfl⟩

end Grassmannian.Surfaces
