module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Panel
public import Grassmannian.Dynamics.Contact.StripTranslation
public import Grassmannian.Dynamics.Contact.TorusBand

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

/-- The full-time strip. Its transverse coordinate is only used on the smaller panel. -/
def Disk.strip (d : Disk g) (c t s : ℝ) := g.flow t (d.σ (s,c))

theorem Disk.strip_flow (d : Disk g) (c t s a : ℝ) :
    d.strip c (t+a) s = g.flow a (d.strip c t s) := by
  unfold Disk.strip
  rw [add_comm, g.flow.map_add]

theorem Panel.free_seed (h : Panel d r) {c : ℝ} (hc : |c| < r) :
    FreeSeed (d.strip c) := by
  intro a ha
  exact (h.good (0,c) ⟨by simpa using h.pos,hc⟩).free _ (by simpa [Disk.strip] using ha)

/-- Transverse coordinates are translated by a constant on each local level. -/
theorem Panel.translation (h : Panel d r) {s t c T : ℝ}
    (hx : (s,c) ∈ box r) (hy : (t,c) ∈ box r)
    (he : g.flow T (d.σ (s,c)) = d.σ (t,c)) :
    ∀ᶠ x in 𝓝 s, g.flow T (d.σ (x,c)) = d.σ (t + (x-s),c) := by
  have hh := h.transition (T := T) hx (by rw [he]; exact h.near hy)
  have hl : d.land T (s,c) = (t,c) := by
    unfold Disk.land
    rw [he, (h.good _ hy).zero.1]
  have ht : d.lag T (s,c) = -T := by
    unfold Disk.lag
    rw [he, (h.good _ hy).zero.2, zero_sub]
  have htr := contact_translation (a := d.lag T) (U := fun z => (d.land T z).1)
    (hh.eventually_nhds.mono fun _ hz =>
      ⟨hz.self_of_nhds.smooth_lag.differentiableAt (by simp),h.formula hz⟩)
  have hline : Tendsto (fun x => (x,c)) (𝓝 s) (𝓝 (s,c)) :=
    tendsto_id.prodMk_nhds tendsto_const_nhds
  filter_upwards [htr, hline.eventually hh] with x h₁ h₂
  have h₃ : d.land T (x,c) = (t + (x-s),c) :=
    Prod.ext (by simpa only [hl] using h₁.2) (h.preserves_level h₂)
  have h₄ := h₂.hit
  rw [h₁.1,ht,h₃] at h₄
  rw [h₄, ← g.flow.map_add, add_neg_cancel, Flow.map_zero_apply]

theorem Panel.period (h : Panel d r) {p q c : ℝ} (hc : |c| < r) (hq : |q| < r)
    (he : g.flow p (d.σ (0,c)) = d.σ (-q,c)) :
    StripPeriod (d.strip c) r p q := by
  have hr : |(0:ℝ)| < r := by simpa using h.pos
  let S := Ioo (max (-r) (-r-q)) (min r (r-q))
  have mem (x : ℝ) : x ∈ S ↔ |x| < r ∧ |x+q| < r := by
    simp only [S, mem_Ioo, max_lt_iff, lt_min_iff, abs_lt]
    constructor
    · rintro ⟨⟨_, _⟩, _, _⟩
      constructor <;> constructor <;> linarith
    · rintro ⟨⟨_, _⟩, _, _⟩
      constructor <;> constructor <;> linarith
  let f := fun x => g.flow p (d.σ (x+q,c))
  let k := fun x => d.σ (x,c)
  have hf (x) (hx : x ∈ S) : ContinuousAt f x := by
    have hxq : (x+q,c) ∈ box r := ⟨((mem x).mp hx).2,hc⟩
    have hs := (h.good _ hxq).smooth.advance (a := fun _ => p) contDiffAt_const
    exact hs.cont.comp (f := fun y => (y+q,c))
      ((continuousAt_id.add continuousAt_const).prodMk_nhds continuousAt_const)
  have hk (x) (hx : x ∈ S) : ContinuousAt k x :=
    (h.good (x,c) ⟨((mem x).mp hx).1,hc⟩).smooth.cont.comp
      (f := fun y => (y,c)) (continuousAt_id.prodMk_nhds continuousAt_const)
  have hg (x) (hx : x ∈ S) (he' : f x = k x) : f =ᶠ[𝓝 x] k := by
    have h₁ := h.translation (T := p) (s := x+q) (t := x) (c := c)
      ⟨((mem x).mp hx).2,hc⟩ ⟨((mem x).mp hx).1,hc⟩ he'
    have ht : Tendsto (fun y => y+q) (𝓝 x) (𝓝 (x+q)) := tendsto_id.add tendsto_const_nhds
    filter_upwards [ht.eventually h₁] with y hy
    simpa only [f,k, show x + (y+q-(x+q)) = y by ring] using hy
  have hn : -q ∈ S := (mem _).mpr ⟨by rwa [abs_neg], by rwa [neg_add_cancel]⟩
  have he' : f (-q) = k (-q) := by simpa only [f,k,neg_add_cancel] using he
  have heq := propagate_overlap isOpen_Ioo isPreconnected_Ioo hf hk hg hn he'
  intro t s hs hs'
  change g.flow (t+p) (d.σ (s+q,c)) = g.flow t (d.σ (s,c))
  rw [g.flow.map_add]
  exact congrArg (g.flow t) (heq ((mem _).mpr ⟨hs, hs'⟩))

def Disk.Ptime (d : Disk g) (T c : ℝ) := -d.lag T (0,c)
def Disk.Qtime (d : Disk g) (T c : ℝ) := -(d.land T (0,c)).1

def Mark (d : Disk g) (r T c : ℝ) : Prop :=
  ∀ᶠ z in 𝓝 ((0,c):P), Readable d r T z

theorem Mark.continue {T c} (m : Mark d r T c) : ∀ᶠ x in 𝓝 c, Mark d r T x :=
  (show ContinuousAt (fun y => ((0,y):P)) c from
    continuousAt_const.prodMk_nhds continuousAt_id).tendsto.eventually
      (Filter.Eventually.eventually_nhds m)

theorem Mark.row {T c} (m : Mark d r T c) (h : Panel d r) :
    |d.Qtime T c| < r ∧ StripPeriod (d.strip c) r (d.Ptime T c) (d.Qtime T c) ∧
    HasDerivAt (d.Ptime T) (-d.Qtime T c) c ∧
    ContDiffAt ℝ ∞ (d.Ptime T) c ∧ ContDiffAt ℝ ∞ (d.Qtime T) c := by
  have hm : Readable d r T (0,c) := Filter.Eventually.self_of_nhds m
  have hq : |d.Qtime T c| < r := by simpa [Disk.Qtime] using hm.target.1
  have hp := hm.smooth_lag
  have hl := hm.smooth_land
  have line : ContDiffAt ℝ ∞ (fun y => ((0,y):P)) c := contDiffAt_const.prodMk contDiffAt_id
  refine ⟨hq, h.period hm.source.2 hq ?_, ?_,
    (hp.comp c line).neg, (hl.fst.comp c line).neg⟩
  · have he : d.land T (0,c) = (-d.Qtime T c,c) :=
      Prod.ext (by simp [Disk.Qtime]) (h.preserves_level hm)
    change g.flow (-d.lag T (0,c)) _ = _
    rw [hm.hit, ← g.flow.map_add, neg_add_cancel, Flow.map_zero_apply, he]
  · have hd : HasDerivAt (fun y => d.lag T (0,y)) (fderiv ℝ (d.lag T) (0,c) (0,1)) c :=
      (hp.differentiableAt (by simp)).hasFDerivAt.comp_hasDerivAt c
        ((hasDerivAt_const c 0).prodMk (hasDerivAt_id c))
    apply hd.neg.congr_deriv
    have he := h.formula m (0,1)
    simp [Disk.Qtime] at he ⊢
    linarith

end Grassmannian.NoWidth
