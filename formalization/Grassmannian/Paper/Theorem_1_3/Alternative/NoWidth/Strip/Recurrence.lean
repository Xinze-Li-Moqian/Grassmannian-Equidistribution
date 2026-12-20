module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Returns

@[expose] public noncomputable section
open Bundle Filter MeasureTheory Module Set TopologicalSpace TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.NoWidth
open Grassmannian.Surfaces.Dynamics

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  {g : SmoothMetric B M}

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "P" => Plane

open Grassmannian.Surfaces.TorusBand

variable {d : Disk g} {r : ℝ}

/-- Recurrence is used only for the centre of the chosen disk. -/
def Recurrent (d : Disk g) : Prop :=
  ∃ T : ℕ → ℝ, Tendsto T atTop atTop ∧
    Tendsto (fun n => g.flow (T n) (d.σ 0)) atTop (𝓝 (d.σ 0))

theorem Panel.marks (h : Panel d r) (hrec : Recurrent d) :
    ∃ T₁ T₂ : ℝ, Mark d r T₁ 0 ∧ Mark d r T₂ 0 ∧
      |d.Qtime T₁ 0| + |d.Qtime T₂ 0| < r ∧
      d.Ptime T₁ 0 * d.Qtime T₂ 0 - d.Ptime T₂ 0 * d.Qtime T₁ 0 ≠ 0 := by
  obtain ⟨T,hT,hx⟩ := hrec
  have hz : (0:P) ∈ box r := zero_box h.pos
  have he : ∀ᶠ n in atTop, Mark d r (T n) 0 := by
    filter_upwards [hx.eventually (h.near hz).eventually_nhds] with n hn
    exact h.transition hz hn
  obtain ⟨N,hN⟩ := eventually_atTop.1 he
  let S n := T (n+N)
  have hS : Tendsto S atTop atTop := hT.comp (tendsto_add_atTop_nat N)
  have hm (n : ℕ) : Mark d r (S n) 0 := hN _ (Nat.le_add_left N n)
  let x n := g.flow (S n) (d.σ 0)
  let a n := d.time (x n).val
  let b n := (d.proj (x n).val).1
  have hx' : Tendsto x atTop (𝓝 (d.σ 0)) := hx.comp (tendsto_add_atTop_nat N)
  have hv := (continuous_subtypeVal.tendsto _).comp hx'
  have ha : Tendsto a atTop (𝓝 0) := by
    have hxv := d.cl.self_of_nhds.continuousAt.tendsto.comp hv
    rw [d.zero.2] at hxv
    exact hxv
  have hb : Tendsto b atTop (𝓝 0) :=
    (continuous_fst.tendsto (0:P)).comp (d.limit.comp hv)
  have ep (n) : d.Ptime (S n) 0 = S n - a n := neg_sub _ _
  have eq (n) : d.Qtime (S n) 0 = -b n := rfl
  have hf (n) (ht : 0 < S n - a n) : b n ≠ 0 := by
    intro hz'
    have hp := ((hm n).row h).2.1
    rw [ep n, eq n, hz', neg_zero] at hp
    have hr : |(0:ℝ)| < r := by simpa using h.pos
    apply ht.ne'
    apply h.free_seed hr
    simpa using hp 0 0 hr (by simpa using hr)
  obtain ⟨i,j,_,_,hi,hj,hne⟩ := two_returns S a b hS ha hb hf (half_pos h.pos)
  refine ⟨S i,S j,hm i,hm j,?_,?_⟩
  · rw [eq,eq]
    linarith
  · rwa [ep,ep,eq,eq]

/-- Extend both returns over a common open interval of regular values. -/
theorem Panel.grid (h : Panel d r) (hrec : Recurrent d) :
    ∃ (a : ℝ) (p q u v : ℝ → ℝ), 0 < a ∧ a ≤ r ∧
      Grid d.strip (Ioo (-a) a) r p q u v := by
  obtain ⟨T,S,hT,hS,hsmall,hdet⟩ := h.marks hrec
  let p := d.Ptime T
  let q := d.Ptime S
  let u := d.Qtime T
  let v := d.Qtime S
  obtain ⟨_,_,_,hpc,huc⟩ := hT.row h
  obtain ⟨_,_,_,hqc,hvc⟩ := hS.row h
  have hs : ∀ᶠ c in 𝓝 (0:ℝ), |u c| + |v c| < r :=
    (huc.continuousAt.abs.add hvc.continuousAt.abs).eventually
      (gt_mem_nhds hsmall)
  have hi : ∀ᶠ c in 𝓝 (0:ℝ), p c*v c - q c*u c ≠ 0 :=
    ((hpc.continuousAt.mul hvc.continuousAt).sub
      (hqc.continuousAt.mul huc.continuousAt)).eventually_ne hdet
  obtain ⟨a,ha,he⟩ := line_zero (hs.and (hi.and (hT.continue.and hS.continue)))
  let b := min a r
  have hb : 0 < b := lt_min ha h.pos
  have hm (c) (hc : c ∈ Ioo (-b) b) := he c ((abs_lt.mpr hc).trans_le (min_le_left a r))
  have h₁ (c) (hc : c ∈ Ioo (-b) b) := (hm c hc).2.2.1.row h
  have h₂ (c) (hc : c ∈ Ioo (-b) b) := (hm c hc).2.2.2.row h
  refine ⟨b,p,q,u,v,hb,min_le_right _ _, fun c hc => (hm c hc).1,
    fun c hc => (hm c hc).2.1,
    fun c hc => h.free_seed ((abs_lt.mpr hc).trans_le (min_le_right a r)),
    fun c hc => (h₁ c hc).2.1, fun c hc => (h₂ c hc).2.1,
    fun c hc => (h₁ c hc).2.2.1, fun c hc => (h₂ c hc).2.2.1,
    fun c hc => (h₁ c hc).2.2.2.2, fun c hc => (h₂ c hc).2.2.2.2,
    fun c hc => (h₁ c hc).2.2.2.1, fun c hc => (h₂ c hc).2.2.2.1⟩

/-- The linearizing functions and all domain conditions used to construct the band. -/
structure Strip (g : SmoothMetric B M) where
  d : Disk g
  r : ℝ
  panel : Panel d r
  a : ℝ
  ar : a ≤ r
  p : ℝ → ℝ
  q : ℝ → ℝ
  u : ℝ → ℝ
  v : ℝ → ℝ
  grid : Grid d.strip (Ioo (-a) a) r p q u v
  slope : ℝ
  period : ℝ
  κ : ℝ → ℝ
  δ : ℝ
  params : Parameters (Ioo (-a) a) p q u v 0 slope period κ δ

theorem strip_of_seed [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] (s : Seed g) :
    Nonempty (Strip g) := by
  obtain ⟨D,R,hD,hp⟩ := s.panel
  have hrec : Recurrent D := by
    unfold Recurrent
    rw [hD]
    exact s.recurs
  obtain ⟨a,p,q,u,v,ha,hR,hgrid⟩ := hp.grid hrec
  obtain ⟨ℓ,t,κ,δ,hm⟩ := hgrid.affine isOpen_Ioo isPreconnected_Ioo
    (show (0:ℝ) ∈ Ioo (-a) a from ⟨neg_neg_of_pos ha,ha⟩)
  exact ⟨⟨D,R,hp,a,hR,p,q,u,v,hgrid,ℓ,t,κ,δ,hm⟩⟩

end Grassmannian.NoWidth
