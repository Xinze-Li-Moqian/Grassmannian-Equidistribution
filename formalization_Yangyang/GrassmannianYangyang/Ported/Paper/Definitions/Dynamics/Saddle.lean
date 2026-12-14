-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Saddle.lean (last changed 7f9e95840, sha256 f67543988b1836a162e7c81b944b3bff0b91011d72387afc7d451fd59a53568f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Geometry.SmoothMetric
public import GrassmannianYangyang.Ported.Dynamics.Flow.SaddleSection

/-! # Saddle returns (`sec:dynamics`)

The existential coordinates put the two one-dimensional real eigenspaces
of the return derivative on the axes. No orientability assumption is used. The time T need not be primitive.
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

/-- One contracting and one expanding nonzero real multiplier in
a regular transverse chart. This definition needs no analytic data. -/
def SaddleReturn (p : g.Sphere) (T : ℝ) : Prop :=
  ∃ e : FlowCoordinates g.flow p (ℝ × ℝ),
    e.Regular (IB).tangent (fun w ↦ (w.val : TM)) ∧ DiagonalSaddle (e.poincare T)

/-- Any other regular section with differentiable return can be put in
these coordinates by changing just the linear parameters. -/
theorem SaddleReturn.linear_change {p : g.Sphere} {T : ℝ} (h : g.SaddleReturn p T)
    (ht : g.flow T p = p) (d : FlowCoordinates g.flow p (ℝ × ℝ))
    (hd : d.Regular (IB).tangent (fun w ↦ (w.val : TM)))
    (hf : DifferentiableAt ℝ (d.poincare T) 0) :
    ∃ L : (ℝ × ℝ) ≃L[ℝ] (ℝ × ℝ), DiagonalSaddle ((d.linearChange L).poincare T) := by
  obtain ⟨e,he,hD⟩ := h
  exact he.diagonalize hd ht hD hf

end GrassmannianEquidistribution.SmoothMetric
