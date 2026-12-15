module

public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.Probability.Borel
import Grassmannian.Analysis.Distribution.Representative
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Topology.Compactness.LocallyFinite

/-! # Gluing local representatives using a partition of unity in angular charts -/

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module Filter Set
open Grassmannian Surface Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

section Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

variable (g : Grassmannian.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

@[reducible] private def regular_charts :
    letI : R := ⟨g.toRiemannianMetric⟩
    ChartedSpace ℰ S := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let c (z : S) := (AngularFrame.exists_centered_of_order (n := ∞) o z).choose
  exact
    { atlas := range fun d : AngularFrame o ∞ ↦ d.chart ι
      chartAt := fun z ↦ (c z).chart ι
      mem_chart_source := fun z ↦
        (AngularFrame.exists_centered_of_order (n := ∞) o z).choose_spec.1
      chart_mem_atlas := fun z ↦ ⟨c z, rfl⟩ }

omit [CompactSpace M] [T2Space M] in
private theorem regular_manifold :
    letI := regular_charts g o
    IsManifold 𝓘(ℝ, ℰ) ∞ S := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ := regular_charts g o
  let e : (B × ℝ) ≃L[ℝ] ℰ := ι
  have : FiniteDimensional ℝ ℰ := .of_injective e.symm.toLinearMap e.symm.injective
  apply isManifold_of_contDiffOn
  rintro _ _ ⟨c, rfl⟩ ⟨d, rfl⟩ w hw
  exact (c.change_regular ι d hw.1).contDiffWithinAt

omit [CompactSpace M] [T2Space M] in
private theorem regular_real_test (ψ : S → ℝ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI := regular_charts g o
    ContMDiff 𝓘(ℝ, ℰ) 𝓘(ℝ, ℝ) ∞ ψ → SmoothTest o (fun z ↦ (ψ z : ℂ)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ := regular_charts g o
  let _ := regular_manifold g o
  intro h z c hz
  have hmem : c.chart ι ∈ atlas ℰ S := ⟨c, rfl⟩
  have hc := contMDiffAt_symm_of_mem_maximalAtlas
    (IsManifold.subset_maximalAtlas (I := 𝓘(ℝ, ℰ)) (n := ∞) hmem)
    ((c.chart ι).map_source hz)
  exact Complex.ofRealCLM.contDiff.contDiffAt.comp _
    (((h _).comp _ hc).contDiffAt)

omit [CompactSpace M] [T2Space M] in
/-- A finite sum of smooth tests is a smooth test, and a distribution
commutes with this sum. -/
private theorem regular_test_sum {I : Type*} (T : Finset I) (p : I → S → ℂ)
    (u : (S → ℂ) → ℂ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o u → (∀ i, SmoothTest o (p i)) →
    SmoothTest o (fun z ↦ ∑ i ∈ T, p i z) ∧
    u (fun z ↦ ∑ i ∈ T, p i z) = ∑ i ∈ T, u (p i) := by
  classical
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro hu hp
  induction T using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    exact ⟨smoothTest_const 0, by simpa using hu.2.1 0 (fun _ ↦ 0) (smoothTest_const 0)⟩
  | insert i T hi ih =>
    simp only [Finset.sum_insert hi]
    exact ⟨(hp i).add ih.1, (hu.1 _ _ (hp i) ih.1).trans (congrArg (_ + ·) ih.2)⟩

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [Fact (finrank ℝ B = 2)]

/-- Glue a single function that represents the distribution on every
patch to a representative on the union. -/
theorem regular_glue (u : (S → ℂ) → ℂ) (F : S → ℂ) (W : Set S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o u →
    (∀ z ∈ W, ∃ V : Set S, IsOpen V ∧ z ∈ V ∧ RepresentsOn o (liouville g) u F V) →
    RepresentsOn o (liouville g) u F W := by
  classical
  let _ : R := ⟨g.toRiemannianMetric⟩
  let ℓ : Measure S := liouville g
  let _ := regular_charts g o
  let _ := regular_manifold g o
  let _ : CompactSpace S := UnitTangent.compactSpace 𝓘(ℝ, B) M
  let e : (B × ℝ) ≃L[ℝ] ℰ := ι
  have : FiniteDimensional ℝ ℰ := .of_injective e.symm.toLinearMap e.symm.injective
  intro hu hl
  choose V hV hzV hrep using fun z : W ↦ hl z z.property
  constructor
  · exact fun z hz ↦ (hrep ⟨z, hz⟩).1 z (hzV ⟨z, hz⟩)
  · intro ψ hψ hs
    have hcover : tsupport ψ ⊆ ⋃ i : W, V i :=
      fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hs hz⟩, hzV ⟨z, hs hz⟩⟩
    obtain ⟨ρ, hρ⟩ :=
      SmoothPartitionOfUnity.exists_isSubordinate 𝓘(ℝ, ℰ) (isClosed_tsupport ψ) V hV hcover
    let T := ρ.locallyFinite.finite_nonempty_of_compact.toFinset
    let p := fun (i : W) (z : S) ↦ (ρ i z : ℂ) * ψ z
    have hp (i : W) : SmoothTest o (p i) :=
      (regular_real_test g o (ρ i) (ρ i).contMDiff).mul hψ
    have hpV (i : W) : tsupport (p i) ⊆ V i := by
      have heq : tsupport (fun z ↦ (ρ i z : ℂ)) = tsupport (ρ i) := by
        unfold tsupport
        congr 1
        ext z
        simp
      exact tsupport_mul_subset_left.trans (heq ▸ hρ i)
    have heq : ψ = fun z ↦ ∑ i ∈ T, p i z := by
      funext z
      by_cases hz : z ∈ tsupport ψ
      · have hf : (∑ᶠ i, ρ i z) = ∑ i ∈ T, ρ i z :=
          finsum_eq_sum_of_support_subset _ fun i hi ↦
            ρ.locallyFinite.finite_nonempty_of_compact.mem_toFinset.mpr ⟨z, hi⟩
        simp only [p, ← Finset.sum_mul, ← Complex.ofReal_sum, ← hf, ρ.sum_eq_one hz,
          Complex.ofReal_one, one_mul]
      · simp [p, image_eq_zero_of_notMem_tsupport hz]
    have hint (i : W) : Integrable (fun z ↦ F z * p i z) ℓ :=
      integrable_local_test (fun z hz ↦ ((hrep i).1 z hz).continuousAt) (hp i) (hpV i)
    calc
      u ψ = ∑ i ∈ T, u (p i) := heq ▸ (regular_test_sum g o T p u hu hp).2
      _ = ∑ i ∈ T, functionPairing ℓ F (p i) :=
        Finset.sum_congr rfl fun i _ ↦ (hrep i).2 _ (hp i) (hpV i)
      _ = functionPairing ℓ F ψ := by
        simp only [functionPairing, heq, Finset.mul_sum]
        exact (integral_finsetSum T fun i _ ↦ hint i).symm

end Helpers

end Grassmannian.Surfaces
