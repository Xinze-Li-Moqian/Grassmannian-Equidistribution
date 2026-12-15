module

import Grassmannian.Geometry.GeodesicCurrents.KleinCoverDisk

public import Grassmannian.Geometry.GeodesicCurrents.CurrentIntersection
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance

/-!
# Freeness of the diagonal deck action on linked endpoint pairs

Provides the disk deck homomorphism `deckDisk`, countability of the fundamental group of a
second-countable universal cover, and freeness of the diagonal boundary action on linked
endpoint pairs via uniqueness of the Klein-model chord intersection.
-/

@[expose] public noncomputable section

open Bundle Filter Function MeasureTheory Module Set TauCeti
open scoped ComplexConjugate ContDiff ENNReal Manifold Topology

namespace Grassmannian.Surfaces.MixedIntersectionBound

/-- The open unit disk in `ℂ`. -/
abbrev Disk := Metric.ball (0 : ℂ) 1
/-- The closed unit disk in `ℂ`. -/
abbrev ClosedDisk := Metric.closedBall (0 : ℂ) 1
/-- The unit circle in `ℂ`. -/
abbrev Circle := Metric.sphere (0 : ℂ) 1
/-- The space of unordered distinct boundary endpoint pairs on the unit circle. -/
abbrev Ends := {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

open Grassmannian.Surfaces.KleinCover
  (diskRatio diskRatio_eq_of_dist_eq toKlein fromKlein toKlein_norm_lt fromKlein_norm_lt
   toKlein_fromKlein fromKlein_toKlein linked_iff_chords_cross meetsChord_unique
   ideal_chord_transport disk_norm_lt_one)

/-- Countability of the deck group from a covering map with second-countable total space. -/
theorem countable_deck_of_cover {U M Γ : Type*} [TopologicalSpace U]
    [SecondCountableTopology U] [TopologicalSpace M] [Group Γ] [MulAction Γ U] [IsCancelSMul Γ U]
    {p : U → M} (hp : IsCoveringMap p) (hproj : ∀ (γ : Γ) (z : U), p (γ • z) = p z)
    (z₀ : U) :
    Countable Γ := by
  let fiber := p ⁻¹' {p z₀}
  let : DiscreteTopology fiber := (hp (p z₀)).discreteTopology_fiber
  let : Countable fiber := countable_of_Lindelof_of_discrete
  let point (γ : Γ) : fiber := ⟨γ • z₀, hproj γ z₀⟩
  exact (show Injective point from fun a b he ↦
    IsCancelSMul.right_cancel a b z₀ (congrArg Subtype.val he)).countable

/-- The deck action on the Poincaré open disk induced by `e : UniversalCover o ≃ₜ Disk`. -/
def deckDisk
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (o : M)
    [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]
    (e : UniversalCover o ≃ₜ Disk) :
    FundamentalGroup M o →* (Disk ≃ₜ Disk) where
  toFun δ := e.symm.trans ((Homeomorph.smul δ).trans e)
  map_one' := by ext z; simp
  map_mul' δ₁ δ₂ := by ext z; simp [mul_smul]

private theorem diskRatio_of_edist_eq {a b fa fb : Disk}
    (heq : ENNReal.ofReal (2 * Real.arsinh (‖fa.val - fb.val‖ /
        Real.sqrt ((1 - ‖fa.val‖ ^ 2) * (1 - ‖fb.val‖ ^ 2)))) =
      ENNReal.ofReal (2 * Real.arsinh (‖a.val - b.val‖ /
        Real.sqrt ((1 - ‖a.val‖ ^ 2) * (1 - ‖b.val‖ ^ 2))))) :
    diskRatio fa.val fb.val = diskRatio a.val b.val := by
  have hnn (x y : Disk) : 0 ≤ 2 * Real.arsinh (‖x.val - y.val‖ /
      Real.sqrt ((1 - ‖x.val‖ ^ 2) * (1 - ‖y.val‖ ^ 2))) :=
    mul_nonneg (by norm_num) (Real.arsinh_nonneg_iff.mpr (by positivity))
  exact diskRatio_eq_of_dist_eq (a := fa) (b := fb) (c := a) (d := b)
    ((ENNReal.ofReal_eq_ofReal_iff (hnn fa fb) (hnn a b)).mp heq)

/-- The diagonal deck action on ordered linked endpoint pairs is free. -/
theorem action_free_on_linked
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (k : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(k.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ Disk),
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
        (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
        (action : FundamentalGroup M o →* (Ends ≃ₜ Ends)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : Circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : Circle) (q : Ends),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val,
                (boundary δ a).val * (boundary δ b).val)) →
        ∀ (q : Ends × Ends), q ∈ (currentIntersection action).1 →
          ∀ (γ δ : FundamentalGroup M o),
            (action γ q.1, action γ q.2) = (action δ q.1, action δ q.2) → γ = δ := by
  dsimp only
  let I := 𝓘(ℝ, B)
  let : LocallyPathConnectedSpace M := I.locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := I.semilocallySimplyConnectedSpace M
  let : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace I x) :=
    ⟨(k.universalCover o).toRiemannianMetric⟩
  let : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨k.toRiemannianMetric⟩
  intro e hdist deck boundary action hdeck hbdry hact q hq γ δ hgd
  let η : FundamentalGroup M o := δ⁻¹ * γ
  have hcancel (r : Ends) : action δ⁻¹ (action δ r) = r := by
    rw [← Homeomorph.mul_apply, ← map_mul, inv_mul_cancel, map_one]; rfl
  have hfix₁ : action η q.1 = q.1 := by
    have h1 := congrArg (fun p : Ends × Ends ↦ action δ⁻¹ p.1) hgd
    simpa only [η, map_mul, Homeomorph.mul_apply, hcancel] using h1
  have hfix₂ : action η q.2 = q.2 := by
    have h2 := congrArg (fun p : Ends × Ends ↦ action δ⁻¹ p.2) hgd
    simpa only [η, map_mul, Homeomorph.mul_apply, hcancel] using h2
  obtain ⟨hne, w, hw₁, hw₂⟩ := (linked_iff_chords_cross action q).mp hq
  have hw_lt := disk_norm_lt_one w
  let z₀ : Disk := ⟨fromKlein w.val, Metric.mem_ball.mpr (by
    rw [dist_zero_right]
    exact fromKlein_norm_lt hw_lt)⟩
  have hz₀_klein : toKlein z₀.val = w.val := toKlein_fromKlein hw_lt
  let f : Disk → Disk := fun z ↦ e (η • e.symm z)
  have hf_deck (z : Disk) :
      (deck η ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (f z).val := by
    simpa only [f, Homeomorph.apply_symm_apply] using hdeck η (e.symm z)
  have hratio (a b : Disk) : diskRatio (f a).val (f b).val = diskRatio a.val b.val := by
    have hp : IsQuotientCoveringMap (UniversalCover.proj (x₀ := o)) (FundamentalGroup M o) :=
      UniversalCover.isQuotientCoveringMap
    have hloc : IsLocalRiemannianIsometry I I (UniversalCover.proj (x₀ := o)) :=
      k.isLocalRiemannianIsometry_universalCoverProj o
    have heq : Manifold.riemannianEDist I (η • e.symm a) (η • e.symm b) =
        Manifold.riemannianEDist I (e.symm a) (e.symm b) := by
      simpa using (hp.deckIsometry hloc η).riemannianEDist_eq (e.symm a) (e.symm b)
    rw [hdist (η • e.symm a) (η • e.symm b), hdist (e.symm a) (e.symm b)] at heq
    simp only [Homeomorph.apply_symm_apply] at heq
    exact diskRatio_of_edist_eq heq
  have htr (r : Ends) (hr : toKlein z₀.val + conj (toKlein z₀.val) * r.val.2 = r.val.1) :
      toKlein (f z₀).val + conj (toKlein (f z₀).val) * (action η r).val.2 = (action η r).val.1 := by
    obtain ⟨a, b, ha, hb, _, hab⟩ := r.property
    let ac : Circle := ⟨a, by rw [Metric.mem_sphere, dist_zero_right]; exact ha⟩
    let bc : Circle := ⟨b, by rw [Metric.mem_sphere, dist_zero_right]; exact hb⟩
    have hm : toKlein z₀.val + conj (toKlein z₀.val) * (ac.val * bc.val) = ac.val + bc.val := by
      simpa only [ac, bc, ← (Prod.mk.inj hab).1, ← (Prod.mk.inj hab).2] using hr
    have hact_r := hact η ac bc r hab.symm
    have ht := ideal_chord_transport (deck η) f (boundary η) hf_deck (hbdry η) hratio z₀ ac bc hm
    rw [hact_r]; exact ht
  let w' : Disk := ⟨toKlein (f z₀).val, Metric.mem_ball.mpr (by
    rw [dist_zero_right]
    exact toKlein_norm_lt (f z₀))⟩
  have hw' : w' = w := by
    apply meetsChord_unique hne _ _ hw₁ hw₂
    · rw [← hfix₁]
      exact htr q.1 (by rw [hz₀_klein]; exact hw₁)
    · rw [← hfix₂]
      exact htr q.2 (by rw [hz₀_klein]; exact hw₂)
  have hfz : f z₀ = z₀ := by
    apply Subtype.ext
    exact (fromKlein_toKlein (f z₀)).symm.trans (congrArg (fun v : Disk ↦ fromKlein v.val) hw')
  have hsmul : η • e.symm z₀ = (1 : FundamentalGroup M o) • e.symm z₀ := by
    rw [one_smul]
    exact e.injective (by simpa only [f, Homeomorph.apply_symm_apply] using hfz)
  have hη1 : η = 1 := IsCancelSMul.right_cancel η 1 (e.symm z₀) hsmul
  exact (inv_mul_eq_one.mp hη1).symm

end Grassmannian.Surfaces.MixedIntersectionBound
