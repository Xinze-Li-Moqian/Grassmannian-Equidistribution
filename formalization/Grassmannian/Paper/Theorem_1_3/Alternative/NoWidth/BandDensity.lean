module

public import Grassmannian.Dynamics.Contact.Band.Basic
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.TorusDensity

/-! # A conjugate action-angle band has unbounded central projected density -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology NNReal ENNReal

namespace Grassmannian.NoWidth.Band

open Grassmannian.Surfaces.Alternative.Torus

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  {g : SmoothMetric B M} (b : Band g)

local notation "IB" => 𝓘(ℝ, B)
local notation "IP" => 𝓘(ℝ, Plane)
local notation "H" => @AddCircle.haarAddCircle (1 : ℝ) _

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem central_smooth (θ : Phase) :
    ContMDiffAt IP (IB).tangent ∞ (fun y ↦ (b.F (angleChart θ y, 0)).val) 0 := by
  have hc := (b.chart 0 (by simpa using b.pos) θ).1
  have hi : ContMDiffAt IP 𝓘(ℝ, Space) ∞ (fun y : Plane ↦ (y, (0 : ℝ))) 0 :=
    contMDiffAt_id.prodMk_space contMDiffAt_const
  have h := hc.comp_of_eq hi rfl
  simp only [Function.comp_def, shift, add_zero] at h
  exact h

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem center_smooth (θ : Phase) :
    ContMDiffAt IP IB 1 (fun y ↦ g.base (b.F (angleChart θ y, 0))) 0 := by
  have h := (Bundle.contMDiffAt_proj (n := ∞) (fun x : M ↦ TangentSpace IB x)).comp 0
    (central_smooth b θ)
  exact h.of_le (by simp)

omit [MeasurableSpace M] [BorelSpace M] in
/-- Rank loss on the central torus in local angle coordinates. -/
theorem central_singular :
    ∃ θ : Phase, ¬ Function.Injective (mfderiv IP IB
      (fun y ↦ g.base (b.F (angleChart θ y, 0))) 0) :=
  central_rank_loss g (fun θ i ↦ b.F (θ, i)) b.v
    (fun θ ↦ (central_smooth b θ).mdifferentiableAt (by simp))
    b.inK (b.move 0 (by simpa using b.pos))

/-- No finite constant bounds the projected Haar law of the central
torus by the normalized Riemannian area. -/
theorem no_bounded_density :
    ¬ ∃ C : ℝ≥0, Measure.map (fun θ ↦ g.base (b.F (θ, 0))) ((H).prod (H)) ≤
      (C : ℝ≥0∞) • g.areaProbability.toMeasure := by
  obtain ⟨θ, hθ⟩ := central_singular b
  exact no_bounded_density_at g (fun x ↦ g.base (b.F (x, 0)))
    (continuous_of_angleChart (fun a ↦ (center_smooth b a).continuousAt)) θ (center_smooth b θ) hθ

end Grassmannian.NoWidth.Band
