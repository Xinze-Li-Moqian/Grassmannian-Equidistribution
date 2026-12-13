module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation
public import GrassmannianYangyang.Provider.Paper.CovectorTransport

@[expose] public noncomputable section

open Bundle GrassmannianEquidistribution.Surface VectorField
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Covector pairing along the actual complete geodesic flow. The initial
covector is expressed in a chart at the starting direction. The target
charts may vary with time, and each local differentiation uses a fixed
chart at the time in question. -/
theorem covectorTransport
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) (z : UnitSphere g) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let orbit : ℝ → UnitSphere g := fun t ↦ geodesicFlow g t z
    ∀ (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
      (c : AngularFrame o ∞) (d : ℝ → AngularFrame o ∞),
      z ∈ c.source → (∀ (t : ℝ), orbit t ∈ (d t).source) →
      ∀ (ξ : (B × ℝ) →L[ℝ] ℝ),
        let pairing (a : AngularFrame o ∞) (t : ℝ) (v : B × ℝ) : ℝ :=
          ξ (fderiv ℝ (fun y ↦ c.chart e (geodesicFlow g (-t) ((a.chart e).symm y)))
            (a.chart e (orbit t)) v)
        let j : ℝ → ℝ := fun t ↦ pairing (d t) t (0, 1)
        (∀ (t : ℝ) (W : B × ℝ → B × ℝ),
          let a := d t
          let y := a.chart e (orbit t)
          ContDiffAt ℝ ∞ W y →
          HasDerivAt (fun s ↦ pairing a s (W (a.chart e (orbit s))))
            (pairing a t (lieBracket ℝ (a.X e) W y)) t) ∧
        (∀ (t : ℝ), HasDerivAt j
          (-pairing (d t) t ((d t).H e ((d t).chart e (orbit t)))) t) ∧
        ContDiff ℝ 2 j ∧
        (∀ (t : ℝ), deriv (deriv j) t = -gaussianCurvature 𝓘(ℝ, B) (orbit t).val.proj * j t) ∧
        (ξ ≠ 0 → ξ (c.X e (c.chart e z)) = 0 →
          ∀ (t : ℝ), j t = 0 → deriv j t ≠ 0) := Provider.covectorTransport g z

end GrassmannianYangyang
