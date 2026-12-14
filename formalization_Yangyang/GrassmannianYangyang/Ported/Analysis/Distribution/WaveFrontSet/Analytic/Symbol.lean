-- Ported from formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Symbol.lean (last changed d40ad8a47, sha256 593914bb84c918d6c1a4af7e68f00942a1c3ce6183fb6e9c2f04ca9bd7acd409).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Analysis.Analytic.DerivativeBounds
public import Mathlib.Analysis.InnerProductSpace.Basic
import TauCeti.Analysis.Distribution.TestFunction.PartitionOfUnity

/-!
# Local inversion of the transport symbol

We invert the symbol only where it is nonzero. The smooth extension away
from that region will always be multiplied by a test supported inside it.
The factorial estimates are joint in the point and the direction parameter.
-/

public section

open Filter Set TopologicalSpace
open scoped Distributions Topology RealInnerProductSpace ContDiff

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- A globally smooth representative of the reciprocal germ at y ≠ 0. -/
theorem smooth_reciprocal {y : ℝ} (hy : y ≠ 0) :
    ∃ g : ℝ → ℝ, ContDiff ℝ ∞ g ∧ AnalyticAt ℝ g y ∧ ∀ᶠ z in 𝓝 y, z * g z = 1 := by
  obtain ⟨χ, W, ho, hw, hχ, hs⟩ := TestFunction.exists_eqOn_one_tsupport_subset
    (Ω := (⊤ : Opens ℝ)) (n := ⊤) (𝕜 := ℝ) (isOpen_ne.mem_nhds hy) (mem_univ _)
  refine ⟨fun z ↦ z⁻¹ * χ z, contDiff_iff_contDiffAt.mpr ?_, ?_, ?_⟩
  · intro z
    by_cases hz : z = 0
    · have ht : z ∉ tsupport χ := fun h ↦ hs h hz
      apply (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
      filter_upwards [(isClosed_tsupport χ).isOpen_compl.mem_nhds ht] with x hx
      simp [image_eq_zero_of_notMem_tsupport hx]
    · exact (contDiffAt_id.inv hz).mul χ.contDiff.contDiffAt
  · apply (analyticAt_id.inv hy).congr
    filter_upwards [ho.mem_nhds hw] with x hx
    simp [hχ hx]
  · filter_upwards [ho.mem_nhds hw, isOpen_ne.mem_nhds hy] with x hx hne
    rw [hχ hx, Pi.one_apply, mul_one, mul_inv_cancel₀ hne]

/-- Slice the joint derivative in a parameter by the inclusion of the
first factor, whose operator norm is at most one. -/
theorem slice_bound {P : Type*} [NormedAddCommGroup P] [NormedSpace ℝ P]
    {b : E × P → ℝ} (hb : ContDiff ℝ ∞ b) (x : E) (w : P) (j : ℕ) :
    ‖iteratedFDeriv ℝ j (fun z ↦ b (z, w)) x‖ ≤ ‖iteratedFDeriv ℝ j b (x, w)‖ := by
  let L := ContinuousLinearMap.inl ℝ E P
  have hL : ‖L‖ ≤ 1 := by
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro y
    simp [L, Prod.norm_def]
  let f : E × P → ℝ := fun z ↦ b (z + (0, w))
  have hf : ContDiff ℝ ∞ f := hb.comp (contDiff_id.add contDiff_const)
  have he : (fun z ↦ b (z, w)) = f ∘ L := by ext z; simp [f, L]
  rw [he, L.iteratedFDeriv_comp_right hf x (by simp)]
  refine (ContinuousMultilinearMap.norm_compContinuousLinearMap_le ..).trans ?_
  simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, f,
    iteratedFDeriv_comp_add_right]
  have ht : L x + (0, w) = (x, w) := by simp [L]
  rw [ht]
  exact mul_le_of_le_one_right (norm_nonneg _) (pow_le_one₀ (norm_nonneg _) hL)

variable {ι : Type*} [Fintype ι]

/-- A finite family of jointly analytic coefficients admits a common
factorial bound on the spatial derivatives in a product neighborhood. -/
private theorem family_bound {b : ι → E × E → ℝ} {p ξ : E}
    (hb : ∀ i, ContDiff ℝ ∞ (b i)) (ha : ∀ i, AnalyticAt ℝ (b i) (p, ξ)) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ᶠ q in 𝓝 (p, ξ), ∀ i (j : ℕ),
      ‖iteratedFDeriv ℝ j (fun z ↦ b i (z, q.2)) q.1‖ ≤ C * C ^ j * j.factorial := by
  choose A hA h using fun i ↦ factorial_bound_of_analyticAt (ha i)
  have hA' (i) : 0 ≤ A i := zero_le_one.trans (hA i)
  let C := 1 + ∑ i, A i
  have hC : 1 ≤ C := le_add_of_nonneg_right (Finset.sum_nonneg fun i _ ↦ hA' i)
  refine ⟨C, hC, ?_⟩
  filter_upwards [eventually_all.mpr h] with q hq
  intro i j
  have hi : A i ≤ C := (Finset.single_le_sum (f := A) (fun k _ ↦ hA' k)
    (Finset.mem_univ i)).trans (le_add_of_nonneg_left zero_le_one)
  refine ((slice_bound (hb i) q.1 q.2 j).trans (hq i j)).trans ?_
  have := hA' i
  gcongr

/-- For a noncharacteristic pair there is a smooth reciprocal G of the
transport symbol on a box U × W. The normalized coefficients aᵢ G have
one uniform factorial estimate there. Only the germs of aᵢ need be analytic. -/
theorem exists_inverse_symbol (v : ι → E) {a : ι → E → ℝ} {p ξ : E}
    (ha : ∀ i, ContDiff ℝ ∞ (a i)) (han : ∀ i, AnalyticAt ℝ (a i) p)
    (hn : ⟪∑ i, a i p • v i, ξ⟫ ≠ 0) :
    ∃ (G : E → E → ℝ) (C : ℝ), 1 ≤ C ∧ (∀ w, ContDiff ℝ ∞ (G w)) ∧
    ∃ U ∈ 𝓝 p, ∃ W ∈ 𝓝 ξ, ∀ w ∈ W, ∀ x ∈ U,
      ⟪∑ i, a i x • v i, w⟫ * G w x = 1 ∧
      ∀ i (j : ℕ), ‖iteratedFDeriv ℝ j (fun z ↦ a i z * G w z) x‖ ≤
        C * C ^ j * j.factorial := by
  let τ : E × E → ℝ := fun q ↦ ∑ i, a i q.1 * ⟪v i, q.2⟫
  have he (x w : E) : ⟪∑ i, a i x • v i, w⟫ = τ (x, w) := by
    simp only [τ, sum_inner, real_inner_smul_left]
  rw [he] at hn
  have ht : ContDiff ℝ ∞ τ := ContDiff.sum fun i _ ↦
    ((ha i).comp contDiff_fst).mul ((innerSL ℝ (v i)).contDiff.comp contDiff_snd)
  have hτ : AnalyticAt ℝ τ (p, ξ) := Finset.analyticAt_fun_sum _ fun i _ ↦
    ((han i).comp analyticAt_fst).mul (((innerSL ℝ (v i)).analyticAt ξ).comp analyticAt_snd)
  obtain ⟨g, hg, hga, hgi⟩ := smooth_reciprocal hn
  let b (i : ι) (q : E × E) := a i q.1 * g (τ q)
  have hb (i) : ContDiff ℝ ∞ (b i) := ((ha i).comp contDiff_fst).mul (hg.comp ht)
  have hba (i) : AnalyticAt ℝ (b i) (p, ξ) :=
    ((han i).comp analyticAt_fst).mul (hga.comp hτ)
  obtain ⟨C, hC, hc⟩ := family_bound hb hba
  obtain ⟨U, hU, W, hW, h⟩ := mem_nhds_prod_iff.mp (hc.and (hτ.continuousAt.eventually hgi))
  refine ⟨fun w x ↦ g (τ (x, w)), C, hC,
    fun _ ↦ hg.comp (ht.comp (contDiff_id.prodMk contDiff_const)), U, hU, W, hW, ?_⟩
  intro w hw x hx
  obtain ⟨h₁, h₂⟩ := h (show (x, w) ∈ U ×ˢ W from ⟨hx, hw⟩)
  rw [he]
  exact ⟨h₂, h₁⟩

end GrassmannianEquidistribution.Microlocal
