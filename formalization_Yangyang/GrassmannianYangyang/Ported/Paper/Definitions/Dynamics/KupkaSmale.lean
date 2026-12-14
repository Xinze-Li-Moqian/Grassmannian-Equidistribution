-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean (last changed 7f9e95840, sha256 603fc54ae1508364c73c3c60cb06011dc3b879d038d24b4fc09d3dc9446542e3).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Dynamics.Multipliers
public import GrassmannianYangyang.Ported.Paper.Definitions.Dynamics.Homoclinic

/-! # The Kupka–Smale condition (`sec:dynamics`)

A periodic trajectory includes a mark and a period, which need not be
minimal. In particular neither the simpleness nor the transversality
condition has an implicit distinctness restriction on the orbits.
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

local notation "P" => ℝ × ℝ
open Planar

/-- Two distinct eigenvalues of the complexified two-dimensional derivative. -/
def SimpleReturns : Prop :=
  ∀ γ : g.flow.PeriodicTrajectory, ∃ a b, g.HasMultiplier γ.point γ.period a ∧
    g.HasMultiplier γ.point γ.period b ∧ a ≠ b

def Nonresonant : Prop :=
  ∀ (γ : g.flow.PeriodicTrajectory) (z : ℂ), g.HasMultiplier γ.point γ.period z →
    ∀ n : ℕ, 0 < n → z^n ≠ 1

/-- Both ordered pairs and the diagonal are included. -/
def TransverseIntersections : Prop :=
  ∀ γ δ : g.flow.PeriodicTrajectory, g.HyperbolicReturn γ.point γ.period →
    g.HyperbolicReturn δ.point δ.period → ∀ q : g.Sphere,
      Approaches g.flow γ.point q atTop → Approaches g.flow δ.point q atBot →
        g.transverse γ.point δ.point q

def KupkaSmale : Prop := g.Nonresonant ∧ g.TransverseIntersections

end GrassmannianEquidistribution.SmoothMetric

