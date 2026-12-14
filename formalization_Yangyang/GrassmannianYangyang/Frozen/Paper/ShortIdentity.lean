module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.CurrentIntersection
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import GrassmannianYangyang.Frozen.Paper.GeodesicCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.ShortIdentity

@[expose] public noncomputable section

open Bundle Classical Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Ordered interior transverse crossing mass of short segments equals `s²` times the
self-intersection of the endpoint current (interface v2: canonical auxiliary hyperbolic disk
covering `(h, o, e, p, hp, deck, boundary, action)` matching `GE-S4-actual`, `GE-S4-lift`,
and `GE-S4-linked`). -/
theorem shortIdentity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (χ : surfaceEuler B M < 0)
    (hg : NoConjugatePoints g) (o : M)
    (ν : FiniteMeasure (UnitSphere g))
    (hr : (ν : Measure (UnitSphere g)).map (reversal g) = (ν : Measure (UnitSphere g)))
    (hi : ∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) =
      (ν : Measure (UnitSphere g)))
    (hm : (ν : Measure (UnitSphere g)).map (baseProjection g) = (area g : Measure M))
    (s : ℝ) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let S : Type _ := UnitSphere g
    let pBase : S → M := baseProjection g
    let Φ : ℝ → S → S := geodesicFlow g
    let dot : S → S → ℝ := fun z w ↦
      if hEq : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0
    let sine : S → S → ℝ := fun z w ↦ Real.sqrt (1 - dot z w ^ 2)
    let Short : ℝ → Prop := fun s ↦ 0 < s ∧ ∃ r : ℝ, r > 3 * s ∧
      ∀ z w : S, pBase z = pBase w → ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r →
        pBase (Φ a z) = pBase (Φ b w) → z = w ∧ a = b
    let hits : ℝ → S → S → Set (ℝ × ℝ) := fun s z w ↦
      {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
        pBase (Φ t.1 z) = pBase (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)}
    let crossing : ℝ≥0∞ :=
      ((ν : Measure S).prod (ν : Measure S)) {q : S × S | (hits s q.1 q.2).Nonempty}
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    Short s →
      ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
        (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
        (∀ x y : UniversalCover o,
          let z : ℂ := (e x).val
          let w : ℂ := (e y).val
          Manifold.riemannianEDist 𝓘(ℝ, B) x y =
            ENNReal.ofReal
              (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
        ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
          (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
          (action : FundamentalGroup M o →* (E ≃ₜ E)),
          (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
            (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
              (e (δ • x)).val) →
          (∀ (δ : FundamentalGroup M o) (z : circle),
            (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
              (boundary δ z).val) →
          (∀ (δ : FundamentalGroup M o) (a b : circle) (q : E),
            q.val = (a.val + b.val, a.val * b.val) →
              (action δ q).val =
                ((boundary δ a).val + (boundary δ b).val,
                  (boundary δ a).val * (boundary δ b).val)) →
          ∀ (α : (geodesicCurrents action).1), (endpointCurrent g p hp).2.2 ν α.val →
            ∀ D : {U : Set (E × E) // MeasurableSet U ∧ U ⊆ (currentIntersection action).1 ∧
              ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ U ∧
                ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)},
              crossing = ENNReal.ofReal (s ^ 2) * (currentIntersection action).2 D α α :=
  Provider.shortIdentity g h χ hg o ν hr hi hm s

end GrassmannianYangyang
