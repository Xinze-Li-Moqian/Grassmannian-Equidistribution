module

public import Grassmannian.Analysis.Microlocal.FlowPushforward
public import Grassmannian.Analysis.Microlocal.WeakCharacteristic
public import Grassmannian.Paper.Theorem_1_3.Alternative.ChartRepresentative
public import Grassmannian.Paper.Theorem_1_3.Alternative.ConjugateCovectors
public import Grassmannian.Paper.Theorem_1_3.Alternative.FourierContinuation
public import Grassmannian.Paper.Theorem_1_3.Alternative.SmoothCone
public import Grassmannian.Paper.Theorem_1_3.Alternative.PositivePart
public import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Analysis.Distribution.Representative
import Mathlib.Analysis.InnerProductSpace.ProdL2

import Grassmannian.Geometry.Jacobi.CotangentTransport
import all Grassmannian.Paper.Theorem_1_3.Alternative.ConjugateCovectors
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Optimization.Wronskian

/-!
# The Wronskian in the microlocal step
Adapted from the alternative proof, ConjugateCovectors and SmoothRegularity.
This replaces the positive-solution argument in the regularity stage as well
as the final support stage. All chart and wave-front lemmas are unchanged.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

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
local notation "Θ" => AddCircle (2 * π)
local notation "K" => Set.ofPred (fun z : UnitSphere g ↦ g.conjugateDirection z)
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

open scoped Distributions RealInnerProductSpace

local notation "ε" => ContinuousLinearEquiv.refl ℝ (B × ℝ)

omit [MeasurableSpace M] [BorelSpace M] [SecondCountableTopology M] [ConnectedSpace M] in
/-- Every nonzero characteristic covector above a conjugate direction
leaves the closed positive vertical half-space at some finite time. -/
theorem exists_negative_vertical_wr (z : g.Sphere) (hz : g.conjugateDirection z) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (c : AngularFrame o ∞) (ξ : E), z ∈ c.source → ξ ≠ 0 →
      ⟪ξ, c.X L (c.chart L z)⟫ = 0 →
      ∃ (t : ℝ) (d : AngularFrame o ∞), g.flow t z ∈ d.source ∧
        ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (g.flow (-t) ((d.chart L).symm y)))
          (d.chart L (g.flow t z)) (L (0, 1))⟫ < 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro c ξ hc hne hX
  choose d hd _ using fun t ↦ AngularFrame.exists_centered_of_order (n := ∞) o (g.flow t z)
  let η : (B × ℝ) →L[ℝ] ℝ := (innerSL ℝ ξ).comp (L).toContinuousLinearMap
  have hn : η ≠ 0 := by
    intro he
    have h := DFunLike.congr_fun he ((L).symm ξ)
    apply hne
    simpa [η] using h
  have hη : η (c.X ε (c.chart ε z)) = 0 := by
    have h₀ : g.flow 0 z ∈ c.source := by rwa [Flow.map_zero_apply]
    have h₁ := c.hasDerivAt_orbit_of_le ε le_rfl (z := z) (t := 0) h₀
    have h₂ := c.hasDerivAt_orbit_of_le L le_rfl (z := z) (t := 0) h₀
    have h := ((L).hasFDerivAt.comp_hasDerivAt 0 h₁).unique h₂
    change L (c.X ε (c.chart ε (g.flow 0 z))) = c.X L (c.chart L (g.flow 0 z)) at h
    rw [Flow.map_zero_apply] at h
    change ⟪ξ, L (c.X ε (c.chart ε z))⟫ = 0
    rwa [h]
  let j := fun t : ℝ ↦ η (fderiv ℝ
    (fun y ↦ c.chart ε (g.flow (-t) (((d t).chart ε).symm y)))
    ((d t).chart ε (g.flow t z)) (0, 1))
  obtain ⟨_, hs, heq, hsimple⟩ := (jacobiCotangentTransport g z o c d hc hd).1 η
  have hneg : ∃ t, j t < 0 := by
    by_contra! hnonneg
    have hpos (t : ℝ) : 0 < j t := by
      refine lt_of_le_of_ne (hnonneg t) fun ht ↦ ?_
      have hmin : IsLocalMin j t := Eventually.of_forall fun s ↦ ht ▸ hnonneg s
      exact hsimple hn hη t ht.symm hmin.deriv_eq_zero
    refine Optimization.no_conjugate_of_nonvanishing g z j ?_ (fun t ↦ (hpos t).ne') hz
    obtain ⟨h₁, -, h₂⟩ := (contDiff_succ_iff_deriv (n := 1)).mp hs
    intro t
    refine ⟨h₁ t, ?_⟩
    have H : HasDerivAt (deriv j) (deriv (deriv j) t) t :=
      (h₂.differentiable one_ne_zero t).hasDerivAt
    dsimp only
    rw [ContMDiffRiemannianMetric.scalarCurvature_def]
    convert H using 1
    exact (heq t).symm
  obtain ⟨t, ht⟩ := hneg
  refine ⟨t, d t, hd t, ?_⟩
  rw [← vertical_change g o z t c (d t) hc (hd t)]
  exact ht

/-- A weak first integral whose wave front covectors have nonnegative vertical
component is smooth over each complete geodesic having conjugate points. -/
theorem smooth_of_cone_wr (F : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ hd : IsDistribution o F, WeakFirstIntegral o F →
    (∀ (c : AngularFrame o ∞) {x ξ : E}, (x,ξ) ∈ (chartDist o F hd c).waveFrontSet →
      0 ≤ ⟪ξ, L (0,1)⟫) →
    ∃ f : S → ℂ, RepresentsOn o (liouville g) F f K := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : (liouville g).toMeasure.IsOpenPosMeasure := g.liouville_open_pos
  intro hd hX hcone
  obtain ⟨f,hf⟩ := Surface.exists_representative o (liouville g) F
  refine ⟨f,glue g o F f K hd ?_⟩
  intro z hz
  obtain ⟨c,hc,-⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  apply hf z
  apply regular_of_empty_fiber g o F z hd c (chartDist o F hd c) hc (chartDist_lawOn o F hd c)
  intro ξ hw
  have hne := (Distribution.mem_waveFrontSet_iff.mp hw).2.1
  have hchar := characteristic_of_weak o F hd hX c hw
  obtain ⟨t,d,ht,hneg⟩ := exists_negative_vertical_wr g o z hz c ξ hc hne hchar
  have ht' := wave_transport o F hd hX c d t hc ht hw
  apply (not_le.mpr hneg)
  rw [← ContinuousLinearMap.adjoint_inner_left]
  rcases ht' with he|hη
  · exact le_of_eq ((congrArg (fun η : E ↦ ⟪η, L (0,1)⟫) he).trans (inner_zero_left _)).symm
  · exact hcone d hη

/-- The support proof uses the completion with constant term one. -/
theorem smooth_completion_wr (μ : ProbabilityMeasure S) (F : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o F → WeakFirstIntegral o F →
    (∀ f : S → ℂ, SmoothTest o f →
      Tendsto (fun n : ℕ ↦ m₀ f +
        2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) f)
        atTop (𝓝 (F f))) →
    ∃ f : S → ℂ, RepresentsOn o (liouville g) F f K := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hd hX hs
  exact smooth_of_cone_wr g o F hd hX fun c _ _ hw ↦
    smoothCone_completion g o μ F hs c _ (chartDist_lawOn o F hd c) hw

end Grassmannian.Surfaces.Alternative

