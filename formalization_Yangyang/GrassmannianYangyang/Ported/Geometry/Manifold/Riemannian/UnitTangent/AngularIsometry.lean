-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularIsometry.lean (last changed 7f9e95840, sha256 464ab489436faf8f46c83a07719ec698023067f49e66c4d0610517cf2f49311b).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.LocalIsometry
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.AngularLaw

/-! # Angular probability is natural under local isometries of surfaces -/

@[expose] public noncomputable section

open MeasureTheory Module

open Bundle Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution.UnitTangent

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  {N : Type*} [TopologicalSpace N] [ChartedSpace B N]

local notation "IB" => 𝓘(ℝ, B)
variable [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [RiemannianBundle (fun y : N ↦ TangentSpace 𝓘(ℝ, B) y)]
  [IsManifold 𝓘(ℝ, B) ∞ M] [IsManifold 𝓘(ℝ, B) ∞ N]
  {p : M → N} (hp : IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) p)

local notation "SM" => UnitTangent IB M
local notation "SN" => UnitTangent IB N

variable [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) N)] [BorelSpace (UnitTangent 𝓘(ℝ, B) N)]

theorem directionMap_angular (x : M) :
    (angularLaw (I := IB) x).map (directionMap hp) = angularLaw (I := IB) (p x) := by
  obtain ⟨e, he⟩ := hp.exists_linearIsometryEquiv_eq_mfderiv x
  let E : OrthonormalFrameBundle ℝ B (fun z : M ↦ TangentSpace IB z) ℂ :=
    ⟨x,frameAtPoint x⟩
  let F : OrthonormalFrameBundle ℝ B (fun z : N ↦ TangentSpace IB z) ℂ :=
    ⟨p x,(frameAtPoint (I := IB) x).trans e⟩
  have hf : directionMap hp ∘ framedDirection E = framedDirection F := by
    funext θ
    exact Subtype.ext (TotalSpace.ext rfl (heq_of_eq
      (he (frameAtPoint (I := IB) x (angularVector θ))).symm))
  rw [show angularLaw (I := IB) (p x) = framedLaw F from angularLaw_eq F]
  apply ProbabilityMeasure.toMeasure_injective
  change Measure.map (directionMap hp) (Measure.map (framedDirection E)
    AddCircle.haarAddCircle) = Measure.map (framedDirection F) AddCircle.haarAddCircle
  rw [Measure.map_map (directionMap hp).continuous.measurable
    (continuous_framedDirection_at E).measurable, hf]

end GrassmannianEquidistribution.UnitTangent
