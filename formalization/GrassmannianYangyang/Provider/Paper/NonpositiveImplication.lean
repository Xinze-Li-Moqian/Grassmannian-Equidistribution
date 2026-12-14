module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.ProjectedEquidistributed
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.LineProjection
public import GrassmannianYangyang.Frozen.Geometry.TangentLines
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
public import GrassmannianYangyang.Frozen.Geometry.AreaProbability
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Frozen.Paper.ExternalHan
import GrassmannianYangyang.Frozen.Paper.ExternalRHW
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import GrassmannianYangyang.Frozen.Paper.OrientationDoubleCover
import GrassmannianYangyang.Frozen.Paper.ProjectUnique
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Covering

/-!
# Equidistribution in nonpositive curvature

The cited ergodicity and rigidity results identify the admissible law on an
oriented surface. The orientation cover transfers uniqueness to the
nonorientable case, and the sequence projection lemma gives the line limit.
-/

public noncomputable section

open Bundle MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution.OrientationLift

section Euler

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M

/-- The orientation cover doubles the Euler characteristic, allowing different model and
surface universes by lifting the target of the two-sheeted map. -/
private theorem nonpositive_orientationCover_euler :
    surfaceEuler B Mc = 2 * surfaceEuler B M := by
  let : CompactSpace Mc := (OrientationCover.isProperMap_proj IB M).compactSpace
  let : FiniteCWType M := FiniteCWType.of_isManifold (I := IB) M
  let : FiniteCWType Mc := FiniteCWType.of_isManifold (I := IB) Mc
  let p : Mc → ULift M := fun x ↦ ⟨projection B M x⟩
  let q := quotient B M
  have hp : IsCoveringMap p := by
    refine Homeomorph.ulift.symm.isCoveringMap.comp q.isCoveringMap ?_
    intro y
    exact Set.Finite.preimage Homeomorph.ulift.symm.injective.injOn (Set.finite_singleton y)
  have hfibre (y : ULift M) : p ⁻¹' {y} = projection B M ⁻¹' {y.down} := by
    ext x
    simp [p, ULift.ext_iff]
  have hfin (y : ULift M) : Finite (p ⁻¹' {y}) := by
    rw [hfibre]
    exact q.finite_fiber y.down
  have hcard (y : ULift M) : Nat.card (p ⁻¹' {y}) = 2 := by
    rw [hfibre, q.natCard_fiber y.down, Nat.card_eq_fintype_card, Fintype.card_units_int]
  change eulerChar Mc = 2 * eulerChar M
  calc
    eulerChar Mc = 2 * eulerChar (ULift M) := eulerChar_eq_mul_of_isCoveringMap hp hfin hcard
    _ = 2 * eulerChar M := by rw [eulerChar_ulift]

end Euler

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M

/-- On an oriented surface, the ergodic Liouville probability is the only admissible law. -/
private theorem nonpositive_unique_oriented
    (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (h : surfaceEuler B M < 0) (hk : ∀ x : M, g.scalarCurvature x ≤ 0) :
    admissible g = {liouville g} := by
  ext μ
  rw [mem_singleton_iff]
  constructor
  · intro hμ
    exact externalHan g o (externalRHW g h hk) μ hμ.flowInvariant hμ.areaProjection
  · rintro rfl
    exact liouvilleMemAdmissible g

/-- For a nonpositive metric with negative Euler characteristic, admissible uniqueness
gives the tangent-line limit of every base-equidistributed sequence. -/
theorem nonpositiveImplication
    (h : surfaceEuler B M < 0) (hk : ∀ x : M, g.scalarCurvature x ≤ 0) :
    admissible g = {liouville g} ∧ (∀ a : ℕ → MarkedOrbit g,
  ProjectedEquidistributed a (baseProjection g) (areaProbability g) →
  ProjectedEquidistributed a (lineProjection g) (lineProbability g)) := by
  have hu : admissible g = {liouville g} := by
    by_cases ho : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2))
    · obtain ⟨o⟩ := ho
      exact nonpositive_unique_oriented g o h hk
    · have hno : ¬ Orientable IB M := fun horient ↦ ho (by
        rw [← Fact.out (p := finrank ℝ B = 2)]
        exact horient.nonempty_orientation)
      have : ConnectedSpace Mc := connected hno
      have : CompactSpace Mc := (OrientationCover.isProperMap_proj IB M).compactSpace
      have : SecondCountableTopology Mc := secondCountable B M
      let : MeasurableSpace Mc := borel Mc
      let : BorelSpace Mc := ⟨rfl⟩
      have hχ : surfaceEuler B Mc < 0 := by
        rw [nonpositive_orientationCover_euler]
        omega
      have hcurvature (x : Mc) :
          (metric g).scalarCurvature x = g.scalarCurvature (projection B M x) :=
        g.scalarCurvature_pullback_of_isInvertible OrientationCover.contMDiff_proj
          (invertible B M) x
      have hk_cover (x : Mc) : (metric g).scalarCurvature x ≤ 0 := by
        rw [hcurvature]
        exact hk (projection B M x)
      exact (orientationDoubleCover g).2.2.2.2
        (nonpositive_unique_oriented (metric g) (canonical B M) hχ hk_cover)
  exact ⟨hu, fun a ha ↦ (projectUnique g hu a ha).2⟩

end GrassmannianYangyang.Provider
