module

public import Grassmannian.Analysis.Microlocal.AnalyticWaveFront
public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
public import Grassmannian.Geometry.Surface.AngularChart
import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.FlowInvariance
import Grassmannian.Paper.Preliminaries.ExtendTests
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed

/-! # Recover an admissible measure from its vanishing positive part -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real TauCeti
open Grassmannian.Surface Grassmannian.Microlocal
open Grassmannian.Surfaces.StrictPositive
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric Distributions
open scoped RealInnerProductSpace ComplexConjugate

namespace Grassmannian.Surfaces

section ManifoldAndLiouville

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (ha : g.IsAnalytic)

local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- `ContMDiff` in the analytic angular-frame atlas coincides with `SmoothTest o`. -/
theorem contMDiff_iff_smoothTest {f : S → ℂ} :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    letI := AngularFrame.chartedSpace o L
    ContMDiff 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ f ↔ SmoothTest o f := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let _ := AngularFrame.chartedSpace o L
  have _ := AngularFrame.isManifold o L
  constructor
  · intro hf z
    let c := AngularFrame.atPoint o z
    have hz : z ∈ (chartAt E z).source := mem_chart_source E z
    apply SmoothAtDirection.of_chart (c := toSmoothFrame c) (AngularFrame.mem_atPoint o z)
    have hfz : ContMDiffAt 𝓘(ℝ, E) 𝓘(ℝ, ℂ) ∞ f ((chartAt E z).symm (chartAt E z z)) := by
      rw [(chartAt E z).left_inv hz]
      exact hf z
    exact (hfz.comp _ (contMDiffOn_chart_symm.contMDiffAt
      ((chartAt E z).open_target.mem_nhds ((chartAt E z).map_source hz)))).contDiffAt
  · intro hf z
    have hz : z ∈ (chartAt E z).source := mem_chart_source E z
    have hd : ContDiffAt ℝ ∞ (f ∘ (chartAt E z).symm) (chartAt E z z) :=
      hf z (toSmoothFrame (AngularFrame.atPoint o z)) (AngularFrame.mem_atPoint o z)
    refine (hd.contMDiffAt.comp z (contMDiffOn_chart.contMDiffAt
      ((chartAt E z).open_source.mem_nhds hz))).congr_of_eventuallyEq ?_
    filter_upwards [(chartAt E z).open_source.mem_nhds hz] with y hy
    exact congrArg f ((chartAt E z).left_inv hy).symm

local notation "D" => (S → ℂ) → ℂ

/-- Equality on smooth real functions on compact `S` implies equality of
probability measures `μ = liouville g`. -/
private theorem prob_eq_of_eq_on_smooth (μ : ProbabilityMeasure S)
    (heq : letI : R := ⟨g.toRiemannianMetric⟩; letI : RA := ha.bundle;
      letI := AngularFrame.chartedSpace o L;
      ∀ f : S → ℝ, ContMDiff 𝓘(ℝ, E) 𝓘(ℝ) ∞ f →
        (∫ z, f z ∂μ.toMeasure) = ∫ z, f z ∂(liouville g).toMeasure) :
    μ = liouville g := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let _ := AngularFrame.chartedSpace o L
  have _ := AngularFrame.isManifold o L
  let _ : MeasurableSpace (Grassmannian.UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have _ : BorelSpace (Grassmannian.UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  let _ : CompactSpace S := g.sphere_compact
  let _ : MetrizableSpace S := g.sphereMetrizable
  have hlim : Tendsto (fun _ : ℕ ↦ μ) atTop (𝓝 (liouville g)) := by
    apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr
    intro f
    exact extendSmoothTests (B := E) (fun _ ↦ μ) (liouville g)
      (fun u hu ↦ by rw [← heq u hu]; exact tendsto_const_nhds) f.toContinuousMap
  exact tendsto_nhds_unique tendsto_const_nhds hlim

include ha in
/-- When all positive modes vanish, reality leaves only the Liouville term. -/
theorem recoverPositivePart (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n,
        ∫ z, dualMode o ((k:ℤ)+1) f z ∂μ.toMeasure) atTop (𝓝 (u f))) →
    (∀ f : S → ℂ, SmoothTest o f → u f = 0) → μ = liouville g := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : RA := ha.bundle
  let _ := AngularFrame.chartedSpace o L
  have _ := AngularFrame.isManifold o L
  intro hu_part hu_zero
  obtain ⟨F, ⟨_, hF_series⟩, hF_real, _, _, _⟩ :=
    (Grassmannian.Surfaces.positiveModes g o).1 (pairing μ.toMeasure)
      ((Grassmannian.Surfaces.positiveModes g o).2 μ h)
  have hF_eq (f : S → ℂ) (hf : SmoothTest o f) : F f = pairing (liouville g).toMeasure f := by
    have ht1 := hF_series f hf
    have ht2 : Tendsto (fun n : ℕ ↦ pairing (liouville g).toMeasure f +
        2 * ∑ k ∈ Finset.range n, ∫ z, dualMode o ((k : ℤ) + 1) f z ∂μ.toMeasure)
        atTop (𝓝 (pairing (liouville g).toMeasure f + 2 * 0)) :=
      tendsto_const_nhds.add ((hu_zero f hf ▸ hu_part f hf).const_mul 2)
    rw [mul_zero, add_zero] at ht2
    exact tendsto_nhds_unique ht1 ht2
  refine prob_eq_of_eq_on_smooth g o ha μ fun f hf ↦ ?_
  have hf_c : SmoothTest o (fun z ↦ (f z : ℂ)) :=
    (contMDiff_iff_smoothTest g o ha).mp (Complex.ofRealCLM.contDiff.contMDiff.comp hf)
  have hreal := hF_real (fun z ↦ (f z : ℂ)) hf_c
  have hconj_eq : (fun z ↦ conj ((f z : ℂ))) = fun z ↦ (f z : ℂ) := by
    ext z; exact Complex.conj_ofReal (f z)
  rw [hconj_eq, hF_eq _ hf_c] at hreal
  have hreal_l : conj (pairing (liouville g).toMeasure (fun z ↦ (f z : ℂ))) =
      pairing (liouville g).toMeasure (fun z ↦ (f z : ℂ)) := by
    simp only [pairing, integral_complex_ofReal, Complex.conj_ofReal]
  rw [hreal_l] at hreal
  have heq_c : pairing (liouville g).toMeasure (fun z ↦ (f z : ℂ)) =
      pairing μ.toMeasure (fun z ↦ (f z : ℂ)) := by
    linear_combination hreal
  have hre := congrArg Complex.re heq_c
  simpa only [pairing, integral_complex_ofReal, Complex.ofReal_re] using hre.symm

end ManifoldAndLiouville

end Grassmannian.Surfaces
