module
public import Optimization.Angular
public import Optimization.Energy
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.MeasureTheory.Function.LpSpace.Basic

/-!
# What the per-mode identities imply for uniqueness
The geometric and analytic obligations have distinct fields. In particular,
no identity after summation and no injectivity are hypotheses. The testing
sets can consist of real and imaginary angular tensors in local frames.
-/

@[expose] public noncomputable section
open Filter Real Set MeasureTheory
open scoped Topology
namespace Grassmannian.Optimization.Angular

variable {Y M Z : Type*} [TopologicalSpace Y] [CompactSpace Y]
  [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace M] [MeasurableSpace Z]

/-- Data for the signed difference of two even probabilities with equal
base projection. The parameter I is the actual quadratic crossing rate. -/
structure Modes (p q : ProbabilityMeasure Y) (A : Measure M) (μ : Measure Z) (I : ℝ) where
  θ : Z → ℝ
  s : Z → ℝ
  hθ : Measurable θ
  transverse : ∀ᵐ z ∂μ, Real.sin (θ z) ≠ 0
  hs : Integrable s μ
  crossing : (∫ z, s z ∂μ) = I
  amplitude : ℕ → M → ℝ
  finite : ∀ n, Integrable (fun x ↦ (amplitude n x)^2) A
  identity : ∀ n, (∫ z, s z * kernel n (θ z) ∂μ) = -(∫ x, (amplitude n x)^2 ∂A)
  tests : ℕ → Set C(Y,ℝ)
  total : Dense (↑(Submodule.span ℝ (⋃ n, tests n)) : Set C(Y,ℝ))
  pairing : ∀ n, (∀ᵐ x ∂A, amplitude n x = 0) →
    ∀ H ∈ tests n, Greedy.evalLaw p H = Greedy.evalLaw q H

variable {p q : ProbabilityMeasure Y} {A : Measure M} {μ : Measure Z} {I : ℝ}

theorem Modes.energy_identity (d : Modes p q A μ I) :
    HasSum (fun n ↦ coeff n * ∫ x, (d.amplitude n x)^2 ∂A) (-I) := by
  simpa only [d.crossing] using energy d.hθ d.transverse d.hs _ d.identity

theorem Modes.unique [HasOuterApproxClosed Y] (d : Modes p q A μ I) (h : I = 0) :
    p = q := by
  have hz := (strict_energy d.hθ d.transverse d.hs _
    (fun n ↦ integral_nonneg (fun x ↦ sq_nonneg _)) d.identity).2.mp (d.crossing.trans h)
  have he : (fun H ↦ Greedy.evalLaw p H) = (fun H ↦ Greedy.evalLaw q H) := by
    apply Continuous.ext_on d.total (Greedy.evalLaw p).continuous (Greedy.evalLaw q).continuous
    intro H hH
    change Greedy.evalLaw p H = Greedy.evalLaw q H
    induction hH using Submodule.span_induction with
    | mem J hJ =>
      obtain ⟨n,hJn⟩ := mem_iUnion.mp hJ
      have hzero := (integral_eq_zero_iff_of_nonneg
        (fun _ ↦ sq_nonneg _) (d.finite n)).mp (hz n)
      exact d.pairing n (hzero.mono fun x hx ↦ sq_eq_zero_iff.mp hx) J hJn
    | zero => simp
    | add a b _ _ ha hb => simp only [map_add,ha,hb]
    | smul t a _ ha => simp only [map_smul,ha]
  apply ProbabilityMeasure.toMeasure_injective
  exact ext_of_forall_integral_eq_of_IsFiniteMeasure fun H ↦ congrFun he H.toContinuousMap

/-- On a no-conjugate-points surface the actual crossing pairing factors
through unoriented currents. No symmetry of the ordered form is needed. -/
theorem joint_unique [HasOuterApproxClosed Y] {C : Type*}
    (J : ProbabilityMeasure Y → C) (B : C → C → ℝ)
    (d : Modes p q A μ (B (J p) (J p) - B (J p) (J q) - B (J q) (J p) + B (J q) (J q)))
    (h : J p = J q) : p = q :=
  d.unique (by rw [h]; ring)

end Grassmannian.Optimization.Angular

