module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Topology.Covering.Basic
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.Homotopy.Lifting
import TauCeti.Topology.IsLocalHomeomorph.Basic

/-!
# Uniqueness of short crossings (`GE-S4-bigon`)

Proves `GrassmannianYangyang.uniqueCrossing`: embeddedness of short forward
geodesic segments, uniqueness of interior transverse crossings, and existence
and uniqueness of intersecting lifts up to a unique common deck homeomorphism.
-/

public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module Set TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open Real Classical
open scoped ENNReal

/-- Each short forward geodesic segment on `[0, s]` is a topological embedding. -/
private theorem isEmbedding_short_segment
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) {s : ℝ} (hs0 : 0 < s) {r : ℝ} (hr : r > 3 * s)
    (hinj : ∀ z w : UnitSphere g, baseProjection g z = baseProjection g w →
      ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r →
        baseProjection g (geodesicFlow g a z) = baseProjection g (geodesicFlow g b w) →
        z = w ∧ a = b)
    (v : UnitSphere g) :
    Topology.IsEmbedding (fun t : Icc (0 : ℝ) s ↦ baseProjection g (geodesicFlow g t.val v)) := by
  have hcont : Continuous (fun t : Icc (0 : ℝ) s ↦ baseProjection g (geodesicFlow g t.val v)) :=
    (baseProjection g).continuous.comp
      ((geodesicFlow g).continuous continuous_subtypeVal continuous_const)
  have hInj : Function.Injective
      (fun t : Icc (0 : ℝ) s ↦ baseProjection g (geodesicFlow g t.val v)) := by
    intro t u htu
    let v₀ : UnitSphere g := geodesicFlow g (-s) v
    have ht_eq : geodesicFlow g (t.val + s) v₀ = geodesicFlow g t.val v := by
      rw [← (geodesicFlow g).map_add]
      congr 1
      ring
    have hu_eq : geodesicFlow g (u.val + s) v₀ = geodesicFlow g u.val v := by
      rw [← (geodesicFlow g).map_add]
      congr 1
      ring
    have ht_mem : t.val + s ∈ Ioo 0 r := ⟨by linarith [t.property.1], by linarith [t.property.2]⟩
    have hu_mem : u.val + s ∈ Ioo 0 r := ⟨by linarith [u.property.1], by linarith [u.property.2]⟩
    have hbase : baseProjection g (geodesicFlow g (t.val + s) v₀) =
        baseProjection g (geodesicFlow g (u.val + s) v₀) := by
      rw [ht_eq, hu_eq]
      exact htu
    have hpair := hinj v₀ v₀ rfl (t.val + s) ht_mem (u.val + s) hu_mem hbase
    exact Subtype.ext (by linarith [hpair.2])
  exact (hcont.isClosedEmbedding hInj).isEmbedding

/-- Equal or opposite unit vectors at the same footpoint have zero sine. -/
private theorem sine_eq_zero_of_eq_or_reverse
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) {u v : UnitSphere g} (huv : u = v ∨ u = g.reverse v) :
    let dot (z w : UnitSphere g) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    √(1 - dot u v ^ 2) = 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  intro dot
  have hnorm : g.inner v.val.proj v.val.snd v.val.snd = 1 := by
    have h1 : ‖v.val.snd‖ = 1 := v.property
    have hsq : g.inner v.val.proj v.val.snd v.val.snd = ‖v.val.snd‖ ^ 2 := by
      change @inner ℝ _ _ v.val.snd v.val.snd = ‖v.val.snd‖ ^ 2
      exact real_inner_self_eq_norm_sq v.val.snd
    rw [hsq, h1, one_pow]
  have hdot : dot u v ^ 2 = 1 := by
    rcases huv with rfl | rfl
    · simp only [dot, ↓reduceDIte, hnorm, one_pow]
    · have hp : (g.reverse v).val.proj = v.val.proj := rfl
      have hdot_eq : dot (g.reverse v) v = g.inner v.val.proj (-v.val.snd) v.val.snd := by
        dsimp only [dot]
        rw [dite_eq_left hp]
        rfl
      rw [hdot_eq]
      simp [hnorm]
  rw [hdot, sub_self, Real.sqrt_zero]

/-- Two short segments admit at most one interior transverse crossing. -/
private theorem hits_subsingleton
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) {s r : ℝ} (hr : r > 3 * s)
    (hinj : ∀ z w : UnitSphere g, baseProjection g z = baseProjection g w →
      ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r →
        baseProjection g (geodesicFlow g a z) = baseProjection g (geodesicFlow g b w) →
        z = w ∧ a = b)
    {z w : UnitSphere g}
    (hEz : Function.Injective (fun t : Icc (0 : ℝ) s ↦ baseProjection g (geodesicFlow g t.val z)))
    (hEw : Function.Injective (fun t : Icc (0 : ℝ) s ↦ baseProjection g (geodesicFlow g t.val w))) :
    let dot (z w : UnitSphere g) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let sine (z w : UnitSphere g) := √(1 - dot z w ^ 2)
    {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
      baseProjection g (geodesicFlow g t.1 z) = baseProjection g (geodesicFlow g t.2 w) ∧
      0 < sine (geodesicFlow g t.1 z) (geodesicFlow g t.2 w)}.Subsingleton := by
  intro dot sine
  rintro ⟨a, b⟩ ⟨⟨ha, hb⟩, hab_eq, hab_sin⟩ ⟨c, d⟩ ⟨⟨hc, hd⟩, hcd_eq, _⟩
  by_cases hca : c = a
  · subst hca
    have hbd : (fun t : Icc (0 : ℝ) s ↦ baseProjection g (geodesicFlow g t.val w))
        ⟨b, ⟨hb.1.le, hb.2.le⟩⟩ =
        (fun t : Icc (0 : ℝ) s ↦ baseProjection g (geodesicFlow g t.val w))
        ⟨d, ⟨hd.1.le, hd.2.le⟩⟩ := hab_eq.symm.trans hcd_eq
    exact Prod.ext rfl (congrArg Subtype.val (hEw hbd))
  · by_cases hdb : d = b
    · subst hdb
      have hac : (fun t : Icc (0 : ℝ) s ↦ baseProjection g (geodesicFlow g t.val z))
          ⟨a, ⟨ha.1.le, ha.2.le⟩⟩ =
          (fun t : Icc (0 : ℝ) s ↦ baseProjection g (geodesicFlow g t.val z))
          ⟨c, ⟨hc.1.le, hc.2.le⟩⟩ := hab_eq.trans hcd_eq.symm
      exact Prod.ext (congrArg Subtype.val (hEz hac)) rfl
    · exfalso
      let u₀ : UnitSphere g := geodesicFlow g a z
      let v₀ : UnitSphere g := geodesicFlow g b w
      let u₁ : UnitSphere g := if a < c then u₀ else g.reverse u₀
      let v₁ : UnitSphere g := if b < d then v₀ else g.reverse v₀
      let τ₁ : ℝ := |c - a|
      let τ₂ : ℝ := |d - b|
      have hp_u₁v₁ : baseProjection g u₁ = baseProjection g v₁ := by
        dsimp only [u₁, v₁]
        split_ifs <;> simpa [baseProjection, g.base_reverse] using hab_eq
      have hτ₁_mem : τ₁ ∈ Ioo 0 r := by
        refine ⟨abs_pos.mpr (sub_ne_zero.mpr hca), ?_⟩
        rw [abs_lt]
        constructor <;> linarith [ha.1, ha.2, hc.1, hc.2]
      have hτ₂_mem : τ₂ ∈ Ioo 0 r := by
        refine ⟨abs_pos.mpr (sub_ne_zero.mpr hdb), ?_⟩
        rw [abs_lt]
        constructor <;> linarith [hb.1, hb.2, hd.1, hd.2]
      have hflow_u₁ : baseProjection g (geodesicFlow g τ₁ u₁) =
          baseProjection g (geodesicFlow g c z) := by
        dsimp only [u₁, τ₁]
        split_ifs with hlt
        · rw [abs_of_pos (sub_pos.mpr hlt), ← (geodesicFlow g).map_add]
          congr 2
          ring
        · have hlt' : c < a := lt_of_le_of_ne (not_lt.mp hlt) hca
          rw [abs_of_neg (sub_neg.mpr hlt')]
          change g.base (g.flow (-(c - a)) (g.reverse (g.flow a z))) = g.base (g.flow c z)
          rw [g.flow_reverse, g.base_reverse, ← g.flow.map_add]
          congr 2
          ring
      have hflow_v₁ : baseProjection g (geodesicFlow g τ₂ v₁) =
          baseProjection g (geodesicFlow g d w) := by
        dsimp only [v₁, τ₂]
        split_ifs with hlt
        · rw [abs_of_pos (sub_pos.mpr hlt), ← (geodesicFlow g).map_add]
          congr 2
          ring
        · have hlt' : d < b := lt_of_le_of_ne (not_lt.mp hlt) hdb
          rw [abs_of_neg (sub_neg.mpr hlt')]
          change g.base (g.flow (-(d - b)) (g.reverse (g.flow b w))) = g.base (g.flow d w)
          rw [g.flow_reverse, g.base_reverse, ← g.flow.map_add]
          congr 2
          ring
      have hu₁v₁ : u₁ = v₁ :=
        (hinj u₁ v₁ hp_u₁v₁ τ₁ hτ₁_mem τ₂ hτ₂_mem (hflow_u₁.trans (hcd_eq.trans hflow_v₁.symm))).1
      have hu₀v₀ : u₀ = v₀ ∨ u₀ = g.reverse v₀ := by
        dsimp only [u₁, v₁] at hu₁v₁
        split_ifs at hu₁v₁
        · exact Or.inl hu₁v₁
        · exact Or.inr hu₁v₁
        · exact Or.inr (by rw [← g.reverse_involutive u₀, hu₁v₁])
        · exact Or.inl (g.reverse_involutive.injective hu₁v₁)
      have hzero : sine u₀ v₀ = 0 := sine_eq_zero_of_eq_or_reverse g hu₀v₀
      linarith

/-- Pointed deck homeomorphism between any two points in the same fibre of a simply
connected covering space. -/
private theorem existsUnique_deck_homeomorph
    {M : Type*} [TopologicalSpace M] [LocallyPathConnectedSpace M]
    {X : Type*} [TopologicalSpace X] [SimplyConnectedSpace X]
    (q : X → M) (hq : IsCoveringMap q) {x y : X} (hxy : q x = q y) :
    ∃! e : X ≃ₜ X, q ∘ e = q ∧ e x = y := by
  have _ : LocallyPathConnectedSpace X := hq.isLocalHomeomorph.locallyPathConnectedSpace
  let qC : C(X, M) := ⟨q, hq.continuous⟩
  obtain ⟨e₁, ⟨he₁x, he₁q⟩, _⟩ := hq.existsUnique_continuousMap_lifts qC x y hxy.symm
  obtain ⟨e₂, ⟨he₂y, he₂q⟩, _⟩ := hq.existsUnique_continuousMap_lifts qC y x hxy
  change q ∘ ⇑e₁ = q at he₁q
  change q ∘ ⇑e₂ = q at he₂q
  have hcomp₁ : (e₂ : X → X) ∘ (e₁ : X → X) = id := by
    apply hq.eq_of_comp_eq (e₂.continuous.comp e₁.continuous) continuous_id _ x
    · simp [Function.comp_apply, he₁x, he₂y]
    · calc q ∘ (⇑e₂ ∘ ⇑e₁) = (q ∘ ⇑e₂) ∘ ⇑e₁ := rfl
        _ = q ∘ ⇑e₁ := by rw [he₂q]
        _ = q := he₁q
        _ = q ∘ id := rfl
  have hcomp₂ : (e₁ : X → X) ∘ (e₂ : X → X) = id := by
    apply hq.eq_of_comp_eq (e₁.continuous.comp e₂.continuous) continuous_id _ y
    · simp [Function.comp_apply, he₂y, he₁x]
    · calc q ∘ (⇑e₁ ∘ ⇑e₂) = (q ∘ ⇑e₁) ∘ ⇑e₂ := rfl
        _ = q ∘ ⇑e₂ := by rw [he₁q]
        _ = q := he₂q
        _ = q ∘ id := rfl
  let E : X ≃ₜ X :=
    { toFun := e₁
      invFun := e₂
      left_inv := congrFun hcomp₁
      right_inv := congrFun hcomp₂
      continuous_toFun := e₁.continuous
      continuous_invFun := e₂.continuous }
  refine ⟨E, ⟨he₁q, he₁x⟩, fun E' ⟨hE'q, hE'x⟩ ↦ ?_⟩
  ext t
  exact congrFun (hq.eq_of_comp_eq E'.continuous E.continuous (hE'q.trans he₁q.symm) x
    (hE'x.trans he₁x.symm)) t

/-- Each short segment is embedded. An interior transverse crossing is unique and
determines a pair of intersecting lifts up to one common deck transformation. -/
theorem uniqueCrossing
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (_χ : surfaceEuler B M < 0)
    (_hg : NoConjugatePoints g) (s : ℝ) (z w : UnitSphere g) :
    let dot (z w : UnitSphere g) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let sine (z w : UnitSphere g) := √(1 - dot z w ^ 2)
    let Short (s : ℝ) := 0 < s ∧ ∃ r : ℝ, r > 3 * s ∧
      ∀ z w : UnitSphere g, baseProjection g z = baseProjection g w →
        ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r →
          baseProjection g (geodesicFlow g a z) = baseProjection g (geodesicFlow g b w) →
          z = w ∧ a = b
    let hits (s : ℝ) (z w : UnitSphere g) := {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
      baseProjection g (geodesicFlow g t.1 z) = baseProjection g (geodesicFlow g t.2 w) ∧
      0 < sine (geodesicFlow g t.1 z) (geodesicFlow g t.2 w)}
    let segment := fun (v : UnitSphere g) (t : Icc (0 : ℝ) s) ↦
      baseProjection g (geodesicFlow g t.val v)
    Short s → Topology.IsEmbedding (segment z) ∧ Topology.IsEmbedding (segment w) ∧
      (hits s z w).Subsingleton ∧
      ∀ (a b : Icc (0 : ℝ) s), (a.val, b.val) ∈ hits s z w →
        ∀ (X : Type*) [TopologicalSpace X] [SimplyConnectedSpace X] (q : X → M),
          IsCoveringMap q → Function.Surjective q →
          let lifts := fun (c d : Icc (0 : ℝ) s → X) ↦
            Continuous c ∧ Continuous d ∧ q ∘ c = segment z ∧ q ∘ d = segment w ∧ c a = d b
          ∃ c d : Icc (0 : ℝ) s → X, lifts c d ∧
            ∀ c' d' : Icc (0 : ℝ) s → X, lifts c' d' →
              ∃! e : X ≃ₜ X, q ∘ e = q ∧ e ∘ c = c' ∧ e ∘ d = d' := by
  intro dot sine Short hits segment ⟨hs0, r, hr, hinj⟩
  have hEz : Topology.IsEmbedding (segment z) := isEmbedding_short_segment g hs0 hr hinj z
  have hEw : Topology.IsEmbedding (segment w) := isEmbedding_short_segment g hs0 hr hinj w
  refine ⟨hEz, hEw, hits_subsingleton g hr hinj hEz.injective hEw.injective, ?_⟩
  intro a b hab X _ _ q hq hsurj lifts
  have _ : LocallyPathConnectedSpace M := ChartedSpace.locallyPathConnectedSpace B M
  have hconv : Convex ℝ (Icc (0 : ℝ) s) := convex_Icc 0 s
  have hne : (Icc (0 : ℝ) s).Nonempty := ⟨a.val, a.property⟩
  have _ : ContractibleSpace (Icc (0 : ℝ) s) := hconv.contractibleSpace hne
  have _ : SimplyConnectedSpace (Icc (0 : ℝ) s) := inferInstance
  have _ : LocallyPathConnectedSpace (Icc (0 : ℝ) s) := hconv.locallyPathConnectedSpace
  obtain ⟨x₀, hx₀⟩ := hsurj (segment z a)
  have hseg_eq : segment z a = segment w b := hab.2.1
  let segZ : C(Icc (0 : ℝ) s, M) := ⟨segment z, hEz.continuous⟩
  let segW : C(Icc (0 : ℝ) s, M) := ⟨segment w, hEw.continuous⟩
  obtain ⟨cC, ⟨hca, hcq⟩, _⟩ := hq.existsUnique_continuousMap_lifts segZ a x₀ hx₀
  obtain ⟨dC, ⟨hdb, hdq⟩, _⟩ :=
    hq.existsUnique_continuousMap_lifts segW b x₀ (hx₀.trans hseg_eq)
  refine ⟨cC, dC, ⟨cC.continuous, dC.continuous, hcq, hdq, hca.trans hdb.symm⟩, ?_⟩
  rintro c' d' ⟨hc'cont, hd'cont, hc'q, hd'q, hc'd'⟩
  have hqx : q x₀ = q (c' a) := by
    rw [hx₀, ← Function.comp_apply (f := q) (g := c'), hc'q]
  obtain ⟨E, ⟨hEq, hEx⟩, hEuniq⟩ := existsUnique_deck_homeomorph q hq hqx
  have hEc : (E : X → X) ∘ (cC : Icc (0 : ℝ) s → X) = c' := by
    apply hq.eq_of_comp_eq (E.continuous.comp cC.continuous) hc'cont _ a
    · simp [Function.comp_apply, hca, hEx]
    · calc q ∘ (⇑E ∘ ⇑cC) = (q ∘ ⇑E) ∘ ⇑cC := rfl
        _ = q ∘ ⇑cC := by rw [hEq]
        _ = segment z := hcq
        _ = q ∘ c' := hc'q.symm
  have hEd : (E : X → X) ∘ (dC : Icc (0 : ℝ) s → X) = d' := by
    apply hq.eq_of_comp_eq (E.continuous.comp dC.continuous) hd'cont _ b
    · simp [Function.comp_apply, hdb, hEx, hc'd']
    · calc q ∘ (⇑E ∘ ⇑dC) = (q ∘ ⇑E) ∘ ⇑dC := rfl
        _ = q ∘ ⇑dC := by rw [hEq]
        _ = segment w := hdq
        _ = q ∘ d' := hd'q.symm
  refine ⟨E, ⟨hEq, hEc, hEd⟩, fun E' ⟨hE'q, hE'c, _⟩ ↦ ?_⟩
  apply hEuniq
  refine ⟨hE'q, ?_⟩
  calc E' x₀ = E' (cC a) := by rw [hca]
    _ = ((E' : X → X) ∘ (cC : Icc (0 : ℝ) s → X)) a := rfl
    _ = c' a := by rw [hE'c]

end GrassmannianYangyang.Provider
