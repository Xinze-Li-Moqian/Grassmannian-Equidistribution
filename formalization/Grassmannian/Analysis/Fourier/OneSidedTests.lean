module

public import Grassmannian.Analysis.Fourier.Tests.Transport
import Grassmannian.Analysis.Fourier.OneSided
import Grassmannian.Analysis.Fourier.Expansion
import Grassmannian.Analysis.Fourier.Projection

/-!
# Rotation of smooth tests against a distribution with one-sided spectrum

The transposed projection uses a bilinear pairing. Composing the test with
the rotation by minus the parameter therefore produces the positive character.
No restriction of a distribution to an individual fibre is required.
-/

@[expose] public noncomputable section

open Bundle Set Filter Real
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}

local notation "S" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)

/-- With the transposed convention, a rotation of the test by minus t gives phase k t. -/
theorem dualMode_comp_turn_neg (k : ℤ) (t : Θ) (f : S → ℂ) :
    dualMode o k (f ∘ turn o (-t)) = fun z ↦ AddCircle.fourier k t * dualMode o k f z := by
  funext z
  have he : dualMode o k (f ∘ turn o (-t)) z = dualMode o k f (turn o (-t) z) := by
    simp only [dualMode, Function.comp_apply, ← turn_add, add_comm (-t)]
  rw [he, dualMode_turn]
  simp only [AddCircle.fourier_apply, neg_smul, smul_neg, neg_neg]

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {f : UnitTangent 𝓘(ℝ, B) M → ℂ} {u : (UnitTangent 𝓘(ℝ, B) M → ℂ) → ℂ}

theorem SmoothTest.comp_turn (hf : SmoothTest o f) (t : Θ) : SmoothTest o (f ∘ turn o t) := by
  obtain ⟨s, rfl⟩ := QuotientAddGroup.mk_surjective t
  simpa only [Function.comp_def, turn_coe] using hf.rotate s

variable [CompactSpace M]

/-- Unconditional convergence on the circle gives absolute convergence of the scalar series. -/
theorem IsDistribution.hasSum_nonnegative_turn (hu : IsDistribution o u)
    (hneg : ∀ k : ℤ, k < 0 → HasMode o u k (fun _ ↦ 0)) (hf : SmoothTest o f) (t : Θ) :
    HasSum (fun n : ℕ ↦ AddCircle.fourier (n : ℤ) t * u (dualMode o n f))
      (u (f ∘ turn o (-t))) := by
  have ht := hf.comp_turn (-t)
  have hs := hasSum_dualMode hu ht
  have hz (k : ℤ) (hk : k ∉ Set.range (Nat.cast : ℕ → ℤ)) :
      u (dualMode o k (f ∘ turn o (-t))) = 0 := by
    have hlt : k < 0 := by
      by_contra! h
      exact hk ⟨k.toNat, by omega⟩
    exact hneg k hlt _ ht
  have hs' := (Nat.cast_injective.hasSum_iff hz).mpr hs
  refine hs'.congr_fun fun n ↦ ?_
  rw [Function.comp_apply, dualMode_comp_turn_neg]
  exact (hu.2.1 _ _ (smooth_dualMode hf _)).symm

/-- Vanishing on an open set propagates to every rotation of it. The tube lemma applies to
the compact support of a fixed test, so the interval of vanishing may depend on the test. -/
theorem IsDistribution.zero_on_rotated (hu : IsDistribution o u)
    (hneg : ∀ k : ℤ, k < 0 → HasMode o u k (fun _ ↦ 0))
    {U : Set S} (hU : IsOpen U) (hzero : ∀ φ, SmoothTest o φ → tsupport φ ⊆ U → u φ = 0)
    (t : Θ) (hf : SmoothTest o f) (hs : tsupport f ⊆ turn o t '' U) : u f = 0 := by
  let : CompactSpace S := UnitTangent.compactSpace 𝓘(ℝ, B) M
  have hK : IsCompact (tsupport f) := HasCompactSupport.of_compactSpace _
  have hsub : {(-t)} ×ˢ tsupport f ⊆ Function.uncurry (turn o) ⁻¹' U := by
    rintro ⟨s, z⟩ ⟨hs', hz⟩
    change s = -t at hs'
    obtain ⟨w, hw, rfl⟩ := hs hz
    change turn o s (turn o t w) ∈ U
    rwa [hs', ← turn_add, neg_add_cancel, turn_zero]
  obtain ⟨V, W, hV, _, ht, hw, hvw⟩ := generalized_tube_lemma isCompact_singleton hK
    (hU.preimage (continuous_turn o)) hsub
  have hlocal : ∀ᶠ s in 𝓝 (-t), u (f ∘ turn o (-s)) = 0 := by
    filter_upwards [hV.mem_nhds (ht (mem_singleton _))] with s h
    refine hzero _ (hf.comp_turn _) fun z hz ↦ ?_
    have hcont : Continuous (turn o (-s)) :=
      (continuous_turn o).comp (continuous_const.prodMk continuous_id)
    have hz' : turn o (-s) z ∈ tsupport f := tsupport_comp_subset_preimage f hcont hz
    have hm : turn o s (turn o (-s) z) ∈ U := hvw (show (s, turn o (-s) z) ∈ V ×ˢ W from
      ⟨h, hw hz'⟩)
    rwa [← turn_add, add_neg_cancel, turn_zero] at hm
  have hall := oneSided_eq_zero_of_eventuallyEq (hu.hasSum_nonnegative_turn hneg hf) hlocal
  simpa only [neg_zero, Function.comp_def, turn_zero] using hall 0

end Grassmannian.Surface
