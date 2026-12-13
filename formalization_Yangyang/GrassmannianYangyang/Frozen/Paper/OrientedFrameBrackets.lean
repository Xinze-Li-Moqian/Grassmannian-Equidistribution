module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation
public import GrassmannianYangyang.Provider.Paper.OrientedFrameBrackets

@[expose] public noncomputable section

open Bundle Set TauCeti.Manifold VectorField
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- The global oriented frame on the unit tangent bundle, expressed in a
covering smooth angular atlas. The vertical field is the positive angular
coordinate vector. The representatives agree under every chart transition. -/
theorem orientedFrameBrackets
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] (g : SmoothMetric B M) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let V : B × ℝ → B × ℝ := fun _ ↦ (0, 1)
    ∀ (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)),
      (∀ (z : UnitSphere g),
        ∃ (c : GrassmannianEquidistribution.Surface.AngularFrame o ∞), z ∈ c.source) ∧
      (∀ (c : GrassmannianEquidistribution.Surface.AngularFrame o ∞) (z : UnitSphere g),
        z ∈ c.source →
        let w := c.chart e z
        let X := c.X e
        let H := c.H e
        HasDerivAt (fun t : ℝ ↦ c.chart e (geodesicFlow g t z)) (X w) 0 ∧
        LinearIndependent ℝ ![X w, H w, V w] ∧
        Submodule.span ℝ ({X w, H w, V w} : Set (B × ℝ)) = ⊤ ∧
        lieBracket ℝ V X w = H w ∧
        lieBracket ℝ X H w =
          GrassmannianEquidistribution.Surface.gaussianCurvature 𝓘(ℝ, B) z.val.proj • V w ∧
        lieBracket ℝ H V w = X w) ∧
      (∀ (c d : GrassmannianEquidistribution.Surface.AngularFrame o ∞) (w : B × ℝ),
        let transition := (c.chart e).symm.trans (d.chart e)
        w ∈ transition.source →
        fderiv ℝ transition w (c.X e w) = d.X e (transition w) ∧
        fderiv ℝ transition w (c.H e w) = d.H e (transition w) ∧
        fderiv ℝ transition w (V w) = V (transition w)) := Provider.orientedFrameBrackets g

end GrassmannianYangyang
