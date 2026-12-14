-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/VectorBundle/Section/AnalyticApproximation.lean (last changed 7f9e95840c, sha256 ab982e866c36ffa166527d7bac933ec41739f0436dd5e67b8880bc97c8eebe15).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.VectorBundle.Section.AnalyticGenerators
public import TauCeti.Geometry.Manifold.VectorBundle.Section.Trivial.Topology
public import TauCeti.Geometry.Manifold.VectorBundle.Section.Map.Topology
import TauCeti.Geometry.Manifold.ContMDiff.FiniteDimension
import TauCeti.Geometry.Manifold.VectorBundle.Section.Coordinates

/-! # Analytic approximation from a fiberwise spanning family -/

@[expose] public noncomputable section

open Bundle Set Filter Function TauCeti
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ω M]
  {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F]

local notation "IB" => 𝓘(ℝ,B)

variable {V : M → Type*} [∀ x, AddCommGroup (V x)] [∀ x, Module ℝ (V x)]
  [∀ x, TopologicalSpace (V x)] [TopologicalSpace (TotalSpace F V)]
  [FiberBundle F V] [VectorBundle ℝ F V]

open scoped TauCeti.ManifoldWeakWhitney

variable [FiniteDimensional ℝ E]

omit [IsManifold 𝓘(ℝ,B) ω M] in
/-- Evaluation of an analytic family of linear maps on variable vectors. -/
theorem analytic_evaluation (T : ∀ x, E →L[ℝ] V x)
    (ha : ∀ v, ContMDiff IB ((IB).prod 𝓘(ℝ,F)) ω (fun x ↦ TotalSpace.mk' F x (T x v))) :
    ContMDiff ((IB).prod 𝓘(ℝ,E)) ((IB).prod 𝓘(ℝ,F)) ω
      (fun p : TotalSpace E (Bundle.Trivial M E) ↦ TotalSpace.mk' F p.proj (T p.proj p.snd)) := by
  intro p
  let e := trivializationAt F V p.proj
  let A := fun y ↦ (e.continuousLinearMapAt ℝ y).comp (T y)
  have hA : ContMDiffAt IB 𝓘(ℝ,E →L[ℝ] F) ω A p.proj :=
    contMDiffAt_clm_apply.mpr fun v ↦
      (ha v p.proj).contMDiffAt_continuousLinearMapAt_trivializationAt
  have hp : ContMDiffAt ((IB).prod 𝓘(ℝ,E)) IB ω
      (fun p : TotalSpace E (Bundle.Trivial M E) ↦ p.proj) p := Bundle.contMDiff_proj _ _
  refine contMDiffAt_totalSpace_iff.mpr ⟨hp,?_⟩
  refine ((hA.comp p hp).clm_apply (Bundle.Trivial.contMDiff_snd p)).congr_of_eventuallyEq ?_
  filter_upwards [hp.continuousAt.preimage_mem_nhds (e.open_baseSet.mem_nhds
    (FiberBundle.mem_baseSet_trivializationAt _ _ p.proj))] with q hq
  exact (e.continuousLinearMapAt_apply_of_mem ℝ hq (T q.proj q.snd)).symm

variable [FiniteDimensional ℝ B] [FiniteDimensional ℝ F]
    [T2Space M] [SigmaCompactSpace M] [ContMDiffVectorBundle ∞ F V 𝓘(ℝ,B)]

open ContMDiffSection TopologicalSpace

theorem dense_analytic_sections (T : ∀ x, E →L[ℝ] V x)
    (ha : ∀ v, ContMDiff IB ((IB).prod 𝓘(ℝ,F)) ω (fun x ↦ TotalSpace.mk' F x (T x v)))
    (hs : ∀ x, Surjective (T x))
    (hd : Dense {f : C^∞⟮IB,M; 𝓘(ℝ,E),E⟯ | ContMDiff IB 𝓘(ℝ,E) ω f}) :
    let e := trivializationAt F V
    letI := frameTopology (I := IB) (n := ∞) e
      (fun x ↦ ⟨_,(e x).open_baseSet⟩) fun _ ↦ subset_rfl
    Dense {s : Cₛ^∞⟮IB; F,V⟯ | ContMDiff IB ((IB).prod 𝓘(ℝ,F)) ω
      (fun x ↦ TotalSpace.mk' F x (s x))} := by
  intro e
  let _ := frameTopology (I := IB) (n := ∞) e
    (fun x ↦ ⟨_,(e x).open_baseSet⟩) fun _ ↦ subset_rfl
  let t := trivializationAt E (Bundle.Trivial M E)
  let _ := frameTopology (I := IB) (n := ∞) t
    (fun x ↦ ⟨_,(t x).open_baseSet⟩) fun _ ↦ subset_rfl
  let Φ := fun x (v : Bundle.Trivial M E x) ↦ T x v
  have ht := analytic_evaluation T ha
  let L := fun f : C^∞⟮IB,M; 𝓘(ℝ,E),E⟯ ↦ ContMDiffSection.map Φ
    (ht.of_le (by simp : (∞ : ℕ∞ω) ≤ ω)) (trivialEquiv.symm f)
  have hc : Continuous L := by
    have hcov : ∀ x : M, ∃ i, x ∈ (t i).baseSet :=
      fun x ↦ ⟨x,FiberBundle.mem_baseSet_trivializationAt _ _ _⟩
    exact (continuous_map_frameTopology (I := IB) Φ (ht.of_le (by simp : (∞ : ℕ∞ω) ≤ ω))
      t (fun x ↦ ⟨_,(t x).open_baseSet⟩) (fun _ ↦ subset_rfl)
      e (fun x ↦ ⟨_,(e x).open_baseSet⟩) (fun _ ↦ subset_rfl) hcov).comp
      continuous_trivialEquiv_symm_frameTopology
  intro s
  obtain ⟨f,hf⟩ := smooth_coefficients T ha hs s
  have hL (u : C^∞⟮IB,M; 𝓘(ℝ,E),E⟯) (x : M) : L u x = T x (u x) := by
    simp only [L,ContMDiffSection.map_apply,Φ,trivialEquiv_symm_apply]
  have he : L f = s := ContMDiffSection.ext fun x ↦ (hL f x).trans (hf x)
  rw [← he]
  refine closure_mono ?_ (image_closure_subset_closure_image hc (mem_image_of_mem L (hd f)))
  rintro _ ⟨u,hu,rfl⟩
  change ContMDiff IB ((IB).prod 𝓘(ℝ,F)) ω (fun x ↦ TotalSpace.mk' F x (L u x))
  simp_rw [hL]
  have hv : ContMDiff IB ((IB).prod 𝓘(ℝ,E)) ω (fun x ↦
      TotalSpace.mk' E (E := Bundle.Trivial M E) x (u x)) :=
    Bundle.Trivial.contMDiff_mk_iff.mpr ⟨contMDiff_id,hu⟩
  exact ht.comp hv

end GrassmannianEquidistribution
