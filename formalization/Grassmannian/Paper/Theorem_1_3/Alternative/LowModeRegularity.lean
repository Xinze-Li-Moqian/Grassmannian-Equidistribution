module

public import Grassmannian.Analysis.Fourier.SingularSupport
public import Grassmannian.Analysis.Microlocal.ReflectedModes
public import Grassmannian.Paper.Theorem_1_3.Alternative.ChartRepresentative
public import Grassmannian.Paper.Theorem_1_3.Alternative.ConjugateCovectors
import Grassmannian.Analysis.Fourier.SplitTransport
import Grassmannian.Analysis.Microlocal.TransportModuloSmooth
import Grassmannian.Analysis.Microlocal.WeakCharacteristic
import Grassmannian.Paper.Theorem_1_3.Alternative.FourierContinuation
import TauCeti.Analysis.Distribution.WaveFrontSet.Localization

/-!
# Singular support under the two smooth low-mode hypotheses

The invariant-distribution case of Bohr, Lefeuvre and Paternain,
Corollary 4.2. We split a complex distribution at the cut between
0 and 1. The two pieces have opposite vertical cones and their
transport defects are smooth. Characteristicity is needed only for
the original distribution. We do not assume a reality condition.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric ComplexConjugate RealInnerProductSpace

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
local notation "m" => (liouville g : Measure S)


open scoped Distributions
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

/-- Smooth modes zero and one suffice on a connected closed oriented
surface. The statement includes the entire complex distribution, with no
assumption of one-sided Fourier support. -/
theorem lowModeSingularSupport :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (u : D) (a b : S → ℂ), IsDistribution o u → WeakFirstIntegral o u →
      SmoothTest o a → SmoothTest o b → HasMode o u 0 (functionPairing m a) →
      HasMode o u 1 (functionPairing m b) →
      let K := singularSupport o m u
      IsClosed K ∧ (∀ t : ℝ, g.flow t '' K = K) ∧
        ∀ z : S, z ∈ K → ¬ HasConjugatePoints g (fun t ↦ baseProjection g (g.flow t z)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent 𝓘(ℝ,B) M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent 𝓘(ℝ,B) M) := g.sphereBorel
  intro u a b hu hX ha hb h0 h1 K
  refine ⟨singularSupport_isClosed _ _ _,hu.singularSupport_invariant hX (liouville_map g),?_⟩
  intro z hsing hz
  obtain ⟨w,r,hw,hr,he,hpos,hneg⟩ := Split.smooth_defect g o u a b hu hX ha hb h0 h1
  let v := fun f ↦ u f - w f
  have hv : IsDistribution o v := hu.sub hw
  let s := fun z ↦ (-1 : ℂ) * r z
  have hs : SmoothTest o s := (smoothTest_const _).mul hr
  have he' (f : S → ℂ) (hf : SmoothTest o f) : v (flowDerivative f) = functionPairing m s f := by
    simp only [v,hX f hf,he f hf,zero_sub,functionPairing,s,one_mul,neg_mul,integral_neg]
  obtain ⟨c,hc,-⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  have empty : z ∉ singularSupport o m u := by
    apply regular_of_empty_fiber g o u z hu c (chartDist o u hu c) hc (chartDist_lawOn o u hu c)
    intro ξ hξ
    have hne := (Distribution.mem_waveFrontSet_iff.mp hξ).2.1
    have hchar := characteristic_of_weak o u hu hX c hξ
    have hadd : chartDist o u hu c = chartDist o w hw c + chartDist o v hv c := by
      ext ψ
      rw [FunLike.coe_add,Pi.add_apply,chartDist_apply,chartDist_apply,chartDist_apply]
      simp only [v,add_sub_cancel]
    rw [hadd] at hξ
    rcases Distribution.waveFrontSet_add_subset _ _ hξ with hp | hn
    · obtain ⟨t,d,hd,hlt⟩ := exists_negative_vertical g o z hz c ξ hc hne hchar
      have ht := Split.wave_transport_smooth g o w r t z hw (liouville_map g) hr he c d hc hd ξ hp
      apply not_le.mpr hlt
      rw [← ContinuousLinearMap.adjoint_inner_left]
      rcases ht with h | h
      · simp [h]
      exact hw.nonnegative_waveFront hpos d h
    · obtain ⟨t,d,hd,hlt⟩ := exists_negative_vertical g o z hz c (-ξ) hc (neg_ne_zero.mpr hne)
        (by rw [inner_neg_left,hchar,neg_zero])
      have ht := Split.wave_transport_smooth g o v s t z hv (liouville_map g) hs he' c d hc hd ξ hn
      rw [inner_neg_left,← ContinuousLinearMap.adjoint_inner_left] at hlt
      apply not_le.mpr hlt
      rcases ht with h | h
      · simp [h]
      exact neg_nonneg.mpr (hv.nonpositive_waveFront hneg d h)
  exact empty hsing

end Grassmannian.Surfaces.Alternative

