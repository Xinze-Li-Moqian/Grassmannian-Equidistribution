module

public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Paper.NormalIndex
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.AngularChart

import GrassmannianYangyang.Frozen.Paper.PositiveModes
import GrassmannianYangyang.Frozen.Paper.AnalyticBound
import GrassmannianYangyang.Frozen.Paper.Disintegration
import GrassmannianYangyang.Frozen.Paper.ExternalLiouville
import GrassmannianEquidistribution.Paper.Section02.Lemma_2_6.Generator
import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.LocalModes
import TauCeti.MeasureTheory.Integral.Bind

/-!
# Realization of the undoubled positive angular series

Use the admissible probability's fibre kernel to read each positive mode
against normalized Liouville measure, then apply analytic regularity.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real ProbabilityTheory TauCeti
open GrassmannianEquidistribution.Surface GrassmannianEquidistribution.Microlocal
open scoped Distributions RealInnerProductSpace
variable [IsManifold 𝓘(ℝ,B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2)) (ha : g.IsAnalytic)
local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ,B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "D" => (S → ℂ) → ℂ

local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _
local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => GrassmannianEquidistribution.UnitTangent IB M

section KernelModes

private def kernelMode (κ : Kernel M S) (k : ℤ) (z : S) : ℂ :=
  letI : R := ⟨g.toRiemannianMetric⟩
  ∫ w, angleCharacter o k (w, z) ∂κ (baseProjection g z)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
private theorem kernelMode_bound (κ : Kernel M S) [IsMarkovKernel κ] (k : ℤ) (z : S) :
    ‖kernelMode g o κ k z‖ ≤ 1 := by
  let : R := ⟨g.toRiemannianMetric⟩
  apply (norm_integral_le_integral_norm _).trans
  refine (integral_mono_of_nonneg (ae_of_all _ (fun _ ↦ norm_nonneg _))
    (integrable_const (1 : ℝ)) (ae_of_all _ fun w ↦ angleCharacter_bound o k w z)).trans ?_
  simp

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
private theorem kernelMode_measurable (κ : Kernel M S) [IsMarkovKernel κ] (k : ℤ) :
    Measurable (kernelMode g o κ k) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : MeasurableSpace SM := g.sphereMeasurable
  let : BorelSpace SM := g.sphereBorel
  let : SecondCountableTopology SM := g.sphereSecondCountable
  exact (StronglyMeasurable.integral_kernel_prod_right'
    (κ := κ.comap g.base g.base.continuous.measurable)
    ((measurable_angleCharacter o k).comp measurable_swap).stronglyMeasurable).measurable

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
private theorem kernelMode_turn (κ : Kernel M S) (k : ℤ) (z : S) (t : Θ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    kernelMode g o κ k (turn o t z) = AddCircle.fourier k t * kernelMode g o κ k z := by
  let : R := ⟨g.toRiemannianMetric⟩
  unfold kernelMode
  change (∫ w, angleCharacter o k (w, turn o t z) ∂κ z.val.proj) = _
  rw [← integral_const_mul]
  apply integral_congr_ae
  filter_upwards with w
  exact angleCharacter_turn o k w z t

omit [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
private theorem kernelMode_pairing [Nonempty M] (κ : Kernel M S) [IsMarkovKernel κ]
    (μ : ProbabilityMeasure S) (hμ : (GrassmannianYangyang.areaProbability g : Measure M).bind κ =
      (μ : Measure S))
    (hp : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ w ∂κ x, baseProjection g w = x)
    (k : ℤ) {f : S → ℂ} (hf : Continuous f) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∫ z, dualMode o k f z ∂μ.toMeasure) =
      ∫ z, kernelMode g o κ k z * f z ∂(liouville g).toMeasure := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : MeasurableSpace SM := g.sphereMeasurable
  let : BorelSpace SM := g.sphereBorel
  let : CompactSpace S := g.sphere_compact
  let : Fact (0 < 2 * π) := ⟨by positivity⟩
  have hm : Measurable (fun z : S ↦ kernelMode g o κ k z * f z) :=
    (kernelMode_measurable g o κ k).mul hf.measurable
  have hi : Integrable (fun z ↦ kernelMode g o κ k z * f z) (liouville g).toMeasure := by
    refine (hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)).mono
      hm.aestronglyMeasurable ?_
    filter_upwards with z
    rw [norm_mul]
    exact mul_le_of_le_one_left (norm_nonneg _) (kernelMode_bound g o κ k z)
  have hc : Continuous (fun p : S × Θ ↦
      AddCircle.fourier k p.2 * f (turn o p.2 p.1)) :=
    ((AddCircle.fourier k).continuous.comp continuous_snd).mul
      (hf.comp ((continuous_turn o).comp continuous_swap))
  have hj : Integrable (dualMode o k f) μ.toMeasure :=
    (hc.integrable_of_hasCompactSupport (μ := μ.toMeasure.prod 𝕙)
      (HasCompactSupport.of_compactSpace _)).integral_prod_left
  let areaProb : Measure M := g.areaProbability
  change Integrable _ (areaProb.bind (fun x ↦ (g.angular x : Measure S))) at hi
  change (∫ z, dualMode o k f z ∂μ.toMeasure) =
    ∫ z, kernelMode g o κ k z * f z ∂(areaProb.bind (fun x ↦ (g.angular x : Measure S)))
  rw [← hμ] at hj ⊢
  rw [Measure.integral_bind κ.measurable.aemeasurable hj,
    Measure.integral_bind
      (GrassmannianEquidistribution.measurable_conditional_law g.angular).aemeasurable hi]
  apply integral_congr_ae
  change ∀ᵐ x ∂(g.areaProbability : Measure M), _
  rw [g.areaProbability_ae]
  filter_upwards [hp] with x hx
  let z : S := GrassmannianEquidistribution.UnitTangent.framedDirection (I := IB) (M := M)
    ⟨x, GrassmannianEquidistribution.UnitTangent.frameAtPoint x⟩ 0
  have ha : (g.angular x : Measure S) = (𝕙).map (fun t ↦ turn o t z) :=
    (map_turn_haar o z).symm
  have ht : Continuous (fun t ↦ turn o t z) :=
    GrassmannianEquidistribution.UnitTangent.continuous_framedDirection_at (I := IB)
      (M := M) ⟨z.val.proj, basedFrame o z⟩
  rw [ha, integral_map ht.measurable.aemeasurable hm.aestronglyMeasurable]
  calc
    _ = kernelMode g o κ k z * dualMode o k f z := by
      change _ = (∫ w, angleCharacter o k (w, z) ∂κ x) * _
      rw [← integral_mul_const]
      apply integral_congr_ae
      filter_upwards [hx] with w hw
      obtain ⟨t, rfl⟩ := exists_turn o (z := z) (w := w) hw
      rw [dualMode_turn, angleCharacter_from_turn]
    _ = _ := by
      rw [dualMode, ← integral_const_mul]
      apply integral_congr_ae
      filter_upwards with t
      rw [kernelMode_turn]
      ring

end KernelModes

section FrameModes

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] in
private theorem kernelMode_chart (κ : Kernel M S) [IsMarkovKernel κ] :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ c : AngularFrame o ω, ∃ a : ℕ → M → ℂ, (∀ n, Measurable (a n)) ∧ (∀ n x, ‖a n x‖ ≤ 1) ∧
      ∀ (n : ℕ) (z : S), z ∈ c.source →
        kernelMode g o κ ((n : ℤ) + 1) z =
          a n (baseProjection g z) *
            Complex.exp (Complex.I * ((n + 1 : ℝ) * angleCoord L (c.chart L z))) := by
  classical
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  intro c
  let : MeasurableSpace SM := g.sphereMeasurable
  let : BorelSpace SM := g.sphereBorel
  let readBase := chartAt B c.center
  have hbase (x : M) (hx : x ∈ c.U) : readBase x ∈ c.baseDomain :=
    ⟨readBase.map_source (c.sub hx), by rwa [mem_preimage, readBase.left_inv (c.sub hx)]⟩
  -- The angle-zero section can lie outside the chosen chart branch.
  let zero := c.U.piecewise (c.zeroDirection L ∘ readBase)
    (fun _ ↦ c.zeroDirection L 0)
  have hzeroOn : ContinuousOn (c.zeroDirection L ∘ readBase) c.U :=
    (c.continuousOn_zeroDirection L).comp (readBase.continuousOn.mono c.sub) hbase
  have hzero : Measurable zero :=
    hzeroOn.measurable_piecewise continuousOn_const c.isOpen.measurableSet
  let a (n : ℕ) := c.U.indicator (kernelMode g o κ ((n : ℤ) + 1) ∘ zero)
  refine ⟨a, fun n ↦ ((kernelMode_measurable g o κ _).comp hzero).indicator
    c.isOpen.measurableSet, ?_, ?_⟩
  · intro n x
    by_cases hx : x ∈ c.U
    · simpa only [a, indicator_of_mem hx, Function.comp_apply] using
        kernelMode_bound g o κ ((n : ℤ) + 1) (zero x)
    · simp [a, hx]
  · intro n z hz
    let w := c.chart L z
    have hchart : baseCoord L w = readBase (baseProjection g z) := by
      simp [w, AngularFrame.chart_apply, AngularFrame.read, readBase]
      rfl
    have hturn : turn o (angleCoord L w) (c.zeroDirection L (baseCoord L w)) = z :=
      (c.from_zeroDirection L ((c.chart L).map_source hz)).trans ((c.chart L).left_inv hz)
    have hzU : baseProjection g z ∈ c.U := hz.1
    have hread : a n (baseProjection g z) =
        kernelMode g o κ ((n : ℤ) + 1) (c.zeroDirection L (baseCoord L w)) := by
      simp [a, zero, hzU, hchart]
    calc
      kernelMode g o κ ((n : ℤ) + 1) z =
          AddCircle.fourier ((n : ℤ) + 1) (angleCoord L w : Θ) * a n (baseProjection g z) := by
        rw [hread, ← kernelMode_turn, hturn]
      _ = _ := by
        rw [mul_comm, GrassmannianEquidistribution.fourier_radians,
          show (n : ℤ) + 1 = ((n + 1 : ℕ) : ℤ) by simp,
          zpow_natCast, ← GrassmannianEquidistribution.mode_eq_power]
        unfold mode
        push_cast
        ring_nf
        rfl

end FrameModes

private theorem undoubled_part (ha : g.IsAnalytic) (μ : ProbabilityMeasure S)
    (h : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∃ u : D, IsDistribution o u ∧ WeakFirstIntegral o u ∧ ∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n,
        ∫ z, dualMode o ((k : ℤ) + 1) f z ∂μ.toMeasure) atTop (𝓝 (u f)) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : MeasurableSpace SM := g.sphereMeasurable
  let : BorelSpace SM := g.sphereBorel
  let m := (liouville g).toMeasure
  have hlow := (_root_.GrassmannianYangyang.positiveModes g o).2 μ h
  obtain ⟨F, ⟨hF, hseries⟩, _, hflow, _, _⟩ :=
    (_root_.GrassmannianYangyang.positiveModes g o).1 (pairing μ.toMeasure) hlow
  let u : D := fun f ↦ (1 / 2 : ℂ) * (F f - pairing m f)
  have hmd : IsDistribution o (pairing m) := pairing_distribution m
  refine ⟨u, (hF.sub hmd).const_mul _, ?_, ?_⟩
  · have hmAdm := g.liouville_admissible_oriented
      (_root_.GrassmannianYangyang.externalLiouville B M) o
    intro f hf
    have hmFlow : pairing m (flowDerivative f) = 0 :=
      integral_flowDerivative_zero (M := M) (B := B) (o := o)
        (fun t ↦ congrArg ProbabilityMeasure.toMeasure (hmAdm.flowInvariant t)) hf
    change u (flowDerivative f) = 0
    simp only [u, hflow f hf, hmFlow, sub_self, mul_zero]
  · intro f hf
    refine (((hseries f hf).sub_const (pairing m f)).const_mul (1 / 2 : ℂ)).congr' ?_
    filter_upwards with n
    change (1 / 2 : ℂ) * (pairing m f + 2 * ∑ k ∈ Finset.range n,
      (∫ z, dualMode o ((k : ℤ) + 1) f z ∂μ.toMeasure) - pairing m f) = _
    ring

/-- GE-S3-realize. Normalization without a constant or doubling. -/
theorem positivePart (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    let Part := fun (μ : ProbabilityMeasure S) (u : D) ↦
      (verticalModes g o u).1 ∧ ∀ f : S → ℂ, SmoothTest o f →
        Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n,
          ∫ z, dualMode o ((k:ℤ)+1) f z ∂μ.toMeasure) atTop (𝓝 (u f))
    let Expansion := fun (u : D) (bound : Option ℝ) ↦
      (verticalModes g o u).1 ∧ WeakFirstIntegral o u ∧
      ∀ c : AngularFrame o ω, ∃ a : ℕ → M → ℂ, (∀ n : ℕ, Measurable (a n)) ∧
        (∀ K : Set M, K ⊆ c.U → IsCompact K → ∃ C : ℝ,
          (∀ b : ℝ, bound = some b → C ≤ b) ∧
          ∀ᵐ x ∂(area g).toMeasure, x ∈ K → ∀ n : ℕ, ‖a n x‖ ≤ C) ∧
        ∀ f : S → ℂ, SmoothTest o f → tsupport f ⊆ c.source →
          Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n, ∫ z : S,
            a k (baseProjection g z) *
              Complex.exp (Complex.I * ((k + 1 : ℝ) * angleCoord L (c.chart L z))) *
              f z ∂(liouville g).toMeasure) atTop (𝓝 (u f))
    let RegularOn := fun (u : D) (V : Set S) (f : S → ℂ) ↦
      RepresentsOn o (liouville g) u f V ∧ ∀ c : AngularFrame o ω, ∀ z : S, z ∈ V ∩ c.source →
        AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L z)
    let Ω := fun c : AngularFrame o ω ↦ (⟨c.target L, c.open_target L⟩ : Opens E)
    let lawOn := fun (c : AngularFrame o ω) (u : D) (v : 𝓓'(Ω c, ℂ)) ↦
      ∀ φ : 𝓓(Ω c, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))
    let Pos := fun u : D ↦
      ∀ (c : AngularFrame o ω) (v : 𝓓'(Ω c, ℂ)), lawOn c u v →
        ∀ (z : S) (ξ : E), z ∈ c.source → (c.chart L z, ξ) ∈ analyticWaveFront v →
          ⟪ξ, deriv (fun t ↦ c.chart L (geodesicFlow g t z)) 0⟫ = 0 ∧
          0 < ⟪ξ,L (0,1)⟫ ∧ ∀ (t : ℝ) (d : AngularFrame o ω),
            geodesicFlow g t z ∈ d.source →
            0 < ⟪ξ,fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)))
              (d.chart L (geodesicFlow g t z)) (L (0,1))⟫
    ∃ u : D, Part μ u ∧ Expansion u (some 1) ∧ Pos u ∧
    ∀ (z : S) (b : ℝ → ℝ),
      ContDiff ℝ ∞ b → HasCompactSupport b → normalIndex g z b < 0 →
      ∃ (V : Set S) (f : S → ℂ), IsOpen V ∧ z ∈ V ∧ RegularOn u V f := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  dsimp only
  have hM : Nonempty M := ⟨baseProjection g (Classical.choice μ.nonempty)⟩
  obtain ⟨κ, hκ, hμ, _, hfibre⟩ := _root_.GrassmannianYangyang.disintegrationAdmissible g h
  let : IsMarkovKernel κ := hκ
  have hfibre' : ∀ᵐ x ∂(area g : Measure M), ∀ᵐ z ∂κ x, baseProjection g z = x := by
    filter_upwards [hfibre] with x hx
    exact hx.2.mono fun _ hz ↦ hz.1
  obtain ⟨u, hud, hflow, hpart⟩ := undoubled_part g o ha μ h
  have hcharts (c : AngularFrame o ω) :
      ∃ a : ℕ → M → ℂ, (∀ n, Measurable (a n)) ∧ (∀ n x, ‖a n x‖ ≤ 1) ∧
        ∀ f : S → ℂ, SmoothTest o f → tsupport f ⊆ c.source →
          Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n, ∫ z : S,
            a k (baseProjection g z) *
              Complex.exp (Complex.I * ((k + 1 : ℝ) * angleCoord L (c.chart L z))) *
              f z ∂(liouville g).toMeasure) atTop (𝓝 (u f)) := by
    obtain ⟨a, ham, hab, hread⟩ := kernelMode_chart g o ha κ c
    refine ⟨a, ham, hab, fun f hf hs ↦ (hpart f hf).congr' (Eventually.of_forall ?_)⟩
    intro n
    apply Finset.sum_congr rfl
    intro k _
    rw [kernelMode_pairing g o κ μ hμ hfibre' ((k : ℤ) + 1) hf.continuous]
    apply integral_congr_ae
    filter_upwards with z
    by_cases hz : z ∈ c.source
    · rw [hread k z hz]
    · have hfz : f z = 0 := image_eq_zero_of_notMem_tsupport fun h ↦ hz (hs h)
      simp [hfz]
  have hbound := _root_.GrassmannianYangyang.analyticBound g o ha u
    ⟨hud, hflow, fun c ↦ by
      obtain ⟨a, ham, hab, hconv⟩ := hcharts c
      exact ⟨a, ham, fun _ _ _ ↦ ⟨1, by simp, ae_of_all _ fun x _ n ↦ hab n x⟩, hconv⟩⟩
  refine ⟨u, ⟨hud, hpart⟩, ⟨hud, hflow, ?_⟩, hbound⟩
  intro c
  obtain ⟨a, ham, hab, hconv⟩ := hcharts c
  exact ⟨a, ham, fun _ _ _ ↦ ⟨1, by simp, ae_of_all _ fun x _ n ↦ hab n x⟩, hconv⟩

end GrassmannianYangyang.Provider
