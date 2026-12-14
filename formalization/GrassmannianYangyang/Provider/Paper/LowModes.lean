module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Boundary
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianEquidistribution.Dynamics.Flow.Generator
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Jacobi.FirstIntegral
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Probability.Kernel.MeasurableIntegral
import TauCeti.MeasureTheory.Integral.Bind

/-!
# Provider for `GE-S2-low`: Low modes of admissible measures

Establishes unconditionally (without `GE-X-blpSmoothProjection`) that every
admissible probability measure `μ ∈ admissible g` defines a real weak first
integral with zeroth mode `liouville g`, odd modes `0`, and `k`-th mode
represented against `liouville g` by the everywhere unit-bounded canonical
fibre density `g.modeDensity o μ k`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set ProbabilityTheory
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution Surface Real Bundle UnitTangent Microlocal
open scoped ComplexConjugate RealInnerProductSpace

section LowModeHelpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "IB" => 𝓘(ℝ, B)
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem orbit_hasDerivAt_in_chart
    {c : letI : R := ⟨g.toRiemannianMetric⟩; AngularFrame o ∞}
    {f : UnitSphere g → ℂ} {z : UnitSphere g}
    (hz : letI : R := ⟨g.toRiemannianMetric⟩; z ∈ c.source)
    (hd : letI : R := ⟨g.toRiemannianMetric⟩;
      DifferentiableAt ℝ (f ∘ (c.chart ι).symm) (c.chart ι z)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    HasDerivAt (fun r ↦ f (UnitTangent.flow IB M r z))
      (fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z) (c.X ι (c.chart ι z))) 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  have hz' : UnitTangent.flow IB M 0 z ∈ c.source := by simpa using hz
  have h' := c.hasDerivAt_orbit_of_le ι le_rfl (z := z) (t := 0) hz'
  rw [show UnitTangent.flow IB M 0 z = z by simp] at h'
  have hd' := hd.hasFDerivAt
  conv at hd' => rhs; rw [← show UnitTangent.flow IB M 0 z = z by simp]
  apply (hd'.comp_hasDerivAt 0 h').congr_of_eventuallyEq
  have hφ : Continuous (fun r ↦ UnitTangent.flow IB M r z) :=
    (UnitTangent.flow IB M).continuous continuous_id continuous_const
  filter_upwards [hφ.continuousAt.eventually (c.open_source.eventually_mem hz')] with r hr
  exact congrArg f ((c.chart ι).left_inv hr).symm

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem flowDerivative_eq_in_chart
    {c : letI : R := ⟨g.toRiemannianMetric⟩; AngularFrame o ∞}
    {f : UnitSphere g → ℂ} {z : UnitSphere g}
    (hf : letI : R := ⟨g.toRiemannianMetric⟩; SmoothAtDirection o f z)
    (hz : letI : R := ⟨g.toRiemannianMetric⟩; z ∈ c.source) :
    letI : R := ⟨g.toRiemannianMetric⟩
    flowDerivative f z =
      fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z) (c.X ι (c.chart ι z)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  exact (orbit_hasDerivAt_in_chart g o hz ((hf c hz).differentiableAt (by simp))).deriv

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem smoothAtDirection_orbit_hasDerivAt
    {f : UnitSphere g → ℂ} {z : UnitSphere g}
    (hf : letI : R := ⟨g.toRiemannianMetric⟩; SmoothAtDirection o f z) :
    letI : R := ⟨g.toRiemannianMetric⟩
    HasDerivAt (fun t ↦ f (UnitTangent.flow IB M t z)) (flowDerivative f z) 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨c, hz, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  rw [flowDerivative_eq_in_chart g o hf hz]
  exact orbit_hasDerivAt_in_chart g o hz ((hf c hz).differentiableAt (by simp))

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem continuous_flowDerivative_of_smooth
    {f : UnitSphere g → ℂ}
    (hf : letI : R := ⟨g.toRiemannianMetric⟩; SmoothTest o f) :
    letI : R := ⟨g.toRiemannianMetric⟩
    Continuous (flowDerivative f) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  rw [continuous_iff_continuousAt]
  intro z
  obtain ⟨c, hz, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  have hd := (hf z c hz).fderiv_right (m := 1) (by simp)
  have hx : DifferentiableAt ℝ (c.X ι) (c.chart ι z) :=
    (c.frame_equations_of_le ι le_rfl (c.read_mem ι hz)).geodesic_differentiableAt
  apply ((hd.continuousAt.clm_apply hx.continuousAt).comp
    ((c.chart ι).continuousAt hz)).congr_of_eventuallyEq
  filter_upwards [c.open_source.eventually_mem hz] with y hcy
  exact flowDerivative_eq_in_chart g o (hf y) hcy

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem pairing_isDistribution (μ : ProbabilityMeasure (UnitSphere g)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o (pairing μ.toMeasure) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have := UnitTangent.compactSpace IB M
  have hint (f : UnitSphere g → ℂ) (hf : SmoothTest o f) :
      Integrable f (μ : Measure (UnitSphere g)) :=
    hf.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  refine ⟨fun f₁ f₂ hf₁ hf₂ ↦ integral_add (hint f₁ hf₁) (hint f₂ hf₂),
    fun a f _ ↦ integral_const_mul a f, fun ψ hψ ↦ ?_⟩
  unfold pairing
  have hbound := Metric.tendstoUniformly_iff.mp hψ.2.1 1 one_pos
  have ht : Tendsto (fun n ↦ ∫ z, ψ n z ∂(μ : Measure (UnitSphere g))) atTop
      (𝓝 (∫ _ : UnitSphere g, (0 : ℂ) ∂(μ : Measure (UnitSphere g)))) := by
    refine tendsto_integral_filter_of_dominated_convergence (fun _ ↦ 1)
      (Eventually.of_forall fun n ↦ (hint _ (hψ.1 n)).aestronglyMeasurable) ?_
      (integrable_const _) (Eventually.of_forall fun z ↦ hψ.2.1.tendsto_at z)
    filter_upwards [hbound] with n hn
    exact Eventually.of_forall fun z ↦ by simpa [dist_comm] using (hn z).le
  simpa using ht

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem pairing_isReal (μ : ProbabilityMeasure (UnitSphere g)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsRealDistribution o (pairing μ.toMeasure) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  exact fun _ _ ↦ integral_conj

private theorem weakFirstIntegral_of_admissible
    {μ : ProbabilityMeasure (UnitSphere g)} (h : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    WeakFirstIntegral o (pairing μ.toMeasure) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have := UnitTangent.compactSpace IB M
  change IsAdmissible _ _ _ _ μ at h
  intro f hf
  exact integral_generator_eq_zero
    (fun t ↦ congrArg ProbabilityMeasure.toMeasure (h.flowInvariant t))
    hf.continuous (continuous_flowDerivative_of_smooth g o hf)
    (fun z ↦ smoothAtDirection_orbit_hasDerivAt g o (hf z))

omit [Fact (finrank ℝ B = 2)] [BorelSpace M] [ConnectedSpace M] in
private theorem modeDensity_norm_le_one
    (μ : ProbabilityMeasure (UnitSphere g)) (k : ℤ) (z : UnitSphere g) :
    ‖g.modeDensity o μ k z‖ ≤ 1 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  have := fiberKernel_markov g.base μ
  apply (norm_integral_le_integral_norm _).trans
  refine (integral_mono_of_nonneg (ae_of_all _ (fun _ ↦ norm_nonneg _))
    (integrable_const (1 : ℝ)) (ae_of_all _ fun w ↦ angleCharacter_bound o k w z)).trans ?_
  simp

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] in
private theorem measurable_modeDensity_aux
    (μ : ProbabilityMeasure (UnitSphere g)) (k : ℤ) :
    Measurable (g.modeDensity o μ k) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have : SecondCountableTopology (UnitTangent IB M) := g.sphereSecondCountable
  have := fiberKernel_markov g.base μ
  exact (StronglyMeasurable.integral_kernel_prod_right'
    (κ := (fiberKernel g.base μ).comap g.base g.base.continuous.measurable)
    ((measurable_angleCharacter o k).comp measurable_swap).stronglyMeasurable).measurable

omit [Fact (finrank ℝ B = 2)] [BorelSpace M] [ConnectedSpace M] in
private theorem modeDensity_turn_aux
    (μ : ProbabilityMeasure (UnitSphere g)) (k : ℤ) (z : UnitSphere g) (s : Θ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    g.modeDensity o μ k (turn o s z) = AddCircle.fourier k s * g.modeDensity o μ k z := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  unfold SmoothMetric.modeDensity
  rw [← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with w
  exact angleCharacter_turn o k w z s

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem integrable_dualMode
    (μ : ProbabilityMeasure (UnitSphere g)) (k : ℤ)
    {f : UnitSphere g → ℂ} (hf : Continuous f) :
    letI : R := ⟨g.toRiemannianMetric⟩
    Integrable (dualMode o k f) (μ : Measure (UnitSphere g)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have := g.sphere_compact
  have hc : Continuous (fun p : UnitSphere g × Θ ↦
      AddCircle.fourier k p.2 * f (turn o p.2 p.1)) :=
    ((AddCircle.fourier k).continuous.comp continuous_snd).mul
      (hf.comp ((continuous_turn o).comp continuous_swap))
  exact (hc.integrable_of_hasCompactSupport (μ := (μ : Measure (UnitSphere g)).prod 𝕙)
    (HasCompactSupport.of_compactSpace _)).integral_prod_left

private theorem hasMode_modeDensity_of_admissible
    {μ : ProbabilityMeasure (UnitSphere g)} (h : μ ∈ admissible g) (k : ℤ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    HasMode o (pairing μ.toMeasure) k
      (functionPairing (liouville g) (g.modeDensity o μ k)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have := g.sphere_compact
  intro f hf
  have hfc := hf.continuous
  have hm : Measurable (fun z ↦ g.modeDensity o μ k z * f z) :=
    (measurable_modeDensity_aux g o μ k).mul hfc.measurable
  have hi : Integrable (fun z ↦ g.modeDensity o μ k z * f z)
      (liouville g : Measure (UnitSphere g)) := by
    refine (hfc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)).mono
      hm.aestronglyMeasurable ?_
    filter_upwards with z
    rw [norm_mul]
    exact mul_le_of_le_one_left (norm_nonneg _) (modeDensity_norm_le_one g o μ k z)
  have hj := integrable_dualMode g o μ k hfc
  change Integrable _ ((g.areaProbability : Measure M).bind
    (fun x ↦ (g.angular x : Measure g.Sphere))) at hi
  change pairing μ.toMeasure (dualMode o k f) = ∫ z, g.modeDensity o μ k z * f z
    ∂((g.areaProbability : Measure M).bind (fun x ↦ (g.angular x : Measure g.Sphere)))
  unfold pairing
  rw [g.integral_disintegrate_admissible h hj,
    Measure.integral_bind (measurable_conditional_law g.angular).aemeasurable hi]
  apply integral_congr_ae
  rw [g.areaProbability_ae]
  filter_upwards [g.conditional_admissible h] with x hx
  let z : g.Sphere := UnitTangent.framedDirection (I := IB) (M := M)
    ⟨x, UnitTangent.frameAtPoint x⟩ 0
  have ha : (g.angular x : Measure g.Sphere) = (𝕙).map (fun t ↦ turn o t z) :=
    (map_turn_haar o z).symm
  have ht : Continuous (fun t ↦ turn o t z) :=
    UnitTangent.continuous_framedDirection_at (I := IB) (M := M) ⟨z.val.proj, basedFrame o z⟩
  rw [ha, integral_map ht.measurable.aemeasurable hm.aestronglyMeasurable]
  calc
    _ = g.modeDensity o μ k z * dualMode o k f z := by
      rw [SmoothMetric.modeDensity, ← integral_mul_const]
      apply integral_congr_ae
      filter_upwards [hx.2.2] with w hw
      obtain ⟨t, rfl⟩ := exists_turn o (z := z) (w := w) hw.1
      rw [dualMode_turn, angleCharacter_from_turn]
    _ = _ := by
      rw [dualMode, ← integral_const_mul]
      apply integral_congr_ae
      filter_upwards with t
      rw [modeDensity_turn_aux g o μ k z t]
      ring

private theorem hasMode_zero_of_admissible
    {μ : ProbabilityMeasure (UnitSphere g)} (h : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    HasMode o (pairing μ.toMeasure) 0 (pairing (liouville g)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  have := g.sphere_compact
  change IsAdmissible _ _ _ _ μ at h
  intro f hf
  have hfc := hf.continuous
  let H := fun x ↦ ∫ w, f w ∂(g.angular x : Measure g.Sphere)
  have he : dualMode o 0 f = H ∘ g.base := by
    funext z
    rw [dualMode_zero]
    change _ = ∫ w, f w ∂(UnitTangent.angularLaw (I := IB) (M := M) z.val.proj :
      Measure g.Sphere)
    rw [← map_turn_haar o z]
    exact (integral_map (UnitTangent.continuous_framedDirection_at
      (I := IB) (M := M) ⟨z.val.proj, basedFrame o z⟩).measurable.aemeasurable
      hfc.aestronglyMeasurable).symm
  have hk := (measurable_conditional_law g.angular).aemeasurable
    (μ := (g.areaProbability : Measure M))
  have hH : AEStronglyMeasurable H (g.areaProbability : Measure M) :=
    Measure.aestronglyMeasurable_integral_bind hk hfc.aestronglyMeasurable
  have hi : Integrable f (g.liouville : Measure g.Sphere) :=
    hfc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
  have hmap : (μ : Measure g.Sphere).map g.base = (g.areaProbability : Measure M) :=
    congrArg ProbabilityMeasure.toMeasure h.areaProjection
  rw [← hmap] at hH
  unfold pairing
  rw [he]
  change (∫ z, H (g.base z) ∂(μ : Measure g.Sphere)) = _
  rw [← integral_map g.base.continuous.measurable.aemeasurable hH, hmap]
  exact (Measure.integral_bind hk hi).symm

private theorem hasMode_odd_of_admissible
    {μ : ProbabilityMeasure (UnitSphere g)} (h : μ ∈ admissible g)
    {k : ℤ} (hk : Odd k) :
    letI : R := ⟨g.toRiemannianMetric⟩
    HasMode o (pairing μ.toMeasure) k (fun _ ↦ 0) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent IB M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent IB M) := g.sphereBorel
  intro f hf
  have hj := integrable_dualMode g o μ k hf.continuous
  change IsAdmissible _ _ _ _ μ at h
  have hrev : (μ : Measure g.Sphere).map g.reverse = (μ : Measure g.Sphere) :=
    congrArg ProbabilityMeasure.toMeasure h.reversalInvariant
  have he : pairing μ.toMeasure (dualMode o k f) = -pairing μ.toMeasure (dualMode o k f) := by
    unfold pairing
    conv_lhs =>
      rw [← hrev, integral_map g.reverse.continuous.measurable.aemeasurable
        (hrev.symm ▸ hj.aestronglyMeasurable)]
    rw [← integral_neg]
    exact integral_congr_ae (Eventually.of_forall fun z ↦ dualMode_turn_pi hk f z)
  exact neg_eq_self.mp he.symm

end LowModeHelpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

/-- Provider for `GE-S2-low`: unconditional low-mode, invariance, density-pairing,
unit-bound, and odd-mode vanishing properties of admissible measures. -/
theorem lowModes
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let Low := fun u : D ↦
        (verticalModes g o u).1 ∧ IsRealDistribution o u ∧ WeakFirstIntegral o u ∧
          HasMode o u 0 (pairing (liouville g)) ∧ HasMode o u 1 (fun _ ↦ 0)
    Low (pairing μ.toMeasure) ∧ ∀ k : ℤ,
      HasMode o (pairing μ.toMeasure) k (functionPairing (liouville g) (g.modeDensity o μ k)) ∧
      (∀ z : S, ‖g.modeDensity o μ k z‖ ≤ 1) ∧
      (Odd k → HasMode o (pairing μ.toMeasure) k (fun _ ↦ 0)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  refine ⟨⟨pairing_isDistribution g o μ, pairing_isReal g o μ,
      weakFirstIntegral_of_admissible g o h,
      hasMode_zero_of_admissible g o h,
      hasMode_odd_of_admissible g o h odd_one⟩,
    fun k ↦ ⟨hasMode_modeDensity_of_admissible g o h k,
      modeDensity_norm_le_one g o μ k,
      fun hk ↦ hasMode_odd_of_admissible g o h hk⟩⟩

end GrassmannianYangyang.Provider
