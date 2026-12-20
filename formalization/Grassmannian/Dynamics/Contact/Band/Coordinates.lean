module

public import TauCeti.Topology.IsLocalHomeomorph.Basic
public import Grassmannian.Dynamics.Contact.Band.Basic
public import Mathlib.Topology.Covering.AddCircle

/-! Uniformity on a compact family of local charts. -/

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

section Tubes

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {s : Set X} {y : Y}

theorem compact_uniform (hs : IsCompact s) {p : X → Y → Prop}
    (hp : ∀ x ∈ s, ∀ᶠ a : X × Y in 𝓝 (x,y), p a.1 a.2) :
    ∀ᶠ z in 𝓝 y, ∀ x ∈ s, p x z := by
  let U := {a : X × Y | p a.1 a.2}
  have hh : s ×ˢ {y} ⊆ interior U := by
    rintro ⟨x,b⟩ ⟨hx,hb⟩
    change b = y at hb
    subst b
    exact mem_interior_iff_mem_nhds.mpr (hp x hx)
  obtain ⟨_,V,_,hv,ha,hb,h⟩ :=
    generalized_tube_lemma hs isCompact_singleton isOpen_interior hh
  filter_upwards [hv.mem_nhds (hb (mem_singleton y))] with z hz x hx
  exact interior_subset (h (show (x,z) ∈ _ from ⟨ha hx,hz⟩))

end Tubes

@[simp] theorem wrap_zero : wrap 0 = 0 := by simp [wrap]

theorem wrap_add (v w : Plane) : wrap (v+w) = wrap v + wrap w := rfl

theorem wrap_local : IsLocalHomeomorph wrap :=
  (AddCircle.isLocalHomeomorph_coe (1 : ℝ)).prodMap (AddCircle.isLocalHomeomorph_coe (1 : ℝ))

@[fun_prop] theorem wrap_cont : Continuous wrap := wrap_local.continuous

@[simp] theorem shift_zero (x : Phase) (i : ℝ) : shift x i 0 = (x,i) := by simp [shift]

theorem shift_local (x : Phase) (i : ℝ) : IsLocalHomeomorph (shift x i) :=
  ((Homeomorph.addLeft x).isLocalHomeomorph.comp wrap_local).prodMap
    (Homeomorph.addLeft i).isLocalHomeomorph

@[fun_prop] theorem shift_cont (x : Phase) (i : ℝ) : Continuous (shift x i) :=
  (shift_local x i).continuous

theorem shift_nhds (x : Phase) (i : ℝ) : map (shift x i) (𝓝 0) = 𝓝 (x,i) := by
  rw [(shift_local x i).map_nhds_eq, shift_zero]

theorem small_lift :
    ∃ b : Phase → Plane, Tendsto b (𝓝 0) (𝓝 0) ∧ ∀ᶠ x in 𝓝 0, wrap (b x) = x := by
  let h := wrap_local
  let b := h.localInverseAt 0
  have h0 : (0 : Phase) ∈ b.source := by
    simpa only [wrap_zero] using (h.apply_self_mem_localInverseAt_source (x := 0))
  have he : b 0 = 0 := by
    have := b.right_inv (show (0 : Plane) ∈ b.target from h.self_mem_localInverseAt_target)
    simpa only [b, h.localInverseAt_symm,wrap_zero] using this
  refine ⟨b,?_,?_⟩
  · simpa only [he] using (b.continuousAt h0).tendsto
  filter_upwards [b.open_source.mem_nhds h0] with x hx
  exact h.apply_localInverseAt_of_mem hx

namespace Band

variable {g : SmoothMetric B M} (b : Band g)

theorem cont {i : ℝ} (hi : |i| < b.r) (x : Phase) : ContinuousAt b.F (x,i) := by
  have hh : ContinuousAt (b.F ∘ shift x i) 0 :=
    tendsto_subtype_rng.mpr (b.chart i hi x).1.continuousAt.tendsto
  change map b.F (𝓝 (x,i)) ≤ _
  rw [← shift_nhds, map_map]
  simpa only [Function.comp_apply,shift_zero] using! hh.tendsto

theorem injective_near {i : ℝ} (hi : |i| < b.r) (x : Phase) :
    ∃ U ∈ 𝓝 (x,i), InjOn b.F U := by
  obtain ⟨_,a,_,hl,_⟩ := b.chart i hi x
  let V := {v : Space | a (b.F (shift x i v)).val = v}
  have hv : V ∈ 𝓝 0 := hl
  refine ⟨shift x i '' V, ?_, ?_⟩
  · rw [← shift_nhds]
    exact image_mem_map hv
  · rintro _ ⟨u,hu,rfl⟩ _ ⟨v,hv',rfl⟩ he
    have h : u = v := (show a (b.F (shift x i u)).val = u from hu).symm.trans
      ((congrArg (fun z : g.Sphere ↦ a z.val) he).trans hv')
    exact congrArg _ h

theorem near_lift {i : ℝ} (hi : |i| < b.r) (x : Phase) :
    ∃ L : g.Sphere → Phase × ℝ, Tendsto L (𝓝 (b.F (x,i))) (𝓝 (x,i)) ∧
      ∀ᶠ z in 𝓝 (b.F (x,i)), b.F (L z) = z := by
  obtain ⟨_,a,ha,hl,hr⟩ := b.chart i hi x
  simp only [Function.comp_apply,shift_zero] at ha hr
  have he := hl.self_of_nhds
  simp only [Function.comp_apply,shift_zero] at he
  refine ⟨fun z ↦ shift x i (a z.val),?_,hr⟩
  have ht : Tendsto (fun z : g.Sphere ↦ a z.val) (𝓝 (b.F (x,i))) (𝓝 0) := by
    simpa only [he] using! (ha.continuousAt.tendsto.comp
      (continuous_subtypeVal.tendsto (b.F (x,i))))
  simpa only [shift_zero] using! ((shift_cont x i).tendsto _).comp ht

end Band

end Grassmannian.NoWidth
