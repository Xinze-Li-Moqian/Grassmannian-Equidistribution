module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Twist
public import GrassmannianEquidistribution.Paper.Section03.HyperbolicCycles.Proof
public import GrassmannianEquidistribution.Dynamics.Flow.HittingCycle
import Mathlib.Tactic.Linarith

/-! # Proposition 3.5 (`prop:density`). From elliptic disk cycles to flow orbits -/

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
local notation "L" => Complex.equivRealProdCLM

open Elliptic

attribute [local instance] Complex.finrank_real_complex_fact

namespace SmoothMetric

variable {g : SmoothMetric B M} {γ : g.flow.PeriodicTrajectory}
  {e : FlowCoordinates g.flow γ.point P} {F : ℂ → ℂ} {δ : ℂ → ℝ}

/-- Contreras uses dy ∧ dx. Our area form is dx ∧ dy. -/
theorem SymplecticDiskReturn.area (h : g.SymplecticDiskReturn γ e F δ) :
    ∀ᶠ x in 𝓝 0, ContDiffAt ℝ 3 F x ∧ PreservesAreaAt F x := by
    filter_upwards [h.2.2.2] with x hx
    refine ⟨hx.1.of_le (by simp),fun u v ↦ ?_⟩
    rw [area_apply,area_apply]
    simp only [Complex.mul_im,Complex.conj_re,Complex.conj_im]
    linarith [hx.2.2.2 u v]

/-- All the cycles in a common disk are genuine closed trajectories,
with the same multipliers at their (possibly nonprimitive) total times. -/
theorem SymplecticDiskReturn.flow_cycles (h : g.SymplecticDiskReturn γ e F δ) :
    ∃ D ∈ 𝓝 (0 : ℂ), ∀ n : ℕ, 0 < n → ∀ x, F^[n] x = x → (∀ k < n, F^[k] x ∈ D) →
      ∃ η : g.flow.PeriodicTrajectory, η.point = e.slice (L x) ∧
      ∀ z, g.HasMultiplier η.point η.period z ↔
        Planar.Multiplier (planarDerivative (F^[n]) x) z := by
  have ht : Tendsto L (𝓝 0) (𝓝 0) := by simpa only [map_zero] using (L).continuous.tendsto 0
  let σ := fun x ↦ e.slice (L x)
  have hu : ∀ᶠ x in 𝓝 (0 : ℂ), 0 < δ x := by
    have hp : 0 < δ 0 := h.2.2.1.symm ▸ γ.period_pos
    exact h.2.2.2.self_of_nhds.2.1.continuousAt.eventually (lt_mem_nhds hp)
  let D := {x | (∃ d : FlowCoordinates g.flow (σ x) P,
      d.Regular (IB).tangent (fun w ↦ (w.val : TM)) ∧ ∀ a, d.slice a = e.slice (a + L x)) ∧
    DifferentiableAt ℝ F x ∧ 0 < δ x ∧ ContinuousAt δ x ∧
    ∀ᶠ y in 𝓝 x, σ (F y) = g.flow (δ y) (σ y)}
  have hD : D ∈ 𝓝 0 := by
    filter_upwards [ht.eventually (e.recenter h.1),h.2.2.2.eventually_nhds,hu] with x hd hh hp
    have hc := hh.self_of_nhds
    exact ⟨hd,hc.1.differentiableAt (by simp),hp,hc.2.1.continuousAt,hh.mono fun y hy ↦ hy.2.2.1⟩
  refine ⟨D,hD,?_⟩
  intro n hn x hx hd
  have hxD : x ∈ D := hd 0 hn
  obtain ⟨d,hr,hs⟩ := hxD.1
  have he (a : P) : d.slice a = σ ((L).symm a + x) := by
    refine (hs a).trans ?_
    simp only [σ,map_add,(L).apply_symm_apply]
  obtain ⟨T,hT,ht,hm,hf⟩ := d.centered_return L he hn hx (fun k hk ↦ (hd k hk).2)
  refine ⟨⟨σ x,T,hT,ht,g.exists_flow_ne _⟩,rfl,fun z ↦ ?_⟩
  exact (g.hasMultiplier_iff (z := z) ht (d := d) ⟨hr,hm⟩).trans
    (by rw [hf]; rfl)

end SmoothMetric
end GrassmannianEquidistribution
