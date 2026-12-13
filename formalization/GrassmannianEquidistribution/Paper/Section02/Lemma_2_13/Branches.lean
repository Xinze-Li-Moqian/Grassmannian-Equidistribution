module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Local
public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.KupkaSmale
public import GrassmannianEquidistribution.Dynamics.Flow.LiftTransversality

/-! # The intersection condition for the prescribed lift (`lem:lifted-kupka-smale`) -/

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

/-- Projection of the two leaves can give a homoclinic downstairs even
when the chosen orbits upstairs are distinct. -/
theorem transverse_lift {p z : (gu).Sphere} (δ : (gu).flow.PeriodicTrajectory)
    (ha : Approaches (gu).flow δ.point z atBot)
    (ht : g.transverse (πg p) (πg δ.point) (πg z)) :
    (gu).transverse p δ.point z := by
  have := (gu).sphere_compact
  obtain ⟨Q,hQ,h⟩ := ambient_inverse g z
  exact TransverseBranches.lift ht (local_sphereProjection g) (sphereProjection_flow g)
    (compact_periodic_orbit δ) (deck_orbit_compact g δ) (preimage_orbit g _) ha
    (tangent_projection B M z.val) (sphereProjection_val g) hQ h

end GrassmannianEquidistribution.OrientationLift

