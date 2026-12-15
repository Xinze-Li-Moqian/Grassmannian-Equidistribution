module

public import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.JacobiProbe
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.ScalarConjugate
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.WeakGap
import Grassmannian.Paper.Theorem_1_3.Lemma_4_1.FlowInvariance
import Grassmannian.Analysis.Fourier.AngularTests
import Grassmannian.Analysis.Fourier.Tests.Bump
import Grassmannian.Paper.Preliminaries.PositiveModes
import TauCeti.MeasureTheory.Measure.Support

/-!
# Positive cancellation of three transported derivatives

The smooth coefficients here are minors of two transported probe functions.
No regularity of the completion on an individual geodesic is required.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open Grassmannian Surface Bundle Real
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Transport
open StrictPositive

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : Grassmannian.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "φ" => geodesicFlow g

private def minor (a b : S → ℝ) (l r : ℝ) (w : S) :=
  Y g o l a w * Y g o r b w - Y g o l b w * Y g o r a w

section
omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

private theorem probes (z : S) (j : ℝ → ℝ) (hj : Grassmannian.Jacobi (q g z) j) :
    ∃ f, Test g o f ∧ ∀ t, Y g o t f z = j t := by
  obtain ⟨f, hf, h₀, h₁⟩ := prescribe g o z (j 0) (deriv j 0)
  have h := fundamental_of_continuous (continuous_q g z) 0
  refine ⟨f, hf, fun t ↦ ?_⟩
  rw [h.eval (hf.jacobi g o z) t, h.eval hj t, h₀, h₁]

private theorem determinant {k A D a b f : ℝ → ℝ} {s : ℝ}
    (h : Fundamental k s A D)
    (ha : Grassmannian.Jacobi k a) (hb : Grassmannian.Jacobi k b)
    (hf : Grassmannian.Jacobi k f) (l r : ℝ) :
    (a l * b r - b l * a r) * f s + (a r * b s - b r * a s) * f l +
      (a s * b l - b s * a l) * f r = 0 := by
  rw [h.eval ha l, h.eval ha r, h.eval hb l, h.eval hb r, h.eval hf l, h.eval hf r]
  ring

private theorem dependence (z : S) {s : ℝ} (hz : ScalarConjugate (q g z) s) :
    ∃ (l r : ℝ) (a b c : S → ℝ), Test g o a ∧ Test g o b ∧ Test g o c ∧
    0 < a z ∧ 0 < b z ∧ 0 < c z ∧
    ∀ F, Test g o F → ∀ w,
      a w * Y g o s F w + b w * Y g o l F w + c w * Y g o r F w = 0 := by
  have H := fundamental_of_continuous (continuous_q g z) s
  obtain ⟨l, r, -, -, hp, hl, hr, -⟩ := H.positive_dependence hz
  obtain ⟨a, ha, ea⟩ := probes g o z _ H.left
  obtain ⟨b, hb, eb⟩ := probes g o z _ H.right
  have hminor (i j : ℝ) : Test g o (minor g o a b i j) :=
    Test.minus g o (Test.prod g o (ha.transported g o i) (hb.transported g o j))
      (Test.prod g o (hb.transported g o i) (ha.transported g o j))
  refine ⟨l, r, _, _, _, hminor l r, hminor r s, hminor s l, ?_, ?_, ?_, ?_⟩
  · simpa only [minor, ea, eb] using hp
  · simpa only [minor, ea, eb, H.A₀, H.B₀, mul_zero, mul_one, zero_sub] using hl
  · simpa only [minor, ea, eb, H.A₀, H.B₀, zero_mul, one_mul, sub_zero] using hr
  · intro F hF w
    exact determinant (fundamental_of_continuous (continuous_q g w) s)
      (ha.jacobi g o w) (hb.jacobi g o w) (hF.jacobi g o w) l r
end
/-- An invariant measure's support is carried to itself by every time map. -/
private theorem regular_support_flow (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    (t : ℝ) (z : S) : geodesicFlow g t z ∈ μ.toMeasure.support ↔ z ∈ μ.toMeasure.support := by
  change g.flow t z ∈ μ.toMeasure.support ↔ z ∈ μ.toMeasure.support
  change IsAdmissible g.flow g.reverse g.base g.areaProbability μ at h
  have hmap (s : ℝ) (w : S) (hw : w ∈ μ.toMeasure.support) :
      g.flow s w ∈ μ.toMeasure.support := by
    have hm := g.flow.continuous_toFun s
    have h' := Measure.mem_support_map_of_continuousAt hm.measurable.aemeasurable
      hm.continuousAt hw
    rw [show μ.toMeasure.map (g.flow s) = μ.toMeasure from
      congrArg ProbabilityMeasure.toMeasure (h.flowInvariant s)] at h'
    exact h'
  exact ⟨fun hz ↦ by simpa [← g.flow.map_add] using hmap (-t) _ hz, hmap t z⟩

include o in
/-- Smooth oriented support inclusion by testing the three-time identity. -/
theorem oriented (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) :
    {z | HasConjugatePoints g (fun t ↦ baseProjection g (φ t z))} ⊆
      μ.toMeasure.support := by
  let : R := ⟨g.toRiemannianMetric⟩
  intro z hz
  by_contra hs
  obtain ⟨s, hconj⟩ := scalar_of_conjugate g z hz
  obtain ⟨l, r, a, b, c, ha, hb, hc, h₁, h₂, h₃, hrel⟩ := dependence g o z hconj
  let U := {w | 0 < a w ∧ 0 < b w ∧ 0 < c w ∧ w ∉ μ.toMeasure.support}
  have hU : U ∈ 𝓝 z := inter_mem ((ha.cont g o).continuousAt.preimage_mem_nhds
    (lt_mem_nhds h₁)) (inter_mem ((hb.cont g o).continuousAt.preimage_mem_nhds
    (lt_mem_nhds h₂)) (inter_mem ((hc.cont g o).continuousAt.preimage_mem_nhds
    (lt_mem_nhds h₃)) (Measure.isClosed_support.isOpen_compl.mem_nhds hs)))
  obtain ⟨ψ, hψ, ht, hp, hn⟩ := exists_direction_bump o hU
  have htest : Test g o ψ := hψ
  obtain ⟨u, ⟨hu, hv⟩, hr, hX, -⟩ := (positiveModes g o).1 _ ((positiveModes g o).2 μ h)
  let P := fun F : S → ℝ ↦ (u (fun w ↦ (F w : ℂ))).im
  have hadd {A B : S → ℝ} (hA : Test g o A) (hB : Test g o B) :
      P (fun w ↦ A w + B w) = P A + P B := by
    unfold P
    simp only [Complex.ofReal_add]
    rw [hu.1 _ _ hA hB, Complex.add_im]
  have hpos (d : S → ℝ) (hd : Test g o d) (hdu : ∀ w ∈ U, 0 < d w) (t : ℝ) :
      0 < P (Y g o t (fun w ↦ d w * ψ w)) := by
    let F := fun w ↦ d w * ψ w
    let G := fun w ↦ F (φ (-t) w)
    have hF : Test g o F := hd.prod g o htest
    have hG : Test g o G := smoothTest_comp_flow o hF (-t)
    have hG₀ (w : S) : 0 ≤ G w := by
      by_cases hw : φ (-t) w ∈ tsupport ψ
      · exact mul_nonneg (hdu _ (ht hw)).le (hp _)
      · simp only [G, F, image_eq_zero_of_notMem_tsupport hw, mul_zero, le_refl]
    have hG₁ : 0 < G (φ t z) := by
      simp only [G, F, ← (φ).map_add, neg_add_cancel, Flow.map_zero_apply, hn, mul_one]
      exact hdu z ⟨h₁, h₂, h₃, hs⟩
    have hG₂ : tsupport G ⊆ μ.toMeasure.supportᶜ := by
      have hsub : tsupport G ⊆ (φ (-t)) ⁻¹' tsupport ψ := by
        apply closure_minimal _ ((isClosed_tsupport ψ).preimage ((φ).continuous_toFun _))
        intro w hw
        exact subset_closure (show ψ (φ (-t) w) ≠ 0 from fun he ↦
          hw (show G w = 0 by simp [G, F, he]))
      exact fun w hw hw' ↦ (ht (hsub hw)).2.2.2 ((regular_support_flow g μ h (-t) w).mpr hw')
    have hgap := weakGap g o μ h u hv hr G hG hG₀ ⟨_, hG₁⟩ hG₂
    have he : u (fun w ↦ (Y g o t F w : ℂ)) =
        u (verticalDerivative o (fun w ↦ (G w : ℂ))) := by
      simp_rw [Y_cast g o hF t]
      exact global_flow_invariance o u hu hX (SmoothTest.vertical hG) t
    change 0 < (u (fun w ↦ (Y g o t F w : ℂ))).im
    rwa [he]
  have hsum := add_pos (add_pos (hpos a ha (fun _ hw ↦ hw.1) s)
    (hpos b hb (fun _ hw ↦ hw.2.1) l)) (hpos c hc (fun _ hw ↦ hw.2.2.1) r)
  have hA := ha.prod g o htest
  have hB := hb.prod g o htest
  have hC := hc.prod g o htest
  rw [← hadd (hA.transported g o s) (hB.transported g o l),
    ← hadd (Test.plus g o (hA.transported g o s) (hB.transported g o l))
      (hC.transported g o r)] at hsum
  have he := adjoint g o hA hB hC s l r (fun F hF w ↦ by
    linear_combination ψ w * hrel F hF w)
  rw [funext he] at hsum
  have hu₀ := hu.2.1 0 _ (smoothTest_const 0)
  simp only [zero_mul] at hu₀
  simp only [P, Complex.ofReal_zero, hu₀, Complex.zero_im, lt_self_iff_false] at hsum
