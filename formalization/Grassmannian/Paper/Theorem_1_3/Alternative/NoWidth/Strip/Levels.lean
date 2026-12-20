module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Section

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

/-- The first integral need only be defined on the local disk. -/
structure Valid (d : Disk g) (H : P → ℝ) : Prop where
  free : ∀ᶠ x in 𝓝 (0:P), ∀ t : ℝ, g.flow t (d.σ x) = d.σ x → t = 0
  invariant : ∀ᶠ xy in 𝓝 ((0,0) : P × P),
    ∀ t : ℝ, g.flow t (d.σ xy.1) = d.σ xy.2 → H xy.1 = H xy.2

theorem Valid.change {d : Disk g} {H : P → ℝ} (hd : Valid d H)
    {f b : P → P} (h : LocalInverse f b) {a : P → ℝ} (ha : a 0 = 0)
    (hs : ∀ᶠ z in 𝓝 (0:P), ContDiffAt ℝ ∞ a z)
    {K : P → ℝ} (hk : ∀ᶠ z in 𝓝 (0:P), H (b z) = K z) :
    Valid (d.change h ha hs) K := by
  constructor
  · filter_upwards [h.symm.limit.eventually hd.free] with x hx
    intro t ht
    apply hx t
    change g.flow t (g.flow (a x) (d.σ (b x))) = g.flow (a x) (d.σ (b x)) at ht
    have he := congrArg (fun z => g.flow (-a x) z) ht
    rw [← g.flow.map_add, ← g.flow.map_add, ← g.flow.map_add,
      show -a x + t + a x = t by ring, neg_add_cancel, Flow.map_zero_apply] at he
    exact he
  · have hl : Tendsto (fun z : P × P => (b z.1,b z.2)) (𝓝 (0,0)) (𝓝 (0,0)) :=
      (h.symm.limit.comp (continuousAt_fst (p := ((0:P),(0:P)))).tendsto).prodMk_nhds
        (h.symm.limit.comp (continuousAt_snd (p := ((0:P),(0:P)))).tendsto)
    filter_upwards [hl.eventually hd.invariant, continuousAt_fst.tendsto.eventually hk,
      continuousAt_snd.tendsto.eventually hk] with z hz hx hy
    intro t ht
    change g.flow t (g.flow (a z.1) (d.σ (b z.1))) =
      g.flow (a z.2) (d.σ (b z.2)) at ht
    rw [← hx, ← hy]
    apply hz (-a z.2 + (t + a z.1))
    rw [g.flow.map_add, g.flow.map_add, ht, ← g.flow.map_add, neg_add_cancel,
      Flow.map_zero_apply]

theorem initial_valid (s : Seed g) : Valid s.disk s.h :=
  ⟨s.free, s.invariant⟩

theorem fixed :
    LocalInverse (id : P → P) id :=
  ⟨rfl,rfl,.of_forall (fun _ => contDiffAt_id),.of_forall (fun _ => contDiffAt_id),
    .of_forall (fun _ => rfl),.of_forall (fun _ => rfl)⟩

def Disk.rechart (d : Disk g) {f b : P → P} (h : LocalInverse f b) : Disk g :=
  d.change h (a := fun _ => (0:ℝ)) rfl (.of_forall fun _ => contDiffAt_const)

theorem Disk.rechart_eq (d : Disk g) {f b : P → P} (h : LocalInverse f b) (z : P) :
    (d.rechart h).σ z = d.σ (b z) :=
  Flow.map_zero_apply g.flow _

theorem Disk.rechart_zero (d : Disk g) {f b : P → P} (h : LocalInverse f b) :
    (d.rechart h).σ 0 = d.σ 0 := by rw [rechart_eq,h.symm_zero]

theorem Disk.area_ne [Fact (finrank ℝ B = 2)] (d : Disk g) :
    contactArea g d.σ 0 ≠ 0 := by
  obtain ⟨φ,hφ,hφs,ha⟩ := normal_patch g (d.σ 0)
  let f := fun z : P => d.proj (φ z).val
  let t := fun z : P => d.time (φ z).val
  have f0 : f 0 = 0 := by rw [show f 0 = d.proj (φ 0).val from rfl, hφ, d.zero.1]
  have hφt : Tendsto φ (𝓝 0) (𝓝 (d.σ 0)) := by
    simpa only [hφ] using
      ((show Topology.IsInducing (Subtype.val : g.Sphere → TM) from ⟨rfl⟩).continuousAt_iff.mpr
        hφs.continuousAt).tendsto
  have hf : ContDiffAt ℝ 2 f 0 := contMDiffAt_iff_contDiffAt.mp
    ((d.pj.self_of_nhds.of_le (by norm_num : (2:WithTop ℕ∞) ≤ ∞)).comp_of_eq hφs
      (congrArg Subtype.val hφ))
  have ht : ContDiffAt ℝ 2 t 0 := contMDiffAt_iff_contDiffAt.mp
    ((d.cl.self_of_nhds.of_le (by norm_num : (2:WithTop ℕ∞) ≤ ∞)).comp_of_eq hφs
      (congrArg Subtype.val hφ))
  have hs : ContMDiffAt 𝓘(ℝ,P) (IB).tangent 2 (fun y => (d.σ y).val) (f 0) := by
    rw [f0]
    exact ContMDiffAt.of_le d.sl.self_of_nhds (by norm_num)
  have hpb := contactArea_pullback g d.σ φ f t 0 hs hf ht
    ((hφt.eventually d.write).mono fun _ h => h.symm)
  intro hz
  rw [ha, f0, hz, mul_zero] at hpb
  norm_num at hpb

end Grassmannian.NoWidth
