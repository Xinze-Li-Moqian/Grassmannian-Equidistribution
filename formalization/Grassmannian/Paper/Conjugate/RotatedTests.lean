module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.Analysis.Fourier.OneSidedTests
import Grassmannian.Analysis.Fourier.Expansion
import Grassmannian.Analysis.Fourier.Projection
import all Grassmannian.Analysis.Fourier.Szego

/-!
# Propagating a constant representative through fibre rotations

The series in the conclusion of positiveModes determines the completion on
smooth tests. Its strictly negative modes vanish, as do those of a constant.
Subtract the constant before rotating tests, working with the same Liouville
density throughout.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

open Grassmannian Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "m₀" => pairing (liouville g)
local notation "Θ" => AddCircle (2 * π)

/-- The limit in the manuscript's positive series agrees on tests with the construction
in the proof of the Szegő projection theorem. -/
private theorem positiveSeries_eq (μ : ProbabilityMeasure S) (F : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ m₀ f +
        2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f)
        atTop (𝓝 (F f))) →
    ∀ f, SmoothTest o f → F f = positiveCompletion (o := o) m₀ (pairing μ.toMeasure) f := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro hseries f hf
  have h := positive_summable (hasSum_dualMode (pairing_distribution μ.toMeasure) hf)
  exact tendsto_nhds_unique (hseries f hf)
    ((h.hasSum.tendsto_sum_nat.const_mul (2 : ℂ)).const_add (m₀ f))

/-- The zeroth coefficient is one in Liouville density, positive coefficients are doubled,
and all negative coefficients vanish. -/
theorem positiveSeries_mode (μ : ProbabilityMeasure S) (F : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ m₀ f +
        2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f)
        atTop (𝓝 (F f))) →
    ∀ {f : S → ℂ}, SmoothTest o f → ∀ k : ℤ,
      F (dualMode o k f) = if k = 0 then m₀ f else
        if 0 < k then 2 * pairing μ.toMeasure (dualMode o k f) else 0 := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro hseries f hf k
  rw [positiveSeries_eq g o μ F hseries _ (smooth_dualMode hf k)]
  exact positive_mode (pairing_distribution μ.toMeasure) (liouville_modes g o hf k)

/-- The abstract propagation step for any distribution supported in nonnegative modes. -/
theorem rotated_constant_of_nonnegative (F : D) (c : ℂ) (U : Set S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o F → (∀ k : ℤ, k < 0 → HasMode o F k (fun _ ↦ 0)) →
    IsOpen U → RepresentsOn o (liouville g) F (fun _ ↦ c) U →
    ∀ t : Θ, RepresentsOn o (liouville g) F (fun _ ↦ c) (turn o t '' U) := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro hF hneg hU hrep t
  let w : D := fun f ↦ F f - c * m₀ f
  have hw : IsDistribution o w := hF.sub ((pairing_distribution _).const_mul c)
  have hn (k : ℤ) (hk : k < 0) : HasMode o w k (fun _ ↦ 0) := by
    intro f hf
    simp only [w, hneg k hk _ hf, liouville_modes g o hf k, hk.ne, ite_false, mul_zero, sub_zero]
  have hz (f : S → ℂ) (hf : SmoothTest o f) (hs : tsupport f ⊆ U) : w f = 0 := by
    simp only [w, hrep.2 f hf hs, functionPairing, pairing, integral_const_mul, sub_self]
  refine ⟨fun z _ ↦ smoothTest_const c z, fun f hf hs ↦ ?_⟩
  have h := hw.zero_on_rotated hn hU hz t hf hs
  simpa only [w, functionPairing, pairing, integral_const_mul] using sub_eq_zero.mp h

/-- A constant representative of the positive series propagates to every fibre rotation.
Only the series on smooth tests is needed, with no separate regularity hypothesis. -/
theorem rotated_constant (μ : ProbabilityMeasure S) (F : D) (c : ℂ) (U : Set S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ m₀ f +
        2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f)
        atTop (𝓝 (F f))) →
    IsOpen U → RepresentsOn o (liouville g) F (fun _ ↦ c) U →
    ∀ t : Θ, RepresentsOn o (liouville g) F (fun _ ↦ c) (turn o t '' U) := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro hseries hU hrep
  have hm : IsDistribution o (pairing μ.toMeasure) := pairing_distribution _
  have he := positiveSeries_eq g o μ F hseries
  have hcan := positive_distribution (m := m₀) (pairing_distribution _) hm
    (fun hf k ↦ smooth_dualMode hf k)
    (fun hf ↦ positive_summable (hasSum_dualMode hm hf))
  have hF : IsDistribution o F := by
    refine ⟨fun f h hf hh ↦ ?_, fun a f hf ↦ ?_, fun ψ hψ ↦ ?_⟩
    · rw [he _ (hf.add hh), he f hf, he h hh]
      exact hcan.1 f h hf hh
    · rw [he _ ((smoothTest_const a).mul hf), he f hf]
      exact hcan.2.1 a f hf
    · exact (hcan.2.2 ψ hψ).congr (fun n ↦ (he _ (hψ.1 n)).symm)
  apply rotated_constant_of_nonnegative g o F c U hF _ hU hrep
  intro k hk f hf
  simp only [positiveSeries_mode g o μ F hseries hf k, hk.ne, not_lt_of_ge hk.le, ite_false]

end Grassmannian.Surfaces
