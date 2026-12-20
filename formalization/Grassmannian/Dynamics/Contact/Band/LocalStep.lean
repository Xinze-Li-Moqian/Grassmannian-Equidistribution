module

public import Grassmannian.Dynamics.Contact.Band.Coordinates

/-! A lift of a perturbed step near the expected translate. The choice
away from short displacements has no significance. -/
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

def short (P : Space → Prop) : Space :=
  Classical.epsilon fun d ↦ P d ∧ ∀ e, P e → ‖e‖ ≤ ‖d‖ → e = d

private theorem short_eq {P : Space → Prop} {d : Space} (hd : P d)
    (hu : ∀ e, P e → ‖e‖ ≤ ‖d‖ → e = d) : short P = d := by
  have h : P (short P) ∧ ∀ e, P e → ‖e‖ ≤ ‖short P‖ → e = short P :=
    Classical.epsilon_spec (p := fun z ↦ P z ∧ ∀ e, P e → ‖e‖ ≤ ‖z‖ → e = z) ⟨d,hd,hu⟩
  rcases le_total ‖short P‖ ‖d‖ with hl|hl
  · exact hu _ h.1 hl
  · exact (h.2 _ hd hl).symm

theorem shift_add (x : Phase) (i : ℝ) (a : Phase) (u d : Space) :
    shift ((shift x i u).1+a) (shift x i u).2 d = shift (x+a) i (u+d) := by
  simp only [shift,Prod.fst_add, Prod.snd_add, wrap_add]
  rw [add_right_comm x _ a,add_assoc,add_assoc,add_assoc i]

theorem joint_shift (x : Phase) (i : ℝ) :
    map (fun q : ℝ × Space ↦ (q.1,shift x i q.2)) (𝓝 0) = 𝓝 (0,(x,i)) := by
  have h := ((Homeomorph.refl ℝ).isLocalHomeomorph.prodMap (shift_local x i)).map_nhds_eq ((0:ℝ),(0:Space))
  simpa only [Prod.map_apply, Homeomorph.refl_apply, shift_zero] using! h

namespace Band

variable {g : SmoothMetric B M} (b : Band g) (P : ℝ → g.Sphere → g.Sphere)

def tick (p : Phase × ℝ) (d : Space) := shift (p.1 + wrap b.v) p.2 d

def liftStep (s : ℝ) (p : Phase × ℝ) : Space :=
  short fun d ↦ b.F (b.tick p d) = P s (b.F p)

def RegularStep : Prop :=
  (∀ z, P 0 z = g.flow 1 z) ∧
  ∀ i, |i| < b.r → ∀ x, ContMDiffAt 𝓘(ℝ,ℝ × Space) (IB).tangent 1
    (fun a : ℝ × Space ↦ (P a.1 (b.F (shift x i a.2))).val) 0

private theorem short_germ {a : TM → Space} {x : Phase} {i : ℝ}
    (hl : ∀ᶠ u in 𝓝 (0:Space), a (b.F (shift (x+wrap b.v) i u)).val = u)
    {d : ℝ × Space → Space} (hd : Tendsto d (𝓝 0) (𝓝 0))
    (he : ∀ᶠ q in 𝓝 (0:ℝ × Space),
        b.F (b.tick (shift x i q.2) (d q)) = P q.1 (b.F (shift x i q.2))) :
    ∀ᶠ q in 𝓝 (0:ℝ × Space), b.liftStep P q.1 (shift x i q.2) = d q := by
  obtain ⟨ε,hε,h⟩ := Metric.eventually_nhds_iff.mp hl
  have hq : Tendsto (fun q : ℝ × Space ↦ ‖q.2‖ + ‖d q‖) (𝓝 0) (𝓝 0) := by
    simpa only [Prod.snd_zero,norm_zero,add_zero] using!
      (continuous_snd.tendsto (0:ℝ × Space)).norm.add hd.norm
  filter_upwards [he,hq.eventually (gt_mem_nhds hε)] with q he' hq'
  apply short_eq he'
  intro e he'' hle
  have hh : ∀ v, ‖v‖ ≤ ‖d q‖ → a (b.F (b.tick (shift x i q.2) v)).val = q.2 + v := by
    intro v hv
    rw [tick,shift_add]
    apply h
    rw [dist_zero_right]
    exact (norm_add_le _ _).trans_lt ((add_le_add le_rfl hv).trans_lt hq')
  have heq : b.F (b.tick (shift x i q.2) e) = b.F (b.tick (shift x i q.2) (d q)) :=
    he''.trans he'.symm
  exact add_left_cancel ((hh e hle).symm.trans
    ((congrArg (fun z : g.Sphere ↦ a z.val) heq).trans (hh (d q) le_rfl)))

theorem local_step (hP : b.RegularStep P) {i : ℝ} (hi : |i| < b.r) (x : Phase) :
    ContDiffAt ℝ 1 (fun q : ℝ × Space ↦ b.liftStep P q.1 (shift x i q.2)) 0 ∧
    (∀ᶠ q in 𝓝 (0,(x,i)), b.F (b.tick q.2 (b.liftStep P q.1 q.2)) = P q.1 (b.F q.2)) := by
  obtain ⟨_,a,ha,hl,hr⟩ := b.chart i hi (x+wrap b.v)
  let Y := fun q : ℝ × Space ↦ P q.1 (b.F (shift x i q.2))
  have h0 : Y 0 = b.F (shift (x+wrap b.v) i 0) := by
    simp only [Y,Prod.fst_zero,Prod.snd_zero,shift_zero,hP.1,b.move i hi,one_smul]
  have hsm : ContMDiffAt 𝓘(ℝ,ℝ × Space) (IB).tangent 1 (fun q ↦ (Y q).val) 0 :=
    hP.2 i hi x
  have hA : ContMDiffAt (IB).tangent 𝓘(ℝ,Space) 1 a (Y 0).val := by
    rw [h0]
    exact ha.of_le (by simp)
  let d := fun q : ℝ × Space ↦ a (Y q).val - q.2
  have hd : ContDiffAt ℝ 1 d 0 :=
    (contMDiffAt_iff_contDiffAt.mp (hA.comp 0 hsm)).sub contDiffAt_snd
  have hd0 : d 0 = 0 := by
    change a (Y 0).val - 0 = 0
    rw [h0,sub_zero]
    exact hl.self_of_nhds
  have hY : Tendsto Y (𝓝 0) (𝓝 (b.F (shift (x+wrap b.v) i 0))) := by
    rw [← h0]
    exact tendsto_subtype_rng.mpr hsm.continuousAt.tendsto
  have he : ∀ᶠ q in 𝓝 (0 : ℝ × Space),
      b.F (b.tick (shift x i q.2) (d q)) = P q.1 (b.F (shift x i q.2)) := by
    filter_upwards [hY.eventually hr] with q hq
    rw [tick,shift_add,show q.2+d q = a (Y q).val by exact add_sub_cancel _ _]
    exact hq
  have heq := b.short_germ P hl (show Tendsto d (𝓝 0) (𝓝 0) by
    simpa only [hd0] using hd.continuousAt.tendsto) he
  refine ⟨hd.congr_of_eventuallyEq heq,?_⟩
  rw [← joint_shift, eventually_map]
  filter_upwards [he,heq] with q hq heq'
  simpa only [heq'] using hq

theorem zero_step (hP : b.RegularStep P) {i : ℝ} (hi : |i| < b.r) (x : Phase) :
    b.liftStep P 0 (x,i) = 0 := by
  apply short_eq
  · simp only [tick,shift_zero,hP.1,b.move i hi,one_smul]
  intro e _ he
  exact norm_le_zero_iff.mp (by simpa using he)

end Band
end Grassmannian.NoWidth
