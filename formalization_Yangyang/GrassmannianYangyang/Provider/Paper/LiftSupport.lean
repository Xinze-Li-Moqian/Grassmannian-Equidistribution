module

public import GrassmannianYangyang.Frozen.Paper.OrientationCover
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
import GrassmannianYangyang.Frozen.Paper.OrientationDoubleCover
import GrassmannianYangyang.Frozen.Paper.ConjugateDirectionIffNegativeIndex
import TauCeti.MeasureTheory.Measure.Support

/-!
# Support descent on the orientation double cover (`GE-S3-cover`)

For a nonorientable closed connected smooth surface `(M, g)` and an admissible
probability `μ`, we verify the covering hypotheses on the orientation double
cover `Mc`, transport the scalar normal index along lifted geodesics by local
isometry, lift conjugate directions via `GE-S2-segment`, and push closed
support downstairs via `GE-L2.2`.
-/

@[expose] public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution

section Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] in
/-- Step 1 helper: surjectivity of the two-sheeted orientation projection makes the
orientation cover nonempty whenever `M` is connected. -/
private theorem orientationCover_nonempty :
    Nonempty (OrientationCover 𝓘(ℝ, B) M) := by
  obtain ⟨x, _⟩ := (OrientationLift.twoSheeted B M).surjective (Classical.arbitrary M)
  exact ⟨x⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Step 2 helper: the local isometry `OrientationLift.projection` intertwines the
lifted and base unit-sphere geodesic flows. -/
private theorem sphereProjection_geodesicFlow (g : SmoothMetric B M) (t : ℝ)
    (z : UnitSphere (OrientationLift.metric g)) :
    OrientationLift.sphereProjection g (geodesicFlow (OrientationLift.metric g) t z) =
      geodesicFlow g t (OrientationLift.sphereProjection g z) := by
  let _ : RiemannianBundle (fun x : OrientationCover 𝓘(ℝ, B) M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(OrientationLift.metric g).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  exact UnitTangent.directionMap_flow (OrientationLift.projection_isometry g) t z

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Step 2: local isometry preserves scalar curvature and intertwines the geodesic flow,
so the scalar normal index agrees identically on lifted and projected orbits. -/
private theorem normalIndex_lift (g : SmoothMetric B M)
    (z : UnitSphere (OrientationLift.metric g)) (b : ℝ → ℝ) :
    normalIndex (OrientationLift.metric g) z b =
      normalIndex g (OrientationLift.sphereProjection g z) b := by
  have hsc (x : OrientationCover 𝓘(ℝ, B) M) :
      (OrientationLift.metric g).scalarCurvature x =
        g.scalarCurvature (OrientationLift.projection B M x) :=
    g.scalarCurvature_pullback_of_isInvertible OrientationCover.contMDiff_proj
      (OrientationLift.invertible B M) x
  unfold normalIndex
  apply integral_congr_ae
  filter_upwards with t
  rw [← sphereProjection_geodesicFlow g t z, hsc]
  rfl

/-- Step 4 helper: if a continuous map `p` pushes a probability measure `ν` forward to `μ`,
then `p '' supp ν ⊆ supp μ`. -/
private theorem support_image_subset_of_map_eq {X Y : Type*}
    [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    {p : C(X, Y)} {ν : ProbabilityMeasure X} {μ : ProbabilityMeasure Y}
    (hmap : ν.map p = μ) :
    p '' (ν : Measure X).support ⊆ (μ : Measure Y).support := by
  rintro _ ⟨z, hz, rfl⟩
  rw [Measure.mem_support_iff] at hz ⊢
  intro hnot
  obtain ⟨t, ht_nhds, ht_zero⟩ := Filter.eventually_smallSets.mp hnot
  obtain ⟨U, hUt, hU_open, hpzU⟩ := mem_nhds_iff.mp ht_nhds
  have hμU : (μ : Measure Y) U = 0 := le_antisymm (not_lt.mp (ht_zero U hUt)) zero_le
  have hmeas_eq : (μ : Measure Y) = (ν : Measure X).map p := by
    rw [← hmap]
    exact ProbabilityMeasure.toMeasure_map ν
  have hν_pre : (ν : Measure X) (p ⁻¹' U) = 0 := by
    rw [← Measure.map_apply p.continuous.measurable hU_open.measurableSet, ← hmeas_eq]
    exact hμU
  have hpre_nhds : p ⁻¹' U ∈ 𝓝 z := (hU_open.preimage p.continuous).mem_nhds hpzU
  exact hz (Filter.eventually_smallSets.mpr ⟨p ⁻¹' U, hpre_nhds, fun u hu ↦
    not_lt.mpr (le_trans (measure_mono hu) hν_pre.le)⟩)

end Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
variable (μ : ProbabilityMeasure (UnitSphere g))

/-- GE-S3-cover. The prescribed orientation lift. -/
theorem liftSupport
    (hn : ¬ TauCeti.Orientable 𝓘(ℝ,B) M) (h : μ ∈ admissible g) :
    let a := orientationCover g
    let k := a.2.2.1
    let p := a.2.2.2.1
    (∀ z : UnitSphere k, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (p z))) →
      HasConjugatePoints k (fun t ↦ baseProjection k (geodesicFlow k t z))) ∧
    p '' (a.2.2.2.2.2 μ : Measure (UnitSphere k)).support ⊆ (μ : Measure S).support := by
  have _ : Nonempty (OrientationCover 𝓘(ℝ, B) M) := orientationCover_nonempty (B := B) (M := M)
  have _ : ConnectedSpace (OrientationCover 𝓘(ℝ, B) M) := OrientationLift.connected hn
  refine ⟨fun z hz ↦ ?_, ?_⟩
  · obtain ⟨b, hb_smooth, hb_supp, hb_neg⟩ :=
      (GrassmannianYangyang.conjugateDirection_iff_negativeIndex g
        (OrientationLift.sphereProjection g z)).mp hz
    rw [← normalIndex_lift g z b] at hb_neg
    exact (GrassmannianYangyang.conjugateDirection_iff_negativeIndex
      (OrientationLift.metric g) z).mpr ⟨b, hb_smooth, hb_supp, hb_neg⟩
  · have hmap := ((GrassmannianYangyang.orientationDoubleCover g).1 μ h).2.2
    exact support_image_subset_of_map_eq hmap

end GrassmannianYangyang.Provider
