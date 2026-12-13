module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation
import GrassmannianYangyang.Provider.Paper.JacobiCotangentTransport

@[expose] public noncomputable section

open Bundle GrassmannianEquidistribution.Surface Set
open scoped ContDiff Manifold

namespace GrassmannianYangyang

universe u v

/-- Lemma 2.5 in smooth oriented angular charts, including evaluation of
the transported negative differential of a real local first integral. -/
theorem jacobiCotangentTransport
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
      let pairing (ξ : (B × ℝ) →L[ℝ] ℝ) (t : ℝ) (v : B × ℝ) : ℝ :=
        let a := d t
        ξ (fderiv ℝ (fun y ↦ c.chart e (geodesicFlow g (-t) ((a.chart e).symm y)))
          (a.chart e (orbit t)) v)
      let j (ξ : (B × ℝ) →L[ℝ] ℝ) : ℝ → ℝ := fun t ↦ pairing ξ t (0, 1)
      (∀ (ξ : (B × ℝ) →L[ℝ] ℝ),
        (∀ (t : ℝ), HasDerivAt (j ξ)
          (-pairing ξ t ((d t).H e ((d t).chart e (orbit t)))) t) ∧
        ContDiff ℝ 2 (j ξ) ∧
        (∀ (t : ℝ), deriv (deriv (j ξ)) t =
          -gaussianCurvature 𝓘(ℝ, B) (orbit t).val.proj * j ξ t) ∧
        (ξ ≠ 0 → ξ (c.X e (c.chart e z)) = 0 →
          ∀ (t : ℝ), j ξ t = 0 → deriv (j ξ) t ≠ 0)) ∧
      (∀ (U : Set (UnitSphere g)) (h : UnitSphere g → ℝ),
        IsOpen U → (∀ (t : ℝ), orbit t ∈ U) →
        (∀ (q : UnitSphere g) (a : AngularFrame o ∞), q ∈ U → q ∈ a.source →
          let y := a.chart e q
          let hLocal := h ∘ (a.chart e).symm
          ContDiffAt ℝ ∞ hLocal y ∧ fderiv ℝ hLocal y (a.X e y) = 0) →
        let ξ := -fderiv ℝ (h ∘ (c.chart e).symm) (c.chart e z)
        ∀ (t : ℝ), j ξ t =
          -fderiv ℝ (h ∘ ((d t).chart e).symm) ((d t).chart e (orbit t)) (0, 1)) :=
  Provider.jacobiCotangentTransport g z

end GrassmannianYangyang
