-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_4/Multipliers.lean (last changed 7f9e95840c, sha256 4f2c579454b1d660142516d0d328e49ba190d341f0366d6be0fe8caa9d257144).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.External.SymplecticReturn
public import GrassmannianYangyang.Ported.LinearAlgebra.Planar.Diagonalization

/-! # Proposition 3.4 (`prop:analytic`). Hyperbolicity gives a saddle on a surface. -/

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

/-- The stable and unstable directions are consequences of the multiplier
condition in the paper, even when the real multipliers are negative. -/
theorem hyperbolic_saddle (hs : External.SymplecticReturn B M)
    (γ : g.flow.PeriodicTrajectory) (h : g.HyperbolicReturn γ.point γ.period) :
    g.SaddleReturn γ.point γ.period := by
  obtain ⟨e,he,hd⟩ := g.exists_area_return hs γ
  obtain ⟨L,a,b,ha,ha',hb,hL⟩ := diagonalize hd (fun z hz ↦ h z ⟨e,he,hz⟩)
  refine ⟨e.linearChange L,he.1.linearChange L,a,b,ha,ha',hb,fun v ↦ ?_⟩
  rw [e.linearChange_deriv L he.2, L.symm_apply_eq]
  exact hL v

end GrassmannianEquidistribution.SmoothMetric

