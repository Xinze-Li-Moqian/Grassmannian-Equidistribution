module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
import GrassmannianYangyang.Frozen.Paper.PositiveJacobi
import GrassmannianYangyang.Frozen.Paper.LiftSupport
import GrassmannianYangyang.Frozen.Paper.Regular
import GrassmannianYangyang.Frozen.Paper.PositiveJacobiSolutions
import GrassmannianYangyang.Frozen.Paper.OrientationDoubleCover

/-!
# Lemma 3.1: Support on conjugate directions (`GE-L3.1`)

Provides `GrassmannianYangyang.Provider.supportInclusion`: for every smooth
metric `g` on a closed connected surface `M` and every admissible probability
`μ ∈ admissible g`, every direction whose complete geodesic has conjugate points
lies in the closed support of `μ`.
-/

noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Provider

section Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]

/-- Steps 1–2: oriented support inclusion on an arbitrary closed connected surface. -/
private theorem supportInclusion_oriented
    {N : Type*} [TopologicalSpace N] [ChartedSpace B N]
    [IsManifold 𝓘(ℝ, B) ∞ N] [CompactSpace N] [T2Space N] [SecondCountableTopology N]
    [MeasurableSpace N] [BorelSpace N] [ConnectedSpace N]
    (k : SmoothMetric B N) (o : Orientation 𝓘(ℝ, B) N (Fin 2))
    (ν : ProbabilityMeasure (UnitSphere k)) (hν : ν ∈ admissible k) :
    {z | HasConjugatePoints k (fun t ↦ baseProjection k (geodesicFlow k t z))} ⊆
      (ν : Measure (UnitSphere k)).support := by
  intro z hz
  by_contra hs
  obtain ⟨W, F, hW, hOrb, _, hRec, _⟩ := GrassmannianYangyang.regular k o ν hν z hz hs
  obtain ⟨hSmooth, hProp⟩ :=
    GrassmannianYangyang.positiveJacobi k o ν F hν z hz hs W hW hOrb hRec
  exact (GrassmannianYangyang.positiveJacobiSolutions k z _
    (hSmooth.of_le (by norm_num : (2 : WithTop ℕ∞) ≤ ∞))
    (fun t ↦ lt_of_lt_of_le (by norm_num) (hProp t).1)
    (fun t ↦ by linarith [(hProp t).2])).2 hz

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
  obtain ⟨x, _⟩ := (GrassmannianEquidistribution.OrientationLift.twoSheeted B M).surjective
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

/-- Provider proof for `GrassmannianYangyang.supportInclusion` (`GE-L3.1`). -/
public theorem supportInclusion
    (h : μ ∈ admissible g) :
    {z | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))} ⊆
      (μ : Measure S).support := by
  by_cases ho : TauCeti.Orientable 𝓘(ℝ, B) M
  · obtain ⟨o⟩ := exists_orientation_fin2 (B := B) (M := M) ho
    exact supportInclusion_oriented g o μ h
  · have _ : Nonempty (OrientationCover 𝓘(ℝ, B) M) :=
      orientationCover_nonempty (B := B) (M := M)
    have _ : ConnectedSpace (OrientationCover 𝓘(ℝ, B) M) :=
      GrassmannianEquidistribution.OrientationLift.connected ho
    have hLift := GrassmannianYangyang.liftSupport g μ ho h
    have hAdm : (orientationCover g).2.2.2.2.2 μ ∈ admissible (orientationCover g).2.2.1 :=
      ((GrassmannianYangyang.orientationDoubleCover g).1 μ h).1
    intro z hz
    obtain ⟨w, rfl⟩ :=
      (GrassmannianEquidistribution.OrientationLift.sphereTwoSheeted g).surjective z
    have hwConj := hLift.1 w hz
    have hwSupp := supportInclusion_oriented (orientationCover g).2.2.1
      (GrassmannianEquidistribution.OrientationLift.canonical B M)
      ((orientationCover g).2.2.2.2.2 μ) hAdm hwConj
    exact hLift.2 ⟨w, hwSupp, rfl⟩

end GrassmannianYangyang.Provider
