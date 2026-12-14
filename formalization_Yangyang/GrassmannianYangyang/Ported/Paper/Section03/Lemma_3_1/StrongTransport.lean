-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/StrongTransport.lean (last changed 7f9e95840, sha256 f2d0547624aadae78755cf72837c92aa497b9b6aa425bef6a7672ed0060fcf18).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Section03.Lemma_3_1.Differentiation
public import GrassmannianYangyang.Ported.Paper.Section03.Lemma_3_1.Representative

/-!
# Pointwise transport and the Jacobi field on the regular locus

The derivative of every compactly supported test stays in the same
patch. Integration by parts against the invariant probability then
recovers the strong transport equation for a local representative.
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

variable [T2Space M] [CompactSpace M]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
  {m : Measure (UnitTangent 𝓘(ℝ, B) M)} [IsFiniteMeasure m] [Measure.IsOpenPosMeasure m]
  {U : Set (UnitTangent 𝓘(ℝ, B) M)}
variable {u S : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

theorem RepresentsOn.flowDerivative_zero (h : RepresentsOn o m u f U)
    (hU : IsOpen U) (hX : WeakFirstIntegral o u) (hi : ∀ t, m.map (Φ t) = m)
    (hz : z ∈ U) : flowDerivative f z = 0 := by
  have hc : ∀ y ∈ U, ContinuousAt (flowDerivative f) y :=
    fun _ hy ↦ continuousAt_flowDerivative ((hU.eventually_mem hy).mono fun y h' ↦ h.1 y h')
  apply zero_of_local_tests (m := m) o hU hz hc
  intro ψ hψ hs
  have hs' := (flowDerivative_support ψ).trans hs
  have hsm := smoothTest_mul_of_support h.1 hψ hs
  have h1 := integral_flowDerivative_zero hi hsm
  have h2 := h.2 _ hψ.flowDerivative hs'
  rw [hX ψ hψ] at h2
  have he : flowDerivative (fun y ↦ f y * ψ y) =
      fun y ↦ flowDerivative f y * ψ y + f y * flowDerivative ψ y := by
    funext y
    by_cases hy : y ∈ tsupport ψ
    · have hd := ((h.1 y (hs hy)).hasDerivAt.mul (hψ y).hasDerivAt).deriv
      simp only [Flow.map_zero_apply] at hd
      exact hd
    · have ha : flowDerivative (fun x ↦ f x * ψ x) y = 0 :=
        image_eq_zero_of_notMem_tsupport fun ht ↦ hy (tsupport_mul_subset_right
          (flowDerivative_support _ ht))
      have hb : flowDerivative ψ y = 0 :=
        image_eq_zero_of_notMem_tsupport fun ht ↦ hy (flowDerivative_support _ ht)
      rw [ha, hb, image_eq_zero_of_notMem_tsupport hy, mul_zero, mul_zero, add_zero]
  have ha := integrable_local_test (m := m) hc hψ hs
  have hb := integrable_local_test (m := m) (fun y h' ↦ (h.1 y h').continuousAt)
    hψ.flowDerivative hs'
  unfold functionPairing at h2 ⊢
  rw [he, integral_add ha hb, ← h2, add_zero] at h1
  exact h1

theorem jacobi_on_regular_locus (hX : WeakFirstIntegral o u) (hi : ∀ t, m.map (Φ t) = m)
    (hreg : ∀ t, ∃ U, IsOpen U ∧ Φ t z ∈ U ∧ RepresentsOn o m u f U) :
    let j := fun t ↦ -(verticalDerivative o f (Φ t z)).im
    ContDiff ℝ 2 j ∧ ∀ t, deriv (deriv j) t =
      -gaussianCurvature IB (Φ t z).val.proj * j t := by
  apply jacobi_of_first_integral (o := o) (h := f) (z := z) ι
  intro t
  obtain ⟨W,hW,hw,h⟩ := hreg t
  obtain ⟨c,hc,_⟩ := AngularFrame.exists_centered_of_order (n := ∞) o (Φ t z)
  let p := c.chart ι
  have ht := p.map_source hc
  refine ⟨c,hc,?_⟩
  have hs : p.symm (p (Φ t z)) ∈ W := by rwa [p.left_inv hc]
  filter_upwards [p.open_target.eventually_mem ht,
    (p.symm.continuousAt ht).eventually (hW.eventually_mem hs)] with w hwt hwm
  have hy := p.map_target hwt
  have hd := h.1 _ hwm c hy
  have hx := (h.1 _ hwm).flowDerivative_in_chart (c := c) hy
  rw [h.flowDerivative_zero hW hX hi hwm, (c.chart ι).right_inv hwt] at hx
  rw [(c.chart ι).right_inv hwt] at hd
  exact ⟨hd.of_le (by simp), hx.symm⟩

end GrassmannianEquidistribution.Surface
