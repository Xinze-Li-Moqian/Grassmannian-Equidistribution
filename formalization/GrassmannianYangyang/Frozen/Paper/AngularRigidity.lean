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
public import GrassmannianYangyang.Frozen.Paper.LiouvilleCurrent
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.Probability.Kernel.Basic
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.AngularRigidity

@[expose] public noncomputable section

open Bundle Classical Filter MeasureTheory Module ProbabilityTheory Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

universe u v

/-- Proposition 4.3 (`prop:angular`, `eq:angular-bound`): for a metric `g` without conjugate
points on a closed surface with `χ(M) < 0` and any finite flow- and reversal-invariant measure
`ν` on `S_g M` projecting to `dA_g`, the self-intersection of its endpoint current is bounded
above by the angular energy of any conditional probability disintegration over `dA_g`, which in
turn is at most `(2 / π) A_g`; equality of the endpoint current with the Liouville current
forces `ν` to equal the unnormalized Liouville measure. -/
theorem angularRigidity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g h : SmoothMetric B M) (χ : surfaceEuler B M < 0)
    (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    let S : Type _ := UnitSphere g
    let pBase : S → M := baseProjection g
    let A₀ : Measure M := (area g : Measure M)
    let dot : S → S → ℝ := fun z w ↦
      if hEq : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (hEq.symm ▸ w.val.snd) else 0
    let sine : S → S → ℝ := fun z w ↦ Real.sqrt (1 - dot z w ^ 2)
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
        ∀ (D : {U : Set (E × E) // MeasurableSet U ∧ U ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ U ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (ν : FiniteMeasure S),
          (ν : Measure S).map (reversal g) = (ν : Measure S) →
          (∀ t : ℝ, (ν : Measure S).map (geodesicFlow g t) = (ν : Measure S)) →
          (ν : Measure S).map pBase = A₀ →
          ∀ (α : (geodesicCurrents action).1), (endpointCurrent g p hp).2.2 ν α.val →
            (∀ (κ : Kernel M S), IsMarkovKernel κ → A₀.bind κ = (ν : Measure S) →
              (∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, pBase z = x) →
              let J : ℝ := ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂A₀
              (currentIntersection action).2 D α α ≤ ENNReal.ofReal J ∧
                J ≤ 2 / Real.pi * ((area g).mass : ℝ)) ∧
            (liouvilleCurrent g p hp α.val → ν = unnormalizedLiouville g) :=
  Provider.angularRigidity g h χ hg o

end GrassmannianYangyang
