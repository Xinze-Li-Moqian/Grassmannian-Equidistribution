module

public import Grassmannian.Dynamics.Contact.Pullback
import all Grassmannian.Dynamics.Contact.ContactReturn
import Grassmannian.Geometry.Surface.JointAction
import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth
open Grassmannian.Surfaces.Dynamics

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  {g : SmoothMetric B M}

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "P" => ℝ × ℝ

/-- The angular patch used to test a general surface cross section at its centre. -/
theorem normal_patch (g : SmoothMetric B M) (p : g.Sphere) :
    ∃ φ : P → g.Sphere, φ 0 = p ∧
      ContMDiffAt 𝓘(ℝ, P) (IB).tangent 2 (fun w ↦ (φ w).val) 0 ∧
      contactArea g φ 0 = -1 :=
  contact_patch g p

end Grassmannian.NoWidth
