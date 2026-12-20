module

public import Grassmannian.Dynamics.Contact.Band.Coordinates
public import Mathlib.Tactic.Abel

/-! Small displacements in two inverse charts are uniquely determined by
a common phase shift, even with multiple parametrizations of the tori. -/
@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

namespace Band

variable {g : SmoothMetric B M} (b : Band g)

def Matches (x : Phase) (i : ℝ) (p : Phase × Phase) (d : Space) : Prop :=
  b.F (shift (x + p.1) i d) = b.F (x + p.2,i)

theorem matching_germ {i : ℝ} (hi : |i| < b.r) (x : Phase) (p : Phase × Phase) :
    ∀ᶠ u in 𝓝 (p, (0 : Space)), b.Matches x i u.1 u.2 →
      u.2.2 = 0 ∧ wrap u.2.1 = (u.1.2-p.2) - (u.1.1-p.1) := by
  let D := (Phase × Phase) × Space
  let a := fun u : D ↦ shift (x+u.1.1) i u.2
  let a' := fun u : D ↦ (x+u.1.2,i)
  let o : D := (p,0)
  have ha : Tendsto a (𝓝 o) (𝓝 (x+p.1,i)) := by
    have h : Continuous a := by unfold a D shift; fun_prop
    simpa only [a,o,shift_zero] using h.tendsto o
  have ha' : Tendsto a' (𝓝 o) (𝓝 (x+p.2,i)) := by
    have h : Continuous a' := by unfold a' D; fun_prop
    exact h.tendsto o
  by_cases he : b.F (x+p.1,i) = b.F (x+p.2,i)
  · obtain ⟨U,hU,hinj⟩ := b.injective_near hi (x+p.1)
    let c := fun u : D ↦ (x+p.1+(u.1.2-p.2),i)
    have hc : Tendsto c (𝓝 o) (𝓝 (x+p.1,i)) := by
      have h : Continuous c := by unfold c D; fun_prop
      simpa only [c,o,sub_self,add_zero] using h.tendsto o
    filter_upwards [ha.eventually hU,hc.eventually hU] with u hu hu' hm
    have hd := b.deck i hi _ _ he (u.1.2-p.2)
    rw [show x+p.2+(u.1.2-p.2) = x+u.1.2 by abel] at hd
    have hw : a u = c u := hinj hu hu' (hm.trans hd.symm)
    have hv : x+u.1.1+wrap u.2.1 = x+p.1+(u.1.2-p.2) := congrArg Prod.fst hw
    have hur : i+u.2.2 = i := congrArg Prod.snd hw
    refine ⟨add_left_cancel (hur.trans (add_zero i).symm), ?_⟩
    apply add_left_cancel (a := x+u.1.1)
    rw [hv]
    abel
  · have hn : ∀ᶠ u in 𝓝 o, b.F (a u) ≠ b.F (a' u) :=
      not_frequently.mp fun h ↦ he (tendsto_nhds_unique_of_frequently_eq
        ((b.cont hi (x+p.1)).tendsto.comp ha) ((b.cont hi (x+p.2)).tendsto.comp ha') h)
    filter_upwards [hn] with u hu hm
    exact (hu hm).elim

/-- A tolerance depending only on the two starting points. -/
theorem equal_offsets {i j : ℝ} (hi : |i| < b.r) (hj : |j| < b.r) (x y : Phase) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ a c : Phase, ∀ d e : Space, ‖d‖ ≤ ε → ‖e‖ ≤ ε →
      b.F (shift (x+a) i d) = b.F (x+c,i) →
      b.F (shift (y+a) j e) = b.F (y+c,j) → d = e := by
  let P := fun (p : Phase × Phase) (u : Space × Space) ↦
    b.Matches x i p u.1 → b.Matches y j p u.2 → u.1 = u.2
  have h : ∀ᶠ u : Space × Space in 𝓝 0, ∀ p ∈ (univ : Set (Phase × Phase)), P p u := by
    apply compact_uniform isCompact_univ
    intro p _
    let q : (Phase × Phase) × Space × Space := (p,0)
    have hv : ∀ᶠ a in 𝓝 ((0,0) : Plane × Plane), wrap a.1 = wrap a.2 → a.1 = a.2 := by
      let inv := wrap_local.localInverseAt 0
      have h0 : inv.target ∈ 𝓝 (0 : Plane) :=
        inv.open_target.mem_nhds wrap_local.self_mem_localInverseAt_target
      filter_upwards [(continuous_fst.tendsto ((0,0) : Plane × Plane)).eventually h0,
        (continuous_snd.tendsto ((0,0) : Plane × Plane)).eventually h0] with u hu hw
      exact wrap_local.injOn_localInverseAt_target hu hw
    have ha := continuous_fst.tendsto q
    have hd := (continuous_snd.fst.tendsto q)
    have he := (continuous_snd.snd.tendsto q)
    filter_upwards [(ha.prodMk_nhds hd).eventually (b.matching_germ hi x p),
      (ha.prodMk_nhds he).eventually (b.matching_germ hj y p),
      (hd.fst_nhds.prodMk_nhds he.fst_nhds).eventually hv] with u hl hr hu hm hn
    obtain ⟨hd0,hda⟩ := hl hm
    obtain ⟨he0,hea⟩ := hr hn
    exact Prod.ext (hu (hda.trans hea.symm)) (hd0.trans he0.symm)
  obtain ⟨ε,hε,hh⟩ := Metric.mem_nhds_iff.mp h
  refine ⟨ε/2,by positivity,fun a c d e hd he ↦ @hh (d,e) ?_ (a,c) (mem_univ _)⟩
  rw [Metric.mem_ball, dist_zero_right, Prod.norm_def]
  exact (max_le hd he).trans_lt (half_lt_self hε)

end Band
end Grassmannian.NoWidth
