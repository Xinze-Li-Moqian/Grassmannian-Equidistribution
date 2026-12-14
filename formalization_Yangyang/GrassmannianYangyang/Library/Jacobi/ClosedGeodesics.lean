module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/ClosedGeodesics/Proof.lean.

public import GrassmannianEquidistribution.Paper.Definitions.Geometry.ClosedGeodesic
public import TauCeti.Dynamics.Flow.ClosedOrbit

/-!
# Unit-speed closed geodesics and marked periodic trajectories

No least-period condition is imposed in `eq:grassmannian`. Equality of the
velocities after one period follows by differentiating periodicity on ℝ.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Jacobi

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [T2Space M] [CompactSpace M] (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)

theorem flow_is_velocity (z : g.Sphere) (t : ℝ) :
    (g.flow t z).val = TotalSpace.mk' B (g.base (g.flow t z))
      (curveVelocity IB (fun s ↦ g.base (g.flow s z)) t) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have baseCurve : (fun s ↦ g.base (g.flow s z)) =
      maximalGeodesic IB M z.val.proj z.val.snd :=
    funext fun s ↦ congrArg TotalSpace.proj (UnitTangent.velocity_lift z s)
  change (g.flow t z).val = TotalSpace.mk' B ((fun s ↦ g.base (g.flow s z)) t)
    (curveVelocity IB (fun s ↦ g.base (g.flow s z)) t)
  rw [baseCurve]
  exact UnitTangent.velocity_lift z t

theorem trajectory_isClosedGeodesic (γ : g.flow.PeriodicTrajectory) :
    g.IsClosedGeodesic (fun t ↦ g.base (g.flow t γ.point)) γ.period := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  refine ⟨γ.period_pos, fun t ↦ ?_, (UnitTangent.geodesic γ.point).isGeodesicCurveOn, fun t ↦ ?_⟩
  · simp only [g.flow.map_add, γ.apply_period]
  · have h := (g.flow t γ.point).property
    rw [(flow_is_velocity g)] at h
    exact h

theorem lift_trajectory (γ : g.flow.PeriodicTrajectory) (t : ℝ) :
    ((trajectory_isClosedGeodesic g) γ).lift t = g.flow t γ.point :=
  Subtype.ext ((flow_is_velocity g) γ.point t).symm

theorem exists_trajectory_of_closed {c : ℝ → M} {ℓ : ℝ} (hc : g.IsClosedGeodesic c ℓ) :
    ∃ γ : g.flow.PeriodicTrajectory, γ.period = ℓ ∧ ∀ t, g.base (g.flow t γ.point) = c t := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨hℓ, hp, hg, hv⟩ := hc
  let z : g.Sphere := ⟨⟨c 0, curveVelocity IB c 0⟩, hv 0⟩
  have hi : IsGeodesicCurveOnFrom IB c univ (c 0) (curveVelocity IB c 0) :=
    ⟨hg, mem_univ _, by rw [curveVelocityWithin_univ]⟩
  have baseCurve : (fun t ↦ g.base (g.flow t z)) = c := funext fun t ↦
    (congrArg TotalSpace.proj (UnitTangent.velocity_lift z t)).trans
      (hi.eq_maximalGeodesic_of_univ t)
  have hl (t : ℝ) : (g.flow t z).val = TotalSpace.mk' B (c t) (curveVelocity IB c t) := by
    rw [← baseCurve]
    exact (flow_is_velocity g) z t
  have hret : g.flow ℓ z = z := by
    apply Subtype.ext
    rw [hl]
    have h : (fun s ↦ c (s + ℓ)) = c := funext hp
    have hal : TotalSpace.mk' B (c (0 + ℓ)) (curveVelocity IB c (0 + ℓ)) = z.val := by
      rw [← curveVelocity_comp_add_right]
      change TotalSpace.mk' B ((fun s ↦ c (s + ℓ)) 0)
        (curveVelocity IB (fun s ↦ c (s + ℓ)) 0) = z.val
      rw [h]
    rwa [zero_add] at hal
  exact ⟨⟨z, ℓ, hℓ, hret, g.exists_flow_ne z⟩, rfl, congrFun baseCurve⟩

end GrassmannianYangyang.Library.Jacobi
