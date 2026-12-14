-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Separation.lean (last changed 7f9e95840, sha256 74172643d51fb78f06229a0f5ea8e8856c8515c5b206c8c547f6b29c34d72a76).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Definitions.Fourier.Bump
public import GrassmannianYangyang.Ported.Paper.Definitions.Fourier.Transport

/-!
# Separation on the regular locus in `lem:support`

The estimates extend from smooth localized tests to every point, even
when the base point is exceptional for a disintegration.
-/

@[expose] public noncomputable section

open scoped ComplexConjugate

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

theorem continuous_mul_local {Y D : Type*} [TopologicalSpace Y] [TopologicalSpace D]
    [MulZeroClass D] [ContinuousMul D] {U : Set Y} {f g : Y → D}
    (hf : ∀ y ∈ U, ContinuousAt f y) (hg : Continuous g) (hU : tsupport g ⊆ U) :
    Continuous (fun y ↦ f y * g y) := by
  rw [continuous_iff_continuousAt]
  intro y
  by_cases h : y ∈ tsupport g
  · exact (hf y (hU h)).mul hg.continuousAt
  · apply (continuousAt_const (y := (0 : D))).congr_of_eventuallyEq
    filter_upwards [notMem_tsupport_iff_eventuallyEq.mp h] with x hx
    simp [hx]

variable [T2Space M] [CompactSpace M]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  {m : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure m] [Measure.IsOpenPosMeasure m]
  {U : Set (UnitTangent 𝓘(ℝ, B) M)}

theorem le_zero_of_local_tests (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (hU : IsOpen U) (hz : z ∈ U) {q : SM → ℝ} (hc : ∀ y ∈ U, ContinuousAt q y)
    (ht : ∀ ψ : SM → ℝ, SmoothTest o (fun y ↦ (ψ y : ℂ)) → tsupport ψ ⊆ U →
      (∀ y, 0 ≤ ψ y) → ∫ y, q y * ψ y ∂m ≤ 0) :
    q z ≤ 0 := by
  have := UnitTangent.compactSpace IB M
  by_contra! hp
  obtain ⟨ψ,hψ,hs,hn,hz'⟩ := exists_direction_bump o
    (inter_mem (hU.mem_nhds hz) ((hc z hz).preimage_mem_nhds (lt_mem_nhds hp)))
  have hsub : tsupport ψ ⊆ U := hs.trans inter_subset_left
  have hψc : Continuous ψ := by simpa using hψ.continuous.re
  have hqc := continuous_mul_local hc hψc hsub
  apply (ht ψ hψ hsub hn).not_gt
  refine integral_pos_of_integrable_nonneg_ne_zero hqc
    (hqc.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (fun x ↦ ?_) (x := z) (by simp [hz', hp.ne'])
  by_cases hx : x ∈ tsupport ψ
  · exact mul_nonneg (le_of_lt (show 0 < q x from (hs hx).2)) (hn x)
  · simp [image_eq_zero_of_notMem_tsupport hx]

theorem zero_of_local_tests (o : TauCeti.Manifold.Orientation IB M (Fin 2))
    (hU : IsOpen U) (hz : z ∈ U) (hc : ∀ y ∈ U, ContinuousAt f y)
    (ht : ∀ ψ, SmoothTest o ψ → tsupport ψ ⊆ U → functionPairing m f ψ = 0) :
    f z = 0 := by
  have := UnitTangent.compactSpace IB M
  let q := fun y ↦ (conj (f z) * f y).re
  have hq : q z ≤ 0 := by
    refine le_zero_of_local_tests (m := m) o hU hz
      (fun y hy ↦ (continuousAt_const.mul (hc y hy)).re) ?_
    intro ψ hψ hs _
    let χ := fun x ↦ (ψ x : ℂ)
    have hs' : tsupport χ ⊆ U := by
      simpa only [tsupport, Function.support, χ, ne_eq, Complex.ofReal_eq_zero] using hs
    have hzero := ht _ hψ hs'
    have hi : Integrable (fun y ↦ conj (f z) * (f y * χ y)) m :=
      (continuous_const.mul (continuous_mul_local hc hψ.continuous hs')).integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)
    have he := integral_re hi
    rw [integral_const_mul, show ∫ y, f y * χ y ∂m = 0 from hzero, mul_zero, map_zero] at he
    refine le_of_eq ?_
    simpa only [← mul_assoc, Complex.re_ofReal_mul, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, mul_zero, sub_zero, RCLike.re_to_complex, χ, q] using he
  dsimp only [q] at hq
  rw [mul_comm, Complex.mul_conj, Complex.ofReal_re, Complex.normSq_eq_norm_sq] at hq
  exact norm_eq_zero.mp (by nlinarith [norm_nonneg (f z)])

end GrassmannianEquidistribution.Surface
