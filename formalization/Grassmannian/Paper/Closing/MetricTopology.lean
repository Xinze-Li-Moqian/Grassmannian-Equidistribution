module

public import Grassmannian.Geometry.Riemannian.Topology
public import Grassmannian.Geometry.Riemannian.Conformal
import TauCeti.Geometry.Manifold.VectorBundle.UnitSection
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.ChartSectionTopology
import TauCeti.Geometry.Manifold.VectorBundle.Section.SecondCountable
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-! A countable basis for the metric topology and each of its subspaces. -/

@[expose] public section

open Bundle Filter Module Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M]

local notation "IBm" => 𝓘(ℝ, B)
local notation "SymBilin" => symmetricBilinearMaps ℝ B ℝ
local notation "MetricFiber" => (fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace IBm x) ℝ)

open ContMDiffRiemannianMetric

theorem smoothMetric_secondCountable :
    SecondCountableTopology (SmoothMetric B M) := by
  let e := fun x : M ↦ trivializationAt SymBilin MetricFiber x
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : M ↦ (e x).baseSet)
    (fun x ↦ (e x).open_baseSet)
    (fun x _ ↦ mem_iUnion.mpr ⟨x, FiberBundle.mem_baseSet_trivializationAt _ _ x⟩)
  let U : (↑s : Type _) → Opens M := fun x ↦ ⟨(e x.val).baseSet, (e x.val).open_baseSet⟩
  have hc (x : M) : ∃ i, x ∈ U i := by
    obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (hs (mem_univ x))
    exact ⟨⟨i, hi⟩, hx⟩
  have hU : ∀ i, (U i : Set M) ⊆ (e i.val).baseSet := fun _ ↦ Subset.rfl
  have (i : ↥s) : SigmaCompactSpace (U i) := by
    have : LocallyCompactSpace (U i) := (U i).2.locallyCompactSpace
    infer_instance
  let _ := ContMDiffSection.frameTopology (I := IBm) (n := ∞) (fun i : ↥s ↦ e i.val) U hU
  have := ContMDiffSection.secondCountableTopology_frameTopology_of_sigmaCompactDomains
    (I := IBm) (n := ∞) (fun i : ↥s ↦ e i.val) U hU
  exact (isEmbedding_toSymmetricSection_chartCInfty (I := IBm)
    (fun i : ↥s ↦ e i.val) U hU hc).isInducing.secondCountableTopology

section ConformalClass

variable [Fact (finrank ℝ B = 2)]

local notation "G" => SmoothMetric B M

omit [CompactSpace M] [SecondCountableTopology M] in
/-- Conformality is closed in the smooth metric space. Smoothness of the
pointwise proportionality factor follows by evaluating on local smooth unit fields. -/
theorem isClosed_conformalClass (g : G) : IsClosed g.conformalClass := by
  apply closure_eq_iff_isClosed.mp
  apply Subset.antisymm _ subset_closure
  intro h hh
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IBm x) := ⟨g.toRiemannianMetric⟩
  let _ := IsContMDiffRiemannianBundle.of_le (IB := IBm) (F := B)
    (E := fun x : M ↦ TangentSpace IBm x) (n := ∞) (n' := ∞) le_rfl
  have hdim : 0 < finrank ℝ B := by rw [Fact.out (p := finrank ℝ B = 2)]; decide
  choose u hu U ho hx hunit using
    TauCeti.VectorBundle.exists_contMDiff_section_norm_eq_one IBm B
      (fun x : M ↦ TangentSpace IBm x) hdim
  have hu1 (x y : M) (hy : y ∈ U x) : g.inner y (u x y) (u x y) = 1 := by
    change inner ℝ (u x y) (u x y) = 1
    rw [real_inner_self_eq_norm_sq, hunit x y hy, one_pow]
  let p := fun x : M ↦ h.inner x (u x x) (u x x)
  have hp (x : M) : 0 < p x := by
    apply h.pos
    rw [← norm_ne_zero_iff, hunit x x (hx x)]
    exact one_ne_zero
  have he (x : M) (v w : TangentSpace IBm x) : h.inner x v w = p x * g.inner x v w := by
    have hc (v w : TangentSpace IBm x) : Continuous (fun k : G ↦ k.inner x v w) :=
      continuous_inner_apply ⊤ x v w
    have hclosed := isClosed_eq (hc v w) ((hc (u x x) (u x x)).mul_const (g.inner x v w))
    refine closure_minimal ?_ hclosed hh
    rintro _ ⟨f, rfl⟩
    change (g.conformal f).inner x v w =
      (g.conformal f).inner x (u x x) (u x x) * g.inner x v w
    rw [g.conformal_inner, g.conformal_inner, hu1 x x (hx x), mul_one]
  have hs : ContMDiff IBm 𝓘(ℝ) ∞ p := by
    intro x
    apply ((h.contMDiff_inner (hu x) (hu x)) x).congr_of_eventuallyEq
    filter_upwards [(ho x).mem_nhds (hx x)] with y hy
    rw [he, hu1 x y hy, mul_one]
  let f := fun x ↦ Real.log (p x) * (1 / 2 : ℝ)
  have hf : ContMDiff IBm 𝓘(ℝ) ∞ f := fun x ↦
    ((Real.contDiffAt_log.mpr (hp x).ne').comp_contMDiffAt (hs x)).mul contMDiffAt_const
  let u₀ : C^∞⟮IBm, M; 𝓘(ℝ), ℝ⟯ := ⟨f, hf⟩
  refine ⟨u₀, ?_⟩
  change g.conformal u₀ = h
  apply ContMDiffRiemannianMetric.ext
  intro x v w
  rw [g.conformal_inner u₀ x v w, he]
  change Real.exp (2 * (Real.log (p x) * (1 / 2))) * _ = _
  rw [show 2 * (Real.log (p x) * (1 / 2)) = Real.log (p x) by ring, Real.exp_log (hp x)]

omit [SecondCountableTopology M] in
/-- Each conformal class is a Baire space in its relative smooth topology. -/
theorem conformalClass_baire (g : G) : BaireSpace g.conformalClass := by
  have := smoothMetric_completelyMetrizable B M
  have := (isClosed_conformalClass g).isCompletelyMetrizableSpace
  infer_instance

end ConformalClass

end Grassmannian
