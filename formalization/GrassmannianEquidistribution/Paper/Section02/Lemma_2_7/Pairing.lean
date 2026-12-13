module

public import GrassmannianEquidistribution.Paper.Definitions.Fourier.Transport
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Gap
import Mathlib.MeasureTheory.Integral.Prod

/-!
# Intrinsic Abel limit in `lem:herglotz`

Rotating first and then integrating the original probability avoids
choices of conditional probabilities at exceptional base points.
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
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  [SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M)]
  {μ : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure μ]

omit [SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M)] [T2Space M] in
theorem pairing_mode_eq_prod (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (k : ℤ) (hf : Continuous f) :
    pairing μ (dualMode o k f) =
      ∫ p : SM × Θ, AddCircle.fourier k p.2 * f (turn o p.2 p.1) ∂μ.prod 𝕙 := by
  have := UnitTangent.compactSpace IB M
  have hc : Continuous (fun p : SM × Θ ↦
      AddCircle.fourier k p.2 * f (turn o p.2 p.1)) :=
    ((AddCircle.fourier k).continuous.comp continuous_snd).mul
      (hf.comp ((continuous_turn o).comp continuous_swap))
  exact (integral_prod _ (hc.integrable_of_hasCompactSupport
    (HasCompactSupport.of_compactSpace _))).symm

omit [SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M)] [T2Space M] in
theorem pairing_average_eq_prod (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (hf : Continuous f) :
    pairing μ (dualMode o 0 f) =
      ∫ p : SM × Θ, f (turn o p.2 p.1) ∂μ.prod 𝕙 := by
  simpa only [AddCircle.fourier_zero, one_mul] using pairing_mode_eq_prod (μ := μ) o 0 hf

variable {u S : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

omit [SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M)] [T2Space M] in
theorem angular_abel_limit
    (h : ∀ f, SmoothTest o f → Tendsto (fun n : ℕ ↦
      ∑ k ∈ Finset.range n, 2 * pairing μ (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (u f))) (hf : SmoothTest o f) :
    Tendsto (fun r : ℝ ↦ ∫ p : SM × Θ, (radialHerglotz r p.2 - 1) *
      f (turn o p.2 p.1) ∂μ.prod 𝕙) (𝓝[<] 1) (𝓝 (u f)) := by
  have := UnitTangent.compactSpace IB M
  apply weak_abel_limit (τ := Prod.snd) (F := fun p : SM × Θ ↦ f (turn o p.2 p.1))
    continuous_snd (hf.continuous.comp ((continuous_turn o).comp continuous_swap))
  have ht := h f hf
  simp_rw [pairing_mode_eq_prod o _ hf.continuous] at ht
  exact ht

omit [CompactSpace M] [T2Space M] [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)]
  [BorelSpace (UnitTangent 𝓘(ℝ, B) M)] [SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M)] in
theorem vanishes_at_pole {A : Set SM} (h : Disjoint (tsupport f) A)
    {p : SM × Θ} (hp : p.1 ∈ A) (ht : p.2 = 0) :
    (fun q : SM × Θ ↦ f (turn o q.2 q.1)) =ᶠ[𝓝 p] 0 := by
  have hc : Continuous (fun q : SM × Θ ↦ turn o q.2 q.1) :=
    (continuous_turn o).comp continuous_swap
  have he : turn o p.2 p.1 ∉ tsupport f := by
    rw [ht, turn_zero]
    exact fun hh ↦ Set.disjoint_left.mp h hh hp
  exact hc.continuousAt.eventually (notMem_tsupport_iff_eventuallyEq.mp he)

theorem ae_on_pole_carrier {Y : Type*} [TopologicalSpace Y] [MeasurableSpace Y]
    [SecondCountableTopology Y] {ν : Measure Y} :
    ∀ᵐ p ∂ν.prod 𝕙, p ∈ ν.support ×ˢ (univ : Set Θ) :=
  (Measure.quasiMeasurePreserving_fst.ae
    (show ∀ᵐ y ∂ν, y ∈ ν.support from Measure.support_mem_ae)).mono
    fun _ h ↦ ⟨h,trivial⟩

theorem pairing_on_gap (h : ∀ f, SmoothTest o f → Tendsto (fun n : ℕ ↦
      ∑ k ∈ Finset.range n, 2 * pairing μ (dualMode o ((k : ℤ)+1) f)) atTop (𝓝 (u f)))
    (hf : SmoothTest o f) (hg : Disjoint (tsupport f) μ.support) :
    u f = ∫ p : SM × Θ, (radialHerglotz 1 p.2 - 1) * f (turn o p.2 p.1) ∂μ.prod 𝕙 := by
  have := UnitTangent.compactSpace IB M
  have ht := h f hf
  simp_rw [pairing_mode_eq_prod o _ hf.continuous] at ht
  exact weak_boundary_on_gap (μ.isClosed_support.isCompact.prod isCompact_univ)
    ae_on_pole_carrier continuous_snd (hf.continuous.comp ((continuous_turn o).comp continuous_swap))
    (fun _ hp ↦ vanishes_at_pole hg hp.1) ht

end GrassmannianEquidistribution.Surface
