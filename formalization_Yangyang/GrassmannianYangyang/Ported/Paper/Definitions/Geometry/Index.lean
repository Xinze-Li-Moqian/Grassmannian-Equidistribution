-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Index.lean (last changed 7f9e95840, sha256 131aa14006ebe3e0792f3a4eaecc565ecc7f3fa114dbd8d74e8f82ed2f827685).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.Geodesic
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Intrinsic

/-!
# The compact variation and the two-zero condition of `lem:index-criterion`

The parameter line is not divided by a period, even for a closed orbit.
In dimension two the scalar curvature is twice the Gaussian curvature.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open MeasureTheory ContMDiffRiemannianMetric

variable [CompactSpace M] [T2Space M] (g : SmoothMetric B M)

/-- Normal index form evaluated on the diagonal, in `eq:index`. -/
def normalIndex (z : g.Sphere) (b : ℝ → ℝ) : ℝ :=
  ∫ t : ℝ, (deriv b t) ^ 2 - g.scalarCurvature (g.base (g.flow t z)) / 2 * b t ^ 2

def negativeIndex (z : g.Sphere) : Prop :=
  ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧ g.normalIndex z b < 0

def conjugateDirection (z : g.Sphere) : Prop :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  HasConjugatePoints IB (fun t ↦ g.base (g.flow t z))

theorem noConjugatePoints_iff : g.noConjugatePoints ↔ ∀ z : g.Sphere, ¬g.conjugateDirection z :=
  Iff.rfl

theorem negativeIndex_iff (z : g.Sphere) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    g.negativeIndex z ↔ ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧
      (∫ t : ℝ, (deriv b t) ^ 2 -
        Surface.gaussianCurvature IB (g.flow t z).val.proj * b t ^ 2) < 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  simp only [negativeIndex, normalIndex, Surface.gaussianCurvature, scalarCurvature_def]
  rfl

end GrassmannianEquidistribution.SmoothMetric
