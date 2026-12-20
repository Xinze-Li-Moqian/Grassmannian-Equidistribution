module
public import Optimization.Separation
public import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Measure.HasOuterApproxClosed
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Metrizable.Urysohn
import all Grassmannian.Paper.Preliminaries.ExtendTests

/-!
# Single-test inequalities away from a fixed closed set
The target is the only probability required to give that set mass zero.
No uniform control on the competing probabilities near the set is used.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold Topology

namespace Grassmannian.Optimization.Away
open Comparison

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M]
local notation "IB" => 𝓘(ℝ,B)
local notation "A" => C(M,ℝ)
local notation "P" => ProbabilityMeasure M
local notation "Smooth" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

/-- Smooth test functions that vanish on an open neighborhood of K. -/
def Allowed (K : Set M) (F : A) : Prop :=
  ContMDiff IB 𝓘(ℝ) ∞ F ∧ (∀ᶠ x in 𝓝ˢ K, F x = 0) ∧ ∀ x, 0 ≤ F x

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
/-- Neighborhoods of vanishing may shrink with n. No regularity or
geometric size hypothesis on K beyond closedness is used here. -/
theorem cutoff {K : Set M} (hk : IsClosed K) :
    ∃ χ : ℕ → Smooth, (∀ n, ∀ᶠ x in 𝓝ˢ K, χ n x = 0) ∧
      (∀ n x, χ n x ∈ Icc 0 1) ∧ ∀ x ∉ K, ∀ᶠ n in atTop, χ n x = 1 := by
  obtain ⟨f,hs,hf,hp⟩ := hk.isOpen_compl.exists_contMDiff_support_eq IB (n := ⊤)
  let δ := fun n : ℕ ↦ 1 / (n + 1 : ℝ)
  let U := fun n ↦ {x | δ n ≤ f x}
  have hc (n) : IsClosed (U n) := isClosed_le continuous_const hf.continuous
  have hd (n) : Disjoint K (U n) := by
    apply disjoint_left.mpr
    intro x hx hxU
    have hf0 : f x = 0 := by
      by_contra hn
      exact (show x ∈ Kᶜ from hs ▸ (show x ∈ Function.support f from hn)) hx
    have hδ : 0 < δ n := by unfold δ; positivity
    exact (hδ.trans_le (show δ n ≤ f x from hxU)).ne' hf0
  choose χ h₀ h₁ hχ using fun n ↦
    exists_contMDiffMap_zero_one_nhds_of_isClosed IB (n := ⊤) hk (hc n) (hd n)
  refine ⟨χ,h₀,hχ,?_⟩
  intro x hx
  have hne : f x ≠ 0 := by
    change x ∈ Function.support f
    rwa [hs]
  have ht : Tendsto δ atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  filter_upwards [ht.eventually (gt_mem_nhds (lt_of_le_of_ne (hp x) hne.symm))] with n hn
  exact (h₁ n).self_of_nhdsSet x hn.le

omit [SecondCountableTopology M] in
theorem lower_approx {K : Set M} (hk : IsClosed K) (a : P) (ha : (a : Measure M) K = 0)
    (H : A) (hH : ContMDiff IB 𝓘(ℝ) ∞ H) (hp : ∀ x, 0 ≤ H x) :
    ∃ F : ℕ → A, (∀ n, Allowed (B := B) K (F n)) ∧
      (∀ n x, F n x ≤ H x) ∧ Tendsto (fun n ↦ avg a (F n)) atTop (𝓝 (avg a H)) := by
  obtain ⟨χ,h₀,hχ,h₁⟩ := cutoff (B := B) hk
  let F : ℕ → A := fun n ↦ ⟨fun x ↦ χ n x * H x,
    (χ n).contMDiff.continuous.mul H.continuous⟩
  have hp' (n) (x) : 0 ≤ F n x := mul_nonneg (hχ n x).1 (hp x)
  have hb (n) (x) : F n x ≤ H x := mul_le_of_le_one_left (hp x) (hχ n x).2
  refine ⟨F,fun n ↦ ⟨(χ n).contMDiff.mul hH,?_,hp' n⟩,hb,?_⟩
  · filter_upwards [h₀ n] with x hx
    simp [F,hx]
  · apply tendsto_integral_of_dominated_convergence (μ := a.toMeasure)
      (F := fun n x ↦ F n x) (f := H) H
      (fun n ↦ (F n).continuous.aestronglyMeasurable)
      (H.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    · intro n
      exact Eventually.of_forall fun x ↦ by
        rw [Real.norm_of_nonneg (hp' n x)]
        exact hb n x
    · have he : ∀ᵐ x ∂(a : Measure M), x ∉ K := ae_iff.mpr (by simpa using ha)
      filter_upwards [he] with x hx
      exact tendsto_const_nhds.congr' ((h₁ x hx).mono fun n hn ↦ by simp [F,hn])

/-- The equality of restrictions suffices on arbitrary measurable spaces. -/
theorem eq_restrict_null {X : Type*} [MeasurableSpace X] (μ ν : Measure X)
    {K : Set X} (hk : MeasurableSet K) (hm : μ K = 0) (hn : ν K = 0)
    (he : μ.restrict Kᶜ = ν.restrict Kᶜ) : μ = ν := by
  calc
    μ = μ.restrict Kᶜ + μ.restrict K := (Measure.restrict_compl_add_restrict hk).symm
    _ = ν.restrict Kᶜ + ν.restrict K := by
      rw [Measure.restrict_eq_zero.mpr hm,Measure.restrict_eq_zero.mpr hn,he]
    _ = ν := Measure.restrict_compl_add_restrict hk


variable {D : Type*}

omit [SecondCountableTopology M] in
/-- No condition on the competitors or their index set. In particular
there need not be a disjoint neighborhood valid for every competitor. -/
theorem smooth_upper {K : Set M} (hk : IsClosed K) (a : P) (ha : (a : Measure M) K = 0)
    (Q : Set D) (proj : D → P)
    (hs : ∀ F : A, Allowed (B := B) K F → ∀ ε : ℝ, 0 < ε →
      ∃ q ∈ Q, avg a F < avg (proj q) F + ε)
    (H : A) (hH : ContMDiff IB 𝓘(ℝ) ∞ H) (ε : ℝ) (hε : 0 < ε) :
    ∃ q ∈ Q, avg a H < avg (proj q) H + ε := by
  let G : A := ⟨fun x ↦ H x + ‖H‖,H.continuous.add continuous_const⟩
  have hG : ContMDiff IB 𝓘(ℝ) ∞ G := hH.add contMDiff_const
  have hp (x) : 0 ≤ G x := by
    have h := (neg_le_abs (H x)).trans (H.norm_coe_le_norm x)
    change 0 ≤ H x + ‖H‖
    linarith
  obtain ⟨F,hF,hb,ht⟩ := lower_approx hk a ha G hG hp
  obtain ⟨n,hn⟩ := (ht.eventually (lt_mem_nhds
    (sub_lt_self (avg a G) (half_pos hε)))).exists
  obtain ⟨q,hq,hu⟩ := hs (F n) (hF n) _ (half_pos hε)
  have hm : avg (proj q) (F n) ≤ avg (proj q) G :=
    integral_mono ((F n).continuous.integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _))
      (G.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      (hb n)
  have hc (m : P) : avg m G = avg m H + ‖H‖ := by
    simp only [avg,G,ContinuousMap.coe_mk]
    rw [integral_add (H.continuous.integrable_of_hasCompactSupport
      (HasCompactSupport.of_compactSpace _)) (integrable_const _)]
    simp
  exact ⟨q,hq,by linarith only [hn,hu,hm,hc a,hc (proj q)]⟩

omit [SecondCountableTopology M] in
/-- The full single-test condition follows even when only nonnegative
smooth tests supported away from K were available. -/
theorem upper {K : Set M} (hk : IsClosed K) (a : P) (ha : (a : Measure M) K = 0)
    (Q : Set D) (proj : D → P)
    (hs : ∀ F : A, Allowed (B := B) K F → ∀ ε : ℝ, 0 < ε →
      ∃ q ∈ Q, avg a F < avg (proj q) F + ε)
    (H : A) (ε : ℝ) (hε : 0 < ε) :
    ∃ q ∈ Q, avg a H < avg (proj q) H + ε := by
  let δ := ε / 3
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨u,hu,-⟩ := H.continuous.exists_contMDiff_approx IB ⊤ continuous_const (fun _ ↦ hδ)
  let F : A := ⟨u,u.contMDiff.continuous⟩
  have hf : ContMDiff IB 𝓘(ℝ) ∞ F := u.contMDiff.of_le (by simp)
  obtain ⟨q,hq,h⟩ := smooth_upper hk a ha Q proj hs F hf δ hδ
  have he (m : P) : -δ ≤ avg m F - avg m H ∧ avg m F - avg m H ≤ δ := by
    have h' := Surfaces.probIntegral_dist_le m F H (fun x ↦ (hu x).le)
    rw [Real.dist_eq,abs_le] at h'
    exact h'
  have h3 : 3 * δ = ε := by unfold δ; ring
  exact ⟨q,hq,by linarith only [h,(he a).1,(he (proj q)).2,h3]⟩

/-- General projected-fiber form used by reverse selection. -/
theorem recover {K : Set M} (hk : IsClosed K) (a : P) (ha : (a : Measure M) K = 0)
    [TopologicalSpace D] {Q : Set D} (proj : D → P) (hc : Continuous proj)
    (hq : IsCompact Q) (hv : Convex ℝ ((functional ∘ proj) '' Q))
    (hs : ∀ F : A, Allowed (B := B) K F → ∀ ε : ℝ, 0 < ε →
      ∃ q ∈ Q, avg a F < avg (proj q) F + ε) :
    ∃ q ∈ Q, proj q = a := by
  apply recover_projection proj hc hq hv a dense_univ
  intro H _
  have h := upper hk a ha Q proj hs H
  obtain ⟨p,hp,_⟩ := h 1 one_pos
  have hcont : Continuous (fun x ↦ avg (proj x) H) :=
    (ProbabilityMeasure.continuous_integral_continuousMap H).comp hc
  obtain ⟨q,hq',hm⟩ := hq.exists_isMaxOn ⟨p,hp⟩ hcont.continuousOn
  refine ⟨q,hq',?_⟩
  by_contra! hn
  obtain ⟨r,hr,hu⟩ := h _ (sub_pos.mpr hn)
  have hb : avg (proj r) H ≤ avg (proj q) H := hm hr
  linarith

/-- One-sided inequalities against one competitor already force equality.
There is no need for a second null-set hypothesis. -/
theorem equal {K : Set M} (hk : IsClosed K) (a b : P) (ha : (a : Measure M) K = 0)
    (hs : ∀ F : A, Allowed (B := B) K F → avg a F ≤ avg b F) : a = b := by
  have hv : Convex ℝ ((functional ∘ id) '' ({b} : Set P)) := by
    rw [image_singleton]
    exact convex_singleton _
  obtain ⟨q,hq,h⟩ := recover hk a ha id continuous_id isCompact_singleton hv
    (fun F hF ε hε ↦ ⟨b,rfl,(hs F hF).trans_lt (lt_add_of_pos_right _ hε)⟩)
  exact h.symm.trans (mem_singleton_iff.mp hq)

end Grassmannian.Optimization.Away

