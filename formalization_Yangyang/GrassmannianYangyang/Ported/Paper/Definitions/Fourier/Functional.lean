-- Ported from formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean (last changed 7f9e95840, sha256 e06252603136e112974f2bb97fee678e64b83d684190575788cc860bfd58fd57).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Fourier.Tests
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-!
# Scalar distributions relative to a smooth probability density

On a compact manifold the scalar tests carry the topology of uniform
convergence of derivatives of every fixed order in compact chart subsets.
We use complex bilinear pairing. Only the values of the functional on
smooth tests enter the definition, its continuity, or equality.
-/

@[expose] public noncomputable section

open scoped ComplexConjugate

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent Microlocal

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {z : UnitTangent 𝓘(ℝ, B) M}
  {f g : UnitTangent 𝓘(ℝ, B) M → ℂ}

variable (o) in
def TestNull (ψ : ℕ → SM → ℂ) : Prop :=
  (∀ n, SmoothTest o (ψ n)) ∧ TendstoUniformly ψ 0 atTop ∧
  ∀ (c : AngularFrame o ∞) (K : Set ℰ), IsCompact K → K ⊆ c.target ι →
    ∀ k : ℕ, TendstoUniformlyOn
      (fun n ↦ iteratedFDeriv ℝ k (ψ n ∘ (c.chart ι).symm)) 0 atTop K

variable (o) in
def IsDistribution (u : (SM → ℂ) → ℂ) : Prop :=
  (∀ f g, SmoothTest o f → SmoothTest o g → u (fun z ↦ f z + g z) = u f + u g) ∧
  (∀ (a : ℂ) f, SmoothTest o f → u (fun z ↦ a * f z) = a * u f) ∧
  ∀ ψ, TestNull o ψ → Tendsto (fun n ↦ u (ψ n)) atTop (𝓝 0)

variable (o) in
def IsRealDistribution (u : (SM → ℂ) → ℂ) : Prop :=
  ∀ f, SmoothTest o f → u (fun z ↦ conj (f z)) = conj (u f)

variable {u v : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

theorem IsDistribution.const_mul (hu : IsDistribution o u) (a : ℂ) :
    IsDistribution o (fun f ↦ a * u f) := by
  refine ⟨fun f g hf hg ↦ ?_, fun b f hf ↦ ?_, fun ψ hψ ↦ ?_⟩
  · dsimp only
    rw [hu.1 f g hf hg, mul_add]
  · dsimp only
    rw [hu.2.1 b f hf, mul_left_comm]
  · simpa using (hu.2.2 ψ hψ).const_mul a

theorem IsDistribution.sub (hu : IsDistribution o u) (hv : IsDistribution o v) :
    IsDistribution o (fun f ↦ u f - v f) := by
  refine ⟨fun f g hf hg ↦ ?_, fun b f hf ↦ ?_, fun ψ hψ ↦ ?_⟩
  · dsimp only
    rw [hu.1 f g hf hg, hv.1 f g hf hg]
    ring
  · dsimp only
    rw [hu.2.1 b f hf, hv.2.1 b f hf, mul_sub]
  · simpa using (hu.2.2 ψ hψ).sub (hv.2.2 ψ hψ)

variable [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]

def pairing (μ : Measure SM) (f : SM → ℂ) : ℂ := ∫ z, f z ∂μ

omit [BorelSpace (UnitTangent 𝓘(ℝ, B) M)] in
theorem pairing_real (μ : Measure SM) : IsRealDistribution o (pairing μ) :=
  fun _ _ ↦ integral_conj

variable [CompactSpace M]

theorem pairing_distribution (μ : Measure SM) [IsFiniteMeasure μ] :
    IsDistribution o (pairing μ) := by
  have := UnitTangent.compactSpace IB M
  have h (f : SM → ℂ) (hf : SmoothTest o f) : Integrable f μ :=
    hf.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  refine ⟨fun f g hf hg ↦ integral_add (h f hf) (h g hg),
    fun a f _ ↦ integral_const_mul a f, fun ψ hψ ↦ ?_⟩
  unfold pairing
  have hs := Metric.tendstoUniformly_iff.mp hψ.2.1 1 one_pos
  have ht : Tendsto (fun n ↦ ∫ z, ψ n z ∂μ) atTop (𝓝 (∫ _ : SM, (0 : ℂ) ∂μ)) := by
    refine tendsto_integral_filter_of_dominated_convergence (fun _ ↦ 1)
      (Eventually.of_forall fun n ↦ (h _ (hψ.1 n)).aestronglyMeasurable) ?_
      (integrable_const _) (Eventually.of_forall fun z ↦ hψ.2.1.tendsto_at z)
    filter_upwards [hs] with n hn
    exact Eventually.of_forall fun z ↦ by simpa [dist_comm] using (hn z).le
  simpa using ht

end GrassmannianEquidistribution.Surface
