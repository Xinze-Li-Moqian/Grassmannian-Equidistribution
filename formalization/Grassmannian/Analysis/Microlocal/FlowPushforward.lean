module

public import Grassmannian.Analysis.Microlocal.SmoothChart
public import Grassmannian.Analysis.Fourier.WeakInvariance
public import TauCeti.Analysis.Distribution.WaveFrontSet.Pushforward
import Grassmannian.Geometry.Surface.JointAction
import TauCeti.Analysis.Distribution.WaveFrontSet.Localization
import TauCeti.Analysis.Distribution.TestFunction.Pullback
import TauCeti.Analysis.Distribution.TestFunction.PartitionOfUnity

/-! # Cotangent transport of weak first integrals in smooth angular charts

We push the chart distribution near the endpoint back to the starting
chart. A cutoff in the overlap suffices. In particular, neither chart
needs to contain the intervening orbit segment.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TopologicalSpace Module TestFunction Distribution
open scoped ContDiff Manifold Topology Distributions RealInnerProductSpace InnerProductSpace

namespace Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [CompactSpace M] [T2Space M]
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable (F : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ) (hd : IsDistribution o F) (hX : WeakFirstIntegral o F)
  (c d : AngularFrame o ∞) (t : ℝ)

private def overlapDomain : Opens E where
  carrier := (d.chart L).target ∩
    (d.chart L).symm ⁻¹' ((Φ (-t)) ⁻¹' c.source)
  is_open' := (d.chart L).isOpen_inter_preimage_symm
    (c.open_source.preimage ((Φ).continuous_toFun (-t)))

private def backward (y : E) : E := c.chart L (Φ (-t) ((d.chart L).symm y))

private theorem backward_smooth :
    ContDiffOn ℝ ∞ (backward o c d t) (overlapDomain o c d t) := by
  intro y hy
  have h := d.joint_flow L c le_rfl (p := (-t, y)) hy.1 hy.2
  exact (h.comp y (contDiffAt_const.prodMk contDiffAt_id)).contDiffWithinAt

private theorem chart_cutoff (P₀ : 𝓓'(c.smoothDomain L, ℂ))
    (heval : ∀ ψ : 𝓓(c.smoothDomain L, ℝ), P₀ ψ =
      F (fun q ↦ c.source.indicator (fun y ↦ (ψ (c.chart L y) : ℂ)) (Φ (-t) q)))
    (z : SM) (hc : z ∈ c.source) (hw : Φ t z ∈ d.source)
    (χ : 𝓓(overlapDomain o c d t, ℝ))
    (hχ : ∀ᶠ y in 𝓝 (d.chart L (Φ t z)), χ y = 1) :
    let T : 𝓓'(overlapDomain o c d t, ℂ) := restrictCLM (chartDist o F hd d)
    let P : 𝓓'(c.smoothDomain L, ℂ) :=
      cutoffPushforwardCLM χ (backward o c d t) (backward_smooth o c d t) T
    ∃ W : Set E, IsOpen W ∧ c.chart L z ∈ W ∧
      IsVanishingOn ⇑(P₀ - P) W := by
  let x := c.chart L z
  have ht : Tendsto (fun y ↦ Φ t ((c.chart L).symm y)) (𝓝 x) (𝓝 (Φ t z)) :=
    by simpa only [Function.comp_def, (c.chart L).left_inv hc] using!
      (((Φ).continuous_toFun t).continuousAt.comp
        ((c.chart L).symm.continuousAt ((c.chart L).map_source hc))).tendsto
  have he : ∀ᶠ y in 𝓝 x, Φ t ((c.chart L).symm y) ∈ d.source ∧
      χ (d.chart L (Φ t ((c.chart L).symm y))) = 1 :=
    (ht.eventually (eventually_mem_set.mpr (d.open_source.mem_nhds hw))).and
      ((((d.chart L).continuousAt hw).tendsto.comp ht).eventually hχ)
  obtain ⟨W,hW,ho,hx⟩ := mem_nhds_iff.mp he
  refine ⟨W,ho,hx,?_⟩
  intro ψ hψ
  simp only [FunLike.coe_sub, Pi.sub_apply, sub_eq_zero, cutoffPushforwardCLM_apply,
    restrictCLM_apply, chartDist_apply]
  rw [heval]
  have hsub : overlapDomain o c d t ≤ d.smoothDomain L := fun _ hy ↦ hy.1
  congr 1
  funext q
  have hout (hq : Φ (-t) q ∈ c.source) (hn : ψ (c.chart L (Φ (-t) q)) ≠ 0) :
      q ∈ d.source ∧ χ (d.chart L q) = 1 := by
    have h := hW (hψ (subset_tsupport _ hn))
    change Φ t ((c.chart L).symm (c.chart L (Φ (-t) q))) ∈ d.source ∧
      χ (d.chart L (Φ t ((c.chart L).symm (c.chart L (Φ (-t) q))))) = 1 at h
    rwa [(c.chart L).left_inv hq, ← (Φ).map_add, add_neg_cancel, Flow.map_zero_apply] at h
  by_cases hq : q ∈ d.source
  · rw [indicator_of_mem hq]
    simp only [hsub, TestFunction.monoCLM_apply, le_refl, and_self, ite_true, cutoffCompCLM_apply, backward,
      (d.chart L).left_inv hq]
    by_cases hy : Φ (-t) q ∈ c.source
    · rw [indicator_of_mem hy]
      by_cases hn : ψ (c.chart L (Φ (-t) q)) = 0
      · simp [hn]
      rw [(hout hy hn).2, one_smul]
    · have hn : χ (d.chart L q) = 0 := by
        by_contra hn
        have h := (χ.tsupport_subset (subset_tsupport _ hn)).2
        change Φ (-t) ((d.chart L).symm (d.chart L q)) ∈ c.source at h
        exact hy (by rwa [(d.chart L).left_inv hq] at h)
      simp [indicator_of_notMem hy, hn]
  · rw [indicator_of_notMem hq]
    by_cases hy : Φ (-t) q ∈ c.source
    · have hn : ψ (c.chart L (Φ (-t) q)) = 0 :=
        Classical.byContradiction fun hn ↦ hq (hout hy hn).1
      simp [hy,hn]
    · rw [indicator_of_notMem hy]


/-- Transport a distribution given by a test identity in the initial
chart. This also applies when a smooth density has been added to that chart. -/
theorem wave_transport_of_pairing (P₀ : 𝓓'(c.smoothDomain L, ℂ))
    (heval : ∀ ψ : 𝓓(c.smoothDomain L, ℝ), P₀ ψ =
      F (fun q ↦ c.source.indicator (fun y ↦ (ψ (c.chart L y) : ℂ)) (Φ (-t) q)))
    {z : SM} (hc : z ∈ c.source) (hw : Φ t z ∈ d.source)
    {ξ : E} (hξ : (c.chart L z, ξ) ∈ P₀.waveFrontSet) :
    let A := fderiv ℝ (fun y ↦ c.chart L (Φ (-t) ((d.chart L).symm y))) (d.chart L (Φ t z))
    ContinuousLinearMap.adjoint A ξ = 0 ∨
      (d.chart L (Φ t z), ContinuousLinearMap.adjoint A ξ) ∈ (chartDist o F hd d).waveFrontSet := by
  have hy : d.chart L (Φ t z) ∈ overlapDomain o c d t := by
    refine ⟨(d.chart L).map_source hw, ?_⟩
    change Φ (-t) ((d.chart L).symm (d.chart L (Φ t z))) ∈ c.source
    rwa [(d.chart L).left_inv hw, ← (Φ).map_add, neg_add_cancel, Flow.map_zero_apply]
  obtain ⟨χ,hχ⟩ := TestFunction.exists_eventually_eq_one_nhds (n := ⊤) hy
  obtain ⟨W,ho,hz,he⟩ := chart_cutoff o F hd c d t P₀ heval z hc hw χ hχ
  have hP := (mem_waveFrontSet_iff_of_isVanishingOn_sub ho hz he).mp hξ
  obtain ⟨y,hy',hey,hη⟩ := waveFrontSet_cutoffPushforwardCLM_subset _ hP
  have hm := χ.tsupport_subset hy'.1
  have h₁ : Φ (-t) ((d.chart L).symm y) = z := (c.chart L).injOn hm.2 hc hey
  have h₂ : (d.chart L).symm y = Φ t z := by
    rw [← h₁, ← (Φ).map_add, add_neg_cancel, Flow.map_zero_apply]
  have h₃ : y = d.chart L (Φ t z) :=
    ((d.chart L).right_inv hm.1).symm.trans (congrArg (d.chart L) h₂)
  subst y
  have hs : overlapDomain o c d t ≤ d.smoothDomain L := fun _ hy ↦ hy.1
  rw [waveFrontSet_restrictCLM hs] at hη
  exact hη.imp_right fun h ↦ h.1

include hX in
/-- The pullback of a covector by the inverse time map is a wave front
covector at the endpoint whenever that pullback is nonzero. -/
theorem wave_transport {z : SM} (hc : z ∈ c.source) (hw : Φ t z ∈ d.source)
    {ξ : E} (hξ : (c.chart L z, ξ) ∈ (chartDist o F hd c).waveFrontSet) :
    let A := fderiv ℝ (fun y ↦ c.chart L (Φ (-t) ((d.chart L).symm y))) (d.chart L (Φ t z))
    ContinuousLinearMap.adjoint A ξ = 0 ∨
      (d.chart L (Φ t z), ContinuousLinearMap.adjoint A ξ) ∈ (chartDist o F hd d).waveFrontSet := by
  refine wave_transport_of_pairing o F hd c d t _ ?_ hc hw hξ
  intro ψ
  have hs : SmoothTest o (c.source.indicator (fun q ↦ (ψ (c.chart L q) : ℂ))) := by
    exact smoothTest_indicator_chart o c (postcompCLM (𝕜 := ℝ) Complex.ofRealCLM ψ)
  exact (hX.invariant hd hs (-t)).symm

end Grassmannian.Surface
