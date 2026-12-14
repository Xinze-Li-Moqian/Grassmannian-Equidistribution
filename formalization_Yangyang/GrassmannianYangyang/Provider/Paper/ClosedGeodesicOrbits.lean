module

public import GrassmannianYangyang.Frozen.Geometry.ClosedGeodesic
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere

/-!
# Native provider for GE-S1-curves (`GrassmannianYangyang.closedGeodesicOrbits`)

Establishes the correspondence between marked periodic geodesic orbits (`MarkedOrbit g`) and
unit-speed closed geodesics (`IsClosedGeodesic g c T`), together with the velocity-lift identity,
arclength equality, and arclength-vs-time integral identities on `[0, T]`, without importing
`Paper.Section02.*`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open Bundle Real TauCeti.Manifold GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [hdim : Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [h2 : SecondCountableTopology M]
  [hm : MeasurableSpace M] [hb : BorelSpace M] [hc : ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ, B)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Along any unit-speed geodesic trajectory `t ↦ geodesicFlow g t z`, the total-space point equals
the base projection paired with its curve velocity. -/
private theorem flow_eq_velocity_lift (z : UnitSphere g) (t : ℝ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (geodesicFlow g t z).val =
      TotalSpace.mk' B (baseProjection g (geodesicFlow g t z))
        (curveVelocity IB (fun s ↦ baseProjection g (geodesicFlow g s z)) t) := by
  let : R := ⟨g.toRiemannianMetric⟩
  have he : (fun s ↦ baseProjection g (geodesicFlow g s z)) =
      maximalGeodesic IB M z.val.proj z.val.snd :=
    funext fun s ↦ congrArg TotalSpace.proj (UnitTangent.velocity_lift z s)
  change (geodesicFlow g t z).val =
    TotalSpace.mk' B ((fun s ↦ baseProjection g (geodesicFlow g s z)) t)
      (curveVelocity IB (fun s ↦ baseProjection g (geodesicFlow g s z)) t)
  rw [he]
  exact UnitTangent.velocity_lift z t

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Step 1 & Step 3 (forward direction): a marked orbit projects to a unit-speed closed geodesic
with matching velocity lift, arclength `γ.period`, and time-integral identity. -/
private theorem orbit_to_closedGeodesic (γ : MarkedOrbit g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let c : ℝ → M := fun t ↦ baseProjection g (geodesicFlow g t γ.point)
    IsClosedGeodesic g c γ.period ∧
    (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧
    (∫ t in (0 : ℝ)..γ.period, ‖curveVelocity IB c t‖) = γ.period ∧
    ∀ f : C(M, ℝ), (∫ t in (0 : ℝ)..γ.period, f (c t) * ‖curveVelocity IB c t‖) =
      ∫ t in (0 : ℝ)..γ.period, f (baseProjection g (geodesicFlow g t γ.point)) := by
  let : R := ⟨g.toRiemannianMetric⟩
  dsimp only
  let c : ℝ → M := fun t ↦ baseProjection g (geodesicFlow g t γ.point)
  have hvel (t : ℝ) :
      (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t) :=
    flow_eq_velocity_lift g γ.point t
  have hspeed (t : ℝ) : ‖curveVelocity IB c t‖ = 1 := by
    have hmem := (geodesicFlow g t γ.point).property
    rw [hvel t] at hmem
    exact hmem
  have hclosed : IsClosedGeodesic g c γ.period :=
    ⟨γ.period_pos, fun t ↦ by simp only [c, (geodesicFlow g).map_add, γ.apply_period],
      (UnitTangent.geodesic γ.point).isGeodesicCurveOn, hspeed⟩
  have hlen : (∫ t in (0 : ℝ)..γ.period, ‖curveVelocity IB c t‖) = γ.period := by
    simp_rw [hspeed]
    rw [intervalIntegral.integral_const, smul_eq_mul, mul_one, sub_zero]
  have hint (f : C(M, ℝ)) :
      (∫ t in (0 : ℝ)..γ.period, f (c t) * ‖curveVelocity IB c t‖) =
        ∫ t in (0 : ℝ)..γ.period, f (baseProjection g (geodesicFlow g t γ.point)) := by
    simp_rw [hspeed, mul_one]
    rfl
  exact ⟨hclosed, hvel, hlen, hint⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Step 2 & Step 3 (converse direction): a closed unit-speed geodesic `c` of period `T` yields a
marked orbit of period `T` with matching velocity lift and time-integral identity. -/
private theorem closedGeodesic_to_orbit (c : ℝ → M) (T : ℝ) (hc : IsClosedGeodesic g c T) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ γ : MarkedOrbit g, γ.period = T ∧
      (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧
      ∀ f : C(M, ℝ), (∫ t in (0 : ℝ)..T, f (c t) * ‖curveVelocity IB c t‖) =
        ∫ t in (0 : ℝ)..T, f (baseProjection g (geodesicFlow g t γ.point)) := by
  let : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨hT, hper, hgeo, hspeed⟩ := hc
  let z : UnitSphere g := ⟨TotalSpace.mk' B (c 0) (curveVelocity IB c 0), hspeed 0⟩
  have hi : IsGeodesicCurveOnFrom IB c univ (c 0) (curveVelocity IB c 0) :=
    ⟨hgeo, mem_univ _, by rw [curveVelocityWithin_univ]⟩
  have hproj : (fun t ↦ baseProjection g (geodesicFlow g t z)) = c :=
    funext fun t ↦
      (congrArg TotalSpace.proj (UnitTangent.velocity_lift z t)).trans
        (hi.eq_maximalGeodesic_of_univ t)
  have hvel (t : ℝ) :
      (geodesicFlow g t z).val = TotalSpace.mk' B (c t) (curveVelocity IB c t) := by
    rw [← hproj]
    exact flow_eq_velocity_lift g z t
  have hret : geodesicFlow g T z = z := by
    apply Subtype.ext
    rw [hvel T]
    have hshift : (fun s ↦ c (s + T)) = c := funext hper
    have h0 : TotalSpace.mk' B (c (0 + T)) (curveVelocity IB c (0 + T)) = z.val := by
      rw [← curveVelocity_comp_add_right]
      change TotalSpace.mk' B ((fun s ↦ c (s + T)) 0)
        (curveVelocity IB (fun s ↦ c (s + T)) 0) = z.val
      rw [hshift]
    rwa [zero_add] at h0
  let γ : MarkedOrbit g := ⟨z, T, hT, hret, g.exists_flow_ne z⟩
  refine ⟨γ, rfl, hvel, fun f ↦ ?_⟩
  have hpt (t : ℝ) :
      f (c t) * ‖curveVelocity IB c t‖ = f (baseProjection g (geodesicFlow g t z)) := by
    rw [hspeed t, mul_one, ← congrFun hproj t]
  simp_rw [hpt]
  rfl

/-- Native provider proof of `GE-S1-curves` (`GrassmannianYangyang.closedGeodesicOrbits`). -/
theorem closedGeodesicOrbits :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ γ : MarkedOrbit g,
      let c : ℝ → M := fun t ↦ baseProjection g (geodesicFlow g t γ.point)
      IsClosedGeodesic g c γ.period ∧
      (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧
      (∫ t in (0 : ℝ)..γ.period, ‖curveVelocity IB c t‖) = γ.period ∧
      ∀ f : C(M, ℝ), (∫ t in (0 : ℝ)..γ.period, f (c t) * ‖curveVelocity IB c t‖) =
        ∫ t in (0 : ℝ)..γ.period, f (baseProjection g (geodesicFlow g t γ.point))) ∧
    (∀ (c : ℝ → M) (T : ℝ), IsClosedGeodesic g c T →
      ∃ γ : MarkedOrbit g, γ.period = T ∧
        (∀ t : ℝ, (geodesicFlow g t γ.point).val = TotalSpace.mk' B (c t) (curveVelocity IB c t)) ∧
        ∀ f : C(M, ℝ), (∫ t in (0 : ℝ)..T, f (c t) * ‖curveVelocity IB c t‖) =
          ∫ t in (0 : ℝ)..T, f (baseProjection g (geodesicFlow g t γ.point))) := by
  have _ := hdim
  have _ := h2
  let _ := hm
  have _ := hb
  have _ := hc
  exact ⟨orbit_to_closedGeodesic g, closedGeodesic_to_orbit g⟩

end GrassmannianYangyang.Provider
