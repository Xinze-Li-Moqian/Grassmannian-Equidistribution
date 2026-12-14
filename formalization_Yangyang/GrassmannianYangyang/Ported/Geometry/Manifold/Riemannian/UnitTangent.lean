-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent.lean (last changed 7f9e95840c, sha256 6d26457af2044e4edb1c564c025c790ac8de4d6334bd3ec86f74a2e6f3aaad97).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Geometry.Manifold.IntegralCurve.GlobalFlow
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Compact

/-!
# The geodesic flow on the actual unit tangent bundle

Restrict the complete flow of the geodesic spray. Smoothness in the
ambient tangent bundle will give smoothness in angular coordinates
without any extension of a vector field off the unit sphere.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]

variable (I M) in
/-- The unit sphere subspace of the tangent bundle for the given metric. -/
abbrev UnitTangent := {z : TangentBundle I M // ‖z.snd‖ = 1}

variable [FiniteDimensional ℝ B] [I.Boundaryless] [IsManifold I ∞ M]
  [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]
  [T2Space M] [CompactSpace M]

namespace UnitTangent

theorem complete_spray : IsCompleteVectorField (geodesicSpray I M) := by
  refine isCompleteVectorField_iff_maximalIntegralCurveInterval.mpr ?_
  rintro ⟨p,v⟩
  exact (maximalIntegralCurveInterval_geodesicSpray p v).trans
    ((isGeodesicallyCompleteAt_of_compactSpace (I := I) p).geodesicInterval_eq_univ v)

variable (I M) in
/-- Geodesic flow with arbitrary initial speed. -/
def sprayFlow : Flow ℝ (TangentBundle I M) :=
  globalFlow (geodesicSpray I M) contMDiff_one_geodesicSpray complete_spray

theorem smooth_sprayFlow : ContMDiff (𝓘(ℝ).prod I.tangent) I.tangent ∞
    (fun p : ℝ × TangentBundle I M ↦ sprayFlow I M p.1 p.2) :=
  contMDiff_globalFlow_uncurry complete_spray (n := ⊤) (by simp)
    contMDiff_infty_geodesicSpray

theorem sprayFlow_eq (t : ℝ) (z : TangentBundle I M) :
    sprayFlow I M t z =
      TotalSpace.mk' B (maximalGeodesic I M z.proj z.snd t)
        (curveVelocity I (maximalGeodesic I M z.proj z.snd) t) := by
  have hi := (isGeodesicallyCompleteAt_of_compactSpace (I := I) z.proj).geodesicInterval_eq_univ
    z.snd
  have h := maximalIntegralCurve_geodesicSpray (t := t) (hi.symm ▸ mem_univ _ :
    t ∈ geodesicInterval I M z.proj z.snd)
  rw [hi, curveVelocityWithin_univ] at h
  rw [sprayFlow, globalFlow_apply]
  exact h

theorem invariant : IsInvariant (sprayFlow I M) {z : TangentBundle I M | ‖z.snd‖ = 1} := by
  intro t z hz
  change ‖(sprayFlow I M t z).snd‖ = 1
  rw [sprayFlow_eq]
  have hi := (isGeodesicallyCompleteAt_of_compactSpace (I := I) z.proj).geodesicInterval_eq_univ
    z.snd
  exact (norm_curveVelocity_maximalGeodesic (t := t)
    (hi.symm ▸ mem_univ _ : t ∈ geodesicInterval I M z.proj z.snd)).trans hz

variable (I M) in
/-- Unit-speed geodesic flow, with its original time parametrization. -/
def flow : Flow ℝ (UnitTangent I M) :=
  (sprayFlow I M).restrict invariant

theorem flow_val (t : ℝ) (z : UnitTangent I M) :
    (flow I M t z).val = sprayFlow I M t z.val := rfl

theorem velocity_lift (z : UnitTangent I M) (t : ℝ) :
    (flow I M t z).val =
      TotalSpace.mk' B (maximalGeodesic I M z.val.proj z.val.snd t)
        (curveVelocity I (maximalGeodesic I M z.val.proj z.val.snd) t) :=
  sprayFlow_eq t z.val

theorem geodesic (z : UnitTangent I M) :
    IsGeodesicCurveOnFrom I (fun t ↦ (flow I M t z).val.proj)
      univ z.val.proj z.val.snd := by
  have he : (fun t ↦ (flow I M t z).val.proj) =
      maximalGeodesic I M z.val.proj z.val.snd :=
    funext fun t ↦ congrArg TotalSpace.proj (velocity_lift z t)
  rw [he]
  exact isGeodesicCurveOnFrom_maximalGeodesic_univ_of_compactSpace _ _

end UnitTangent
end GrassmannianEquidistribution
