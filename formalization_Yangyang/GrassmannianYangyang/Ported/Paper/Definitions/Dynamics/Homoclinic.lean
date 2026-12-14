-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean (last changed 7f9e95840, sha256 424ba5766a1536090e3bea83fef319aafba6bece64dfc7556492ff966ffa62a9).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.SmoothMetric
public import GrassmannianYangyang.Ported.Dynamics.Flow.WeakTransversality

/-! # Weak stable and unstable intersections (`sec:dynamics`)

Use the embedding of the actual unit tangent bundle into the ambient
tangent bundle. All velocities are computed on the two individual
immersed branches. No orientation on the base is required.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M

variable (g : SmoothMetric B M)

/-- Stable plane of the orbit of p and unstable plane of the orbit of q. -/
def transverse (p q z : g.Sphere) : Prop :=
  TransverseBranches (IB).tangent (fun w : g.Sphere ↦ (w.val : TM)) g.flow p q z

def HasTransverseHomoclinic (p : g.Sphere) : Prop :=
  ∃ q : g.Sphere, q ∉ g.flow.orbit p ∧ Approaches g.flow p q atTop ∧
    Approaches g.flow p q atBot ∧ g.transverse p p q

end GrassmannianEquidistribution.SmoothMetric
