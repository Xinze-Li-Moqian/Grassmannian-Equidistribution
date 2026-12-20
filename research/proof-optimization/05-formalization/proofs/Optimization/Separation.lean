module
public import Optimization.Comparison
public import Optimization.Energy
public import Mathlib.Analysis.LocallyConvex.WeakDual
import Mathlib.Analysis.LocallyConvex.Separation
import all Grassmannian.Paper.Preliminaries.ExtendTests

/-!
# From comparison in one direction at a time to a single lift
Strong separation is used only on the projected image of the prescribed
fiber. No separation assumption is imposed on the oriented orbit closure.
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Comparison

variable {M D : Type*} [TopologicalSpace M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
  [TopologicalSpace D]
local notation "P" => ProbabilityMeasure M
local notation "A" => C(M, ℝ)

def functional (m : P) : WeakDual ℝ A := StrongDual.toWeakDual (Greedy.evalLaw m)

/-- Compactness of Q and convexity of the image suffice. -/
theorem recover_projection [HasOuterApproxClosed M] (proj : D → P)
    (hproj : Continuous proj) {Q : Set D} (hc : IsCompact Q)
    (hv : Convex ℝ ((functional ∘ proj) '' Q)) (a : P)
    {T : Set A} (hd : Dense T)
    (hs : ∀ F ∈ T, ∃ p ∈ Q, avg a F ≤ avg (proj p) F) :
    ∃ p ∈ Q, proj p = a := by
  have hf : Continuous (functional (M := M)) := WeakDual.continuous_of_continuous_eval
    fun H ↦ ProbabilityMeasure.continuous_integral_continuousMap H
  have hm : functional a ∈ (functional ∘ proj) '' Q := by
    by_contra hn
    let _ : LocallyConvexSpace ℝ (WeakDual ℝ A) :=
      WeakBilin.locallyConvexSpace (B := topDualPairing ℝ A)
    obtain ⟨l,b,hl,hb⟩ :=
      geometric_hahn_banach_closed_point hv (hc.image (hf.comp hproj)).isClosed hn
    obtain ⟨H,hH⟩ := LinearMap.dualEmbedding_surjective (topDualPairing ℝ A) l
    have he (m : P) : l (functional m) = avg m H :=
      (congrArg (fun d ↦ d (functional m)) hH).symm
    rw [he] at hb
    let δ := (avg a H - b) / 3
    have hδ : 0 < δ := by unfold δ; linarith
    obtain ⟨F,hF,hFH⟩ := Metric.mem_closure_iff.mp (hd H) _ hδ
    obtain ⟨p,hp,hu⟩ := hs F hF
    have hbound (m : P) : -δ ≤ avg m H - avg m F ∧ avg m H - avg m F ≤ δ := by
      have h := Surfaces.probIntegral_dist_le m H F
        (fun x ↦ (ContinuousMap.dist_apply_le_dist x).trans hFH.le)
      rw [Real.dist_eq,abs_le] at h
      exact h
    have hlp : l (functional (proj p)) < b := hl _ (mem_image_of_mem _ hp)
    rw [he] at hlp
    have hdef : 3 * δ = avg a H - b := by unfold δ; ring
    linarith only [hdef,hδ,hu,hlp,(hbound a).2,(hbound (proj p)).1]
  obtain ⟨p,hp,he⟩ := hm
  refine ⟨p,hp,ProbabilityMeasure.toMeasure_injective ?_⟩
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro H
  exact congrArg (fun v : WeakDual ℝ A ↦ v H.toContinuousMap) he

/-- All subsequential limits have to lie in the specified fiber. This is a
closed-graph condition, not an assumption on their projections. -/
def ComparisonData (proj : D → P) (Q : Set D) (a : P) (F : A) : Prop :=
  ∃ (x : ℕ → D) (m : ℕ → P) (t b : ℕ → ℝ),
    (∀ n, 0 < t n) ∧ Tendsto t atTop (𝓝 0) ∧ (∀ n, 0 < b n) ∧
    Tendsto m atTop (𝓝 a) ∧
    (∀ n, b n ≤ momentExp (m n) F (-(t n))) ∧
    (∀ n, 1 ≤ b n * momentExp (proj (x n)) F (t n)) ∧
    ∀ (φ : ℕ → ℕ), StrictMono φ → ∀ p, Tendsto (x ∘ φ) atTop (𝓝 p) → p ∈ Q

theorem simultaneous [HasOuterApproxClosed M] [CompactSpace D] [FirstCountableTopology D]
    (proj : D → P) (hproj : Continuous proj) {Q : Set D} (hc : IsCompact Q)
    (hv : Convex ℝ ((functional ∘ proj) '' Q)) (a : P)
    {T : Set A} (hd : Dense T) (data : ∀ F ∈ T, ComparisonData proj Q a F) :
    ∃ p ∈ Q, proj p = a := by
  refine recover_projection proj hproj hc hv a hd ?_
  intro F hF
  obtain ⟨x,m,t,b,ht,ht0,hb,hm0,hu,hv',hQ⟩ := data F hF
  obtain ⟨p,φ,hφ,hp⟩ := CompactSpace.tendsto_subseq x
  refine ⟨p,hQ φ hφ p hp,compare_limit F (t := t ∘ φ) (m := m ∘ φ) (b := b ∘ φ)
    (p := proj ∘ (x ∘ φ)) (fun n ↦ ht (φ n)) (ht0.comp hφ.tendsto_atTop)
    (fun n ↦ hb (φ n)) (fun n ↦ hu (φ n)) (fun n ↦ hv' (φ n))
    (hm0.comp hφ.tendsto_atTop) ((hproj.tendsto p).comp hp)⟩

end Grassmannian.Optimization.Comparison

