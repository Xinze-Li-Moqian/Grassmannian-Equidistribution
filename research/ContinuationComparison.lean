import Grassmannian
open MeasureTheory Filter TopologicalSpace Module Set Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Distributions RealInnerProductSpace
open scoped Grassmannian.SmoothMetric
open Grassmannian Grassmannian.Surface
open Grassmannian.Microlocal

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (ha : g.IsAnalytic)

local notation "S" => UnitSphere g
local notation "Plane" => ℝ × ℝ
local notation "Φ" => geodesicFlow g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "IB" => 𝓘(ℝ, B)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)
local notation "RA" => IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)
local notation "RS" => IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x)
local notation "D" => (S → ℂ) → ℂ

/-- The positive-mode limit on smooth tests suffices. No wavefront or regularity
hypothesis on the given functional is needed. -/
theorem continuation_of_limits (ha : g.IsAnalytic)
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    (u : D) (a : ℂ) (V : Set S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n,
        ∫ z, dualMode o ((k:ℤ)+1) f z ∂μ.toMeasure) atTop (𝓝 (u f))) →
    IsOpen V → V.Nonempty → RepresentsOn o (liouville g) u (fun _ ↦ a) V →
    a = 0 ∧ μ = liouville g ∧ ∀ f : S → ℂ, SmoothTest o f → u f = 0 := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  intro hlim hV hn hu
  obtain ⟨v, hv, hexp, _, _⟩ := positivePart g o ha μ h
  have he (f : S → ℂ) (hf : SmoothTest o f) : v f = u f :=
    tendsto_nhds_unique (hv.2 f hf) (hlim f hf)
  have hrep : RepresentsOn o (liouville g) v (fun _ ↦ a) V :=
    ⟨hu.1, fun f hf ht ↦ (he f hf).trans (hu.2 f hf ht)⟩
  have hg := propagate g o ha v a V hexp.1 hexp.2.1 hV hn hrep
    (propagate_rotation_tests g o arc_unique μ v a hv.2)
  exact recoverPositivePart g o ha μ h u a hlim (fun f hf ↦ (he f hf).symm.trans (hg f hf))

#print axioms continuation_of_limits
end Grassmannian.Surfaces
