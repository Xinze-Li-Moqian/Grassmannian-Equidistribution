module
public import Optimization.Rates
import Mathlib.Tactic.Ring
import Mathlib.MeasureTheory.Measure.FiniteMeasureProd
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic
import Mathlib.Analysis.Fourier.AddCircle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric ENNReal
namespace Grassmannian.Optimization.Windows
open Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  (g : SmoothMetric B M)
local notation "S" => g.Sphere
local notation "P" => ProbabilityMeasure S

omit [Fact (finrank ℝ B = 2)] in
private theorem cross_swap (s : ℝ) (z w : S) (h : (z,w) ∈ cross g s) : (w,z) ∈ cross g s := by
  obtain ⟨a,ha,b,hb,he,hn,hr⟩ := h
  refine ⟨b,hb,a,ha,he.symm,Ne.symm hn,?_⟩
  intro e
  exact hr ((g.reverse_involutive _).symm.trans (congrArg g.reverse e.symm))

omit [Fact (finrank ℝ B = 2)] in
private theorem cross_flip (s : ℝ) (z w : S) (h : (z,w) ∈ cross g s) :
    (z,g.reverse (g.flow s w)) ∈ cross g s := by
  obtain ⟨a,ha,b,⟨hb,hbs⟩,he,hn,hr⟩ := h
  refine ⟨a,ha,s-b,⟨by linarith, by linarith⟩,?_⟩
  change g.base (g.flow a z) = g.base (g.flow (s-b) (g.reverse (g.flow s w))) ∧
    g.flow a z ≠ g.flow (s-b) (g.reverse (g.flow s w)) ∧
    g.flow a z ≠ g.reverse (g.flow (s-b) (g.reverse (g.flow s w)))
  rw [g.flow_reverse,← Flow.map_add,show -(s-b)+s = b by ring,g.base_reverse,
    g.reverse_involutive]
  exact ⟨he,hr,hn⟩

variable [SecondCountableTopology M]
private theorem sym_right (s : ℝ) (p : P) (γ : g.flow.PeriodicTrajectory) :
    (p.toMeasure.prod (symmetrizedOrbit g.reverse γ).toMeasure) (cross g s) =
    (p.toMeasure.prod (orbitProbability γ).toMeasure) (cross g s) := by
  let _ := g.sphereSecondCountable
  let μ := (orbitProbability γ).toMeasure
  let F := fun w ↦ g.reverse (g.flow s w)
  have hr : μ.map F = ((orbitProbability γ).map g.reverse).toMeasure := by
    have hi : μ.map (g.flow s) = μ :=
      congrArg ProbabilityMeasure.toMeasure (flow_map_orbitProbability γ s)
    change μ.map (g.reverse ∘ g.flow s) = μ.map g.reverse
    rw [← Measure.map_map g.reverse.continuous.measurable (g.flow.continuous_toFun s).measurable,hi]
  have hF : Measurable F :=
    g.reverse.continuous.measurable.comp (g.flow.continuous_toFun s).measurable
  have he : (Prod.map id F) ⁻¹' cross g s = cross g s := by
    ext ⟨z,w⟩
    refine ⟨fun h ↦ ?_,cross_flip g s z w⟩
    have hf : F (F w) = w := by
      unfold F
      rw [g.flow_reverse,← Flow.map_add,neg_add_cancel,Flow.map_zero_apply,g.reverse_involutive]
    exact hf ▸ (show (z,F (F w)) ∈ cross g s from cross_flip g s z (F w) h)
  have hv : (p.toMeasure.prod (μ.map F)) (cross g s) =
      (p.toMeasure.prod μ) (cross g s) := by
    have h := Measure.map_prod_map p.toMeasure μ measurable_id hF
    rw [Measure.map_id] at h
    rw [h,Measure.map_apply (measurable_id.prodMap hF) (open_cross g s).measurableSet,he]
  change (p.toMeasure.prod ((2:ℝ≥0∞)⁻¹ • (μ + ((orbitProbability γ).map g.reverse).toMeasure)))
    (cross g s) = (p.toMeasure.prod μ) (cross g s)
  rw [← hr, Measure.prod_smul_right, Measure.prod_add, smul_apply, add_apply,hv,
    smul_eq_mul, ← two_mul, ← mul_assoc,
    ENNReal.inv_mul_cancel (by norm_num : (2:ℝ≥0∞) ≠ 0) (by simp),one_mul]

private theorem swap_mass (s : ℝ) (p q : P) :
    (p.toMeasure.prod q.toMeasure) (cross g s) = (q.toMeasure.prod p.toMeasure) (cross g s) := by
  let _ := g.sphereSecondCountable
  have h : Prod.swap ⁻¹' cross g s = cross g s := by
    ext ⟨z,w⟩
    exact ⟨cross_swap g s w z,cross_swap g s z w⟩
  rw [←Measure.prod_swap (μ := q.toMeasure) (ν := p.toMeasure),
    Measure.map_apply measurable_swap (open_cross g s).measurableSet,h]

theorem sym_rate (s : ℝ) (γ : g.flow.PeriodicTrajectory) :
    rate g s (symmetrizedOrbit g.reverse γ) = rate g s (orbitProbability γ) := by
  change (Measure.prod (symmetrizedOrbit g.reverse γ).toMeasure
      (symmetrizedOrbit g.reverse γ).toMeasure (cross g s)).toReal / s^2 =
    (Measure.prod (orbitProbability γ).toMeasure
      (orbitProbability γ).toMeasure (cross g s)).toReal / s^2
  rw [sym_right g s, swap_mass g s (symmetrizedOrbit g.reverse γ) (orbitProbability γ),
    sym_right g s]

end Grassmannian.Optimization.Windows

