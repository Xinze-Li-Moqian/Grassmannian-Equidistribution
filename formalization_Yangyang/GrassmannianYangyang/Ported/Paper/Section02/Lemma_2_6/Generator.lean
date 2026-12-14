-- Ported from formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Generator.lean (last changed 7f9e95840, sha256 7b0f75396ca3b7be7e6f66b361aedfd74d2148f7f81f1399025d9d702b59fe08).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Fourier.Transport
public import GrassmannianYangyang.Ported.Paper.Section02.Lemma_2_5.FirstIntegral
public import GrassmannianYangyang.Ported.Dynamics.Flow.Generator

/-!
# The weak transport equation in `lem:positive-modes`

The derivative on test functions uses the geodesic time parameter.
Invariance implies the differential identity by differentiation under
the integral on the compact unit tangent bundle.
-/

@[expose] public noncomputable section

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

variable [CompactSpace M] [T2Space M]

theorem SmoothAtDirection.flowDerivative_in_chart
    (h : SmoothAtDirection o f z) {c : AngularFrame o ∞} (hz : z ∈ c.source) :
    flowDerivative f z =
      fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z) (c.X ι (c.chart ι z)) :=
  (geodesic_eq_in_chart hz ((h c hz).differentiableAt (by simp))).deriv

theorem SmoothAtDirection.hasDerivAt (h : SmoothAtDirection o f z) :
    HasDerivAt (fun t ↦ f (Φ t z)) (flowDerivative f z) 0 := by
  obtain ⟨c,hz,_⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  rw [h.flowDerivative_in_chart hz]
  exact geodesic_eq_in_chart hz ((h c hz).differentiableAt (by simp))

theorem continuousAt_flowDerivative (h : ∀ᶠ y in 𝓝 z, SmoothAtDirection o f y) :
    ContinuousAt (flowDerivative f) z := by
  obtain ⟨c,hz,_⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  have hd := (h.self_of_nhds c hz).fderiv_right (m := 1) (by simp)
  have hx : DifferentiableAt ℝ (c.X ι) (c.chart ι z) :=
    (c.frame_equations_of_le ι le_rfl (c.read_mem ι hz)).geodesic_differentiableAt
  apply ((hd.continuousAt.clm_apply hx.continuousAt).comp
    ((c.chart ι).continuousAt hz)).congr_of_eventuallyEq
  filter_upwards [h, c.open_source.eventually_mem hz] with y hy hcy
  exact hy.flowDerivative_in_chart hcy

theorem SmoothTest.continuous_flowDerivative (h : SmoothTest o f) :
    Continuous (flowDerivative f) :=
  continuous_iff_continuousAt.mpr fun _ ↦ continuousAt_flowDerivative (Eventually.of_forall h)

variable [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]

theorem integral_flowDerivative_zero {μ : Measure SM} [IsFiniteMeasure μ]
    (hi : ∀ t, μ.map (Φ t) = μ) (h : SmoothTest o f) :
    ∫ z, flowDerivative f z ∂μ = 0 := by
  have := UnitTangent.compactSpace IB M
  exact integral_generator_eq_zero hi h.continuous h.continuous_flowDerivative
    fun z ↦ (h z).hasDerivAt

end GrassmannianEquidistribution.Surface
