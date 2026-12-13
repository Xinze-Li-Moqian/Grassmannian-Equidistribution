module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_5.Cycles
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_12.Proof
public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_3.Persistence
import Mathlib.Tactic.Ring

/-! # Proposition 3.5 (`prop:density`). Keep the very same index test -/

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
open scoped TauCeti.MetricCInfty

namespace SmoothMetric

variable {g : SmoothMetric B M} {γ : g.flow.PeriodicTrajectory}

theorem TwistJet.hyperbolic_near (h : g.TwistJet γ)
    (hn : ∀ η : g.flow.PeriodicTrajectory, g.NondegenerateReturn η.point η.period)
    {U : Set g.Sphere} (hu : U ∈ 𝓝 γ.point) :
    ∃ η : g.flow.PeriodicTrajectory, η.point ∈ U ∧ g.HyperbolicReturn η.point η.period := by
  obtain ⟨e,F,δ,a,β,hs,hβ,hj⟩ := h
  rw [Matrix.det_fin_one] at hβ
  let b := 2*Real.pi*β 0 0
  have hb : b ≠ 0 := by unfold b; positivity
  let ζ := unit (2*Real.pi*a)
  have hζ : ‖ζ‖ = 1 := norm_unit _
  have ht : (fun z : ℂ ↦ Complex.exp
      ((2*Real.pi*(a + β 0 0 * ‖z‖^2) : ℝ) * Complex.I) * z) = twist ζ b := by
    funext z
    unfold twist ζ unit b
    rw [← Complex.exp_add]
    congr 2
    push_cast
    ring
  rw [ht] at hj
  obtain ⟨D,hD,hc⟩ := hs.flow_cycles
  have htend : Tendsto L (𝓝 0) (𝓝 0) := by simpa only [map_zero] using (L).continuous.tendsto 0
  have hv : (e.slice ∘ L) ⁻¹' U ∈ 𝓝 (0 : ℂ) := (e.slice_tendsto.comp htend) hu
  obtain ⟨n,x,hp,_,hx,hm,hh⟩ := hyperbolic_cycles hζ hb hj hs.area hD (by
    intro n hp x hx hk
    obtain ⟨η,_,he⟩ := hc n hp x hx hk
    exact fun h ↦ hn η ((he 1).mpr h)) hv
  obtain ⟨η,hη,he⟩ := hc n hp x hx (fun k hk ↦ (hm k hk).2)
  exact ⟨η,by rw [hη]; exact (hm 0 hp).1,fun z hz ↦ hh z ((he z).mp hz)⟩

/-- The nearby trajectory and the original one use the same test function
on ℝ. Its support need not lie in a fundamental period. -/
theorem hyperbolic_with_test (hs : External.SymplecticReturn B M)
    (hj : g.GenericJets) (γ : g.flow.PeriodicTrajectory) {b : ℝ → ℝ}
    (hb : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hn : g.normalIndex γ.point b < 0) :
    ∃ η : g.flow.PeriodicTrajectory, g.HyperbolicReturn η.point η.period ∧
      g.normalIndex η.point b < 0 := by
  rcases g.return_dichotomy hs (g.nonresonant_of_simple hs hj.1) γ with hh|he
  · exact ⟨γ,hh,hn⟩
  have ht := (hj.2 γ (fun z hz ↦ ⟨(he z hz).1,(he z hz).2.1⟩)).2
  have hcont : Continuous (fun p : g.Sphere ↦ g.normalIndex p b) := by
    simpa only [Function.comp_def,radial_self,id_eq] using
      (g.continuous_normalIndex (hb.of_le (by simp)) hc).comp
        ((continuous_const (y := g)).prodMk (continuous_id (X := g.Sphere)))
  have hu : {p | g.normalIndex p b < 0} ∈ 𝓝 γ.point :=
    hcont.continuousAt (gt_mem_nhds hn)
  obtain ⟨η,hη,hh⟩ := ht.hyperbolic_near (g.nondegenerate_of_simple hs hj.1) hu
  exact ⟨η,hh,hη⟩

end SmoothMetric
end GrassmannianEquidistribution
