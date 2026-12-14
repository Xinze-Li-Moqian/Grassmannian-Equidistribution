-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/AnalyticMetric.lean (last changed 7f9e95840, sha256 69102fc1e3e2dbe005e5cda7b28573298edbe8f3cfbd3526efd20a01cd9f5340).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.OrientationLift

/-! # Analytic regularity of smooth metrics and their orientation lifts -/

@[expose] public noncomputable section

open Bundle Set TauCeti Module Filter
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M
open OrientationLift

namespace SmoothMetric

/-- Analyticity in the specified analytic atlas, with no choice of local frame. -/
def IsAnalytic (g : SmoothMetric B M) : Prop :=
  ContMDiff IB ((IB).prod 𝓘(ℝ,B →L[ℝ] B →L[ℝ] ℝ)) ω
    (fun x ↦ TotalSpace.mk' (B →L[ℝ] B →L[ℝ] ℝ) x (g.inner x))

variable {g : SmoothMetric B M}

omit [FiniteDimensional ℝ B] in
theorem IsAnalytic.bundle (h : g.IsAnalytic) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  exact ⟨g.inner,h,fun _ _ _ ↦ rfl⟩

theorem IsAnalytic.lift (h : g.IsAnalytic) : (metric g).IsAnalytic := by
  let a : ContMDiffRiemannianMetric IB ω B (fun x : M ↦ TangentSpace IB x) :=
    ⟨g.inner,g.symm,g.pos,g.isVonNBounded,h⟩
  let u := a.pullback (projection B M) TauCeti.Manifold.OrientationCover.contMDiff_proj
    (fun x ↦ (invertible B M x).injective)
  have he : u.inner = (metric g).inner := by
    ext x v w
    have hi := fun x ↦ (invertible B M x).injective
    exact (a.pullback_inner (projection B M)
      TauCeti.Manifold.OrientationCover.contMDiff_proj hi x v w).trans
      (g.pullback_inner (projection B M)
        TauCeti.Manifold.OrientationCover.contMDiff_proj hi x v w).symm
  unfold IsAnalytic
  rw [← he]
  exact u.contMDiff

end SmoothMetric
end GrassmannianEquidistribution

