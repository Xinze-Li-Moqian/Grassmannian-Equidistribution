module

public import Grassmannian.Dynamics.Contact.Band.Basic
public import Grassmannian.Analysis.Calculus.StripCoordinates
public import Grassmannian.Dynamics.Contact.TransverseArea
public import Grassmannian.Dynamics.Contact.Pullback
public import Grassmannian.Geometry.Surface.JointAction
public import TauCeti.Geometry.Manifold.MFDeriv.Chart.Basic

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
local notation "E" => Space

/-! Smooth transverse sections with an ambient projection and clock. -/

section Smooth

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Smoothness of a family of unit vectors, measured in the ambient tangent bundle. -/
def SmoothAt (g : SmoothMetric B M) (f : V → g.Sphere) (x : V) : Prop :=
  ContMDiffAt 𝓘(ℝ,V) (IB).tangent ∞ (fun y => (f y).val) x

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem SmoothAt.cont {f : V → g.Sphere} {x : V} (h : SmoothAt g f x) :
    ContinuousAt f x :=
  (show Topology.IsInducing (Subtype.val : g.Sphere → TM) from ⟨rfl⟩).continuousAt_iff.mpr
    (ContMDiffAt.continuousAt h)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem SmoothAt.reparam {V' : Type*} [NormedAddCommGroup V'] [NormedSpace ℝ V']
    {f : V → g.Sphere} {b : V' → V} {x : V'}
    (hf : SmoothAt g f (b x)) (hb : ContDiffAt ℝ ∞ b x) :
    SmoothAt g (f ∘ b) x := by
  change ContMDiffAt 𝓘(ℝ,V') (IB).tangent ∞ ((fun z => (f z).val) ∘ b) x
  exact ContMDiffAt.comp x hf hb.contMDiffAt

theorem SmoothAt.advance {f : V → g.Sphere} {a : V → ℝ} {x : V}
    (h : SmoothAt g f x) (ha : ContDiffAt ℝ ∞ a x) :
    SmoothAt g (fun y => g.flow (a y) (f y)) x := by
  let _ : RiemannianBundle (fun x : M => TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hpair : ContMDiffAt 𝓘(ℝ,V) (𝓘(ℝ).prod (IB).tangent) ∞
      (fun y => (a y, (f y).val)) x := ha.contMDiffAt.prodMk h
  have hspray := UnitTangent.smooth_sprayFlow (I := IB) (M := M) (a x,(f x).val)
  change ContMDiffAt 𝓘(ℝ,V) (IB).tangent ∞
    ((fun z : ℝ × TM => UnitTangent.sprayFlow IB M z.1 z.2) ∘
      fun y => (a y, (f y).val)) x
  exact hspray.comp x hpair

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem SmoothAt.project {f : V → g.Sphere} {x : V} (h : SmoothAt g f x)
    {V' : Type*} [NormedAddCommGroup V'] [NormedSpace ℝ V']
    {b : TM → V'} (hb : ContMDiffAt (IB).tangent 𝓘(ℝ,V') ∞ b (f x).val) :
    ContDiffAt ℝ ∞ (fun y => b (f y).val) x :=
  contMDiffAt_iff_contDiffAt.mp (hb.comp x h)

end Smooth

/-- Local coordinates about the centre. The inverse functions have ambient
smooth extensions. All inverse identities are only asserted for unit vectors. -/
structure Disk (g : SmoothMetric B M) where
  σ : P → g.Sphere
  proj : TM → P
  time : TM → ℝ
  sl : ∀ᶠ z in 𝓝 (0:P), SmoothAt g σ z
  pj : ∀ᶠ z in 𝓝 (σ 0).val, ContMDiffAt (IB).tangent 𝓘(ℝ,P) ∞ proj z
  cl : ∀ᶠ z in 𝓝 (σ 0).val, ContMDiffAt (IB).tangent 𝓘(ℝ) ∞ time z
  read : ∀ᶠ w : ℝ × P in 𝓝 0,
    proj (g.flow w.1 (σ w.2)).val = w.2 ∧ time (g.flow w.1 (σ w.2)).val = w.1
  write : ∀ᶠ z in 𝓝 (σ 0), g.flow (time z.val) (σ (proj z.val)) = z

theorem Disk.zero (d : Disk g) :
    d.proj (d.σ 0).val = 0 ∧ d.time (d.σ 0).val = 0 := by
  simpa using d.read.self_of_nhds

theorem Disk.limit (d : Disk g) : Tendsto d.proj (𝓝 (d.σ 0).val) (𝓝 0) := by
  simpa only [d.zero.1] using d.pj.self_of_nhds.continuousAt.tendsto

def Seed.disk (s : Seed g) : Disk g where
  σ := s.e.slice
  proj := s.Fp
  time := s.Fc
  sl := s.sl
  pj := by rw [s.e.slice_zero]; exact s.pj
  cl := by rw [s.e.slice_zero]; exact s.cl
  read := by
    let e := s.e.toOpenPartialHomeomorph
    have hz : e.symm 0 = s.p := s.e.slice_zero
    have hs : Tendsto e.symm (𝓝 0) (𝓝 s.p) := by
      simpa only [hz] using (e.symm.continuousAt s.e.target_zero).tendsto
    filter_upwards [s.e.time, e.open_target.eventually_mem s.e.target_zero,
      hs.eventually s.pe, hs.eventually s.ce] with w hw ht hp hc
    have he : e.symm w = g.flow w.1 (s.e.slice w.2) := hw
    change s.e.project (e.symm w) = s.Fp (e.symm w).val at hp
    change s.e.clock (e.symm w) = s.Fc (e.symm w).val at hc
    rw [← he, ← hp, ← hc]
    exact ⟨congrArg Prod.snd (e.right_inv ht), congrArg Prod.fst (e.right_inv ht)⟩
  write := by
    rw [s.e.slice_zero]
    filter_upwards [s.pe, s.ce, s.e.flow_slice] with z hp hc he
    rw [← hp, ← hc]
    exact he

/-- Reparametrize the disk and change the origin of time on each flow line. -/
def Disk.change (d : Disk g) {f b : P → P} (h : LocalInverse f b)
    {a : P → ℝ} (ha : a 0 = 0) (hs : ∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ a z) : Disk g where
  σ z := g.flow (a z) (d.σ (b z))
  proj z := f (d.proj z)
  time z := d.time z - a (f (d.proj z))
  sl := by
    filter_upwards [hs, h.symm_smooth, h.symm.limit.eventually d.sl] with z haz hbz hσ
    exact (hσ.reparam hbz).advance haz
  pj := by
    rw [h.symm_zero, ha, Flow.map_zero_apply]
    filter_upwards [d.pj, d.limit.eventually h.smooth] with z he hf
    exact hf.contMDiffAt.comp z he
  cl := by
    rw [h.symm_zero, ha, Flow.map_zero_apply]
    filter_upwards [d.pj, d.cl, d.limit.eventually h.smooth,
      (h.limit.comp d.limit).eventually hs] with z hp hc hf hk
    exact hc.sub (hk.contMDiffAt.comp z (hf.contMDiffAt.comp z hp))
  read := by
    let ψ := fun w : ℝ × P => (w.1 + a w.2, b w.2)
    have ht : Tendsto ψ (𝓝 0) (𝓝 0) := by
      have hc : ContinuousAt ψ 0 :=
        (continuousAt_fst.add (hs.self_of_nhds.continuousAt.comp (f := (Prod.snd : ℝ × P → P)) continuousAt_snd)).prodMk_nhds
          (h.symm_smooth.self_of_nhds.continuousAt.comp (f := (Prod.snd : ℝ × P → P)) continuousAt_snd)
      have hz : ψ 0 = 0 := by ext <;> simp [ψ, ha, h.symm_zero]
      simpa only [hz] using hc.tendsto
    filter_upwards [ht.eventually d.read, continuousAt_snd.tendsto.eventually h.right]
      with w hw he
    change d.proj (g.flow (w.1 + a w.2) (d.σ (b w.2))).val = b w.2 ∧
      d.time (g.flow (w.1 + a w.2) (d.σ (b w.2))).val = w.1 + a w.2 at hw
    rw [← g.flow.map_add, hw.1, hw.2, he, add_sub_cancel_right]
    exact ⟨rfl, rfl⟩
  write := by
    rw [h.symm_zero, ha, Flow.map_zero_apply]
    have ht : Tendsto (fun z : g.Sphere => d.proj z.val) (𝓝 (d.σ 0)) (𝓝 0) :=
      d.limit.comp continuous_subtypeVal.continuousAt
    filter_upwards [ht.eventually h.left, d.write] with z he hw
    rw [he, ← g.flow.map_add, sub_add_cancel, hw]

theorem Disk.change_zero (d : Disk g) {f b : P → P} (h : LocalInverse f b)
    {a : P → ℝ} (ha : a 0 = 0) (hs : ∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ a z) :
    (d.change h ha hs).σ 0 = d.σ 0 := by
  change g.flow (a 0) (d.σ (b 0)) = d.σ 0
  rw [ha, h.symm_zero, Flow.map_zero_apply]

end Grassmannian.NoWidth
