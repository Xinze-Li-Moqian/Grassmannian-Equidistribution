module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.IntrinsicTests
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.DensityRatio
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.LieDerivative

/-! # Proposition 3.4. Passing from the invariant probability to the density equation -/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface

open Microlocal AngularFrame

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "IE" => 𝓘(ℝ, ℰ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "CS" => AngularFrame.chartedSpace o ι
local notation "IM" => AngularFrame.isManifold o ι
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M
local notation "Dens" => DualDensityTest IE SM ℝ (Trivial SM ℝ)

variable [CompactSpace M] [T2Space M]

open ScalarDistribution

theorem contMDiff_generator {f : SM → ℝ} :
    letI := CS
    ContMDiff IE 𝓘(ℝ) ∞ f →
      ContMDiff IE 𝓘(ℝ) ∞ (fun z ↦ mvfderiv IE f z (geodesicVector o ι z)) := by
  let := CS
  intro hf
  have hd := (intrinsic_test o).mpr (smoothTest_of_real o hf).flowDerivative
  have he : (fun z ↦ mvfderiv IE f z (geodesicVector o ι z)) =
      Complex.reCLM ∘ (flowDerivative fun z ↦ (f z : ℂ)) := by
    ext z
    rw [Function.comp_apply, flowDerivative_intrinsic o hf z]
    rfl
  rw [he]
  exact Complex.reCLM.contDiff.contMDiff.comp hd

variable [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  {m : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure m]

theorem integral_by_parts (hi : ∀ t, m.map (Φ t) = m) {f g : SM → ℝ} :
    letI := CS
    ContMDiff IE 𝓘(ℝ) ∞ f → ContMDiff IE 𝓘(ℝ) ∞ g →
      (∫ z, mvfderiv IE f z (geodesicVector o ι z) * g z ∂m) =
      -(∫ z, f z * mvfderiv IE g z (geodesicVector o ι z) ∂m) := by
  let := CS
  have := UnitTangent.compactSpace IB M
  intro hf hg
  let F (z : SM) := (f z : ℂ)
  let G (z : SM) := (g z : ℂ)
  have hF : SmoothTest o F := smoothTest_of_real o hf
  have hG : SmoothTest o G := smoothTest_of_real o hg
  have he := integral_flowDerivative_zero hi (hF.mul hG)
  have hmul : flowDerivative (fun z ↦ F z * G z) = fun z ↦
      flowDerivative F z * G z + F z * flowDerivative G z := by
    funext z
    have h := ((hF z).hasDerivAt.mul (hG z).hasDerivAt).deriv
    simp only [Flow.map_zero_apply] at h
    exact h
  have h1 : Integrable (fun z ↦ flowDerivative F z * G z) m :=
    (hF.continuous_flowDerivative.mul hG.continuous).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  have h2 : Integrable (fun z ↦ F z * flowDerivative G z) m :=
    (hF.continuous.mul hG.continuous_flowDerivative).integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)
  rw [hmul, integral_add h1 h2] at he
  simp only [F, G, flowDerivative_intrinsic o hf, flowDerivative_intrinsic o hg,
    ← Complex.ofReal_mul, integral_complex_ofReal, ← Complex.ofReal_add,
    Complex.ofReal_eq_zero] at he
  exact eq_neg_of_add_eq_zero_left he

variable [MeasurableSpace B] [BorelSpace B] [Measure.IsOpenPosMeasure m]

theorem densityDerivative_ratio (hi : ∀ t, m.map (Φ t) = m) :
    letI := CS
    letI := IM
    letI := UnitTangent.compactSpace IB M
    ∀ {ρ σ : Dens} {f g : SM → ℝ},
      DensityRatio m ρ f → DensityRatio m σ g →
      IsDensityDerivative (geodesicVector o ι) ρ σ →
      (fun z ↦ (g z : ℂ)) = flowDerivative (fun z ↦ (f z : ℂ)) := by
  let := CS
  have := IM
  have := UnitTangent.compactSpace IB M
  intro ρ σ f g hf hg hd
  have he : g = fun z ↦ mvfderiv IE f z (geodesicVector o ι z) := by
    refine eq_of_smooth_integrals (μ := m) hg.1 (contMDiff_generator o hf.1) fun u hu ↦ ?_
    rw [← hg.real hu.continuous, hd u hu, hf.real (contMDiff_generator o hu).continuous]
    exact (integral_by_parts o hi hf.1 hu).symm
  funext z
  rw [he, flowDerivative_intrinsic o hf.1 z]

end GrassmannianEquidistribution.Surface

