module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Normalization
public import Grassmannian.Paper.Preliminaries.ConjugatePoints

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

def box (r : ℝ) : Set P := {z | |z.1| < r ∧ |z.2| < r}

theorem open_box (r : ℝ) : IsOpen (box r) :=
  (isOpen_lt continuous_fst.abs continuous_const).inter
    (isOpen_lt continuous_snd.abs continuous_const)

theorem zero_box {r : ℝ} (hr : 0 < r) : 0 ∈ box r :=
  ⟨by simpa using hr, by simpa using hr⟩

/-- Local data at one point of the section. Inverse identities hold as germs. -/
structure Good (d : Disk g) (z : P) : Prop where
  smooth : SmoothAt g d.σ z
  proj : ∀ᶠ y in 𝓝 (d.σ z).val, ContMDiffAt (IB).tangent 𝓘(ℝ,P) ∞ d.proj y
  time : ∀ᶠ y in 𝓝 (d.σ z).val, ContMDiffAt (IB).tangent 𝓘(ℝ) ∞ d.time y
  read : ∀ᶠ w : ℝ × P in 𝓝 (0,z),
    d.proj (g.flow w.1 (d.σ w.2)).val = w.2 ∧ d.time (g.flow w.1 (d.σ w.2)).val = w.1
  write : ∀ᶠ y in 𝓝 (d.σ z), g.flow (d.time y.val) (d.σ (d.proj y.val)) = y
  form : ∀ w : P, contactOneForm g d.σ z w = z.1*w.2
  free : ∀ t : ℝ, g.flow t (d.σ z) = d.σ z → t = 0
  conjugate : g.conjugateDirection (d.σ z)

theorem Good.zero {d : Disk g} {z : P} (h : Good d z) :
    d.proj (d.σ z).val = z ∧ d.time (d.σ z).val = 0 := by simpa using h.read.self_of_nhds

structure Panel (d : Disk g) (r : ℝ) : Prop where
  pos : 0 < r
  good : ∀ z ∈ box r, Good d z
  inv : ∀ x ∈ box r, ∀ y ∈ box r, ∀ t : ℝ, g.flow t (d.σ x) = d.σ y → x.2 = y.2

variable {d : Disk g} {r : ℝ}

section FromSeed

variable [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

theorem Normal.panel (h : Normal d) (hk : g.conjugateDirection (d.σ 0)) :
    ∃ r, Panel d r := by
  have hopen : IsOpen {z : g.Sphere | g.conjugateDirection z} :=
    (Grassmannian.Surfaces.indexCriterion.2.2.1 g).1
  have ht : ContinuousAt d.σ 0 := d.sl.self_of_nhds.cont
  have ht' : ContinuousAt (fun z => (d.σ z).val) 0 :=
    ContMDiffAt.continuousAt d.sl.self_of_nhds
  have hpair : Tendsto (fun z : P => ((0:ℝ),z)) (𝓝 0) (𝓝 0) :=
    tendsto_const_nhds.prodMk_nhds tendsto_id
  have he : ∀ᶠ z in 𝓝 (0:P), Good d z := by
    filter_upwards [d.sl, ht'.eventually d.pj.eventually_nhds, ht'.eventually d.cl.eventually_nhds,
      hpair.eventually d.read.eventually_nhds, ht.eventually d.write.eventually_nhds,
      h.form, h.free, ht.eventually (hopen.eventually_mem hk)] with z a b c d' e f l k
    exact ⟨a,b,c,d',e,f,l,k⟩
  obtain ⟨U,hU,V,hV,hUV⟩ := mem_nhds_prod_iff.mp h.invariant
  have hall : ∀ᶠ z in 𝓝 (0:P), Good d z ∧ z ∈ U ∧ z ∈ V :=
    he.and ((eventually_mem_set.mpr hU).and (eventually_mem_set.mpr hV))
  obtain ⟨r, hr, hbox⟩ := square_zero hall
  have h₁ (z) (hz : z ∈ box r) := hbox z.1 z.2 hz.1 hz.2
  refine ⟨r, hr, fun z hz => (h₁ z hz).1, ?_⟩
  intro x hx y hy t hxy
  exact hUV (show (x,y) ∈ U ×ˢ V from ⟨(h₁ x hx).2.1,(h₁ y hy).2.2⟩) t hxy

theorem Seed.panel (s : Seed g) : ∃ (d : Disk g) (r : ℝ), d.σ 0 = s.p ∧ Panel d r := by
  obtain ⟨D,hD,hN⟩ := s.normal
  obtain ⟨r,hp⟩ := hN.panel (hD.symm ▸ s.conjugate)
  exact ⟨D,r,hD,hp⟩

theorem Panel.conjugate (h : Panel d r) {z : P} (hz : z ∈ box r) (t : ℝ) :
    g.conjugateDirection (g.flow t (d.σ z)) :=
  ((Grassmannian.Surfaces.indexCriterion.2.2.1 g).2 (d.σ z) t).mpr (h.good z hz).conjugate

end FromSeed

/-- Use local inverse coordinates to read a nearby return. The sign of 'lag'
is chosen so that the source is a time shift of the target. -/
def Disk.land (d : Disk g) (T : ℝ) (x : P) : P := d.proj (g.flow T (d.σ x)).val

def Disk.lag (d : Disk g) (T : ℝ) (x : P) : ℝ := d.time (g.flow T (d.σ x)).val - T

structure Readable (d : Disk g) (r T : ℝ) (z : P) : Prop where
  source : z ∈ box r
  target : d.land T z ∈ box r
  smooth_land : ContDiffAt ℝ ∞ (d.land T) z
  smooth_lag : ContDiffAt ℝ ∞ (d.lag T) z
  hit : d.σ z = g.flow (d.lag T z) (d.σ (d.land T z))

theorem Panel.readable (h : Panel d r) {x : P} {T : ℝ}
    (hx : x ∈ box r)
    (hp : ContMDiffAt (IB).tangent 𝓘(ℝ,P) ∞ d.proj (g.flow T (d.σ x)).val)
    (hc : ContMDiffAt (IB).tangent 𝓘(ℝ) ∞ d.time (g.flow T (d.σ x)).val)
    (hy : d.land T x ∈ box r)
    (hw : g.flow (d.time (g.flow T (d.σ x)).val) (d.σ (d.land T x)) = g.flow T (d.σ x)) :
    Readable d r T x := by
  have hf := (h.good x hx).smooth.advance (a := fun _ => T) contDiffAt_const
  refine ⟨hx,hy,hf.project hp,(hf.project hc).sub contDiffAt_const,?_⟩
  unfold Disk.lag
  rw [sub_eq_neg_add, g.flow.map_add, hw, ← g.flow.map_add, neg_add_cancel, Flow.map_zero_apply]

/-- The target neighbourhood on which the ambient extensions really read an
arrival. This condition is open at each point of the smaller section. -/
structure Arrival (d : Disk g) (r : ℝ) (z : g.Sphere) : Prop where
  proj : ContMDiffAt (IB).tangent 𝓘(ℝ,P) ∞ d.proj z.val
  time : ContMDiffAt (IB).tangent 𝓘(ℝ) ∞ d.time z.val
  inside : d.proj z.val ∈ box r
  write : g.flow (d.time z.val) (d.σ (d.proj z.val)) = z

theorem Panel.near (h : Panel d r) {y : P} (hy : y ∈ box r) :
    ∀ᶠ z in 𝓝 (d.σ y), Arrival d r z := by
  have hG := h.good y hy
  have ht : ContinuousAt (Subtype.val : g.Sphere → TM) (d.σ y) :=
    continuous_subtypeVal.continuousAt
  have hp := hG.proj.self_of_nhds.continuousAt.comp ht
  have hh : d.proj (d.σ y).val ∈ box r := hG.zero.1.symm ▸ hy
  filter_upwards [ht.eventually hG.proj, ht.eventually hG.time,
    hp.eventually ((open_box r).eventually_mem hh), hG.write] with z a b c e
  exact ⟨a,b,c,e⟩

theorem Panel.transition (h : Panel d r) {x : P} {T : ℝ} (hx : x ∈ box r)
    (hy : ∀ᶠ z in 𝓝 (g.flow T (d.σ x)), Arrival d r z) :
    ∀ᶠ z in 𝓝 x, Readable d r T z := by
  have ht := ((h.good x hx).smooth.advance (a := fun _ => T) contDiffAt_const).cont
  filter_upwards [(open_box r).eventually_mem hx, ht.eventually hy] with z hz h'
  exact h.readable hz h'.proj h'.time h'.inside h'.write

theorem Panel.preserves_level (h : Panel d r) {z : P} {T : ℝ}
    (hz : Readable d r T z) : (d.land T z).2 = z.2 :=
  h.inv _ hz.target _ hz.source _ hz.hit.symm

theorem Panel.formula (h : Panel d r) {z : P} {T : ℝ}
    (hz : ∀ᶠ y in 𝓝 z, Readable d r T y) (w : P) :
    z.1*w.2 = fderiv ℝ (d.lag T) z w + (d.land T z).1*w.2 := by
  have H := hz.self_of_nhds
  have ha := h.good z H.source
  have hb := h.good (d.land T z) H.target
  have hf := contactOneForm_pullback g d.σ d.σ (d.land T) (d.lag T) z
    (ContMDiffAt.of_le hb.smooth (by norm_num))
    (H.smooth_land.of_le (by norm_num)) (H.smooth_lag.of_le (by norm_num))
    (hz.mono fun _ hw => hw.hit) w
  rw [ha.form, hb.form, second_deriv H.smooth_land
    (hz.mono fun _ hw => h.preserves_level hw) w] at hf
  exact hf

end Grassmannian.NoWidth
