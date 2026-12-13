module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent
import TauCeti.Topology.VectorBundle.DiscSphere

/-!
# Compactness of the unit tangent bundle
-/

public section

open Bundle
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution.UnitTangent

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ B H)
  (M : Type*) [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I 1 B (fun x : M ↦ TangentSpace I x)]
  [CompactSpace M]

theorem compactSpace : CompactSpace (UnitTangent I M) :=
  letI := IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle (IB := I) (n := 1)
    (F := B) (V := fun x : M ↦ TangentSpace I x)
  isCompact_iff_compactSpace.mp
    (TauCeti.isCompact_setOf_norm_eq_bundle (F := B) (V := fun x : M ↦ TangentSpace I x)
      (r := fun _ ↦ 1) continuous_const)

end GrassmannianEquidistribution.UnitTangent
