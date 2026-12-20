module

public import Optimization.Energy
import Mathlib.MeasureTheory.Measure.Prokhorov

/-!
# Selecting adaptively when the individual lengths are unbounded
The parameter d will be the reciprocal of the accumulated length. A compact
tube argument makes the loss small uniformly over the current probability,
even though the selected action can have arbitrarily large length.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace
open scoped Topology
namespace Grassmannian.Optimization.Greedy

variable {M U : Type*} [TopologicalSpace M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
local notation "P" => ProbabilityMeasure M
local notation "A" => C(M, ℝ)

variable (a : ProbabilityMeasure M) (F : ℕ → C(M, ℝ))
  (ν : U → ProbabilityMeasure M) (ℓ : U → ℝ)

/-- The upper test inequality is required for one continuous test at a time. -/
def Oracle : Prop :=
  ∀ H : A, ∀ ε : ℝ, 0 < ε → ∃ u : U, evalLaw a H < evalLaw (ν u) H + ε

def score (d : ℝ) (m : P) (u : U) : ℝ :=
  2 * pair a F m (ν u) + ℓ u * d * pair a F (ν u) (ν u)

theorem continuous_score (u : U) :
    Continuous (fun p : ℝ × P ↦ score a F ν ℓ p.1 p.2 u) :=
  (continuous_const.mul ((pair_continuous a F).comp
    (continuous_snd.prodMk continuous_const))).add
    ((continuous_const.mul continuous_fst).mul continuous_const)

theorem small_score [CompactSpace (ProbabilityMeasure M)] (ho : Oracle a ν)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ d in 𝓝 (0 : ℝ), ∀ m : P, ∃ u, score a F ν ℓ d m u < ε := by
  let D := {p : ℝ × P | ∃ u : U, score a F ν ℓ p.1 p.2 u < ε}
  have hd : IsOpen D := by
    rw [show D = ⋃ u : U, {p : ℝ × P | score a F ν ℓ p.1 p.2 u < ε} by ext; simp [D]]
    exact isOpen_iUnion fun u ↦ isOpen_lt (continuous_score a F ν ℓ u) continuous_const
  have hi : ({(0 : ℝ)} : Set ℝ) ×ˢ (univ : Set P) ⊆ D := by
    rintro ⟨d,m⟩ ⟨(rfl : d = (0 : ℝ)),_⟩
    obtain ⟨H,h⟩ := pair_test a F m
    obtain ⟨u,hu⟩ := ho (-H) _ (half_pos hε)
    rw [map_neg, map_neg] at hu
    refine ⟨u,?_⟩
    simp only [score,h, mul_zero,zero_mul,add_zero]
    linarith
  obtain ⟨V,W,hV,_,h0,hW,hVW⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hd hi
  filter_upwards [hV.mem_nhds (h0 (mem_singleton 0))] with d hd'
  exact fun m ↦ hVW (show (d,m) ∈ V ×ˢ W from ⟨hd',hW (mem_univ m)⟩)

theorem choose_rule [CompactSpace (ProbabilityMeasure M)] (ho : Oracle a ν) :
    ∃ rule : ℝ → P → U, ∀ ε : ℝ, 0 < ε →
      ∀ᶠ d in 𝓝[>] (0 : ℝ), ∀ m : P, score a F ν ℓ d m (rule d m) < ε := by
  obtain ⟨u₀,-⟩ := ho 0 1 zero_lt_one
  let E := fun d m ↦ range (fun u ↦ max 0 (score a F ν ℓ d m u))
  have hs (d : ℝ) (m : P) : ∃ u, 0 < d →
      score a F ν ℓ d m u < sInf (E d m) + d := by
    by_cases hd : 0 < d
    · obtain ⟨_,⟨u,rfl⟩,hu⟩ := exists_lt_of_csInf_lt
        (show (E d m).Nonempty from ⟨_,u₀,rfl⟩) (lt_add_of_pos_right _ hd)
      exact ⟨u,fun _ ↦ (le_max_right _ _).trans_lt hu⟩
    · exact ⟨u₀, fun h ↦ (hd h).elim⟩
  choose rule h using hs
  refine ⟨rule,fun ε hε ↦ ?_⟩
  filter_upwards [self_mem_nhdsWithin,
    (small_score a F ν ℓ ho (half_pos hε)).filter_mono nhdsWithin_le_nhds,
    mem_nhdsWithin_of_mem_nhds (gt_mem_nhds (half_pos hε))] with d hd hs' he
  intro m
  obtain ⟨u,hu⟩ := hs' m
  have hb : BddBelow (E d m) := ⟨0,by rintro _ ⟨w,rfl⟩; exact le_max_left _ _⟩
  have hi : sInf (E d m) < ε / 2 :=
    (csInf_le hb (show max 0 (score a F ν ℓ d m u) ∈ E d m from ⟨u,rfl⟩)).trans_lt
      (max_lt (half_pos hε) hu)
  have hh := h d m hd
  change d < ε / 2 at he
  linarith

end Grassmannian.Optimization.Greedy

