-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean (last changed 7f9e95840, sha256 00ac1217fa82b33ae19a156a2f1e22d8fafce2f1e140d2e1b5547b4249018948).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Dynamics.Saddle
public import GrassmannianYangyang.Ported.LinearAlgebra.Planar.Multipliers

/-! # Multipliers of closed geodesics (`sec:dynamics`)

A period is specified, so roots of unity and iterated returns are not
confused with degeneracy at the prime period. A multiplier is a genuine
eigenvalue after extension of scalars to the complex numbers.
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

variable {p : g.Sphere} {T : ℝ}

/-- A regular transverse chart and differentiability of its return germ. -/
def ReturnChart (T : ℝ) (e : FlowCoordinates g.flow p P) : Prop :=
  e.Regular (IB).tangent (fun w ↦ (w.val : TM)) ∧ DifferentiableAt ℝ (e.poincare T) 0

def HasMultiplier (p : g.Sphere) (T : ℝ) (z : ℂ) : Prop :=
  ∃ e : FlowCoordinates g.flow p P, g.ReturnChart T e ∧
    Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap z

def HyperbolicReturn (p : g.Sphere) (T : ℝ) : Prop :=
  ∀ z, g.HasMultiplier p T z → ‖z‖ ≠ 1

def NondegenerateReturn (p : g.Sphere) (T : ℝ) : Prop := ¬ g.HasMultiplier p T 1

def IrrationalElliptic (p : g.Sphere) (T : ℝ) : Prop :=
  ∀ z, g.HasMultiplier p T z → z.im ≠ 0 ∧ ‖z‖ = 1 ∧ ∀ n : ℕ, 0 < n → z^n ≠ 1

/-- The transfer is by the actual change of section, not by choosing
another metric. -/
theorem hasMultiplier_iff (ht : g.flow T p = p)
    {d : FlowCoordinates g.flow p P} (hd : g.ReturnChart T d) {z : ℂ} :
    g.HasMultiplier p T z ↔ Multiplier (fderiv ℝ (d.poincare T) 0).toLinearMap z := by
  refine ⟨?_,fun h ↦ ⟨d,hd,h⟩⟩
  rintro ⟨e,he,hz⟩
  obtain ⟨L,hL⟩ := he.1.transition_equiv hd.1
  refine (multiplier_conjugate (A := (fderiv ℝ (e.poincare T) 0).toLinearMap)
    L.toLinearEquiv ?_).mp hz
  intro v
  change L (fderiv ℝ (e.poincare T) 0 v) = fderiv ℝ (d.poincare T) 0 (L v)
  rw [hL,hL]
  exact he.1.deriv_commutes hd.1 ht he.2 hd.2 v

end GrassmannianEquidistribution.SmoothMetric
