module
public import Optimization.Lift
public import Optimization.Joint
public import Grassmannian.Paper.Theorem_1_4.Distinct
public import Grassmannian.Geometry.UnitTangentBundle.Surface
import all Grassmannian.Paper.Theorem_1_4.Lemma_6_1.Proof
import Mathlib.MeasureTheory.Measure.Portmanteau
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Oriented orbital probabilities on an actual surface
The closure here consists of limits of single time-oriented probabilities.
It is not defined as a convex hull. This file separates the geometric
hypotheses from the deductions about symmetrization and distinct traces.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization
open Comparison

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) {I : Type*}

local notation "P" => ProbabilityMeasure g.Sphere
local notation "A" => C(M,ℝ)

/-- No symmetrization in the generating set. -/
def oriented : Set P :=
  closure (range (fun γ : g.flow.PeriodicTrajectory ↦ orbitProbability γ))

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem reverse_orbit (γ : g.flow.PeriodicTrajectory) :
    ∃ β : g.flow.PeriodicTrajectory, orbitProbability β = (orbitProbability γ).map g.reverse := by
  let _ := g.sphereSecondCountable
  have hr : g.flow γ.period (g.reverse γ.point) = g.reverse γ.point := by
    rw [g.flow_reverse]
    congr 1
    exact (γ.periodic (-γ.period)).symm.trans (by simp)
  let β : g.flow.PeriodicTrajectory :=
    ⟨g.reverse γ.point,γ.period,γ.period_pos,hr,g.exists_flow_ne _⟩
  refine ⟨β,?_⟩
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  let H := f.toContinuousMap
  change (∫ y, H y ∂(orbitProbability β : Measure g.Sphere)) =
    ∫ y, H y ∂((orbitProbability γ).map g.reverse).toMeasure
  rw [integral_orbitProbability,integral_map_probability]
  change _ = ∫ y, (H.comp g.reverse) y ∂(orbitProbability γ : Measure g.Sphere)
  rw [integral_orbitProbability]
  change (∫ t in (0:ℝ)..γ.period, H (g.flow t (g.reverse γ.point))) / γ.period = _
  have he := reverse_integral γ (fun z ↦ H (g.reverse z)) 0
  simp only [zero_sub] at he
  simp only [g.flow_reverse,ContinuousMap.comp_apply,he]

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem reverse_in_oriented (p : P) (hp : p ∈ oriented g) :
    p.map g.reverse ∈ oriented g := by
  have hc : Continuous (fun m : P ↦ m.map g.reverse) :=
    ProbabilityMeasure.continuous_map g.reverse.continuous
  refine closure_minimal ?_ (isClosed_closure.preimage hc) hp
  rintro _ ⟨γ,rfl⟩
  exact subset_closure (reverse_orbit g γ)

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
theorem invariant_in_oriented (p : P) (hp : p ∈ oriented g) (t : ℝ) :
    p.map (g.flow t) = p := by
  have hc : IsClosed {m : P | m.map (g.flow t) = m} :=
    isClosed_eq (ProbabilityMeasure.continuous_map (g.flow.continuous_toFun t)) continuous_id
  refine closure_minimal ?_ hc hp
  rintro _ ⟨γ,rfl⟩
  exact flow_map_orbitProbability γ t

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [ConnectedSpace M] in
/-- Projecting the joint convex image commutes with convex combinations,
including on a specified current fiber. -/
theorem convex_projected (J : P → I → ℝ)
    (hv : Convex ℝ ((fun p ↦ (functional p,J p)) '' oriented g)) (β : I → ℝ) :
    Convex ℝ ((functional ∘ (fun p : P ↦ p.map g.base)) '' fiber (oriented g) J β) := by
  have h := convex_fiber (proj := id) hv β
  rintro _ ⟨x,hx,rfl⟩ _ ⟨y,hy,rfl⟩ a b ha hb hab
  obtain ⟨z,hz,he⟩ := h ⟨x,hx,rfl⟩ ⟨y,hy,rfl⟩ ha hb hab
  refine ⟨z,hz,ContinuousLinearMap.ext fun H ↦ ?_⟩
  change (∫ w, H w ∂(z.map g.base).toMeasure) =
    a * (∫ w, H w ∂(x.map g.base).toMeasure) + b * (∫ w, H w ∂(y.map g.base).toMeasure)
  rw [integral_map_probability,integral_map_probability,integral_map_probability]
  exact congrArg (fun L : WeakDual ℝ C(g.Sphere,ℝ) ↦ L (H.comp g.base)) he

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] in
/-- Passing to the midpoint inside the *single-orbit* closure is a real
deduction from joint convexity and reversal. -/
theorem even_in_fiber (J : P → I → ℝ)
    (hv : Convex ℝ ((fun p ↦ (functional p,J p)) '' oriented g))
    (hr : ∀ p ∈ oriented g, J (p.map g.reverse) = J p)
    (p : P) (hp : p ∈ oriented g) :
    ∃ r ∈ oriented g, r.map g.reverse = r ∧ J r = J p ∧ r.map g.base = p.map g.base := by
  let _ := g.sphereSecondCountable
  let q := p.map g.reverse
  obtain ⟨r,hrr,he⟩ := hv ⟨p,hp,rfl⟩ ⟨q,reverse_in_oriented g p hp,rfl⟩
    (show (0:ℝ) ≤ 1/2 by norm_num) (show (0:ℝ) ≤ 1/2 by norm_num)
    (show (1:ℝ)/2+1/2=1 by norm_num)
  have hj : J r = (1/2:ℝ) • J p + (1/2:ℝ) • J q := congrArg Prod.snd he
  rw [show J q = J p from hr p hp,← add_smul,show (1:ℝ)/2+1/2=1 by norm_num,one_smul] at hj
  have hmid : r = midpointProbability p q := by
    apply ProbabilityMeasure.toMeasure_injective
    apply ext_of_forall_integral_eq_of_IsFiniteMeasure
    intro H
    change (∫ z, H.toContinuousMap z ∂r.toMeasure) =
      ∫ z, H.toContinuousMap z ∂(midpointProbability p q).toMeasure
    rw [integral_midpointProbability]
    have hh : (∫ z, H z ∂r.toMeasure) =
        (1/2:ℝ) * (∫ z, H z ∂p.toMeasure) + (1/2:ℝ) * (∫ z, H z ∂q.toMeasure) :=
      congrArg (fun L : WeakDual ℝ C(g.Sphere,ℝ) ↦ L H.toContinuousMap) (congrArg Prod.fst he)
    change (∫ z, H z ∂r.toMeasure) =
      ((∫ z, H z ∂p.toMeasure) + ∫ z, H z ∂q.toMeasure) / 2
    rw [hh]; ring
  refine ⟨r,hrr,?_,hj,?_⟩
  · rw [hmid,map_midpointProbability _ _ g.reverse.continuous.measurable]
    have hq : q.map g.reverse = p := by
      unfold q
      rw [map_probability_comp _ g.reverse.continuous.measurable g.reverse.continuous.measurable,
        g.reverse_involutive.comp_self]
      exact ProbabilityMeasure.toMeasure_injective Measure.map_id
    rw [hq,midpointProbability_comm]
  · rw [hmid,map_midpointProbability _ _ g.base.continuous.measurable]
    have hq : q.map g.base = p.map g.base := by
      unfold q
      rw [map_probability_comp _ g.reverse.continuous.measurable g.base.continuous.measurable,
        show g.base ∘ g.reverse = (g.base : g.Sphere → M) from funext g.base_reverse]
    rw [hq,midpointProbability_self]

end Grassmannian.Optimization

