module
public import Optimization.Fiber
import Mathlib.Topology.Algebra.Module.Basic
import Mathlib.Analysis.Convex.Topology
import Mathlib.Analysis.Convex.Basic

/-!
# From normalized counting currents to the joint image of the orbit closure
The lift and uniqueness inputs concern only convex combinations of two
periodic laws, before taking closure. They are not assumed for general
nonperiodic fibers.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Comparison

variable {D M I L : Type*} [TopologicalSpace D] [CompactSpace D] [FirstCountableTopology D]
  [TopologicalSpace M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
local notation "P" => ProbabilityMeasure M
local notation "A" => C(M, ℝ)

/-- Normalization of a counting sequence is a compactness argument. The
weights are counts times periods, already divided by the limiting length. -/
theorem normalized_lift (S : Set D) (J : D → L → ℝ) (hJ : ContinuousOn J (closure S))
    (β : L → ℝ)
    (ha : ∃ (u : ℕ → D) (w : ℕ → ℝ), (∀ n, u n ∈ S) ∧ Tendsto w atTop (𝓝 1) ∧
      ∀ i, Tendsto (fun n ↦ w n * J (u n) i) atTop (𝓝 (β i))) :
    ∃ x ∈ closure S, J x = β := by
  obtain ⟨u,w,hu,hw,hlim⟩ := ha
  obtain ⟨x,φ,hφ,hx⟩ := CompactSpace.tendsto_subseq u
  have hm : x ∈ closure S := mem_closure_of_tendsto hx (Eventually.of_forall fun n ↦ hu (φ n))
  have hj := (hJ x hm).tendsto.comp (tendsto_nhdsWithin_iff.mpr
    ⟨hx,Eventually.of_forall fun n ↦ subset_closure (hu (φ n))⟩)
  refine ⟨x,hm,funext fun i ↦ ?_⟩
  simpa only [one_mul] using tendsto_nhds_unique
    ((hw.comp hφ.tendsto_atTop).mul (tendsto_pi_nhds.mp hj i))
    ((hlim i).comp hφ.tendsto_atTop)

omit [FirstCountableTopology D] in
/-- A closed target contains all binary mixtures once it contains those
of points from a dense generating set. -/
theorem convex_image_of_binary {E : Type*} [TopologicalSpace E] [AddCommGroup E]
    [Module ℝ E] [T2Space E] [ContinuousAdd E] [ContinuousConstSMul ℝ E]
    (S : Set D) (f : D → E) (hf : ContinuousOn f (closure S))
    (h : ∀ x ∈ S, ∀ y ∈ S, ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a+b=1 →
      a • f x + b • f y ∈ f '' closure S) :
    Convex ℝ (f '' closure S) := by
  intro x hx y hy a b ha hb hab
  have hcl : IsClosed (f '' closure S) :=
    (isClosed_closure.isCompact.image_of_continuousOn hf).isClosed
  let r := fun p : E × E ↦ a • p.1 + b • p.2
  have hr : Continuous r :=
    (continuous_fst.const_smul a).add (continuous_snd.const_smul b)
  have hp : (x,y) ∈ closure ((f '' S) ×ˢ (f '' S)) := by
    rw [closure_prod_eq]
    exact ⟨hf.image_closure hx,hf.image_closure hy⟩
  change (x,y) ∈ r ⁻¹' (f '' closure S)
  refine closure_minimal ?_ (hcl.preimage hr) hp
  rintro ⟨_,_⟩ ⟨⟨u,hu,rfl⟩,⟨v,hv,rfl⟩⟩
  exact h _ hu _ hv _ _ ha hb hab

/-- A continuous oriented current J⁺ determines a mixture of two periodic
laws by periodic-fiber uniqueness. This needs no inverse for arbitrary
endpoint pairs. -/
theorem convex_joint (S : Set D) (proj : D → P) (hproj : Continuous proj)
    (J : D → I → ℝ) (hJ : ContinuousOn J (closure S))
    (Jo : D → L → ℝ) (hJo : ContinuousOn Jo (closure S))
    (hcount : ∀ x ∈ S, ∀ y ∈ S, ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a+b=1 →
      ∃ (u : ℕ → D) (w : ℕ → ℝ), (∀ n, u n ∈ S) ∧ Tendsto w atTop (𝓝 1) ∧
        ∀ i, Tendsto (fun n ↦ w n * Jo (u n) i) atTop (𝓝 ((a • Jo x + b • Jo y) i)))
    (hunique : ∀ x ∈ S, ∀ y ∈ S, ∀ a b : ℝ, 0 ≤ a → 0 ≤ b → a+b=1 →
      ∀ z ∈ closure S, Jo z = a • Jo x + b • Jo y →
        J z = a • J x + b • J y ∧
        ∀ H : A, avg (proj z) H = a * avg (proj x) H + b * avg (proj y) H) :
    Convex ℝ ((fun p ↦ (functional (proj p),J p)) '' closure S) := by
  have hf : Continuous (functional (M := M)) :=
    WeakDual.continuous_of_continuous_eval fun H ↦
      ProbabilityMeasure.continuous_integral_continuousMap H
  apply convex_image_of_binary S _ ((hf.comp hproj).continuousOn.prodMk hJ)
  intro x hx y hy a b ha hb hab
  obtain ⟨z,hz,he⟩ := normalized_lift S Jo hJo (a • Jo x + b • Jo y)
    (hcount x hx y hy a b ha hb hab)
  obtain ⟨hj,hp⟩ := hunique x hx y hy a b ha hb hab z hz he
  exact ⟨z,hz,Prod.ext (ContinuousLinearMap.ext (fun H ↦ hp H)) hj⟩

omit [TopologicalSpace D] [CompactSpace D] [FirstCountableTopology D] in
theorem convex_fiber {S : Set D} {proj : D → P} {J : D → I → ℝ}
    (hv : Convex ℝ ((fun p ↦ (functional (proj p),J p)) '' S)) (β : I → ℝ) :
    Convex ℝ ((functional ∘ proj) '' fiber S J β) := by
  rintro _ ⟨x,⟨hx,hjx⟩,rfl⟩ _ ⟨y,⟨hy,hjy⟩,rfl⟩ a b ha hb hab
  obtain ⟨z,hz,he⟩ := hv ⟨x,hx,rfl⟩ ⟨y,hy,rfl⟩ ha hb hab
  have hj : J z = a • J x + b • J y := congrArg Prod.snd he
  rw [hjx,hjy,← add_smul,hab,one_smul] at hj
  exact ⟨z,⟨hz,hj⟩,congrArg Prod.fst he⟩

end Grassmannian.Optimization.Comparison

