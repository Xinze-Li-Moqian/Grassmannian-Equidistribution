module

public import Grassmannian.Paper.Selection.SimultaneousPerturbation
import Grassmannian.Paper.Preliminaries.ReturnReversal

/-! Repeated or reversed members of a finite family can be kept together
by applying the square perturbation to its distinct geometric traces. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Set Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ, B)

omit [Fact (finrank ℝ B = 2)] in
private theorem reverse_return_iff (g : G) (z : g.Sphere) (T : ℝ) :
    g.flow T (g.reverse z) = g.reverse z ↔ g.flow T z = z := by
  have forward (w : g.Sphere) (hw : g.flow T w = w) :
      g.flow T (g.reverse w) = g.reverse w := by
    have hh := congrArg (g.flow (-T)) hw.symm
    rw [← g.flow.map_add, neg_add_cancel, Flow.map_zero_apply] at hh
    rw [g.flow_reverse, hh]
  exact ⟨fun hz ↦ by simpa only [g.reverse_involutive z] using forward (g.reverse z) hz, forward z⟩

omit [Fact (finrank ℝ B = 2)] in
private theorem shift_return_iff (g : G) (z : g.Sphere) (s T : ℝ) :
    g.flow T (g.flow s z) = g.flow s z ↔ g.flow T z = z := by
  rw [← g.flow.map_add, add_comm T s, g.flow.map_add]
  exact (g.flow.toHomeomorph s).injective.eq_iff

set_option maxHeartbeats 650000 in
/-- Simultaneous perturbation with no distinctness assumption on the
finite family of primitive trajectories. -/
theorem simultaneous_conformal_perturbation_all {ι : Type*} [Fintype ι] (g : G)
    (γ : ι → g.flow.PeriodicTrajectory) (hp : ∀ i, (γ i).period = (γ i).primitive.period)
    {U : Set G} (hU : U ∈ 𝓝 g) :
    ∃ h ∈ U, h ∈ g.conformalClass ∧ ∀ i, ∃ δ : h.flow.PeriodicTrajectory,
      δ.period = (γ i).period ∧ δ.period = δ.primitive.period ∧
      h.NondegenerateReturn δ.point δ.period ∧
      ∀ t, (h.flow t δ.point).val = (g.flow t (γ i).point).val := by
  classical
  let trace := fun i ↦ baseOrbitTrace g (γ i).point
  let A := Set.range trace
  let _ : Fintype A := (Set.finite_range trace).fintype
  have hreps (a : A) : ∃ i, trace i = a.val := a.property
  choose repr hre using hreps
  have hdist : Function.Injective (fun a : A ↦ baseOrbitTrace g (γ (repr a)).point) := by
    intro a b hab
    exact Subtype.ext ((hre a).symm.trans (hab.trans (hre b)))
  obtain ⟨ψ, hψ, hreg⟩ := exists_common_defining_function g
    (fun a : A ↦ γ (repr a)) (fun a ↦ hp (repr a)) hdist
  obtain ⟨s, hs, hη⟩ := simultaneous_primitive_square_perturbation g
    (fun a : A ↦ γ (repr a)) (fun a ↦ hp (repr a)) ψ hψ hreg hU
  let h := g.conformal (s • (ψ * ψ))
  refine ⟨h, hs, ⟨s • (ψ * ψ), rfl⟩, fun i ↦ ?_⟩
  let a : A := ⟨trace i, mem_range_self i⟩
  let j := repr a
  have ht : trace j = trace i := hre a
  have hzero (t : ℝ) : ψ (g.base (g.flow t (γ i).point)) = 0 := by
    have hm : g.base (g.flow t (γ i).point) ∈ trace j := ht.symm ▸ mem_range_self t
    obtain ⟨u, hu⟩ := hm
    rw [← hu]
    exact hψ a u
  obtain ⟨u, hu⟩ := mark_eq_or_reverse_of_trace_subset g (γ i).point (γ j)
    (show trace i ⊆ trace j by rw [ht])
  have hret (T : ℝ) : g.flow T (γ i).point = (γ i).point ↔
      g.flow T (γ j).point = (γ j).point := by
    rcases hu with hmark | hmark
    · rw [← hmark]
      exact shift_return_iff g (γ j).point u T
    · rw [← reverse_return_iff g (γ i).point T, ← hmark]
      exact shift_return_iff g (γ j).point u T
  have hT : (γ i).period = (γ j).period := by
    have hi := g.flow.minimalPeriod_le ((hret _).mpr (γ j).apply_period) (γ j).period_pos
    have hj := g.flow.minimalPeriod_le ((hret _).mp (γ i).apply_period) (γ i).period_pos
    rw [← (γ i).period_primitive, ← hp i] at hi
    rw [← (γ j).period_primitive, ← hp j] at hj
    exact le_antisymm hi hj
  obtain ⟨η, hηT, -, hnd, hcurve⟩ := hη a
  change η.period = (γ j).period at hηT
  rw [← hT] at hηT
  obtain ⟨w, hw, hsame⟩ := g.square_same_orbit (γ i).point ψ hzero s
  have hwT : h.flow (γ i).period w = w := Subtype.ext <|
    (hsame _).trans ((congrArg Subtype.val (γ i).apply_period).trans hw.symm)
  rw [hηT] at hnd
  have hnd' : h.NondegenerateReturn (h.flow u η.point) (γ i).period :=
    nondegenerateReturn_flow h u hnd
  have hn : h.NondegenerateReturn w (γ i).period := by
    rcases hu with hmark | hmark
    · have he : h.flow u η.point = w := Subtype.ext <|
        (hcurve u).trans ((congrArg Subtype.val hmark).trans hw.symm)
      exact he ▸ hnd'
    · let R : TangentBundle IB M → TangentBundle IB M := fun v ↦ ⟨v.proj, -v.snd⟩
      have he : h.flow u η.point = h.reverse w := Subtype.ext <|
        (hcurve u).trans ((congrArg Subtype.val hmark).trans (congrArg R hw.symm))
      have hv := nondegenerateReturn_reverse h ((reverse_return_iff h w _).mpr hwT) (he ▸ hnd')
      simpa only [h.reverse_involutive w] using hv
  let δ : h.flow.PeriodicTrajectory :=
    ⟨w, (γ i).period, (γ i).period_pos, hwT, h.exists_flow_ne w⟩
  exact ⟨δ, rfl, primitive_of_same_trajectory g h (γ i) δ (hp i) rfl hsame, hn, hsame⟩

/-- Reference-sphere form for the openness and density argument in §6. -/
theorem simultaneous_referenceOrbit_near [SecondCountableTopology M] {ι : Type*} [Fintype ι]
    (r g : G) (γ : ι → g.flow.PeriodicTrajectory)
    (hp : ∀ i, (γ i).period = (γ i).primitive.period)
    (W : Set g.conformalClass) (hW : W ∈ 𝓝 ⟨g, g.mem_conformalClass_self⟩) :
    ∃ h ∈ W, ∃ δ : ι → h.val.flow.PeriodicTrajectory,
      (∀ i, (δ i).period = (δ i).primitive.period) ∧
      (∀ i, h.val.NondegenerateReturn (δ i).point (δ i).period) ∧
      ∀ i, r.referenceOrbit h.val (δ i) = r.referenceOrbit g (γ i) := by
  obtain ⟨V, hsub, hV, hm⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, hU, he⟩ := isOpen_induced_iff.mp hV
  have hgu : g ∈ U := by
    change (⟨g, g.mem_conformalClass_self⟩ : g.conformalClass) ∈ Subtype.val ⁻¹' U
    rwa [he]
  obtain ⟨h, hh, hhc, hδ⟩ := simultaneous_conformal_perturbation_all g γ hp (hU.mem_nhds hgu)
  have hhv : (⟨h, hhc⟩ : g.conformalClass) ∈ V := by
    rw [← he]
    exact hh
  choose δ hT hpr hnd hcurve using hδ
  exact ⟨⟨h, hhc⟩, hsub hhv, δ, hpr, hnd, fun i ↦
    (reference_orbital_probabilities_of_same_trajectory r g h (γ i) (δ i) (hT i) (hcurve i)).2⟩

end Grassmannian.Surfaces.Alternative
