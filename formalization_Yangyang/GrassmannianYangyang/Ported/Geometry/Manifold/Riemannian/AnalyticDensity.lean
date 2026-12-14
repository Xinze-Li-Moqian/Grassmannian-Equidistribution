-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/AnalyticDensity.lean (last changed 7f9e95840c, sha256 ec9a8d014f4ec224e43aed6a93f28d693762fd8869a4db57503a559af38aa3d9).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.SymmetricGenerators
public import GrassmannianYangyang.Ported.Geometry.Manifold.VectorBundle.Section.AnalyticApproximation
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.ChartSectionTopology

/-! # Analytic metrics via finite-dimensional coefficient fields

The analytic immersion supplies a bundle epimorphism from the trivial
bundle of ambient symmetric bilinear forms. Sections in the image of
the open metric cone stay positive during the approximation.
-/

@[expose] public noncomputable section

open Bundle Set Filter Function TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology TauCeti.ManifoldWeakWhitney

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ω M]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

local notation "IB" => 𝓘(ℝ,B)
local notation "IE" => 𝓘(ℝ,E)
local notation "S" => symmetricBilinearMaps ℝ B ℝ
local notation "SV" => fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace 𝓘(ℝ,B) x) ℝ

open scoped TauCeti.MetricCInfty
open ContMDiffRiemannianMetric ContMDiffSection

variable [FiniteDimensional ℝ B] [FiniteDimensional ℝ E] [T2Space M] [CompactSpace M]

local notation "A" => symmetricBilinearMaps ℝ E ℝ
local notation "GM" => ContMDiffRiemannianMetric IB ∞ B (fun x : M ↦ TangentSpace IB x)

set_option maxHeartbeats 1200000 in
theorem dense_analytic_metrics {ι : M → E} (hι : ContMDiff IB IE ω ι)
    (hinj : ∀ x, Injective (mfderiv IB IE ι x))
    (hd : Dense {f : C^∞⟮IB,M; 𝓘(ℝ,A),A⟯ | ContMDiff IB 𝓘(ℝ,A) ω f}) :
    Dense {g : GM | ContMDiff IB ((IB).prod 𝓘(ℝ,B →L[ℝ] B →L[ℝ] ℝ)) ω
      (fun x ↦ TotalSpace.mk' (B →L[ℝ] B →L[ℝ] ℝ) x (g.inner x))} := by
  let e := trivializationAt S SV
  let U := fun x ↦ (⟨_,(e x).open_baseSet⟩ : TopologicalSpace.Opens M)
  have hU : ∀ i, (U i : Set M) ⊆ (e i).baseSet := fun _ ↦ subset_rfl
  have hc : ∀ x, ∃ i, x ∈ U i := fun x ↦ ⟨x,FiberBundle.mem_baseSet_trivializationAt _ _ _⟩
  let _ := frameTopology (I := IB) (n := ∞) e U hU
  have hop := isOpenEmbedding_toSymmetricSection_chartCInfty (I := IB) e U hU hc
  let T := fun x ↦ (mfderiv IB IE ι x).symmetricBilinearMapsComp (G := ℝ)
  have ht := dense_analytic_sections (F := S) (V := SV) (E := A) T
    (analytic_symmetric_pullback hι) (fun x ↦ symmetric_pullback_surjective x (hinj x)) hd
  apply dense_iff_inter_open.mpr
  intro W hw hne
  obtain ⟨s,⟨g,hg,rfl⟩,ha⟩ := dense_iff_inter_open.mp ht _
    (hop.isOpenMap _ hw) (hne.image _)
  refine ⟨g,hg,?_⟩
  have h : ContMDiff IB ((IB).prod 𝓘(ℝ,S)) ω
      (fun x ↦ TotalSpace.mk' S (E := SV) x (g.toSymmetricSection x)) := ha
  simpa only [Set.mem_ofPred_eq,coe_toSymmetricSection_apply] using! contMDiff_symmetricBilinearMaps_iff.mp h

end GrassmannianEquidistribution
