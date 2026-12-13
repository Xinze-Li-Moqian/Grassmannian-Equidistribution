module

public import GrassmannianEquidistribution.Paper.Section02.Lemma_2_7.Pairing
public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.CircleParts
public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.AngularTests
import Mathlib.MeasureTheory.Integral.Prod

/-!
# A global test identity for the angular derivative on a support gap

The pole at zero is avoided on a compact carrier of the product measure
whenever the test vanishes on a neighborhood of the support.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent Microlocal

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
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
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  [SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M)]
  {μ : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure μ]

variable {u S : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

theorem integrable_pole_derivative (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (hf : Continuous f) (hg : Disjoint (tsupport f) μ.support) :
    Integrable (fun p : SM × Θ ↦ angularHerglotzDerivative 1 1 p.2 *
      f (turn o p.2 p.1)) (μ.prod 𝕙) := by
  have := UnitTangent.compactSpace IB M
  refine integrable_on_carrier (μ.isClosed_support.isCompact.prod isCompact_univ)
    ae_on_pole_carrier ?_
  intro p hp
  have h := continuousAt_kernel_mul continuous_snd
    (hf.comp ((continuous_turn o).comp continuous_swap)) 1 zero_le_one
    (y := p) (vanishes_at_pole hg hp.1)
  exact (h.comp (f := fun q ↦ ((1 : ℝ),q)) (x := p)
    (continuousAt_const.prodMk_nhds continuousAt_id)).continuousWithinAt

theorem integrable_pole (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (hf : Continuous f) (hg : Disjoint (tsupport f) μ.support) :
    Integrable (fun p : SM × Θ ↦ (radialHerglotz 1 p.2 - 1) *
      f (turn o p.2 p.1)) (μ.prod 𝕙) := by
  have := UnitTangent.compactSpace IB M
  refine integrable_on_carrier (μ.isClosed_support.isCompact.prod isCompact_univ)
    ae_on_pole_carrier ?_
  intro p hp
  have h := continuousAt_positive_kernel_mul continuous_snd
    (hf.comp ((continuous_turn o).comp continuous_swap)) zero_le_one
    (y := p) (vanishes_at_pole hg hp.1)
  exact (h.comp (f := fun q ↦ ((1 : ℝ),q)) (x := p)
    (continuousAt_const.prodMk_nhds continuousAt_id)).continuousWithinAt

theorem derivative_pairing_on_gap (h : ∀ f, SmoothTest o f → Tendsto (fun n : ℕ ↦
      ∑ k ∈ Finset.range n, 2 * pairing μ (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (u f)))
    (hf : SmoothTest o f) (hg : Disjoint (tsupport f) μ.support) :
    (∫ p : SM × Θ, angularHerglotzDerivative 1 1 p.2 *
      f (turn o p.2 p.1) ∂μ.prod 𝕙) + u (verticalDerivative o f) = 0 := by
  have hvg := hg.mono_left (verticalDerivative_support o f)
  rw [pairing_on_gap h hf.vertical hvg, integral_prod _ (integrable_pole_derivative o
    hf.continuous hg), integral_prod _ (integrable_pole o hf.vertical.continuous hvg),
    ← integral_add (integrable_pole_derivative o hf.continuous hg).integral_prod_left
      (integrable_pole o hf.vertical.continuous hvg).integral_prod_left]
  apply integral_eq_zero_of_ae
  filter_upwards [μ.support_mem_ae] with z hz
  have ht : Continuous (fun θ ↦ turn o θ z) :=
    (continuous_turn o).comp (continuous_id.prodMk continuous_const)
  have hv : ∀ a : SM → ℂ, Disjoint (tsupport a) μ.support →
      (fun θ ↦ a (turn o θ z)) =ᶠ[𝓝 0] 0 := by
    intro a ha
    have hs : turn o 0 z ∉ tsupport a := by
      rw [turn_zero]
      exact fun hh ↦ Set.disjoint_left.mp ha hh hz
    exact ht.continuousAt.eventually (notMem_tsupport_iff_eventuallyEq.mp hs)
  exact circle_herglotz_parts (hf.continuous.comp ht) (hf.vertical.continuous.comp ht)
    (hv _ hg) (hv _ hvg) (hf.hasDerivAt_turn z)

variable {m : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure m]
  {U : Set (UnitTangent 𝓘(ℝ, B) M)}

omit [T2Space M] [CompactSpace M] [SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M)]
  [BorelSpace (UnitTangent 𝓘(ℝ, B) M)] [IsFiniteMeasure m] [IsFiniteMeasure μ] in
theorem pairing_vertical_zero (ha : ∀ a, Continuous a → pairing μ (dualMode o 0 a) = pairing m a) (hf : SmoothTest o f) :
    pairing m (verticalDerivative o f) = 0 := by
  rw [← ha _ hf.vertical.continuous]
  unfold pairing
  apply integral_eq_zero_of_ae
  filter_upwards with z
  rw [dualMode_zero]
  have ht : Continuous (fun θ ↦ turn o θ z) :=
    (continuous_turn o).comp (continuous_id.prodMk continuous_const)
  exact circle_derivative_integral (hf.continuous.comp ht) (hf.vertical.continuous.comp ht)
    (hf.hasDerivAt_turn z)

theorem RepresentsOn.vertical_identity (h : RepresentsOn o m u f U) (hU : IsOpen U)
    (ha : ∀ a, Continuous a → pairing μ (dualMode o 0 a) = pairing m a)
    (hs : ∀ f, SmoothTest o f → Tendsto (fun n : ℕ ↦
      ∑ k ∈ Finset.range n, 2 * pairing μ (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (u f)))
    (hg : SmoothTest o g) (hsub : tsupport g ⊆ U) (hgap : Disjoint (tsupport g) μ.support) :
    functionPairing m (verticalDerivative o f) g =
       ∫ p : SM × Θ, angularHerglotzDerivative 1 1 p.2 * g (turn o p.2 p.1) ∂μ.prod 𝕙 := by
  have hc : ∀ y ∈ U, ContinuousAt (verticalDerivative o f) y :=
    fun _ hy ↦ (smoothAt_verticalDerivative
      ((hU.eventually_mem hy).mono fun y h' ↦ h.1 y h')).continuousAt
  have h1 := pairing_vertical_zero ha (smoothTest_mul_of_support h.1 hg hsub)
  have h2 := derivative_pairing_on_gap hs hg hgap
  have hv := (verticalDerivative_support o g).trans hsub
  rw [h.2 _ hg.vertical hv] at h2
  have hl := integrable_local_test (m := m) hc hg hsub
  have hr := integrable_local_test (m := m) (fun y h' ↦ (h.1 y h').continuousAt) hg.vertical hv
  unfold pairing at h1
  rw [verticalDerivative_mul h.1 hg hsub, integral_add hl hr] at h1
  exact add_right_cancel (h1.trans h2.symm)

end GrassmannianEquidistribution.Surface
