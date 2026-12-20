module

public import Grassmannian.Analysis.Fourier.VerticalModes
import Grassmannian.Analysis.Fourier.Expansion
import Grassmannian.Analysis.Fourier.Projection
import Grassmannian.Geometry.Liouville.FlowInvariance
import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.Paper.Theorem_1_3.Alternative.RotatedTests

/-!
# The strictly positive Fourier part for smooth metrics

The completion F in the earlier Fourier construction uses a constant mode
and doubles every positive mode. The distribution u used in the rigidity
argument removes that constant and restores the original coefficients.
-/

@[expose] public noncomputable section

open scoped ComplexConjugate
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

/-- Literal undoubling in the bilinear pairing with normalized Liouville density. -/
def strictPart (F : D) : D :=
  letI : R := ⟨g.toRiemannianMetric⟩
  fun f ↦ (1 / 2 : ℂ) * (F f - m₀ f)

/-- The positive series converges unconditionally against each smooth test. -/
theorem strictPart_hasSum (μ : ProbabilityMeasure S) (F : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ m₀ f +
        2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f)
        atTop (𝓝 (F f))) →
    ∀ f : S → ℂ, SmoothTest o f →
      HasSum (fun n : ℕ ↦ pairing μ.toMeasure (dualMode o ((n : ℤ) + 1) f)) (strictPart g F f) := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro hseries f hf
  have hs : Summable (fun n : ℕ ↦ pairing μ.toMeasure (dualMode o ((n : ℤ) + 1) f)) :=
    (hasSum_dualMode (pairing_distribution μ.toMeasure) hf).summable.comp_injective
      ((add_left_injective 1).comp Nat.cast_injective)
  have he := tendsto_nhds_unique (hseries f hf)
    ((hs.hasSum.tendsto_sum_nat.const_mul (2 : ℂ)).const_add (m₀ f))
  convert hs.hasSum using 1
  unfold strictPart
  rw [he]
  ring

/-- The smooth-metric completion supplies an invariant positive part with zero modes
at every index at most one. The last identity reads μ = 1 + 2 Re u on complex tests. -/
theorem positivePart_smooth (μ : ProbabilityMeasure S) (hμ : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∃ F : D, (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ m₀ f +
        2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f)
        atTop (𝓝 (F f))) ∧
      let u := strictPart g F
      IsDistribution o u ∧ WeakFirstIntegral o u ∧
      (∀ k : ℤ, k ≤ 1 → HasMode o u k (fun _ ↦ 0)) ∧
      (∀ f : S → ℂ, SmoothTest o f →
      HasSum (fun n : ℕ ↦ pairing μ.toMeasure (dualMode o ((n : ℤ) + 1) f)) (u f)) ∧
      ∀ f : S → ℂ, SmoothTest o f →
        pairing μ.toMeasure f = m₀ f + u f + conj (u (fun z ↦ conj (f z))) := by
  let : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨F, ⟨hF, hseries⟩, hreal, hflow, hzero, hone⟩ :=
    (positiveModes g o).1 (pairing μ.toMeasure) ((positiveModes g o).2 μ hμ)
  have hm : IsDistribution o m₀ := pairing_distribution _
  have hL := (positiveModes g o).2 (liouville g)
    (g.liouville_admissible_oriented (liouvilleInvariance B M) o)
  refine ⟨F, hseries, (hF.sub hm).const_mul _, ?_, ?_,
    strictPart_hasSum g o μ F hseries, ?_⟩
  · intro f hf
    simp only [strictPart, hflow f hf, hL.2.2.1 f hf, sub_self, mul_zero]
  · intro k hk f hf
    unfold strictPart
    rcases lt_trichotomy k 0 with hk' | rfl | hk'
    · have hn : m₀ (dualMode o k f) = 0 := by
        rw [← hL.2.2.2.1 _ (smooth_dualMode hf k), dualMode_dualMode]
        simp [hk'.ne', pairing]
      simp only [positiveSeries_mode g o μ F hseries hf k, hk'.ne, not_lt_of_ge hk'.le,
        ite_false, hn, sub_self, mul_zero]
    · rw [hzero f hf, hL.2.2.2.1 f hf, sub_self, mul_zero]
    · have he : k = 1 := by omega
      rw [he, hone f hf, hL.2.2.2.2 f hf, sub_self, mul_zero]
  · intro f hf
    rw [← hreal f hf]
    simp only [strictPart, map_mul, map_div₀, map_sub, map_one, map_ofNat,
      pairing_real (o := o) _ f hf, starRingEnd_self_apply]
    ring

end Grassmannian.Surfaces
