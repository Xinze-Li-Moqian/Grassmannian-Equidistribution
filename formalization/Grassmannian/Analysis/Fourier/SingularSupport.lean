module

public import Grassmannian.Analysis.Fourier.WeakInvariance

/-!
# Singular support of a weak first integral

Transport local smooth representatives using invariance of the reference
measure. No assumption on the Fourier spectrum enters this argument.
-/

@[expose] public noncomputable section

open Bundle Filter Set MeasureTheory
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [CompactSpace M] [T2Space M]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {f : UnitTangent 𝓘(ℝ,B) M → ℂ}

local notation "S" => UnitTangent 𝓘(ℝ,B) M
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Φ" => UnitTangent.flow 𝓘(ℝ,B) M

theorem SmoothAtDirection.translate {t : ℝ} {z : S}
    (h : SmoothAtDirection o f (Φ t z)) : SmoothAtDirection o (fun y ↦ f (Φ t y)) z := by
  intro c hc
  obtain ⟨d,hd,_⟩ := AngularFrame.exists_centered_of_order (n := ∞) o (Φ t z)
  have hl : Φ t ((c.chart L).symm (c.chart L z)) ∈ d.source := by
    rwa [(c.chart L).left_inv hc]
  have hg := c.joint_flow L d (p := (t,c.chart L z)) le_rfl (c.read_mem L hc) hl
  have hj := hg.comp (c.chart L z) (contDiffAt_const.prodMk contDiffAt_id)
  have h' := h d hd
  have hh := (c.chart L).left_inv hc
  rw [← hh] at h'
  apply (h'.comp (c.chart L z) hj).congr_of_eventuallyEq
  have ht := ((Φ).continuous_toFun t).continuousAt.comp
    ((c.chart L).symm.continuousAt ((c.chart L).map_source hc))
  filter_upwards [ht.eventually (d.open_source.eventually_mem hl)] with x hx
  exact congrArg f ((d.chart L).left_inv hx).symm

variable [MeasurableSpace (UnitTangent 𝓘(ℝ,B) M)] [BorelSpace (UnitTangent 𝓘(ℝ,B) M)]
  {m : Measure (UnitTangent 𝓘(ℝ,B) M)}
  {u : (UnitTangent 𝓘(ℝ,B) M → ℂ) → ℂ} {U : Set (UnitTangent 𝓘(ℝ,B) M)}

omit [CompactSpace M] [T2Space M] [BorelSpace (UnitTangent 𝓘(ℝ,B) M)] in
theorem singularSupport_isClosed (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
    (m : Measure S) (u : (S → ℂ) → ℂ) : IsClosed (singularSupport o m u) := by
  rw [← isOpen_compl_iff]
  apply isOpen_iff_mem_nhds.mpr
  intro z hz
  obtain ⟨W,h,ho,hw,hr⟩ := not_not.mp hz
  exact mem_of_superset (ho.mem_nhds hw) fun y hy hn ↦ hn ⟨W,h,ho,hy,hr⟩

theorem RepresentsOn.flow_translate (h : RepresentsOn o m u f U)
    (hu : WeakFirstIntegral o u) (hd : IsDistribution o u)
    (hi : ∀ t : ℝ, m.map (Φ t) = m) (t : ℝ) :
    RepresentsOn o m u (fun z ↦ f (Φ (-t) z)) (Φ t '' U) := by
  have hs (z : S) (hz : z ∈ Φ t '' U) : SmoothAtDirection o (fun y ↦ f (Φ (-t) y)) z := by
    apply SmoothAtDirection.translate
    apply h.1
    obtain ⟨q,hq,rfl⟩ := hz
    rwa [← (Φ).map_add, neg_add_cancel,Flow.map_zero_apply]
  refine ⟨hs,fun ψ hψ hψs ↦ ?_⟩
  have ht : tsupport (fun z ↦ ψ (Φ t z)) ⊆ U := by
    rw [show tsupport (fun z ↦ ψ (Φ t z)) = (Φ t) ⁻¹' tsupport ψ from
      tsupport_comp_eq_preimage ψ ((Φ).toHomeomorph t)]
    intro z hz
    obtain ⟨w,hw,he⟩ := hψs hz
    exact ((Φ).toHomeomorph t).injective he ▸ hw
  rw [← hu.invariant hd hψ t,h.2 _ (hψ.translate t) ht]
  have hF := (smoothTest_mul_of_support hs hψ hψs).continuous
  have he := integral_map (μ := m) ((Φ).continuous_toFun t).measurable.aemeasurable
    hF.aestronglyMeasurable
  rw [hi] at he
  simpa only [functionPairing,← (Φ).map_add,neg_add_cancel,Flow.map_zero_apply] using he.symm

theorem IsDistribution.singularSupport_invariant (hd : IsDistribution o u)
    (hu : WeakFirstIntegral o u) (hi : ∀ t : ℝ, m.map (Φ t) = m) (t : ℝ) :
    Φ t '' singularSupport o m u = singularSupport o m u := by
  have hr (z : S) (t : ℝ) (hz : z ∉ singularSupport o m u) :
      Φ t z ∉ singularSupport o m u := by
    obtain ⟨W,h,ho,hw,rep⟩ := not_not.mp hz
    exact fun hn ↦ hn ⟨_,_, ((Φ).toHomeomorph t).isOpenMap _ ho,
      mem_image_of_mem _ hw,rep.flow_translate hu hd hi t⟩
  have h (z : S) (s : ℝ) (hz : z ∈ singularSupport o m u) :
      Φ s z ∈ singularSupport o m u := by
    by_contra hn
    have hh := hr _ (-s) hn
    rw [← (Φ).map_add, neg_add_cancel,Flow.map_zero_apply] at hh
    exact hh hz
  exact Subset.antisymm (image_subset_iff.mpr fun z hz ↦ h z t hz)
    fun z hz ↦ ⟨_,h z (-t) hz,by rw [← (Φ).map_add, add_neg_cancel, Flow.map_zero_apply]⟩

end Grassmannian.Surface

