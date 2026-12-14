-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/ChangeAtlas.lean (last changed 7f9e95840, sha256 1162ac28e055272ebeb160322ab05553123e8bceedb1f4f64a5cf09406197234).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.SmoothMetric
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.LocalIsometry
public import TauCeti.Geometry.Manifold.Riemannian.Pullback.Topology
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Pullback

/-! # The sphere bundle under a change of smooth model -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Module TopologicalSpace MeasureTheory
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace GrassmannianEquidistribution.ChangeAtlas

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M N : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ,B) ∞ M] [TopologicalSpace N] [ChartedSpace B N]
  [IsManifold 𝓘(ℝ,B) ∞ N]

local notation "IB" => 𝓘(ℝ,B)
open SmoothMetric UnitTangent
variable (Φ : M ≃ₘ^∞⟮𝓘(ℝ,B), 𝓘(ℝ,B)⟯ N) (h : SmoothMetric B N)

local notation "g" => (@id (SmoothMetric B M) (Φ.pullbackMetricHomeomorph ⊤ h))

theorem isometry :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(g).toRiemannianMetric⟩
    letI : RiemannianBundle (fun y : N ↦ TangentSpace IB y) := ⟨h.toRiemannianMetric⟩
    IsLocalRiemannianIsometry IB IB Φ := by
  have hs : ContMDiff IB IB (∞ + 1) Φ := Φ.contMDiff.of_le (by simp)
  have hi (x : M) := Φ.isInvertible_mfderiv (x := x) (by simp)
  rw [Diffeomorph.pullbackMetricHomeomorph_apply ⊤ Φ h hs (fun x ↦ (hi x).injective)]
  exact h.isLocalRiemannianIsometry_pullback_of_isInvertible hs hi

def directions : C((g).Sphere, h.Sphere) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(g).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun y : N ↦ TangentSpace IB y) := ⟨h.toRiemannianMetric⟩
  exact directionMap (isometry Φ h)

local notation "F" => directions Φ h

theorem bijective : Function.Bijective F := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(g).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun y : N ↦ TangentSpace IB y) := ⟨h.toRiemannianMetric⟩
  refine ⟨?_,directionMap_surjective (isometry Φ h) Φ.surjective⟩
  intro z w he
  exact directionMap_inj_fiber (isometry Φ h) (Φ.injective (congrArg h.base he)) he

theorem reverse (z : (g).Sphere) : F ((g).reverse z) = h.reverse (F z) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(g).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun y : N ↦ TangentSpace IB y) := ⟨h.toRiemannianMetric⟩
  exact directionMap_reverse (isometry Φ h) z

variable [CompactSpace M] [T2Space M] [CompactSpace N] [T2Space N]

theorem flow (t : ℝ) (z : (g).Sphere) : F ((g).flow t z) = h.flow t (F z) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨(g).toRiemannianMetric⟩
  let _ : RiemannianBundle (fun y : N ↦ TangentSpace IB y) := ⟨h.toRiemannianMetric⟩
  exact directionMap_flow (isometry Φ h) t z

end GrassmannianEquidistribution.ChangeAtlas
