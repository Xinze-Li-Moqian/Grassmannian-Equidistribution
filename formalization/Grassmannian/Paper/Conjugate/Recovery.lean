module

public import Grassmannian.Analysis.Fourier.VerticalModes
import Grassmannian.Analysis.Fourier.Tests.Bump
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt

/-!
# Recovering the probability from the constant positive completion

The normalized constant is fixed by the zeroth mode. The smooth complex tests
form a self-adjoint algebra separating points, hence determine a finite measure.
-/

@[expose] public noncomputable section

open scoped ComplexConjugate
open BoundedContinuousFunction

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

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Separation by smooth tests requires only the smooth angular atlas. -/
theorem probability_eq_of_smooth_tests (μ ν : ProbabilityMeasure S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f, SmoothTest o f → pairing μ.toMeasure f = pairing ν.toMeasure f) → μ = ν := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : CompactSpace S := g.sphere_compact
  let : MetrizableSpace S := g.sphereMetrizable
  let : MetricSpace S := TopologicalSpace.metrizableSpaceMetric S
  let : SecondCountableTopology S := g.sphereSecondCountable
  let : BorelSpace S := g.sphereBorel
  intro heq
  let A : StarSubalgebra ℂ (S →ᵇ ℂ) :=
    { carrier := {f | SmoothTest o f}
      zero_mem' := smoothTest_const 0
      one_mem' := smoothTest_const 1
      add_mem' := fun hf hg ↦ SmoothTest.add hf hg
      mul_mem' := fun hf hg ↦ SmoothTest.mul hf hg
      algebraMap_mem' := smoothTest_const
      star_mem' := fun hf ↦ SmoothTest.conj hf }
  have hsep : (A.map (toContinuousMapStarₐ ℂ)).SeparatesPoints := by
    intro z w hzw
    obtain ⟨ψ, hψ, hs, _, hz⟩ := exists_direction_bump o
      (isOpen_compl_singleton.mem_nhds (show z ∈ ({w} : Set S)ᶜ from hzw))
    have hw : ψ w = 0 := image_eq_zero_of_notMem_tsupport fun h ↦ hs h (mem_singleton _)
    let f : S →ᵇ ℂ := mkOfCompact ⟨fun y ↦ (ψ y : ℂ), hψ.continuous⟩
    exact ⟨fun y ↦ (ψ y : ℂ), ⟨_, StarSubalgebra.mem_map.mpr ⟨f, hψ, rfl⟩, rfl⟩,
      by simp [hz, hw]⟩
  apply ProbabilityMeasure.toMeasure_injective
  exact ext_of_forall_mem_subalgebra_integral_eq_of_polish hsep (fun f hf ↦ heq f hf)

/-- A constant completion with the prescribed zeroth mode recovers normalized Liouville. -/
theorem probability_of_constant (μ : ProbabilityMeasure S) (F : D) (c : ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ f, SmoothTest o f →
      (F f + conj (F (fun z ↦ conj (f z)))) / 2 = pairing μ.toMeasure f) →
    HasMode o F 0 m₀ →
    RepresentsOn o (liouville g) F (fun _ ↦ c) univ → c = 1 ∧ μ = liouville g := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro hreal hzero hrep
  have hF (f : S → ℂ) (hf : SmoothTest o f) : F f = c * m₀ f := by
    rw [hrep.2 f hf (subset_univ _)]
    exact integral_const_mul _ _
  have hc : c = 1 := by
    have h := hzero (fun _ ↦ 1) (smoothTest_const 1)
    have h₁ : dualMode o 0 (fun _ ↦ 1) = fun _ ↦ 1 := by
      funext z
      simp [dualMode_zero]
    rw [h₁, hF _ (smoothTest_const 1)] at h
    simpa [pairing] using h
  refine ⟨hc, probability_eq_of_smooth_tests g o μ (liouville g) ?_⟩
  intro f hf
  rw [← hreal f hf, hF f hf, hF (fun z ↦ conj (f z)) hf.conj,
    pairing_real (o := o) _ f hf, hc, one_mul, one_mul, starRingEnd_self_apply]
  ring

end Grassmannian.Surfaces
