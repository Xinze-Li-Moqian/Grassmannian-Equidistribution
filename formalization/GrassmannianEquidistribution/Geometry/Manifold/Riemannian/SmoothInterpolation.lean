module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.SmoothInterpolation
public import GrassmannianEquidistribution.Analysis.Calculus.SeparatedBumps
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Family
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.ChartSectionTopology
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Interpolation
import TauCeti.Geometry.Manifold.VectorBundle.SectionAlongMap.Regularity

/-! # Testing the smooth topology on metrics by one-parameter families

In the symmetric-tensor bundle, combine the diagonal construction with
disjoint scalar cutoffs. Every slice is a convex combination of two
Riemannian metrics. In particular the interpolating family is positive.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace E M] [IsManifold 𝓘(ℝ,E) ∞ M]

local notation "IE" => 𝓘(ℝ,E)
local notation "GM" => ContMDiffRiemannianMetric IE ∞ E (fun x : M ↦ TangentSpace IE x)

local notation "S" => symmetricBilinearMaps ℝ E ℝ
local notation "SV" => fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace IE x) ℝ
open ContMDiffRiemannianMetric ContMDiffSection

private theorem sum_scaled_difference {A : Type*} [AddCommGroup A] [Module ℝ A]
    (t : ℝ) (y z : A) : (1-t) • y + t • z = y + t • (z-y) := by
  rw [sub_smul,one_smul,smul_sub]
  abel

variable [SecondCountableTopology M]

set_option synthInstance.maxHeartbeats 120000 in
set_option maxHeartbeats 2000000 in
theorem smooth_metric_interpolation {g : GM} {h : ℕ → GM} (hh : Tendsto h atTop (𝓝 g)) :
    ∃ (k : ℕ → ℕ) (t : ℕ → ℝ) (G : ℝ → GM), Tendsto k atTop atTop ∧
      Tendsto t atTop (𝓝 0) ∧ IsSmoothMetricFamilyOn G univ ∧ G 0 = g ∧
      ∀ i, G (t i) = h (k i) := by
  classical
  obtain ⟨t,β,ht,hβ,hb,h0,h1,hu⟩ := separated_time_cutoffs
  let _ : NormedAddCommGroup (E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (E →L[ℝ] E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (E →L[ℝ] E →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let e := trivializationAt S SV
  let U := fun x ↦ (⟨_,(e x).open_baseSet⟩ : Opens M)
  have hU : ∀ i, (U i : Set M) ⊆ (e i).baseSet := fun _ ↦ subset_rfl
  have hc : ∀ x, ∃ i, x ∈ U i := fun x ↦ ⟨x,FiberBundle.mem_baseSet_trivializationAt _ _ _⟩
  let _ := frameTopology (I := IE) (n := ∞) e U hU
  have := isTopologicalAddGroup_frameTopology (I := IE) (n := ∞) e U hU
  let d := fun i ↦ (h i).toSymmetricSection - g.toSymmetricSection
  have hd : Tendsto d atTop (𝓝 0) := by
    have hv := ((isEmbedding_toSymmetricSection_chartCInfty (I := IE) e U hU hc).continuous.tendsto
      g).comp hh
    simpa only [Function.comp_def, sub_self] using hv.sub (tendsto_const_nhds
      (x := g.toSymmetricSection))
  obtain ⟨k,v,hk,hv,he⟩ := smooth_interpolation e U hU hc d hd β hβ
  have hs (r : ℝ) : ∃ i, ∀ j, j ≠ i → β j r = 0 := by
    by_cases hn : ∃ i, β i r ≠ 0
    · obtain ⟨i,hi⟩ := hn
      exact ⟨i, fun j hj ↦ by_contra fun hne ↦ hj (hu r j i hne hi)⟩
    · push Not at hn
      exact ⟨0,fun j _ ↦ hn j⟩
  choose a ha using hs
  let G := fun r ↦ g.convexCombination (h (k (a r))) ⟨β (a r) r,hb _ _⟩
  refine ⟨k,t,G,hk,ht,?_,?_,?_⟩
  · rw [isSmoothMetricFamilyOn_iff_toSymmetricSection,univ_prod_univ,contMDiffOn_univ]
    have hg : ContMDiff (𝓘(ℝ).prod IE) ((IE).prod 𝓘(ℝ,S)) ∞
        (fun q : ℝ × M ↦ TotalSpace.mk' S (E := SV) q.2 (g.toSymmetricSection q.2)) :=
      g.toSymmetricSection.contMDiff.comp
      (contMDiff_snd (I := 𝓘(ℝ)) (J := IE) (M := ℝ) (N := M))
    convert hg.add_sectionAlong hv using 1
    funext ⟨r,x⟩
    change TotalSpace.mk' S (E := SV) x ((G r).toSymmetricSection x) =
      TotalSpace.mk' S (E := SV) x (g.toSymmetricSection x + v r x)
    rw [he r (a r) (ha r)]
    dsimp only [G,d]
    rw [toSymmetricSection_convexCombination]
    erw [sum_scaled_difference (β (a r) r) g.toSymmetricSection (h (k (a r))).toSymmetricSection]
    rw [ContMDiffSection.coe_add,ContMDiffSection.coe_smul, Pi.add_apply,Pi.smul_apply]
  · have hx : (⟨β (a 0) 0,hb _ _⟩ : unitInterval) = 0 := Subtype.ext (h0 _)
    unfold G
    rw [hx,convexCombination_zero]
  · intro i
    have hi : a (t i) = i := by
      by_contra hn
      exact one_ne_zero ((h1 i).symm.trans (ha (t i) i (Ne.symm hn)))
    have hx : (⟨β (a (t i)) (t i),hb _ _⟩ : unitInterval) = 1 :=
      Subtype.ext (by change β (a (t i)) (t i) = 1; rw [hi,h1])
    unfold G
    rw [hx,convexCombination_one,hi]

end GrassmannianEquidistribution
