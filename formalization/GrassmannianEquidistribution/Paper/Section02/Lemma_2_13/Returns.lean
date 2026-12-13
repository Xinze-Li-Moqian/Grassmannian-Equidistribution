module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_13.Local
public import GrassmannianEquidistribution.Paper.External.SymplecticReturn
public import GrassmannianEquidistribution.Dynamics.Flow.LiftReturn

/-! # Return germs and spectra on the orientation cover (`lem:lifted-kupka-smale`) -/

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

local notation "P" => ℝ × ℝ

/-- Match the lift with any given disk downstairs. In particular
at period 2T the comparison is with the second iterate, as germs. -/
theorem lifted_return (p : (gu).Sphere) (d : FlowCoordinates g.flow (πg p) P)
    {T : ℝ} (hd : g.ReturnChart T d) :
    ∃ D : FlowCoordinates (gu).flow p P, (gu).ReturnChart T D ∧
      D.poincare T =ᶠ[𝓝 0] d.poincare T ∧
      (g.flow T (πg p) = πg p →
        D.poincare (2*T) =ᶠ[𝓝 0] d.poincare T ∘ d.poincare T) := by
  obtain ⟨Q,hQ,h⟩ := ambient_inverse g p
  obtain ⟨D,hD,he⟩ := FlowCoordinates.liftReturn
    (j := fun x : (gu).Sphere ↦ x.val) (k := fun y : g.Sphere ↦ y.val)
    (local_sphereProjection g) (sphereProjection_flow g)
    (tangent_projection B M p.val) (sphereProjection_val g) hQ h d hd.1
  exact ⟨D,⟨hD,hd.2.congr_of_eventuallyEq (he T)⟩,he T,fun ht ↦
    (he _).trans (by rw [two_mul]; exact d.poincare_add ht ht)⟩

/-- This comparison uses the period of the lifted trajectory on both
sides. It never substitutes a prime period for a doubled one. -/
theorem multiplier_iff (hs : External.SymplecticReturn B M)
    (γ : (gu).flow.PeriodicTrajectory) {z : ℂ} :
    (gu).HasMultiplier γ.point γ.period z ↔ g.HasMultiplier (πg γ.point) γ.period z := by
  obtain ⟨δ,hp,ht⟩ := projected_trajectory g γ
  have hex : ∃ d : FlowCoordinates g.flow (πg γ.point) P, g.ReturnChart γ.period d := by
    rw [← hp,← ht]
    obtain ⟨d,hd,_⟩ := g.exists_area_return hs δ
    exact ⟨d,hd⟩
  obtain ⟨d,hd⟩ := hex
  obtain ⟨D,hD,he,_⟩ := lifted_return g γ.point d hd
  rw [(gu).hasMultiplier_iff γ.apply_period hD,
    g.hasMultiplier_iff (periods_down g γ.apply_period) hd,he.fderiv_eq]

theorem hyperbolic_iff (hs : External.SymplecticReturn B M)
    (γ : (gu).flow.PeriodicTrajectory) :
    (gu).HyperbolicReturn γ.point γ.period ↔
      g.HyperbolicReturn (πg γ.point) γ.period := by
  simp only [SmoothMetric.HyperbolicReturn,multiplier_iff g hs γ]

end GrassmannianEquidistribution.OrientationLift

