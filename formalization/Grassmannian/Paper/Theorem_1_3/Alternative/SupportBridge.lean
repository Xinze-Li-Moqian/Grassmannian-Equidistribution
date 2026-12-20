module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.Geometry.Jacobi.Index
import Grassmannian.Analysis.Fourier.StrongTransport
import Grassmannian.Geometry.Liouville.FlowInvariance
import Grassmannian.MeasureTheory.Disintegration.SurfaceDisintegration
import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.Paper.Theorem_1_3.Alternative.SmoothRegularity
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.DerivativeSign
import all Grassmannian.Paper.Theorem_1_3.Lemma_3_1.JacobiObstruction
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.PositiveSolutions

/-!
# Support inclusion from the smooth representative on conjugate directions

Only the three local angular constructions are taken from JacobiObstruction.
The weak equation and smoothness on the conjugate locus give a Jacobi
solution directly by strong transport. A support gap would force this
solution to be strictly positive along a complete conjugate geodesic.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

open Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "K" => Set.ofPred (Grassmannian.SmoothMetric.conjugateDirection g)

/-- On a gap the angular derivative of the imaginary part of the
positive-frequency completion is at most minus one half. -/
private theorem derivative_on_gap (μ : ProbabilityMeasure S) (h : μ ∈ g.admissible) (F : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o F →
    (∀ ψ : S → ℂ, SmoothTest o ψ →
      Tendsto (fun n : ℕ ↦ pairing (liouville g) ψ +
        2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) ψ)
        atTop (𝓝 (F ψ))) →
    ∀ f : S → ℂ, RepresentsOn o (liouville g) F f K → IsOpen K →
    ∀ z ∈ K, z ∉ μ.toMeasure.support → 1 / 2 ≤ -(verticalDerivative o f z).im := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hd hseries f hrep hK z hz hs
  let W := K ∩ μ.toMeasure.supportᶜ
  have hW : IsOpen W := hK.inter Measure.isClosed_support.isOpen_compl
  obtain ⟨U, J, e, hU, hJ, he, heb, hV, hmem, hsub⟩ :=
    jacobi_angular_box g o z hW ⟨hz, hs⟩
  obtain ⟨a, ha, hangle⟩ := jacobi_borel_angle g o z hU he heb
  obtain ⟨κ, hκ, hlaw⟩ := jacobi_local_angle_law g o μ h hU ha hangle
  let V := (fun p : M × ℝ ↦ turn o p.2 (e p.1)) '' (U ×ˢ J)
  have hVK : V ⊆ K := hsub.trans inter_subset_left
  have hgap : Disjoint V μ.toMeasure.support :=
    disjoint_left.mpr fun _ hw ↦ (hsub hw).2
  have hrepV : RepresentsOn o (liouville g) F f V :=
    ⟨fun w hw ↦ hrep.1 w (hVK hw), fun ψ hψ hfs ↦ hrep.2 ψ hψ (hfs.trans hVK)⟩
  have hbound := derivativeSign g o μ U J e κ f h
    ⟨hU, hJ, he, heb, hV, hgap, ⟨F, hd, fun ψ hψ ↦ by
      simpa only [Finset.mul_sum, verticalModes] using hseries ψ hψ, hrepV⟩, hκ, hlaw⟩
  obtain ⟨⟨x, θ⟩, ⟨hx, hθ⟩, hcoord⟩ := hmem
  change turn o θ (e x) = z at hcoord
  rw [← hcoord]
  linarith only [hbound x hx θ hθ]

/-- A smooth representative of the invariant positive-frequency completion
on the conjugate locus forces that locus into the support of the measure. -/
theorem support_of_regular (μ : ProbabilityMeasure S) (h : μ ∈ g.admissible) (F : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o F →
    (∀ ψ : S → ℂ, SmoothTest o ψ →
      Tendsto (fun n : ℕ ↦ pairing (liouville g) ψ +
        2 * ∑ k ∈ Finset.range n, (verticalModes g o (pairing μ.toMeasure)).2.1 ((k : ℤ) + 1) ψ)
        atTop (𝓝 (F ψ))) →
    WeakFirstIntegral o F →
    ∀ f : S → ℂ, RepresentsOn o (liouville g) F f K →
      K ⊆ μ.toMeasure.support := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hd hseries hX f hrep z hz
  by_contra hs
  obtain ⟨hK, hflow⟩ := (indexCriterion (B := B) (M := M)).2.2.1 g
  have horbit (t : ℝ) : g.flow t z ∈ K := (hflow z t).mpr hz
  have hsign := derivative_on_gap g o μ h F hd hseries f hrep hK
  let j : ℝ → ℝ := fun t ↦ -(verticalDerivative o f (g.flow t z)).im
  have hpos (t : ℝ) : 0 < j t :=
    lt_of_lt_of_le (by norm_num : (0 : ℝ) < 1 / 2)
      (hsign _ (horbit t) (fun hm ↦ hs ((g.support_flow_iff h t z).mp hm)))
  let ℓ : Measure S := liouville g
  let _ : ℓ.IsOpenPosMeasure := g.liouville_open_pos
  have hl := g.liouville_admissible_oriented (liouvilleInvariance B M) o
  have hinv (t : ℝ) : ℓ.map (g.flow t) = ℓ :=
    congrArg ProbabilityMeasure.toMeasure (hl.flowInvariant t)
  obtain ⟨hj, heq⟩ := jacobi_on_regular_locus (z := z) (f := f) hX hinv
    (fun t ↦ ⟨K, hK, horbit t, hrep⟩)
  refine (positiveJacobiSolutions g z j hj hpos ?_).2 hz
  intro t
  rw [ContMDiffRiemannianMetric.scalarCurvature_def]
  exact heq t

include o in
/-- Every admissible probability on an oriented surface charges every
neighbourhood of each direction whose complete geodesic has conjugate points. -/
theorem support_oriented (μ : ProbabilityMeasure S) (h : μ ∈ g.admissible) :
    K ⊆ μ.toMeasure.support := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  obtain ⟨F, ⟨hd, hs⟩, -, hX, -⟩ :=
    (positiveModes g o).1 (pairing μ.toMeasure) ((positiveModes g o).2 μ h)
  obtain ⟨f, hf⟩ := smooth_completion g o μ F hd hX hs
  exact support_of_regular g o μ h F hd hs hX f hf

end Grassmannian.Surfaces.Alternative
