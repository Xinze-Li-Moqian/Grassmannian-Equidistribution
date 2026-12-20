module

public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.Strip.Panel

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

section
variable {V W : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- Local inverse on the unit sphere, with a smooth map on the ambient bundle. -/
def Coordinates (g : SmoothMetric B M) (f : V → g.Sphere) (x : V) : Prop :=
  SmoothAt g f x ∧ ∃ b : TM → V, ContMDiffAt (IB).tangent 𝓘(ℝ,V) ∞ b (f x).val ∧
    (∀ᶠ y in 𝓝 x, b (f y).val = y) ∧ (∀ᶠ z : g.Sphere in 𝓝 (f x), f (b z.val) = z)

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem Coordinates.change {f : V → g.Sphere} {h : W → V} {k : V → W} {x : W}
    (hf : Coordinates g f (h x)) (hh : ContDiffAt ℝ ∞ h x) (hk : ContDiffAt ℝ ∞ k (h x))
    (hk₁ : ∀ᶠ y in 𝓝 x, k (h y) = y) (hk₂ : ∀ᶠ z in 𝓝 (h x), h (k z) = z) :
    Coordinates g (f ∘ h) x := by
  obtain ⟨hs,b,hb,h₁,h₂⟩ := hf
  refine ⟨hs.reparam hh, k ∘ b, ?_, ?_, ?_⟩
  · apply ContMDiffAt.comp _ _ hb
    rw [h₁.self_of_nhds]
    exact hk.contMDiffAt
  · filter_upwards [hh.continuousAt.eventually h₁,hk₁] with y hy hy'
    simp only [Function.comp_apply,hy,hy']
  · have ht : Tendsto (fun z : g.Sphere => b z.val) (𝓝 (f (h x))) (𝓝 (h x)) := by
      have ht' := hb.continuousAt.tendsto.comp
        (continuous_subtypeVal.tendsto (f (h x)))
      rw [h₁.self_of_nhds] at ht'
      exact ht'
    filter_upwards [ht.eventually hk₂,h₂] with y hy hy'
    simp only [Function.comp_apply,hy,hy']

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem Coordinates.congr {f f' : V → g.Sphere} {x : V}
    (hf : Coordinates g f x) (he : f' =ᶠ[𝓝 x] f) : Coordinates g f' x := by
  obtain ⟨hs,b,hb,h₁,h₂⟩ := hf
  refine ⟨?_,b,?_,?_,?_⟩
  · apply ContMDiffAt.congr_of_eventuallyEq hs
    exact he.mono fun y hy => congrArg Subtype.val hy
  · rw [he.eq_of_nhds]; exact hb
  · filter_upwards [he,h₁] with y hy hy'
    rwa [hy]
  · rw [he.eq_of_nhds]
    have ht : Tendsto (fun z : g.Sphere => b z.val) (𝓝 (f x)) (𝓝 x) := by
      have ht' := hb.continuousAt.tendsto.comp (continuous_subtypeVal.tendsto (f x))
      rw [h₁.self_of_nhds] at ht'
      exact ht'
    filter_upwards [ht.eventually he,h₂] with y hy hy'
    exact hy.trans hy'

end

def Disk.full (d : Disk g) (x : ℝ × P) := g.flow x.1 (d.σ x.2)

/-- Move a local disk chart to any fixed time by the complete geodesic flow. -/
theorem Good.coordinates {d : Disk g} {z : P} (h : Good d z) (t : ℝ) :
    Coordinates g d.full (t,z) := by
  let _ : RiemannianBundle (fun x : M => TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let b : TM → TM := UnitTangent.sprayFlow IB M (-t)
  have hb (y : g.Sphere) : b y.val = (g.flow (-t) y).val := rfl
  have hc : g.flow (-t) (d.full (t,z)) = d.σ z := by
    simp only [Disk.full,← g.flow.map_add,neg_add_cancel,Flow.map_zero_apply]
  have h₁ : ContMDiffAt (IB).tangent (IB).tangent ∞ b (d.full (t,z)).val := by
    have hpair : ContMDiffAt (IB).tangent (𝓘(ℝ).prod (IB).tangent) ∞
        (fun y : TM => (-t,y)) (d.full (t,z)).val :=
      contMDiffAt_const.prodMk contMDiffAt_id
    exact (UnitTangent.smooth_sprayFlow (I := IB) (M := M) _).comp _ hpair
  refine ⟨(h.smooth.reparam (b := Prod.snd) (x := (t,z)) contDiffAt_snd).advance
    (a := Prod.fst) contDiffAt_fst, fun y => (t + d.time (b y),d.proj (b y)), ?_, ?_, ?_⟩
  · have h₂ : ContMDiffAt (IB).tangent 𝓘(ℝ) ∞ d.time (b (d.full (t,z)).val) := by
      rw [hb,hc]; exact h.time.self_of_nhds
    have h₃ : ContMDiffAt (IB).tangent 𝓘(ℝ,P) ∞ d.proj (b (d.full (t,z)).val) := by
      rw [hb,hc]; exact h.proj.self_of_nhds
    exact (contMDiffAt_const.add (h₂.comp _ h₁)).prodMk_space (h₃.comp _ h₁)
  · have ht : Tendsto (fun w : ℝ × P => (-t+w.1,w.2)) (𝓝 (t,z)) (𝓝 (0,z)) := by
      simpa using ((tendsto_const_nhds (x := -t)).add
        (continuous_fst.tendsto (t,z))).prodMk_nhds (continuous_snd.tendsto (t,z))
    filter_upwards [ht.eventually h.read] with w hw
    simp only [hb,Disk.full,← g.flow.map_add,hw.1,hw.2,add_neg_cancel_left,Prod.mk.eta]
  · have ht : Tendsto (g.flow (-t)) (𝓝 (d.full (t,z))) (𝓝 (d.σ z)) := by
      rw [← hc]
      exact (g.flow.continuous_toFun _).tendsto _
    filter_upwards [ht.eventually h.write] with y hy
    simp only [Disk.full,hb,g.flow.map_add,hy,← g.flow.map_add,add_neg_cancel,Flow.map_zero_apply]

end Grassmannian.NoWidth
