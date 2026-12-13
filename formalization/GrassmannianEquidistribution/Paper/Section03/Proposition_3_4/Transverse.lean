module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.Homoclinic
public import GrassmannianEquidistribution.Dynamics.Flow.WeakTransversality

/-! # Proposition 3.4 (`prop:analytic`), transversality and first integrals -/

@[expose] public noncomputable section

open Filter Set
open scoped Topology

namespace GrassmannianEquidistribution

variable {N : Type*} [TopologicalSpace N] {φ : Flow ℝ N} {p q : N}
open scoped Manifold
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z] {j : N → Z}
variable [T2Space N] [RegularSpace N] (γ : φ.PeriodicTrajectory)
  (e : FlowCoordinates φ γ.point (ℝ × ℝ))

theorem constant_at_transverse (ham : External.AbbondandoloMajer)
    (hF : AnalyticAt ℝ (e.poincare γ.period) 0) (hs : DiagonalSaddle (e.poincare γ.period))
    (hq : Approaches φ γ.point q atTop) (ho : q ∉ φ.orbit γ.point)
    (htr : TransverseBranches I j φ γ.point γ.point q)
    {D : Set N} {f : N → ℂ} (hp : γ.point ∈ D) (hd : ∀ z t, φ t z ∈ D ↔ z ∈ D)
    (hop : IsOpen D) (hcont : ∀ z ∈ D, ContinuousAt f z)
    (hi : ∀ z ∈ D, ∀ t, f (φ t z) = f z) (ha : AnalyticAt ℝ (f ∘ e.slice) 0) :
    ∀ᶠ z in 𝓝 γ.point, f z = f γ.point := by
  obtain ⟨c,h0,hc,hn,hu⟩ := htr.separated
  exact constant_at_homoclinic γ e ham hF hs hq ho h0 hc hn hu hp hd hop hcont hi ha

end GrassmannianEquidistribution
