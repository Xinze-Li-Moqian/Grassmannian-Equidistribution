module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Periods
public import GrassmannianEquidistribution.Geometry.Manifold.TangentLocalInverse
public import GrassmannianEquidistribution.Topology.TwoSheeted
public import GrassmannianEquidistribution.Dynamics.Flow.AsymptoticPhase

/-! # Local inverses on the orientation cover (`lem:lifted-kupka-smale`) -/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] {M : Type*} [TopologicalSpace M]
  [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Mc" => OrientationCover IB M

variable [CompactSpace M] [T2Space M]

variable (g : SmoothMetric B M)

local notation "gu" => metric g
local notation "πg" => sphereProjection g
local notation "TP" => tangentMap IB IB (projection B M)

theorem local_sphereProjection : IsLocalHomeomorph (πg) := by
  have := (gu).sphere_compact
  exact (sphereTwoSheeted g).isLocalHomeomorph

omit [CompactSpace M] [T2Space M] in
theorem sphereProjection_val (x : (gu).Sphere) :
    TP x.val = (πg x).val := rfl

variable (B M) in
omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem tangent_projection : MDifferentiable (IB).tangent (IB).tangent TP :=
  ((show ContMDiff IB IB ∞ (projection B M) from OrientationCover.contMDiff_proj
    ).contMDiff_tangentMap (m := ∞) (by simp)).mdifferentiable (by simp)

omit [CompactSpace M] [T2Space M] in
/-- An ambient inverse, where the domain is in the full tangent bundle. -/
theorem ambient_inverse (p : (gu).Sphere) :
    ∃ Q : TangentBundle IB M → TangentBundle IB Mc,
      MDifferentiableAt (IB).tangent (IB).tangent Q (πg p).val ∧
      ∀ᶠ z in 𝓝 p, Q (TP z.val) = z.val := by
  obtain ⟨Q,hQ,h⟩ := tangent_local_inverse
    (f := projection B M) OrientationCover.isLocalDiffeomorph_proj p.val
  exact ⟨Q,hQ,continuous_subtypeVal.continuousAt.tendsto.eventually h⟩

theorem projected_trajectory (γ : (gu).flow.PeriodicTrajectory) :
    ∃ δ : g.flow.PeriodicTrajectory, δ.point = πg γ.point ∧ δ.period = γ.period :=
  ⟨⟨_,_,γ.period_pos,periods_down g γ.apply_period,g.exists_flow_ne _⟩,rfl,rfl⟩

theorem deck_orbit_compact (γ : (gu).flow.PeriodicTrajectory) :
    IsCompact ((gu).flow.orbit (sphereDeck g γ.point)) := by
  let δ : (gu).flow.PeriodicTrajectory :=
    ⟨sphereDeck g γ.point,_,γ.period_pos,by rw [← sphereDeck_flow,γ.apply_period],(gu).exists_flow_ne _⟩
  exact compact_periodic_orbit δ

theorem preimage_orbit (p : (gu).Sphere) :
    (πg) ⁻¹' g.flow.orbit (πg p) ⊆
      (gu).flow.orbit p ∪ (gu).flow.orbit (sphereDeck g p) := by
  intro z hz
  obtain ⟨t,ht⟩ := (g.flow.mem_orbit_iff).mp hz
  have he : πg z = πg ((gu).flow t p) := by rw [sphereProjection_flow,ht]
  rcases ((sphereTwoSheeted g).fiber _ _).mp he with h|h
  · exact .inl ⟨t,h.symm⟩
  · exact .inr ⟨t,(sphereDeck_flow g t p).symm.trans h.symm⟩

end GrassmannianEquidistribution.OrientationLift

