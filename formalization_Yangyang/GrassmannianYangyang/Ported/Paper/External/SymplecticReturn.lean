-- Ported from formalization/GrassmannianEquidistribution/Paper/External/SymplecticReturn.lean (last changed 7f9e95840, sha256 25030b40107bf4625ab9d51768165652f03db39029dc14e3b2bf991e39110dac).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Dynamics.Multipliers
public import GrassmannianYangyang.Ported.Dynamics.Flow.ReturnGerm
public import GrassmannianYangyang.Ported.LinearAlgebra.Planar.Area

/-! # Contreras, pp. 766–767. Symplectic linearized returns

The literature statement concerns one transverse disk and its variable
hitting time. The comparisons with the projected return in a flow box
and with an arbitrary regular section are proved separately below.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M

local notation "P" => ℝ × ℝ
open Planar

variable (B M) in
/-- The differential preserves a nonzero alternating two-form. We retain
the original choice of transverse coordinates and hitting time. -/
def External.SymplecticReturn : Prop :=
  ∀ (g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory),
    ∃ (e : FlowCoordinates g.flow γ.point P) (G : P → P) (δ : P → ℝ),
      e.Regular (IB).tangent (fun w ↦ (w.val : TM)) ∧ G 0 = 0 ∧
      DifferentiableAt ℝ G 0 ∧ δ 0 = γ.period ∧ DifferentiableAt ℝ δ 0 ∧
      (∀ᶠ y in 𝓝 0, e.slice (G y) = g.flow (δ y) (e.slice y)) ∧
      ∃ Ω : AlternatingMap ℝ P ℝ (Fin 2), Ω ≠ 0 ∧
        ∀ v : Fin 2 → P, Ω (fderiv ℝ G 0 ∘ v) = Ω v

namespace SmoothMetric

variable (g : SmoothMetric B M)

theorem exists_area_return (hs : External.SymplecticReturn B M)
    (γ : g.flow.PeriodicTrajectory) :
    ∃ e : FlowCoordinates g.flow γ.point P, g.ReturnChart γ.period e ∧
      LinearMap.det (fderiv ℝ (e.poincare γ.period) 0).toLinearMap = 1 := by
  obtain ⟨e,G,δ,hreg,h0,hG,hT,hδ,hh,Ω,hΩ,harea⟩ := hs g γ
  have he := e.return_eq_of_hitting (G := G) (δ := δ) γ.apply_period
    (by simpa only [h0] using hG.continuousAt.tendsto)
    (by simpa only [hT] using hδ.continuousAt.tendsto) hh
  refine ⟨e,⟨hreg,hG.congr_of_eventuallyEq he.symm⟩,?_⟩
  rw [← he.fderiv_eq]
  exact det_eq_one_of_alternating Ω hΩ harea

theorem det_return (hs : External.SymplecticReturn B M)
    (γ : g.flow.PeriodicTrajectory) {d : FlowCoordinates g.flow γ.point P}
    (hd : g.ReturnChart γ.period d) :
    LinearMap.det (fderiv ℝ (d.poincare γ.period) 0).toLinearMap = 1 := by
  obtain ⟨e,he,hdet⟩ := g.exists_area_return hs γ
  obtain ⟨L,hL⟩ := he.1.transition_equiv hd.1
  refine Eq.trans (det_conjugate (A := (fderiv ℝ (e.poincare γ.period) 0).toLinearMap)
    L.toLinearEquiv ?_).symm hdet
  intro v
  change L (fderiv ℝ (e.poincare γ.period) 0 v) =
    fderiv ℝ (d.poincare γ.period) 0 (L v)
  rw [hL,hL]
  exact he.1.deriv_commutes hd.1 γ.apply_period he.2 hd.2 v

end SmoothMetric
end GrassmannianEquidistribution
