-- Ported from formalization/GrassmannianEquidistribution/Topology/Covering/Loop.lean (last changed 7f9e95840, sha256 72a2e72b486151cbdb18d921a84d034d3f6bbf62f27918a10400ed3d0d5dc58d).
-- Declarations keep their original names; see campaign/migration.md.
module

public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Free loop classes on a regular cover

The lift may start on any sheet. We keep a representative deck element,
so powers are retained. Changing the lift conjugates that element.
-/

@[expose] public section

open Set Filter
open scoped Topology

namespace GrassmannianEquidistribution

variable {X Y G A : Type*} [TopologicalSpace X] [TopologicalSpace Y] [Group G]
  [MulAction G X] {q : X → Y} [TopologicalSpace A]

/-- A lift goes from some x to δx. On a universal cover this represents
the oriented free homotopy class indexed by the conjugacy class of δ. -/
def HasMonodromy (q : X → Y) (δ : G) (γ : unitInterval → Y) : Prop :=
  ∃ l : C(unitInterval, X), q ∘ l = γ ∧ l 1 = δ • l 0

namespace HasMonodromy

variable {δ ε : G} {γ : unitInterval → Y} (hq : IsQuotientCoveringMap q G)
include hq

theorem closed (h : HasMonodromy q δ γ) : γ 1 = γ 0 := by
  obtain ⟨l,rfl,hl⟩ := h
  simp only [Function.comp_apply,hl,hq.map_smul]

theorem conj (h : HasMonodromy q δ γ) (a : G) :
    HasMonodromy q (a * δ * a⁻¹) γ := by
  obtain ⟨l,rfl,hl⟩ := h
  have := hq.toContinuousConstSMul
  refine ⟨⟨fun t ↦ a • l t,l.continuous.const_smul a⟩,funext (fun _ ↦ hq.map_smul _),?_⟩
  change a • l 1 = (a * δ * a⁻¹) • a • l 0
  rw [hl,mul_smul,inv_smul_smul,mul_smul]

theorem conjugate (h : HasMonodromy q δ γ) (k : HasMonodromy q ε γ) :
    ∃ a : G, a * δ * a⁻¹ = ε := by
  obtain ⟨l,rfl,hl⟩ := h
  obtain ⟨l',he,hl'⟩ := k
  have := hq.toContinuousConstSMul
  have := hq.isCancelSMul
  obtain ⟨a,ha⟩ := hq.apply_eq_iff_mem_orbit.mp (congrFun he 0 : q (l' 0) = q (l 0))
  have hh : (fun t ↦ a • l t) = l' :=
    hq.isCoveringMap.eq_of_comp_eq (l.continuous.const_smul a) l'.continuous
      (funext fun t ↦ (hq.map_smul a).trans (congrFun he t).symm) 0 ha
  refine ⟨a,IsCancelSMul.right_cancel _ _ (l' 0) ?_⟩
  rw [← hl',← ha,mul_smul,inv_smul_smul,mul_smul,← hl]
  exact congrFun hh 1

theorem exists_of_loop (hγ : Continuous γ) (he : γ 1 = γ 0) :
    ∃ δ : G, HasMonodromy q δ γ := by
  obtain ⟨x,hx⟩ := hq.surjective (γ 0)
  let l := hq.isCoveringMap.liftPath ⟨γ,hγ⟩ x hx.symm
  have hl : q ∘ l = γ := hq.isCoveringMap.liftPath_lifts ..
  obtain ⟨δ,h⟩ := hq.apply_eq_iff_mem_orbit.mp
    ((congrFun hl 1).trans (he.trans (congrFun hl 0).symm) : q (l 1) = q (l 0))
  exact ⟨δ,l,hl,h.symm⟩

theorem eventually_of_continuous {f : unitInterval → A → Y}
    (hf : Continuous (Function.uncurry f)) {a : A}
    (h : HasMonodromy q δ (fun t ↦ f t a)) :
    ∀ᶠ b in 𝓝 a, f 1 b = f 0 b → HasMonodromy q δ (fun t ↦ f t b) := by
  obtain ⟨l,hl,he⟩ := h
  have := hq.toContinuousConstSMul
  obtain ⟨e,he₀,hq'⟩ := hq.isCoveringMap.isLocalHomeomorph (l 0)
  let U := {b | f 0 b ∈ e.target}
  have hU : IsOpen U := e.open_target.preimage
    (hf.comp (continuous_const.prodMk continuous_id) : Continuous (fun b ↦ f 0 b))
  have ha : a ∈ U := by
    change f 0 a ∈ e.target
    rw [← show q (l 0) = f 0 a from congrFun hl 0,hq']
    exact e.map_source he₀
  let a' : U := ⟨a,ha⟩
  let H : C(unitInterval × U, Y) := ⟨fun p ↦ f p.1 p.2.val,
    hf.comp (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))⟩
  let s : C(U, X) := ⟨fun b ↦ e.symm (f 0 b.val), e.continuousOn_symm.comp_continuous
    (hf.comp (continuous_const.prodMk continuous_subtypeVal)) (fun b ↦ b.property)⟩
  have hs : ∀ b : U, H (0,b) = q (s b) := fun b ↦ by
    rw [hq']; exact (e.right_inv b.property).symm
  let L := hq.isCoveringMap.liftHomotopy H s hs
  have hL (t) (b : U) : q (L (t,b)) = f t b.val :=
    congrFun (hq.isCoveringMap.liftHomotopy_lifts H s hs) (t,b)
  have heq : (fun t ↦ L (t,a')) = l := by
    refine hq.isCoveringMap.eq_of_comp_eq
      (L.continuous.comp (continuous_id.prodMk continuous_const)) l.continuous
      ((funext fun t ↦ hL t a').trans hl.symm) 0 ?_
    rw [show L (0,a') = s a' from hq.isCoveringMap.liftHomotopy_zero H s hs a']
    change e.symm (f 0 a) = l 0
    rw [← show q (l 0) = f 0 a from congrFun hl 0,hq',e.left_inv he₀]
  obtain ⟨W,hWo,hWm,hi⟩ := hq.isCoveringMap.isLocalHomeomorph.isLocallyInjective (l 1)
  have ht (t) : Tendsto (fun b ↦ L (t,b)) (𝓝 a') (𝓝 (l t)) := by
    rw [← congrFun heq t]
    exact (L.continuous.comp (continuous_const.prodMk continuous_id)).tendsto _
  have ht' := (ht 0).const_smul δ
  rw [← he] at ht'
  have hh : ∀ᶠ b in 𝓝 a', f 1 b.val = f 0 b.val → HasMonodromy q δ (fun t ↦ f t b.val) := by
    filter_upwards [(ht 1).eventually (hWo.eventually_mem hWm),
      ht'.eventually (hWo.eventually_mem hWm)] with b hb hb' hcl
    refine ⟨⟨fun t ↦ L (t,b), L.continuous.comp (continuous_id.prodMk continuous_const)⟩,
      funext fun t ↦ hL t b, hi hb hb' ?_⟩
    change q (L (1,b)) = q (δ • L (0,b))
    rw [hq.map_smul,hL,hL,hcl]
  exact (hU.isOpenEmbedding_subtypeVal.map_nhds_eq a') ▸
    (show ∀ᶠ b in map (Subtype.val : U → A) (𝓝 a'),
      f 1 b = f 0 b → HasMonodromy q δ (fun t ↦ f t b) from hh)

theorem locally_constant {f : unitInterval → A → Y} (hf : Continuous (Function.uncurry f))
    {a : A} (he : f 1 a = f 0 a) :
    ∀ᶠ b in 𝓝 a, f 1 b = f 0 b → ∀ d : G,
      HasMonodromy q d (fun t ↦ f t b) ↔ HasMonodromy q d (fun t ↦ f t a) := by
  obtain ⟨d,hd⟩ := exists_of_loop hq (γ := fun t ↦ f t a)
    (hf.comp (continuous_id.prodMk continuous_const)) he
  filter_upwards [eventually_of_continuous hq hf hd] with b hb hcl ε
  refine ⟨fun k ↦ ?_,fun k ↦ ?_⟩
  · obtain ⟨u,rfl⟩ := conjugate hq (hb hcl) k
    exact conj hq hd u
  · obtain ⟨u,rfl⟩ := conjugate hq hd k
    exact conj hq (hb hcl) u

/-- The class is closed even in a family that includes non-closed paths. -/
theorem isClosed [T2Space Y] {f : unitInterval → A → Y}
    (hf : Continuous (Function.uncurry f)) (d : G) :
    IsClosed {a | HasMonodromy q d (fun t ↦ f t a)} := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro a ha
  have h (t : unitInterval) : Continuous (f t) :=
    hf.comp (continuous_const.prodMk continuous_id)
  by_cases he : f 1 a = f 0 a
  · filter_upwards [locally_constant hq hf he] with b hb
    exact fun k ↦ ha ((hb (closed hq k) d).mp k)
  · filter_upwards [(isClosed_eq (h 1) (h 0)).isOpen_compl.mem_nhds he] with b hb
    exact fun k ↦ hb (closed hq k)

theorem ne_const {a : Y} (hδ : δ ≠ 1) :
    ¬ HasMonodromy q δ (fun _ ↦ a) := by
  obtain ⟨x,hx⟩ := hq.surjective a
  have hu : HasMonodromy q (1 : G) (fun _ ↦ a) :=
    ⟨.const _ x,funext fun _ ↦ hx,(one_smul _ _).symm⟩
  intro h
  obtain ⟨u,e⟩ := conjugate hq hu h
  exact hδ (by simpa using e.symm)

end HasMonodromy
end GrassmannianEquidistribution
