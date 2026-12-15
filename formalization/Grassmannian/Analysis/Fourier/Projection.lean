module

public import Grassmannian.Analysis.Fourier.Tests.Projection
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
# Smoothness of a projected angular test

A translated angular chart makes the test jointly smooth in the chart
coordinates and the rotation parameter. Integration over one period
then preserves smoothness, including across the angular branch cut.
-/

@[expose] public noncomputable section

open MeasureTheory Filter Real Bundle
open scoped ContDiff Manifold Topology Interval
open Grassmannian Surface

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

local notation "S" => UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Θ" => AddCircle (2 * π)

private theorem rotate_smooth {f : S → ℂ} (hf : SmoothTest o f)
    (c : AngularFrame o ∞) {p : ℰ × ℝ} (hp : p.1 ∈ c.target ι) :
    ContDiffAt ℝ ∞ (fun q : ℰ × ℝ ↦ f (rotate o q.2 ((c.chart ι).symm q.1))) p := by
  let A := fun q : ℰ × ℝ ↦ q.1 + q.2 • ι (0, 1)
  have hA : ContDiff ℝ ∞ A := by unfold A; fun_prop
  let d := c.shift p.2
  have hm : A p ∈ d.target ι := c.shift_mem ι _ hp
  have hc := hf _ d ((d.chart ι).map_target hm)
  rw [(d.chart ι).right_inv hm] at hc
  apply (hc.comp _ hA.contDiffAt).congr_of_eventuallyEq
  filter_upwards [continuous_fst.continuousAt.eventually ((c.open_target ι).mem_nhds hp),
    hA.continuous.continuousAt.eventually ((d.open_target ι).mem_nhds hm)] with q hq hq'
  have ht := c.turn_in_branch ι (s := p.2) (r := q.2) ((c.chart ι).map_target hq)
    (by rwa [(c.chart ι).right_inv hq])
  rw [(c.chart ι).right_inv hq] at ht
  exact congrArg f ht

/-- Each vertical Fourier projection sends smooth tests to smooth tests. -/
theorem smooth_dualMode {f : S → ℂ} (hf : SmoothTest o f) (k : ℤ) :
    SmoothTest o (dualMode o k f) := by
  intro z c hz
  let F (x : ℰ) (t : ℝ) := AddCircle.fourier k (t : Θ) * f (rotate o t ((c.chart ι).symm x))
  have he : dualMode o k f ∘ (c.chart ι).symm =
      fun x ↦ (2 * π)⁻¹ • ∫ t in (0 : ℝ)..(2 * π), F x t := by
    funext x
    have hT : Fact ((0 : ℝ) < 2 * π) := ⟨by positivity⟩
    rw [Function.comp_apply, dualMode, AddCircle.integral_haarAddCircle,
      ← AddCircle.integral_preimage (2 * π) 0, zero_add, intervalIntegral.integral_of_le hT.out.le]
    congr 1
    exact setIntegral_congr_fun measurableSet_Ioc fun t _ ↦ by rw [turn_coe]
  have hw : ContDiff ℝ ∞ (fun q : ℰ × ℝ ↦ AddCircle.fourier k (q.2 : Θ)) := by
    simp_rw [AddCircle.fourier_coe_apply]
    exact ((contDiff_const.mul (Complex.ofRealCLM.contDiff.comp contDiff_snd)).div_const _).cexp
  have hF : ContDiffOn ℝ ∞ F.uncurry (c.target ι ×ˢ [[(0 : ℝ), 2 * π]]) :=
    fun p hp ↦ (hw.contDiffAt.mul (rotate_smooth hf c hp.1)).contDiffWithinAt
  rw [he]
  exact ((hF.parametric_intervalIntegral (μ := volume) (c.open_target ι)).contDiffAt
    ((c.open_target ι).mem_nhds (c.read_mem ι hz))).const_smul _

end Grassmannian
