module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
import GrassmannianYangyang.Frozen.Paper.PositiveModes
import GrassmannianYangyang.Frozen.Paper.ExternalSingularSupport
import GrassmannianYangyang.Frozen.Paper.ExternalLiouville
import GrassmannianYangyang.Frozen.Paper.IndexCriterion
import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.StrongTransport
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Topology.Compactness.LocallyFinite
import TauCeti.MeasureTheory.Measure.Support

/-!
# A smooth representative along a missing conjugate orbit

The low modes exclude the conjugate locus from the singular support.
Local representatives glue by a smooth partition of unity, and
invariance of normalized Liouville measure gives pointwise transport.
-/

@[expose] public noncomputable section

open MeasureTheory TopologicalSpace Module Filter Set
open GrassmannianEquidistribution Surface Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

section Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

variable (g : GrassmannianYangyang.SmoothMetric B M)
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
private theorem regular_glue (u : (S → ℂ) → ℂ) (F : S → ℂ) (W : Set S) :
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

end Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)

/-- Smooth invariant representative near a conjugate orbit which misses
the measure support. -/
theorem regular (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) (z : S)
    (hz : HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z)))
    (hs : z ∉ μ.toMeasure.support) :
    letI : R := ⟨g.toRiemannianMetric⟩
    let recOn := fun (F : S → ℂ) (W : Set S) ↦
      ∃ u : (S → ℂ) → ℂ, IsDistribution o u ∧
        (∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
            ∑ k ∈ Finset.range n, 2 * pairing μ.toMeasure (dualMode o ((k : ℤ) + 1) f))
            atTop (𝓝 (u f))) ∧ RepresentsOn o (liouville g) u F W
    ∃ (W : Set S) (F : S → ℂ), IsOpen W ∧ (∀ t : ℝ, geodesicFlow g t z ∈ W) ∧
      Disjoint W μ.toMeasure.support ∧ recOn F W ∧
      ∀ w : S, w ∈ W → flowDerivative F w = 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let ℓ : Measure S := liouville g
  let _ : ℓ.IsOpenPosMeasure := g.liouville_open_pos
  have hpositive := GrassmannianYangyang.positiveModes g o
  obtain ⟨u, ⟨hu, hseries⟩, -, hX, hzero, hone⟩ := hpositive.1 _ (hpositive.2 μ h)
  have hzero' : HasMode o u 0 (functionPairing ℓ (fun _ ↦ 1)) := by
    intro f hf
    rw [hzero f hf]
    simp [functionPairing, pairing, ℓ]
  have hone' : HasMode o u 1 (functionPairing ℓ (fun _ ↦ 0)) := by
    intro f hf
    rw [hone f hf]
    simp [functionPairing]
  have hsing := (GrassmannianYangyang.externalSingularSupport g o u _ _ hu hX (smoothTest_const 1)
    (smoothTest_const 0) hzero' hone').2.2
  let C := {w : S | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t w))}
  have hC := (GrassmannianYangyang.indexCriterion (B := B) (M := M)).2.2.1 g
  let W := C ∩ μ.toMeasure.supportᶜ
  have hW : IsOpen W := hC.1.inter Measure.isClosed_support.isOpen_compl
  have hCW : ∀ w ∈ W, w ∉ singularSupport o ℓ u := fun w hw hws ↦ hsing w hws hw.1
  obtain ⟨F, hF⟩ := exists_representative o ℓ u
  have hrep := regular_glue g o u F W hu fun w hw ↦ hF w (hCW w hw)
  have hl := g.liouville_admissible_oriented (GrassmannianYangyang.externalLiouville B M) o
  have hflow (t : ℝ) : ℓ.map (g.flow t) = ℓ :=
    congrArg ProbabilityMeasure.toMeasure (hl.flowInvariant t)
  refine ⟨W, F, hW, ?_, disjoint_sdiff_left, ⟨u, hu, ?_, hrep⟩, ?_⟩
  · exact fun t ↦ ⟨(hC.2 z t).mpr hz, fun hm ↦ hs ((regular_support_flow g μ h t z).mp hm)⟩
  · exact fun f hf ↦ by simpa only [Finset.mul_sum, verticalModes] using hseries f hf
  · exact fun w hw ↦ hrep.flowDerivative_zero hW hX hflow hw

end GrassmannianYangyang.Provider
