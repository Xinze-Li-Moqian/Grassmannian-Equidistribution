module

public import Mathlib.Dynamics.Flow
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
public import Mathlib.MeasureTheory.Constructions.BorelSpace.Order
public import Mathlib.MeasureTheory.Measure.Haar.Unique
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
public import Mathlib.MeasureTheory.Measure.Prod
public import Mathlib.Topology.Covering.Basic
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.Compact

/-! # Lifted flow measures and transverse time coordinates

A covering map gives local measure lifts on injective sheets. A measurable
choice of time origin turns invariant lifted flow into translation on a real
coordinate, where Haar uniqueness gives the product with Lebesgue measure.
-/

@[expose] public noncomputable section

open ContinuousMap MeasureTheory Set
open scoped ENNReal

namespace Grassmannian.Surfaces.Internal.CoveringFlow

section

variable {A : Type*} [TopologicalSpace A] [MeasurableSpace A] [OpensMeasurableSpace A]

private theorem measurable_inf_of_continuous {J : Type*} [Nonempty J] (f : A → J → ℝ)
    (hf : ∀ j, Continuous (fun a => f a j)) (h₀ : ∀ a j, 0 ≤ f a j) :
    Measurable (fun a => ⨅ j, f a j) := by
  apply measurable_of_Iio
  intro r
  have hset : (fun a => ⨅ j, f a j) ⁻¹' Iio r = ⋃ j : J, {a | f a j < r} := by
    ext a
    have hb : BddBelow (range (f a)) := ⟨0, forall_mem_range.mpr (h₀ a)⟩
    rw [mem_preimage, mem_Iio, ciInf_lt_iff hb, mem_iUnion]
    rfl
  rw [hset]
  exact (isOpen_iUnion fun j => isOpen_lt (hf j) continuous_const).measurableSet

private theorem minimum_on_closed (f : ℝ → ℝ) (hf : Continuous f)
    (hcompact : ∀ q : ℝ, IsCompact {t | f t ≤ f q})
    {K : Set ℝ} (hK : IsClosed K) (q : ℝ) (hq : q ∈ K) :
    ∃ t ∈ K, ∀ s ∈ K, f t ≤ f s := by
  let S := K ∩ {t | f t ≤ f q}
  have hS : IsCompact S := (hcompact q).inter_left hK
  have hqS : q ∈ S := ⟨hq, le_refl (f q)⟩
  obtain ⟨t, ht, hmin⟩ := hS.exists_isMinOn ⟨q, hqS⟩ hf.continuousOn
  refine ⟨t, ht.1, fun s hs => ?_⟩
  by_cases h : f s ≤ f q
  · exact hmin ⟨hs, h⟩
  · exact (hmin hqS).trans (le_of_not_ge h)

private theorem first_minimum (f : ℝ → ℝ) (hf : Continuous f)
    (hcompact : ∀ q : ℝ, IsCompact {t | f t ≤ f q}) :
    ∃ t : ℝ, (∀ s : ℝ, f t ≤ f s) ∧ (∀ s : ℝ, f s = f t → t ≤ s) := by
  obtain ⟨r, _, hr⟩ := minimum_on_closed f hf hcompact isClosed_univ 0 (mem_univ 0)
  have hK : IsCompact {t | f t = f r} := by
    convert hcompact r using 1
    ext t
    exact ⟨fun h => h.le, fun h => h.antisymm (hr t trivial)⟩
  obtain ⟨t, htr, ht⟩ := hK.exists_isLeast ⟨r, rfl⟩
  change f t = f r at htr
  refine ⟨t, fun s => htr ▸ ?_, fun s hs => ht ?_⟩
  · exact hr s trivial
  · exact hs.trans htr

/-- The first minimizing time of a continuous family of escaping paths is Borel.
The infima of the path radius over all times and over a closed past half-line
are upper semicontinuous in the initial parameter. -/
theorem measurable_first_minimum
    (f : A → ℝ → ℝ) (hf : ∀ a, Continuous (f a))
    (hc : ∀ t : ℝ, Continuous (fun a => f a t)) (h₀ : ∀ a t, 0 ≤ f a t)
    (hsub : ∀ a q, IsCompact {t | f a t ≤ f a q}) :
    ∃ center : A → ℝ, Measurable center ∧
      (∀ a t, f a (center a) ≤ f a t) ∧
      ∀ a t, f a t = f a (center a) → center a ≤ t := by
  choose center hmin hfirst using fun a => first_minimum (f a) (hf a) (hsub a)
  refine ⟨center, ?_, hmin, hfirst⟩
  apply measurable_of_Iic
  intro q
  let global (a : A) := ⨅ t : ℝ, f a t
  let before (a : A) := ⨅ t : Iic q, f a t.val
  have hglobal : Measurable global := measurable_inf_of_continuous f hc h₀
  let _ : Nonempty (Iic q) := ⟨⟨q, le_refl q⟩⟩
  have hbefore : Measurable before :=
    measurable_inf_of_continuous (fun a (t : Iic q) => f a t.val) (fun t => hc t.val)
      (fun a t => h₀ a t.val)
  have hset : center ⁻¹' Iic q = {a | global a = before a} := by
    ext a
    have hg : global a = f a (center a) := by
      exact le_antisymm (ciInf_le ⟨0, forall_mem_range.mpr (h₀ a)⟩ (center a))
        (le_ciInf (hmin a))
    obtain ⟨t, ht, hminBefore⟩ := minimum_on_closed (f a) (hf a) (hsub a) isClosed_Iic q (le_refl q)
    have hbdd : BddBelow (range fun t : Iic q => f a t.val) :=
      ⟨0, forall_mem_range.mpr (fun t => h₀ a t.val)⟩
    have hb : before a = f a t :=
      le_antisymm (ciInf_le hbdd ⟨t, ht⟩) (le_ciInf (fun s => hminBefore s.val s.property))
    change center a ≤ q ↔ global a = before a
    rw [hg, hb]
    exact ⟨fun h => (hmin a t).antisymm (hminBefore (center a) h),
      fun h => (hfirst a t h.symm).trans ht⟩
  rw [hset]
  exact measurableSet_eq_fun hglobal hbefore

end

section

open scoped unitInterval

/-- Lift a jointly continuous family of real paths starting at prescribed
continuous points of a covering space. -/
private theorem liftRealPathFamily {A X Y : Type*} [TopologicalSpace A]
    [TopologicalSpace X] [TopologicalSpace Y]
    (p : C(Y, X)) (hp : IsCoveringMap p) (F : C(ℝ × A, X)) (f : C(A, Y))
    (h₀ : ∀ a : A, F (0, a) = p (f a)) :
    ∃ L : C(ℝ × A, Y), (∀ a : A, L (0, a) = f a) ∧
      ∀ (t : ℝ) (a : A), p (L (t, a)) = F (t, a) := by
  let H : C(I × (ℝ × A), X) :=
    ⟨fun q ↦ F ((q.1 : ℝ) * q.2.1, q.2.2), by fun_prop⟩
  let f₀ : C(ℝ × A, Y) := f.comp .snd
  have hH : ∀ q : ℝ × A, H (0, q) = p (f₀ q) := by
    intro q
    simpa [H, f₀] using h₀ q.2
  let lift := hp.liftHomotopy H f₀ hH
  let finish := (ContinuousMap.const (ℝ × A) (1 : I)).prodMk (ContinuousMap.id _)
  let L : C(ℝ × A, Y) := lift.comp finish
  have hproj (s : I) (t : ℝ) (a : A) : p (lift (s, t, a)) = F ((s : ℝ) * t, a) :=
    congr_fun (hp.liftHomotopy_lifts H f₀ hH) (s, t, a)
  refine ⟨L, ?_, ?_⟩
  · intro a
    have hcomp : p ∘ (fun _ : I ↦ f a) = p ∘ (fun s : I ↦ lift (s, 0, a)) := by
      funext s
      simpa [h₀] using (hproj s 0 a).symm
    have ha : (fun _ : I ↦ f a) = fun s : I ↦ lift (s, 0, a) :=
      hp.eq_of_comp_eq continuous_const (by fun_prop) hcomp 0
        (hp.liftHomotopy_zero H f₀ hH (0, a)).symm
    exact (congr_fun ha 1).symm
  · intro t a
    simpa [L, finish, lift] using hproj 1 t a

/-- The pullback of a phase bundle along its base covering map. -/
abbrev Phase {X Y V : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace V] (p : C(X,Y)) (b : C(V,Y)) :=
  {z : X × V // p z.1 = b z.2}

/-- The flow on a pulled-back phase bundle is obtained by continuous covering
homotopy lifting. The additivity law follows by uniqueness of path lifts. -/
theorem existsLiftedFlow
    {X Y V : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace V]
    (p : C(X,Y)) (hp : IsCoveringMap p) (b : C(V,Y)) (φ : Flow ℝ V) :
    ∃ Φ : Flow ℝ (Phase p b),
      ∀ (t : ℝ) (z : Phase p b), (Φ t z).val.2 = φ t z.val.2 := by
  let F : C(ℝ × Phase p b, Y) :=
    ⟨fun z => b (φ z.1 z.2.val.2), b.continuous.comp
      (φ.continuous continuous_fst
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd)))⟩
  let x₀ : C(Phase p b, X) := ⟨fun x => x.val.1, continuous_fst.comp continuous_subtypeVal⟩
  have hf (z : Phase p b) : F (0, z) = p (x₀ z) := by
    change b (φ 0 z.val.2) = p z.val.1
    rw [φ.map_zero_apply]
    exact z.property.symm
  obtain ⟨L, h0, hL⟩ := liftRealPathFamily p hp F x₀ hf
  let Φ (t : ℝ) (z : Phase p b) : Phase p b :=
    ⟨(L (t, z), φ t z.val.2), hL t z⟩
  have Φzero (z : Phase p b) : Φ 0 z = z := by
    apply Subtype.ext
    exact Prod.ext (h0 z) (φ.map_zero_apply z.val.2)
  have Φadd (s t : ℝ) (z : Phase p b) : Φ (s + t) z = Φ s (Φ t z) := by
    apply Subtype.ext
    refine Prod.ext ?_ (φ.map_add s t z.val.2)
    change L (s + t, z) = L (s, Φ t z)
    have hc₁ : Continuous (fun a : ℝ => L (a + t, z)) :=
      L.continuous.comp ((continuous_id.add continuous_const).prodMk continuous_const)
    have hc₂ : Continuous (fun a : ℝ => L (a, Φ t z)) :=
      L.continuous.comp (continuous_id.prodMk continuous_const)
    have hp_eq : p ∘ (fun a : ℝ => L (a + t, z)) = p ∘ (fun a : ℝ => L (a, Φ t z)) := by
      funext a
      change p (L (a + t, z)) = p (L (a, Φ t z))
      rw [hL, hL]
      exact congrArg b (φ.map_add a t z.val.2)
    have hx : L (0 + t, z) = L (0, Φ t z) := by
      rw [zero_add, h0]
      rfl
    exact congrFun (hp.eq_of_comp_eq hc₁ hc₂ hp_eq 0 hx) s
  have hΦ : Continuous (fun z : ℝ × Phase p b => Φ z.1 z.2) := by
    apply Continuous.subtype_mk
    exact L.continuous.prodMk
      (φ.continuous continuous_fst
        (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd)))
  exact ⟨⟨Φ, hΦ, Φadd, Φzero⟩, fun _ _ => rfl⟩

end

section

variable {X Y V : Type*}
  [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace V]
  [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace V]
  [BorelSpace X] [BorelSpace Y] [BorelSpace V] [Nonempty X]

private def sheetEquiv (p : C(X, Y)) (hp : IsOpenMap p)
    (W : Set X) (hW : IsOpen W) (hi : InjOn p W) : OpenPartialHomeomorph X Y :=
  let _ : Nonempty Y := ⟨p (Classical.choice ‹Nonempty X›)⟩
  OpenPartialHomeomorph.ofContinuousOpen (hi.toPartialEquiv p W)
    p.continuous.continuousOn hp hW

omit [MeasurableSpace X] [MeasurableSpace Y] [BorelSpace X] [BorelSpace Y] in
private theorem sheet_target (p : C(X, Y)) (hp : IsOpenMap p)
    (W : Set X) (hW : IsOpen W) (hi : InjOn p W) :
    (sheetEquiv p hp W hW hi).target = p '' W := rfl

private def liftOnSheet (e : OpenPartialHomeomorph X Y) (b : C(V, Y)) (v : V) : X × V := by
  classical
  exact (if b v ∈ e.target then e.symm (b v) else Classical.choice ‹Nonempty X›, v)

private theorem measurable_liftOnSheet (e : OpenPartialHomeomorph X Y) (b : C(V, Y)) :
    Measurable (liftOnSheet e b) := by
  classical
  refine Measurable.prodMk ?_ measurable_id
  let F : (b ⁻¹' e.target) → X := fun v => e.symm (b v)
  let proj : (b ⁻¹' e.target) → Y := fun v => b v
  have hproj : Continuous proj := b.continuous.comp continuous_subtypeVal
  have hF : Continuous F :=
    e.continuousOn_symm.comp_continuous hproj fun v => v.property
  have h := Measurable.dite (f := F) (g := fun _ => Classical.choice ‹Nonempty X›)
    hF.measurable measurable_const
    (e.open_target.measurableSet.preimage b.continuous.measurable)
  simpa only [F, dite_eq_ite, Set.mem_preimage] using h

omit [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace V]
  [BorelSpace X] [BorelSpace Y] [BorelSpace V] in
private theorem liftOnSheet_maps (e : OpenPartialHomeomorph X Y) (b : C(V, Y))
    (v : V) (hv : b v ∈ e.target) :
    (liftOnSheet e b v).1 ∈ e.source ∧ e (liftOnSheet e b v).1 = b v ∧
      (liftOnSheet e b v).2 = v := by
  classical
  simpa only [liftOnSheet, ite_eq_left hv] using
    And.intro (e.map_target hv) (And.intro (e.right_inv hv) (rfl : v = v))

omit [MeasurableSpace X] [MeasurableSpace Y] [MeasurableSpace V]
  [BorelSpace X] [BorelSpace Y] [BorelSpace V] in
private theorem sheet_image_eq (e : OpenPartialHomeomorph X Y) (b : C(V,Y))
    {S : Set (X × V)} (hs : ∀ z ∈ S, z.1 ∈ e.source ∧ e z.1 = b z.2) :
    Prod.snd '' S = (liftOnSheet e b) ⁻¹' S ∩ (b ⁻¹' e.target) := by
  classical
  ext v
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨hz₁, hz₂⟩ := hs z hz
    have hv : b z.2 ∈ e.target := hz₂ ▸ e.map_source hz₁
    refine ⟨?_, hv⟩
    change (liftOnSheet e b z.2) ∈ S
    rw [liftOnSheet, ite_eq_left hv, ← hz₂, e.left_inv hz₁]
    exact hz
  · rintro ⟨hv, _⟩
    exact ⟨liftOnSheet e b v, hv, rfl⟩

private def sheetMeasure (ν : Measure V) (e : OpenPartialHomeomorph X Y)
    (b : C(V, Y)) : Measure (X × V) :=
  (ν.restrict (b ⁻¹' e.target)).map (liftOnSheet e b)

private theorem sheetMeasure_apply (ν : Measure V) (e : OpenPartialHomeomorph X Y)
    (b : C(V, Y)) {S : Set (X × V)} (hm : MeasurableSet S)
    (hs : ∀ z ∈ S, z.1 ∈ e.source ∧ e z.1 = b z.2) :
    sheetMeasure ν e b S = ν (Prod.snd '' S) := by
  rw [sheetMeasure, Measure.map_apply (measurable_liftOnSheet e b) hm,
    Measure.restrict_apply ((measurable_liftOnSheet e b) hm), sheet_image_eq e b hs]

private theorem sheetMeasure_ae (ν : Measure V) (e : OpenPartialHomeomorph X Y)
    (b : C(V, Y)) [T2Space Y] [SecondCountableTopology X] :
    ∀ᵐ z ∂(sheetMeasure ν e b), z.1 ∈ e.source ∧ e z.1 = b z.2 := by
  have he : MeasurableSet {z : X × V | z.1 ∈ e.source ∧ e z.1 = b z.2} := by
    let f : X × V → Y := fun z => e z.1
    let j : X × V → Y := fun z => b z.2
    have hc : ContinuousOn f (Prod.fst ⁻¹' e.source) :=
      e.continuousOn.comp continuous_fst.continuousOn (mapsTo_preimage _ _)
    have hj : Continuous j := b.continuous.comp continuous_snd
    have ho : IsOpen ((Prod.fst : X × V → X) ⁻¹' e.source) := e.open_source.preimage continuous_fst
    let S : Set (X × V) := Prod.fst ⁻¹' e.source
    have hfv : Continuous (fun z : S => f z.val) := hc.domRestrict
    have hjv : Continuous (fun z : S => j z.val) :=
      hj.comp (continuous_subtypeVal : Continuous (Subtype.val : S → X × V))
    have heq : IsClosed {z : S | f z = j z} := isClosed_eq hfv hjv
    have hm := heq.measurableSet
    have hb := (MeasurableEmbedding.subtypeVal ho.measurableSet).measurableSet_image.mpr hm
    have hset : Subtype.val '' {z : (Prod.fst ⁻¹' e.source) | f z = j z} =
        {z : X × V | z.1 ∈ e.source ∧ e z.1 = b z.2} := by
      ext z
      simp only [f, j, mem_image, mem_ofPred_eq, Subtype.exists, mem_preimage]
      constructor
      · rintro ⟨y, hy, h, hEq⟩
        subst y
        exact ⟨hy,h⟩
      · rintro ⟨hy,h⟩
        exact ⟨z,hy,h,rfl⟩
    rwa [← hset]
  rw [sheetMeasure, ae_map_iff (measurable_liftOnSheet e b).aemeasurable he,
    ae_restrict_iff' (e.open_target.measurableSet.preimage b.continuous.measurable)]
  refine Filter.Eventually.of_forall fun v hv => ?_
  obtain ⟨hsource, heq, hsnd⟩ := liftOnSheet_maps e b v hv
  exact ⟨hsource, hsnd.symm ▸ heq⟩

private theorem restrict_eq_sheetMeasure
    (μ : Measure (X × V)) (ν : Measure V) (b : C(V, Y)) (e : OpenPartialHomeomorph X Y)
    (ha : ∀ᵐ z ∂μ.restrict (e.source ×ˢ univ), e z.1 = b z.2)
    (hmap : (μ.restrict (e.source ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' e.target)) :
    μ.restrict (e.source ×ˢ univ) = sheetMeasure ν e b := by
  have hsupport : ∀ᵐ z ∂μ.restrict (e.source ×ˢ univ), z.1 ∈ e.source := by
    have h := ae_restrict_mem (μ := μ) (e.open_source.measurableSet.prod MeasurableSet.univ)
    exact h.mono fun z hz => hz.1
  have hS : (liftOnSheet e b) ∘ Prod.snd =ᵐ[μ.restrict (e.source ×ˢ univ)] id := by
    filter_upwards [ha, hsupport] with z hline hz
    have hv : b z.2 ∈ e.target := hline ▸ e.map_source hz
    classical
    simp only [Function.comp_apply, liftOnSheet, id_eq]
    rw [ite_eq_left hv, ← hline, e.left_inv hz]

  rw [sheetMeasure, ← hmap, Measure.map_map (measurable_liftOnSheet e b) measurable_snd,
    Measure.map_congr hS, Measure.map_id]

omit [MeasurableSpace X] [MeasurableSpace Y] [BorelSpace X] [BorelSpace Y] in
private theorem local_injective_cover [SecondCountableTopology X] (p : C(X, Y))
    (hp : IsCoveringMap p) :
    ∃ W : ℕ → Set X, (∀ n, IsOpen (W n)) ∧ (∀ n, InjOn p (W n)) ∧ (⋃ n, W n) = univ := by
  choose U hopen hmem hinj using hp.isLocalHomeomorph.isLocallyInjective
  obtain ⟨s, hs, hcover⟩ :=
    TopologicalSpace.countable_cover_nhds (fun x => (hopen x).mem_nhds (hmem x))
  have hne : s.Nonempty := by
    have hx : Classical.choice ‹Nonempty X› ∈ ⋃ x ∈ s, U x := by rw [hcover]; trivial
    obtain ⟨x, hx, _⟩ := mem_iUnion₂.mp hx
    exact ⟨x, hx⟩
  obtain ⟨f, hf⟩ := hs.exists_surjective hne
  refine ⟨fun n => U (f n).val, fun n => hopen _, fun n => hinj _, ?_⟩
  rw [← hcover]
  ext x
  constructor
  · intro hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_iUnion₂.mpr ⟨(f n).val, (f n).property, hn⟩
  · intro hx
    obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hx
    obtain ⟨n, hn⟩ := hf ⟨y, hy⟩
    exact mem_iUnion.mpr ⟨n, hn.symm ▸ hxy⟩

/-- A measure supported on the pullback with the prescribed projection
on each injective sheet. -/
def SheetLift (p : C(X,Y)) (b : C(V,Y)) (ν : Measure V) (μ : Measure (X × V)) : Prop :=
  (∀ᵐ z ∂μ, p z.1 = b z.2) ∧
    ∀ W, IsOpen W → InjOn p W →
      (μ.restrict (W ×ˢ univ)).map Prod.snd = ν.restrict (b ⁻¹' (p '' W))

omit [MeasurableSpace Y] [BorelSpace Y] [Nonempty X] in
/-- The incidence relation between a lifted base point and a downstairs phase vector is Borel. -/
theorem measurable_incidence (p : C(X,Y)) (b : C(V,Y)) [T2Space Y]
    [SecondCountableTopology X] :
    MeasurableSet {z : X × V | p z.1 = b z.2} :=
  (isClosed_eq (p.continuous.comp continuous_fst) (b.continuous.comp continuous_snd)).measurableSet

/-- Sum the local lifts on the disjoint pieces of a countable sheet cover. On a
subset projecting injectively, its lifted mass is the mass of its projection. -/
private theorem liftedMeasureOnSubset [T2Space Y] [SecondCountableTopology X]
    (p : C(X,Y)) (hp : IsCoveringMap p) (b : C(V,Y)) (ν : Measure V) :
    ∃ μ : Measure (X × V), (∀ᵐ z ∂μ, p z.1 = b z.2) ∧
      ∀ S : Set (X × V), MeasurableSet S →
        (∀ z ∈ S, p z.1 = b z.2) → InjOn Prod.snd S → μ S = ν (Prod.snd '' S) := by
  obtain ⟨W, hW, hW_inj, hcov⟩ := local_injective_cover p hp
  let P (n : ℕ) := disjointed W n ×ˢ (univ : Set V)
  let sheet (n : ℕ) := sheetEquiv p hp.isOpenMap (W n) (hW n) (hW_inj n)
  let μ := Measure.sum fun n => (sheetMeasure ν (sheet n) b).restrict (P n)
  have hsub (n : ℕ) : disjointed W n ⊆ W n := disjointed_subset W n
  have hP (n : ℕ) : MeasurableSet (P n) :=
    (MeasurableSet.disjointed (fun j => (hW j).measurableSet) n).prod MeasurableSet.univ
  have hPdisj : Pairwise (fun i j : ℕ => Disjoint (P i) (P j)) :=
    fun i j h => (disjoint_disjointed W h).set_prod_left _ _
  have hPcov : (⋃ n, P n) = univ := by
    simp [P, ← iUnion_prod_const, iUnion_disjointed, hcov]
  refine ⟨μ, ?_, ?_⟩
  · apply Measure.ae_sum_iff.mpr
    intro n
    have h := ae_restrict_of_ae (s := P n) (sheetMeasure_ae ν (sheet n) b)
    exact h.mono fun _ hz => hz.2
  intro S hS hSS hK
  let part (n : ℕ) := S ∩ P n
  have hpart (n : ℕ) : MeasurableSet (part n) := hS.inter (hP n)
  have hpSheet (n : ℕ) : ∀ z ∈ part n, z.1 ∈ (sheet n).source ∧ (sheet n) z.1 = b z.2 :=
    fun z hz => ⟨hsub n hz.2.1, hSS z hz.1⟩
  have hmeasure (n : ℕ) : MeasurableSet (Prod.snd '' part n) := by
    rw [sheet_image_eq (sheet n) b (hpSheet n)]
    exact ((measurable_liftOnSheet (sheet n) b) (hpart n)).inter
      ((sheet n).open_target.measurableSet.preimage b.continuous.measurable)
  have himageCov : Prod.snd '' S = ⋃ n, Prod.snd '' part n := by
    rw [← image_iUnion, show (⋃ n, part n) = S by simp [part, ← inter_iUnion, hPcov]]
  have himageDisj : Pairwise (fun i j => Disjoint (Prod.snd '' part i) (Prod.snd '' part j)) := by
    intro i j h
    rw [Set.disjoint_left]
    rintro v ⟨z, hz, hzv⟩ ⟨w, hw, hwv⟩
    have h₂ : z.2 = w.2 := hzv.trans hwv.symm
    have he : z = w := hK hz.1 hw.1 h₂
    exact (Set.disjoint_left.mp (hPdisj h)) hz.2 (he.symm ▸ hw.2)
  rw [show μ S = ∑' n, (sheetMeasure ν (sheet n) b).restrict (P n) S
    from Measure.sum_apply _ hS, himageCov, measure_iUnion himageDisj hmeasure]
  congr 1
  funext n
  rw [Measure.restrict_apply hS, sheetMeasure_apply ν (sheet n) b (hpart n) (hpSheet n)]

omit [MeasurableSpace Y] [BorelSpace Y] [Nonempty X] in
/-- A measure is determined locally by projecting its mass on injective sheets. -/
private theorem sheetLift_of_incidence [T2Space Y] [SecondCountableTopology X]
    (p : C(X, Y)) (b : C(V, Y)) (ν : Measure V) (μ : Measure (X × V))
    (hμ : ∀ᵐ z ∂μ, p z.1 = b z.2)
    (hproj : ∀ S : Set (X × V), MeasurableSet S →
      (∀ z ∈ S, p z.1 = b z.2) → InjOn Prod.snd S → μ S = ν (Prod.snd '' S)) :
    SheetLift p b ν μ := by
  refine ⟨hμ, ?_⟩
  intro W hW hinj
  ext T hT
  let C := {z : X × V | p z.1 = b z.2}
  let S := C ∩ (Prod.snd ⁻¹' T ∩ W ×ˢ univ)
  have hmeas : MeasurableSet S :=
    (measurable_incidence p b).inter
      ((measurable_snd hT).inter (hW.measurableSet.prod MeasurableSet.univ))
  have hS : ∀ z ∈ S, z.1 ∈ W ∧ p z.1 = b z.2 := fun _ hz => ⟨hz.2.2.1, hz.1⟩
  have heq : Prod.snd '' S = T ∩ (b ⁻¹' (p '' W)) := by
    ext v
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨hz.2.1, z.1, hz.2.2.1, hz.1⟩
    · rintro ⟨hv, x, hx, hxb⟩
      exact ⟨(x,v), ⟨hxb, hv, hx, trivial⟩, rfl⟩
  have hi : InjOn Prod.snd S := by
    intro z hz w hw hEq
    exact Prod.ext (hinj (hS z hz).1 (hS w hw).1
      ((hS z hz).2.trans ((congrArg b hEq).trans (hS w hw).2.symm))) hEq
  rw [Measure.map_apply measurable_snd hT, Measure.restrict_apply (measurable_snd hT),
    Measure.restrict_apply hT, ← heq, ← hproj S hmeas (fun z hz => (hS z hz).2) hi]
  exact (μ.measure_inter_eq_of_ae hμ).symm

/-- The open-sheet projection identities specify a unique lifted measure. -/
theorem existsUniqueSheetLift [T2Space Y] [SecondCountableTopology X]
    (p : C(X,Y)) (hp : IsCoveringMap p) (b : C(V,Y)) (ν : Measure V) :
    ∃! μ : Measure (X × V), SheetLift p b ν μ := by
  obtain ⟨μ, hμ, hproj⟩ := liftedMeasureOnSubset p hp b ν
  have hμ' := sheetLift_of_incidence p b ν μ hμ hproj
  refine ⟨μ, hμ', ?_⟩
  intro η hη
  obtain ⟨W, hW, hinj, hcov⟩ := local_injective_cover p hp
  have hrest (n : ℕ) : η.restrict (W n ×ˢ univ) = μ.restrict (W n ×ˢ univ) := by
    let e := sheetEquiv p hp.isOpenMap (W n) (hW n) (hinj n)
    have h1 := restrict_eq_sheetMeasure η ν b e (ae_restrict_of_ae (s := W n ×ˢ univ) hη.1)
      (hη.2 (W n) (hW n) (hinj n))
    have h2 := restrict_eq_sheetMeasure μ ν b e (ae_restrict_of_ae (s := W n ×ˢ univ) hμ)
      (hμ'.2 (W n) (hW n) (hinj n))
    exact h1.trans h2.symm
  ext T hT
  let P (n : ℕ) := disjointed W n ×ˢ (univ : Set V)
  let T' (n : ℕ) := T ∩ P n
  have hT' (n : ℕ) : MeasurableSet (T' n) := hT.inter
    ((MeasurableSet.disjointed (fun j => (hW j).measurableSet) n).prod MeasurableSet.univ)
  have hsub (n : ℕ) : T' n ⊆ W n ×ˢ (univ : Set V) :=
    inter_subset_right.trans (Set.prod_mono_left (disjointed_subset W n))
  have hPcov : (⋃ n, P n) = univ := by
    simp [P, ← iUnion_prod_const, iUnion_disjointed, hcov]
  have hin : (⋃ n, T' n) = T := by
    simp only [T', ← inter_iUnion, hPcov, inter_univ]
  have hd : Pairwise (fun i j => Disjoint (T' i) (T' j)) := fun i j hij =>
    ((disjoint_disjointed W hij).set_prod_left (univ : Set V) univ).mono
      inter_subset_right inter_subset_right
  have heq (n : ℕ) : η (T' n) = μ (T' n) := by
    have h := congrArg (fun ρ : Measure (X × V) => ρ (T' n)) (hrest n)
    rwa [Measure.restrict_apply (hT' n), Measure.restrict_apply (hT' n),
      inter_eq_left.mpr (hsub n)] at h
  rw [← hin, measure_iUnion hd hT', measure_iUnion hd hT']
  simp only [heq]

/-- The downstairs phase vector of a point of the pullback bundle. -/
def phaseVector (p : C(X,Y)) (b : C(V,Y)) (z : Phase p b) : V := z.val.2

private theorem phaseVector_image [T2Space Y] [SecondCountableTopology X]
    (p : C(X,Y)) (hp : IsCoveringMap p) (b : C(V,Y))
    {S : Set (Phase p b)} (hS : MeasurableSet S) :
    MeasurableSet (phaseVector p b '' S) := by
  obtain ⟨W, hW, hinj, hWcov⟩ := local_injective_cover p hp
  let U (n : ℕ) : Set (Phase p b) := {z | z.val.1 ∈ W n}
  have hU (n : ℕ) : MeasurableSet (U n) :=
    (measurable_fst.comp measurable_subtypeVal) ((hW n).measurableSet)
  have hUcov : (⋃ n, U n) = univ := by
    apply eq_univ_of_forall
    intro z
    have h : z.val.1 ∈ ⋃ n, W n := by rw [hWcov]; trivial
    obtain ⟨n, hn⟩ := mem_iUnion.mp h
    exact mem_iUnion.mpr ⟨n, hn⟩
  have hcov : (⋃ n, S ∩ U n) = S := by
    simp only [← inter_iUnion, hUcov, inter_univ]
  rw [← hcov, image_iUnion]
  apply MeasurableSet.iUnion
  intro n
  let e := sheetEquiv p hp.isOpenMap (W n) (hW n) (hinj n)
  let T := Subtype.val '' (S ∩ U n)
  have hT : MeasurableSet T :=
    (MeasurableEmbedding.subtypeVal (measurable_incidence p b)).measurableSet_image.mpr
      (hS.inter (hU n))
  have hcond : ∀ z ∈ T, z.1 ∈ e.source ∧ e z.1 = b z.2 := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨hz.2, z.property⟩
  have hT' : phaseVector p b '' (S ∩ U n) = Prod.snd '' T := by
    rw [Set.image_image]
    rfl
  rw [hT']
  rw [sheet_image_eq e b hcond]
  exact ((measurable_liftOnSheet e b) hT).inter
    (e.open_target.measurableSet.preimage b.continuous.measurable)

/-- Lift to the incidence subtype with the projection identity on every
Borel set projecting injectively. -/
theorem existsPhaseLift [T2Space Y] [SecondCountableTopology X]
    (p : C(X,Y)) (hp : IsCoveringMap p) (b : C(V,Y)) (ν : Measure V) :
    ∃ ρ : Measure (Phase p b), SheetLift p b ν (ρ.map Subtype.val) ∧
      ∀ S, MeasurableSet S → InjOn (phaseVector p b) S → ρ S = ν (phaseVector p b '' S) := by
  obtain ⟨μ, hμ, hvalue⟩ := liftedMeasureOnSubset p hp b ν
  let ρ := μ.comap (Subtype.val : Phase p b → X × V)
  have he : MeasurableEmbedding (Subtype.val : Phase p b → X × V) :=
    MeasurableEmbedding.subtypeVal (measurable_incidence p b)
  have heq : ρ.map Subtype.val = μ := by
    change (μ.comap (Subtype.val : Phase p b → X × V)).map Subtype.val = μ
    rw [he.map_comap]
    apply Measure.restrict_eq_self_of_ae_mem
    exact hμ.mono (fun z hz => ⟨⟨z, hz⟩, rfl⟩)
  have hLift := sheetLift_of_incidence p b ν μ hμ hvalue
  refine ⟨ρ, by rwa [heq], ?_⟩
  intro S hS hS_inj
  change (μ.comap (Subtype.val : Phase p b → X × V)) S = _
  rw [he.comap_apply]
  have hi : InjOn Prod.snd (Subtype.val '' S) := by
    rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩ h
    exact congrArg Subtype.val (hS_inj hz hw h)
  rw [hvalue _ (he.measurableSet_image.mpr hS) (by
    rintro _ ⟨z, _, rfl⟩
    exact z.property) hi]
  rw [Set.image_image]
  rfl

/-- Compatible measurable equivalences preserve the lifted measure
when they preserve the base law. -/
theorem phaseLift_invariant [T2Space Y] [SecondCountableTopology X]
    (p : C(X,Y)) (hp : IsCoveringMap p) (b : C(V,Y))
    (ν : Measure V) (ρ : Measure (Phase p b))
    (hρ : ∀ S, MeasurableSet S → InjOn (phaseVector p b) S →
      ρ S = ν (phaseVector p b '' S))
    (F : Phase p b ≃ᵐ Phase p b) (f : V ≃ᵐ V)
    (hF : ∀ z, phaseVector p b (F z) = f (phaseVector p b z))
    (hf : ν.map f = ν) :
    ρ.map F = ρ := by
  have heq (S : Set (Phase p b)) (hS : MeasurableSet S)
      (hSi : InjOn (phaseVector p b) S) : (ρ.map F) S = ρ S := by
    have hSi' : InjOn (phaseVector p b) (F ⁻¹' S) := by
      intro z hz w hw h
      apply F.injective
      apply hSi hz hw
      rw [hF, hF, h]
    have hset : phaseVector p b '' (F ⁻¹' S) = f ⁻¹' (phaseVector p b '' S) := by
      ext v
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact ⟨F z, hz, hF z⟩
      · rintro ⟨y, hy, hfy⟩
        have h' : phaseVector p b (F.symm y) = v := by
          apply f.injective
          rw [← hF, F.apply_symm_apply]
          exact hfy
        exact ⟨F.symm y, by simpa using hy, h'⟩
    have hImage := phaseVector_image p hp b hS
    calc
      (ρ.map F) S = ρ (F ⁻¹' S) := Measure.map_apply F.measurable hS
      _ = ν (phaseVector p b '' (F ⁻¹' S)) := hρ _ (F.measurable hS) hSi'
      _ = (ν.map f) (phaseVector p b '' S) := by
        rw [hset, Measure.map_apply f.measurable hImage]
      _ = ρ S := by rw [hf, hρ S hS hSi]
  obtain ⟨W, hW, hWi, hWcov⟩ := local_injective_cover p hp
  let P (n : ℕ) : Set (Phase p b) := {z | z.val.1 ∈ disjointed W n}
  have hP (n : ℕ) : MeasurableSet (P n) := (measurable_fst.comp measurable_subtypeVal)
    (MeasurableSet.disjointed (fun j => (hW j).measurableSet) n)
  have hPd : Pairwise (fun i j => Disjoint (P i) (P j)) :=
    fun _ _ hn => (disjoint_disjointed W hn).preimage _
  have hPc : (⋃ n, P n) = univ := by
    change (⋃ n, (fun z : Phase p b => z.val.1) ⁻¹' disjointed W n) = univ
    rw [← preimage_iUnion, iUnion_disjointed, hWcov, preimage_univ]
  have hi (n : ℕ) : InjOn (phaseVector p b) (P n) := by
    intro z hz w hw h
    have hx : z.val.1 = w.val.1 := hWi n (disjointed_subset W n hz) (disjointed_subset W n hw)
      (z.property.trans ((congrArg b h).trans w.property.symm))
    exact Subtype.ext (Prod.ext hx h)
  ext S hS
  have hS' : (⋃ n, S ∩ P n) = S := by simp only [← inter_iUnion, hPc, inter_univ]
  have hd : Pairwise (fun i j => Disjoint (S ∩ P i) (S ∩ P j)) := fun _ _ hn =>
    (hPd hn).mono inter_subset_right inter_subset_right
  rw [← hS', measure_iUnion hd (fun n => hS.inter (hP n)),
    measure_iUnion hd (fun n => hS.inter (hP n))]
  simp_rw [heq _ (hS.inter (hP _)) ((hi _).mono inter_subset_right)]

end

section

variable {Z : Type*} [TopologicalSpace Z] [MeasurableSpace Z]

/-- The set of phases whose centering time is zero. -/
abbrev Section (center : Z → ℝ) := {x : Z // center x = 0}

/-- The centering rule provides measurable coordinates in which the lifted flow
is translation in time. -/
def centeredCoordinates (φ : Flow ℝ Z)
    (hφ : Measurable (fun p : ℝ × Z => φ p.1 p.2))
    (center : Z → ℝ) (hc : Measurable center)
    (hshift : ∀ (t : ℝ) (x : Z), center (φ t x) = center x - t) :
    Z ≃ᵐ Section center × ℝ where
  toFun x := (⟨φ (center x) x, by rw [hshift, sub_self]⟩, -(center x))
  invFun q := φ q.2 q.1.val
  left_inv x := by
    change φ (-(center x)) (φ (center x) x) = x
    rw [← φ.map_add, neg_add_cancel, φ.map_zero_apply]
  right_inv q := by
    apply Prod.ext
    · apply Subtype.ext
      change φ (center (φ q.2 q.1.val)) (φ q.2 q.1.val) = q.1.val
      rw [hshift, q.1.property, zero_sub, ← φ.map_add, neg_add_cancel, φ.map_zero_apply]
    · change -(center (φ q.2 q.1.val)) = q.2
      rw [hshift, q.1.property, zero_sub, neg_neg]
  measurable_toFun := by
    refine Measurable.prodMk ?_ hc.neg
    exact (hφ.comp (hc.prodMk measurable_id)).subtype_mk
  measurable_invFun := hφ.comp (measurable_snd.prodMk (measurable_subtypeVal.comp measurable_fst))

/-- In centered coordinates, flowing adds time to the second coordinate. -/
theorem coords_flow (φ : Flow ℝ Z)
    (hφ : Measurable (fun p : ℝ × Z => φ p.1 p.2))
    (center : Z → ℝ) (hc : Measurable center)
    (hshift : ∀ (t : ℝ) (x : Z), center (φ t x) = center x - t) (t : ℝ) (x : Z) :
    centeredCoordinates φ hφ center hc hshift (φ t x) =
      ((centeredCoordinates φ hφ center hc hshift x).1,
        t + (centeredCoordinates φ hφ center hc hshift x).2) := by
  apply Prod.ext
  · apply Subtype.ext
    change φ (center (φ t x)) (φ t x) = φ (center x) x
    rw [hshift, ← φ.map_add, sub_add_cancel]
  · change -(center (φ t x)) = t + -(center x)
    rw [hshift, neg_sub, sub_eq_add_neg]

/-- An invariant product with Lebesgue time yields an invariant measure on the section. -/
theorem centered_transport_invariant {A : Type*} [MeasurableSpace A]
    (τ : Measure A) [SigmaFinite τ] (R : A → A) (hR : Measurable R)
    (r : A → ℝ) (hr : Measurable r)
    (hinv : (τ.prod (volume : Measure ℝ)).map (fun z => (R z.1, r z.1 + z.2)) =
      τ.prod (volume : Measure ℝ)) :
    τ.map R = τ := by
  ext S hS
  let I := Ico (0 : ℝ) 1
  have hI : MeasurableSet I := measurableSet_Ico
  let F : A × ℝ → A × ℝ := fun z => (R z.1, r z.1 + z.2)
  have hF : Measurable F :=
    (hR.comp measurable_fst).prodMk ((hr.comp measurable_fst).add measurable_snd)
  have hvol : (volume : Measure ℝ) I = 1 := by simp [I, Real.volume_Ico]
  have heq := congrArg (fun μ : Measure (A × ℝ) => μ (S ×ˢ I)) hinv
  change ((τ.prod (volume : Measure ℝ)).map F) (S ×ˢ I) = _ at heq
  rw [Measure.map_apply hF (hS.prod hI), Measure.prod_apply (hF (hS.prod hI)),
    Measure.prod_prod, hvol, mul_one] at heq
  have hcalc :
      (fun x : A => (volume : Measure ℝ) ((Prod.mk x) ⁻¹' (F ⁻¹' (S ×ˢ I)))) =
        (R ⁻¹' S).indicator (fun _ => 1) := by
    funext x
    classical
    by_cases h : R x ∈ S
    · rw [indicator_of_mem (show x ∈ R ⁻¹' S from h)]
      have hset : (Prod.mk x) ⁻¹' (F ⁻¹' (S ×ˢ I)) = (r x + ·) ⁻¹' I := by
        ext t
        simp [F, h]
      rw [hset]
      have ha : Measurable (r x + · : ℝ → ℝ) := measurable_const.add measurable_id
      have hvol' : (volume : Measure ℝ).map (r x + ·) = volume :=
        MeasureTheory.map_add_left_eq_self volume (r x)
      calc
        volume ((r x + ·) ⁻¹' I) = ((volume : Measure ℝ).map (r x + ·)) I :=
          (Measure.map_apply ha hI).symm
        _ = 1 := by rw [hvol', hvol]
    · rw [indicator_of_notMem (show x ∉ R ⁻¹' S from h)]
      have hset : (Prod.mk x) ⁻¹' (F ⁻¹' (S ×ˢ I)) = ∅ := by
        ext t
        simp [F, h]
      rw [hset, measure_empty]
  rw [hcalc, lintegral_indicator (hR hS), lintegral_const, one_mul,
    Measure.restrict_apply_univ] at heq
  exact (Measure.map_apply hR hS).trans heq

end

section

variable {A : Type*} [MeasurableSpace A]

/-- Translate the time coordinate of a transverse phase and time pair. -/
def shift (r : ℝ) (z : A × ℝ) : A × ℝ := (z.1, r + z.2)

/-- Translation of the time coordinate is measurable. -/
theorem measurable_shift (r : ℝ) : Measurable (shift (A := A) r) :=
  measurable_fst.prodMk (measurable_const.add measurable_snd)

private def timeSlice (μ : Measure (A × ℝ)) (S : Set A) : Measure ℝ :=
  (μ.restrict (S ×ˢ univ)).map Prod.snd

private theorem timeSlice_apply (μ : Measure (A × ℝ)) (S : Set A) {T : Set ℝ}
    (hT : MeasurableSet T) :
    timeSlice μ S T = μ (S ×ˢ T) := by
  rw [timeSlice, Measure.map_apply measurable_snd hT, Measure.restrict_apply (measurable_snd hT)]
  congr 1
  ext z
  simp [and_comm]

private theorem isAddLeftInvariant_timeSlice (μ : Measure (A × ℝ))
    (hinv : ∀ t : ℝ, μ.map (shift t) = μ) (S : Set A) (hS : MeasurableSet S) :
    (timeSlice μ S).IsAddLeftInvariant where
  map_add_left_eq_self r := by
    ext T hT
    have hadd : Measurable (r + · : ℝ → ℝ) := measurable_const.add measurable_id
    rw [Measure.map_apply hadd hT, timeSlice_apply μ S (hadd hT), timeSlice_apply μ S hT]
    calc
      μ (S ×ˢ ((r + ·) ⁻¹' T)) = μ ((shift r) ⁻¹' (S ×ˢ T)) := rfl
      _ = (μ.map (shift r)) (S ×ˢ T) :=
        (Measure.map_apply (measurable_shift r) (hS.prod hT)).symm
      _ = μ (S ×ˢ T) := by rw [hinv r]

/-- The transverse measure of a time-invariant law, obtained from a unit time interval. -/
def transverseMarginal (μ : Measure (A × ℝ)) : Measure A :=
  (μ.restrict (univ ×ˢ Ico (0 : ℝ) 1)).map Prod.fst

private theorem transverseMarginal_apply (μ : Measure (A × ℝ)) {S : Set A}
    (hS : MeasurableSet S) :
    transverseMarginal μ S = μ (S ×ˢ Ico (0 : ℝ) 1) := by
  rw [transverseMarginal, Measure.map_apply measurable_fst hS,
    Measure.restrict_apply (measurable_fst hS)]
  congr 1
  ext z
  simp

private theorem timeSlice_rectangles
    (μ : Measure (A × ℝ)) (hinv : ∀ r : ℝ, μ.map (shift r) = μ)
    (S : Set A) (hS : MeasurableSet S)
    (hfinite : ∀ r s : ℝ, μ (S ×ˢ Icc r s) < ⊤)
    (T : Set ℝ) (hT : MeasurableSet T) :
    μ (S ×ˢ T) = transverseMarginal μ S * (volume : Measure ℝ) T := by
  let θ := timeSlice μ S
  let _ : θ.IsAddLeftInvariant := isAddLeftInvariant_timeSlice μ hinv S hS
  let _ : IsFiniteMeasureOnCompacts θ := ⟨fun K hK => by
    obtain ⟨r, hr⟩ := hK.bddBelow
    obtain ⟨s, hs⟩ := hK.bddAbove
    have hle : θ K ≤ θ (Icc r s) := measure_mono (fun x hx => ⟨hr hx, hs hx⟩)
    rw [show θ (Icc r s) = μ (S ×ˢ Icc r s) from timeSlice_apply μ S measurableSet_Icc] at hle
    exact hle.trans_lt (hfinite r s)⟩
  have hhaar := Measure.isAddLeftInvariant_eq_smul θ (volume : Measure ℝ)
  have hunit : θ (Ico (0 : ℝ) 1) = transverseMarginal μ S := by
    rw [transverseMarginal_apply μ hS]
    exact timeSlice_apply μ S measurableSet_Ico
  have hcoef := congrArg (fun m : Measure ℝ => m (Ico (0 : ℝ) 1)) hhaar
  rw [hunit, smul_apply, Real.volume_Ico] at hcoef
  norm_num at hcoef
  calc
    μ (S ×ˢ T) = θ T := (timeSlice_apply μ S hT).symm
    _ = transverseMarginal μ S * (volume : Measure ℝ) T := by
      rw [hhaar, smul_apply]
      change (↑(θ.addHaarScalarFactor volume) : ℝ≥0∞) * volume T = _
      rw [← hcoef]

/-- A measure invariant by translations in the real coordinate is the product
of length measure with its transverse marginal on a unit time interval. -/
theorem product_of_shift_invariant
    (μ : Measure (A × ℝ)) (hinv : ∀ r : ℝ, μ.map (shift r) = μ)
    (E : ℕ → Set A) (hE : ∀ n, MeasurableSet (E n)) (hcover : (⋃ n, E n) = univ)
    (hfinite : ∀ (n : ℕ) (r s : ℝ), μ (E n ×ˢ Icc r s) < ⊤) :
    ∃ τ : Measure A, SigmaFinite τ ∧ τ.prod (volume : Measure ℝ) = μ := by
  let ν := transverseMarginal μ
  have hν : SigmaFinite ν := by
    refine ⟨⟨⟨E, fun _ => mem_univ _, fun n => ?_, hcover⟩⟩⟩
    rw [show ν (E n) = μ (E n ×ˢ Ico (0 : ℝ) 1) from transverseMarginal_apply μ (hE n)]
    exact (measure_mono (Set.prod_mono_right Ico_subset_Icc_self)).trans_lt (hfinite n 0 1)
  let _ : SigmaFinite ν := hν
  refine ⟨ν, hν, ?_⟩
  apply Measure.prod_eq
  intro S T hS hT
  let S' (n : ℕ) := S ∩ disjointed E n
  have hS' (n : ℕ) : MeasurableSet (S' n) := hS.inter (MeasurableSet.disjointed hE n)
  have hdisj : Pairwise (fun i j => Disjoint (S' i) (S' j)) := fun i j hij =>
    (disjoint_disjointed E hij).mono inter_subset_right inter_subset_right
  have hdisjProd : Pairwise (fun i j => Disjoint (S' i ×ˢ T) (S' j ×ˢ T)) := fun _ _ hne =>
    (hdisj hne).set_prod_left _ _
  have hcov : (⋃ n, S' n) = S := by
    simp only [S', ← inter_iUnion, iUnion_disjointed, hcover, inter_univ]
  have hcovProd : (⋃ n, S' n ×ˢ T) = S ×ˢ T := by rw [← iUnion_prod_const, hcov]
  have hrect (n : ℕ) : μ (S' n ×ˢ T) = ν (S' n) * (volume : Measure ℝ) T :=
    timeSlice_rectangles μ hinv (S' n) (hS' n) (fun r s => by
      have hsub : S' n ⊆ E n := inter_subset_right.trans (disjointed_subset E n)
      exact (measure_mono (Set.prod_mono_left hsub)).trans_lt (hfinite n r s)) T hT
  rw [← hcovProd, measure_iUnion hdisjProd (fun n => (hS' n).prod hT)]
  conv_rhs => rw [← hcov, measure_iUnion hdisj hS']
  simp_rw [hrect]
  exact ENNReal.tsum_mul_right

end

end Grassmannian.Surfaces.Internal.CoveringFlow
