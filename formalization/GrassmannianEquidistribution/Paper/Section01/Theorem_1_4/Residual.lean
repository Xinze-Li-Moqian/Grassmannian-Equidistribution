module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Analysis.SpecificLimits.Basic

/-! # The last Baire argument for `thm:individual` -/

@[expose] public section

open Filter Set TopologicalSpace
open scoped Topology

namespace GrassmannianEquidistribution

/-- Finite avoidance at the level of geometric images suffices. -/
theorem injective_subsequence_of_escape {A : Type*} (f : ℕ → A)
    (h : ∀ i, ∀ᶠ n in atTop, f n ≠ f i) :
    ∃ k : ℕ → ℕ, StrictMono k ∧ Function.Injective (f ∘ k) := by
  have he (i : ℕ) : ∃ n > i, ∀ j ≤ i, f n ≠ f j := by
    have hh : ∀ᶠ n in atTop, ∀ j ≤ i, f n ≠ f j :=
      (eventually_all_finite (finite_Iic i)).mpr fun j _ ↦ h j
    exact ((eventually_gt_atTop i).and hh).exists
  choose g hg hs using he
  let k : ℕ → ℕ := fun i ↦ g^[i] 0
  have hk (i : ℕ) : k (i+1) = g (k i) := Function.iterate_succ_apply' ..
  have hm : StrictMono k := strictMono_nat_of_lt_succ fun i ↦ by rw [hk]; exact hg _
  have hn (i j : ℕ) (h : i < j) : f (k j) ≠ f (k i) := by
    cases j with
    | zero => omega
    | succ j => rw [hk]; exact hs _ _ (hm.monotone (Nat.le_of_lt_succ h))
  exact ⟨k,hm,fun {i j} eq ↦ le_antisymm (le_of_not_gt fun h ↦ hn _ _ h eq)
    (le_of_not_gt fun h ↦ hn _ _ h eq.symm)⟩

variable {G K : Type*} [TopologicalSpace G] [TopologicalSpace K] [MetrizableSpace K]
  {A : G → Type*} {m : G → K} {μ : (g : G) → A g → K}

/-- G will be the open no-conjugate locus. The neighborhoods are open
relative to G, and the probability space uses one fixed reference metric. -/
theorem residual_individual_of_selection (hm : Continuous m)
    (hmove : ∀ g, ∀ a : A g, ∀ U ∈ 𝓝 (μ g a), ∀ᶠ h in 𝓝 g, ∃ b : A h, μ h b ∈ U)
    (hsel : ∀ g, ∃ (h : ℕ → G) (a : ∀ n, A (h n)),
      Tendsto h atTop (𝓝 g) ∧ Tendsto (fun n ↦ μ (h n) (a n)) atTop (𝓝 (m g))) :
    ∀ᶠ g in residual G, ∃ a : ℕ → A g, Tendsto (fun n ↦ μ g (a n)) atTop (𝓝 (m g)) := by
  let _ : MetricSpace K := metrizableSpaceMetric K
  let E (r : ℝ) := {g | ∃ a : A g, dist (μ g a) (m g) < r}
  have ho (r : ℝ) : IsOpen (E r) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro g ⟨a,ha⟩
    obtain ⟨V,hV,W,hW,h⟩ := mem_nhds_prod_iff.mp
      ((continuous_fst.dist continuous_snd).continuousAt (x := (μ g a,m g))
        |>.preimage_mem_nhds (gt_mem_nhds ha))
    filter_upwards [hmove g a V hV,hm.continuousAt.preimage_mem_nhds hW] with h' hv hw
    obtain ⟨b,hb⟩ := hv
    exact ⟨b,h (show (μ h' b,m h') ∈ V ×ˢ W from ⟨hb,hw⟩)⟩
  have hd (r : ℝ) (hr : 0 < r) : Dense (E r) := by
    intro g
    obtain ⟨h,a,hh,ht⟩ := hsel g
    have he := ht.dist ((hm.tendsto g).comp hh)
    rw [dist_self] at he
    exact mem_closure_of_tendsto hh ((he.eventually (eventually_lt_nhds hr)).mono
      fun n hn ↦ ⟨a n,hn⟩)
  let r := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)
  have he : ∀ᶠ g in residual G, ∀ n, g ∈ E (r n) :=
    eventually_countable_forall.mpr fun n ↦ residual_of_dense_open (ho _)
      (hd _ (by unfold r; positivity))
  filter_upwards [he] with g hg
  choose a ha using hg
  refine ⟨a,Metric.tendsto_nhds.mpr fun ε hε ↦ ?_⟩
  filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually
    (eventually_lt_nhds hε)] with n hn
  exact (ha n).trans hn

end GrassmannianEquidistribution
