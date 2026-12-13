module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Multipliers
public import GrassmannianEquidistribution.Dynamics.Flow.IteratedReturn

/-! # Multipliers under iteration (`sec:dynamics`) -/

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

local notation "P" => ℝ × ℝ
open Planar

theorem multiplier_power (γ : g.flow.PeriodicTrajectory)
    {z : ℂ} (hz : g.HasMultiplier γ.point γ.period z) (k : ℕ+) :
    g.HasMultiplier (γ.iterate k).point (γ.iterate k).period (z ^ (k : ℕ)) := by
  obtain ⟨e,he,h⟩ := hz
  obtain ⟨hd,hp⟩ := e.return_power γ.apply_period he.2 k.val
  rw [Flow.PeriodicTrajectory.point_iterate, Flow.PeriodicTrajectory.period_iterate]
  refine ⟨e,⟨he.1,hd⟩,?_⟩
  rw [hp]
  exact Multiplier.pow h k.val

end GrassmannianEquidistribution.SmoothMetric

