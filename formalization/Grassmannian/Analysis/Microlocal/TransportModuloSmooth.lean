module

public import Grassmannian.Analysis.Microlocal.FlowPushforward
public import Grassmannian.Analysis.Fourier.TransportError
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.MeasureTheory.Probability.Borel
import Grassmannian.Analysis.Distribution.SmoothDensity
import TauCeti.Geometry.Manifold.Measure.Chart.Basic
import TauCeti.Analysis.Distribution.WaveFrontSet.SingularSupport
import TauCeti.Analysis.Distribution.WaveFrontSet.Localization

/-!
# Wave front transport with a smooth error

Transport the error against the Liouville density. In an angular chart
this is a smooth density relative to coordinate volume. Thus it does not
contribute a wave front direction in the chart pushforward calculation.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric ComplexConjugate RealInnerProductSpace

namespace Grassmannian.Surfaces.Split

open Grassmannian Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "m" => (liouville g : Measure S)


open TestFunction Distribution
open scoped Distributions
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

/-- The chart functional associated to a smooth function and Liouville
probability has empty smooth wave front set. -/
theorem chart_error (a : S → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    SmoothTest o a → ∀ c : AngularFrame o ∞,
    ∃ P : 𝓓'(c.smoothDomain L, ℂ), P.waveFrontSet = ∅ ∧
      ∀ ψ : 𝓓(c.smoothDomain L, ℝ), P ψ =
        functionPairing m a (c.source.indicator (fun y ↦ (ψ (c.chart L y) : ℂ))) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace B := borel B
  let _ : BorelSpace B := ⟨rfl⟩
  intro ha c
  let e := c.chart L
  obtain ⟨ρ,hρ,hpos,hmap⟩ := smooth_liouville_chart g o c
  let b : E → ℂ := fun y ↦ (ρ y : ℂ) * a (e.symm y)
  have hb : ContDiffOn ℝ ∞ b (c.smoothDomain L) := by
    intro y hy
    have h := ha (e.symm y) c (e.map_target hy)
    rw [show c.chart L (e.symm y) = y from e.right_inv hy] at h
    have hd : ContDiffAt ℝ ∞ (fun y ↦ (ρ y : ℂ)) y :=
      Complex.ofRealCLM.contDiff.contDiffAt.comp y
        (hρ.contDiffAt (e.open_target.mem_nhds hy))
    exact (hd.mul h).contDiffWithinAt
  refine ⟨ofFun (c.smoothDomain L) b volume ⊤,singularSupport_eq_empty_iff_waveFrontSet_eq_empty.mp
    (singularSupport_ofFun_eq_empty hb),fun ψ ↦ ?_⟩
  rw [ofFun_apply (hb.continuousOn.locallyIntegrableOn (c.smoothDomain L).isOpen.measurableSet)]
  let f := e.source.indicator (fun z ↦ (ψ (e z) : ℂ))
  have hf : SmoothTest o f := smoothTest_indicator_chart o c
    (postcompCLM (𝕜 := ℝ) Complex.ofRealCLM ψ)
  let W := fun z ↦ a z * f z
  have hW : ContinuousOn W e.source := (ha.mul hf).continuous.continuousOn
  have hz (z : S) (h : z ∉ e.source) : W z = 0 := by simp [W,f,indicator_of_notMem h]
  change (∫ y, ψ y • b y) = ∫ z, W z ∂m
  rw [e.integral_eq_setIntegral_target_smul hmap
    (hρ.continuousOn.aemeasurable e.open_target.measurableSet)
    (fun w hw ↦ (hpos w hw).le) hW hz,
    ← setIntegral_eq_integral_of_forall_compl_eq_zero (s := e.target)
      (fun y hy ↦ smul_eq_zero_of_left (image_eq_zero_of_notMem_tsupport
        (fun h ↦ hy (ψ.tsupport_subset h))) _)]
  apply setIntegral_congr_fun e.open_target.measurableSet
  intro y hy
  change ψ y • b y = ρ y • W (e.symm y)
  simp only [b,W,f,indicator_of_mem (e.map_target hy),e.right_inv hy,Complex.real_smul]
  ring

/-- The homogeneous and smooth-source cases have the same transport rule. -/
theorem wave_transport_smooth (F : D) (r : S → ℂ) (t : ℝ) (z : S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ hd : IsDistribution o F, (∀ s : ℝ, (m).map (g.flow s) = m) → SmoothTest o r →
    (∀ f, SmoothTest o f → F (flowDerivative f) = functionPairing m r f) →
    ∀ c d : AngularFrame o ∞, z ∈ c.source → g.flow t z ∈ d.source →
    ∀ ξ : E, (c.chart L z, ξ) ∈ (chartDist o F hd c).waveFrontSet →
      let A := fderiv ℝ (fun y ↦ c.chart L (g.flow (-t) ((d.chart L).symm y)))
        (d.chart L (g.flow t z))
      ContinuousLinearMap.adjoint A ξ = 0 ∨
        (d.chart L (g.flow t z), ContinuousLinearMap.adjoint A ξ) ∈
          (chartDist o F hd d).waveFrontSet := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent 𝓘(ℝ,B) M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent 𝓘(ℝ,B) M) := g.sphereBorel
  intro hd hi hr hX c d hc ht ξ hξ
  obtain ⟨a,ha,he⟩ := hd.translate_mod_smooth hi hr hX (-t)
  obtain ⟨P,hP,hpair⟩ := chart_error g o a ha c
  let T := chartDist o F hd c
  have hw : (c.chart L z, ξ) ∈ (T + P).waveFrontSet := by
    have hu : (c.chart L z, ξ) ∈ (T + P - P).waveFrontSet := by
      rw [add_sub_cancel_right]
      exact hξ
    exact (waveFrontSet_sub_subset _ _ hu).resolve_right (by simp [hP])
  refine wave_transport_of_pairing o F hd c d t (T+P) ?_ hc ht hw
  intro ψ
  let f := c.source.indicator (fun z ↦ (ψ (c.chart L z) : ℂ))
  have hf : SmoothTest o f := smoothTest_indicator_chart o c
    (postcompCLM (𝕜 := ℝ) Complex.ofRealCLM ψ)
  rw [FunLike.coe_add,Pi.add_apply,hpair]
  exact (sub_eq_iff_eq_add'.mp (he f hf)).symm

end Grassmannian.Surfaces.Split

