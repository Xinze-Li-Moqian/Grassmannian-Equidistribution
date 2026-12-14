-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Geodesic.lean (last changed 7f9e95840, sha256 51d03859eb62d017c7fb550ae51535a139c99264769c1c477c843e2217ed8745).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.SmoothMetric
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Basic

/-!
# Geodesics with prescribed velocity in the fixed tangent bundle

In `cor:smooth-closing` the prescribed vector stays fixed while the unit
spheres vary. We use the metric tensor itself to test unit speed.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

variable (g : SmoothMetric B M)

omit [FiniteDimensional ℝ B] in
theorem unit_iff (z : TangentBundle IB M) :
    (letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
     ‖z.snd‖ = 1) ↔ g.inner z.proj z.snd z.snd = 1 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  rw [← g.norm_sq]
  exact ⟨fun h ↦ by rw [h, one_pow], fun h ↦ by nlinarith [norm_nonneg z.snd]⟩

omit [FiniteDimensional ℝ B] in
theorem unit_inner (z : g.Sphere) : g.inner z.val.proj z.val.snd z.val.snd = 1 :=
  (g.unit_iff z.val).mp z.property

omit [FiniteDimensional ℝ B] in
theorem unit_ne_zero (z : g.Sphere) : z.val.snd ≠ 0 := by
  intro he
  have h := g.unit_inner z
  simp [he] at h

variable [T2Space M] [CompactSpace M]

/-- Affine time, allowing any initial speed. -/
def geodesic (z : TangentBundle IB M) : ℝ → M :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  maximalGeodesic IB M z.proj z.snd

theorem geodesic_unit (z : g.Sphere) (t : ℝ) : g.geodesic z.val t = g.base (g.flow t z) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  exact congrArg TotalSpace.proj (UnitTangent.velocity_lift z t).symm

theorem geodesic_smul (z : TangentBundle IB M) (a t : ℝ) :
    g.geodesic ⟨z.proj, a • z.snd⟩ t = g.geodesic z (a * t) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  apply maximalGeodesic_smul
  rw [(isGeodesicallyCompleteAt_of_compactSpace (I := IB) z.proj).geodesicInterval_eq_univ]
  trivial

theorem periodic_iff_return (z : g.Sphere) (T : ℝ) :
    Function.Periodic (g.geodesic z.val) T ↔ g.flow T z = z := by
  constructor
  · intro h
    have hl (s : ℝ) : (g.flow s z).val = TotalSpace.mk' B (g.geodesic z.val s)
        (curveVelocity IB (g.geodesic z.val) s) := by
      let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      exact UnitTangent.velocity_lift z s
    have he : (fun s ↦ g.geodesic z.val (s + T)) = g.geodesic z.val := funext h
    suffices hret : (g.flow (0 + T) z).val = (g.flow 0 z).val by
      exact Subtype.ext (by simpa using hret)
    rw [hl, ← curveVelocity_comp_add_right]
    change TotalSpace.mk' B ((fun s ↦ g.geodesic z.val (s + T)) 0)
      (curveVelocity IB (fun s ↦ g.geodesic z.val (s + T)) 0) = _
    rw [he, ← hl]
  · intro h t
    simp only [geodesic_unit, g.flow.map_add, h]

end GrassmannianEquidistribution.SmoothMetric

