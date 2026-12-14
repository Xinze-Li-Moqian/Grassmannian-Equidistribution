-- Ported from formalization/GrassmannianEquidistribution/Dynamics/Flow/LiftReturn.lean (last changed 7f9e95840, sha256 69e9449feb5cc5ce86eabd77421274534e90de05c9ccdf5a791e0819208fed09).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Dynamics.Flow.LiftRegular
public import Mathlib.Topology.IsLocalHomeomorph

/-! # Unchanged germs on a transverse disk at a marked lift -/

@[expose] public noncomputable section

open Filter Set
open scoped Manifold Topology

namespace GrassmannianEquidistribution.FlowCoordinates

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {φ : Flow ℝ X} {ψ : Flow ℝ Y} {p : X}
    {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
    {π : X → Y}

variable {E E' : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup E'] [NormedSpace ℝ E']
    {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
    {I : ModelWithCorners ℝ E H} {J : ModelWithCorners ℝ E' H'}
    {Z Z' : Type*} [TopologicalSpace Z] [TopologicalSpace Z']
    [ChartedSpace H Z] [ChartedSpace H' Z'] {j : X → Z} {k : Y → Z'}
    {P : Z → Z'} {Q : Z' → Z}

theorem liftReturn (hl : IsLocalHomeomorph π) (hf : ∀ t x, π (φ t x) = ψ t (π x))
    (hP : MDifferentiableAt I J P (j p)) (h₁ : ∀ x, P (j x) = k (π x))
    (hQ : MDifferentiableAt J I Q (k (π p)))
    (h₂ : ∀ᶠ x in 𝓝 p, Q (P (j x)) = j x)
    (d : FlowCoordinates ψ (π p) B) (hd : d.Regular J k) :
    ∃ D : FlowCoordinates φ p B, D.Regular I j ∧
      ∀ T, D.poincare T =ᶠ[𝓝 0] d.poincare T := by
  obtain ⟨e,he,rfl⟩ := hl p
  exact ⟨liftSection e he hf d,Regular.lift e he hf d hd hP hQ h₁ h₂,liftSection_return e he hf d⟩

end GrassmannianEquidistribution.FlowCoordinates

