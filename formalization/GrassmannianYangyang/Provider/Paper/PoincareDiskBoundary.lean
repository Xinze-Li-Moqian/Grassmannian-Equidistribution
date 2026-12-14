module

public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Module.RCLike.Real
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.UniformSpace.UniformEmbedding
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

public noncomputable section

open Complex Set
open scoped ComplexConjugate

namespace GrassmannianYangyang.Provider

local notation "OpenDisk" => Metric.ball (0 : ℂ) 1
local notation "ClosedDisk" => Metric.closedBall (0 : ℂ) 1
local notation "Circle" => Metric.sphere (0 : ℂ) 1

private def diskInclusion (z : OpenDisk) : ClosedDisk :=
  ⟨z.val, Metric.ball_subset_closedBall z.property⟩

private def diskDistance (z w : OpenDisk) : ℝ :=
  2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))

private def diskAutomorphism (a z : ℂ) : ℂ :=
  (z - a) / (1 - conj a * z)

private theorem diskDenominator_ne_zero {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) :
    1 - conj a * z ≠ 0 := by
  have hprod : ‖conj a * z‖ < 1 := by
    rw [norm_mul, Complex.norm_conj]
    exact (mul_le_of_le_one_right (norm_nonneg a) hz).trans_lt ha
  intro heq
  have h : conj a * z = 1 := (sub_eq_zero.mp heq).symm
  simp [h] at hprod

private theorem diskAutomorphism_norm_identity {a z : ℂ} (hdenom : 1 - conj a * z ≠ 0) :
    1 - ‖diskAutomorphism a z‖ ^ 2 =
      ((1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2)) / ‖1 - conj a * z‖ ^ 2 := by
  have hnorm : ‖1 - conj a * z‖ ≠ 0 := norm_ne_zero_iff.mpr hdenom
  rw [diskAutomorphism, norm_div, div_pow]
  apply (eq_div_iff (pow_ne_zero 2 hnorm)).2
  rw [sub_mul, one_mul, div_mul_cancel₀ _ (pow_ne_zero 2 hnorm)]
  simp only [Complex.sq_norm, Complex.normSq_apply, sub_re, sub_im, one_re, one_im,
    mul_re, mul_im, conj_re, conj_im]
  ring

private theorem diskAutomorphism_norm_le_one {a z : ℂ} (ha : ‖a‖ < 1)
    (hz : ‖z‖ ≤ 1) : ‖diskAutomorphism a z‖ ≤ 1 := by
  have h := diskAutomorphism_norm_identity (diskDenominator_ne_zero ha hz)
  have hnonneg : 0 ≤ (1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2) / ‖1 - conj a * z‖ ^ 2 :=
    div_nonneg (mul_nonneg (by nlinarith [norm_nonneg a]) (by nlinarith [norm_nonneg z]))
      (sq_nonneg _)
  rw [← h] at hnonneg
  nlinarith [norm_nonneg (diskAutomorphism a z)]

private theorem diskAutomorphism_norm_lt_one {a z : ℂ} (ha : ‖a‖ < 1)
    (hz : ‖z‖ < 1) : ‖diskAutomorphism a z‖ < 1 := by
  have hden := diskDenominator_ne_zero ha hz.le
  have h := diskAutomorphism_norm_identity hden
  have hpos : 0 < (1 - ‖a‖ ^ 2) * (1 - ‖z‖ ^ 2) / ‖1 - conj a * z‖ ^ 2 :=
    div_pos (mul_pos (by nlinarith [norm_nonneg a]) (by nlinarith [norm_nonneg z]))
      (sq_pos_of_pos (norm_pos_iff.mpr hden))
  rw [← h] at hpos
  nlinarith [norm_nonneg (diskAutomorphism a z)]

private theorem diskAutomorphism_boundary {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) :
    ‖z‖ = 1 ↔ ‖diskAutomorphism a z‖ = 1 := by
  have h := diskAutomorphism_norm_identity (diskDenominator_ne_zero ha hz)
  constructor
  · intro heq
    rw [heq] at h
    simp at h
    nlinarith [norm_nonneg (diskAutomorphism a z)]
  · intro heq
    by_contra hne
    exact (diskAutomorphism_norm_lt_one ha (lt_of_le_of_ne hz hne)).ne heq

private theorem diskAutomorphism_inverse {a z : ℂ} (ha : ‖a‖ < 1) (hz : ‖z‖ ≤ 1) :
    diskAutomorphism (-a) (diskAutomorphism a z) = z := by
  have hden := diskDenominator_ne_zero ha hz
  have hinv := diskDenominator_ne_zero (a := -a) (z := diskAutomorphism a z)
    (by simpa using ha) (diskAutomorphism_norm_le_one ha hz)
  unfold diskAutomorphism at hinv ⊢
  apply (div_eq_iff hinv).2
  rw [map_neg]
  have hden' : 1 - z * conj a ≠ 0 := by rwa [mul_comm z]
  field_simp [hden, hden']
  ring

private theorem norm_lt_one (z : OpenDisk) : ‖z.val‖ < 1 := by
  simpa only [Metric.mem_ball, dist_zero_right] using z.property

private theorem norm_le_one (z : ClosedDisk) : ‖z.val‖ ≤ 1 := by
  simpa only [Metric.mem_closedBall, dist_zero_right] using z.property

private def openDiskAutomorphism (a : ℂ) (ha : ‖a‖ < 1) : Equiv.Perm OpenDisk where
  toFun z := ⟨diskAutomorphism a z, by
    simpa only [Metric.mem_ball, dist_zero_right] using
      diskAutomorphism_norm_lt_one ha (norm_lt_one z)⟩
  invFun z := ⟨diskAutomorphism (-a) z, by
    simpa only [Metric.mem_ball, dist_zero_right] using
      diskAutomorphism_norm_lt_one (by simpa using ha) (norm_lt_one z)⟩
  left_inv z := Subtype.ext (diskAutomorphism_inverse ha (norm_lt_one z).le)
  right_inv z := Subtype.ext (by
    simpa using diskAutomorphism_inverse (a := -a) (by simpa using ha) (norm_lt_one z).le)

private def closedDiskAutomorphism (a : ℂ) (ha : ‖a‖ < 1) : ClosedDisk ≃ₜ ClosedDisk where
  toFun z := ⟨diskAutomorphism a z, by
    simpa only [Metric.mem_closedBall, dist_zero_right] using
      diskAutomorphism_norm_le_one ha (norm_le_one z)⟩
  invFun z := ⟨diskAutomorphism (-a) z, by
    simpa only [Metric.mem_closedBall, dist_zero_right] using
      diskAutomorphism_norm_le_one (by simpa using ha) (norm_le_one z)⟩
  left_inv z := Subtype.ext (diskAutomorphism_inverse ha (norm_le_one z))
  right_inv z := Subtype.ext (by
    simpa using diskAutomorphism_inverse (a := -a) (by simpa using ha) (norm_le_one z))
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact (continuous_subtypeVal.sub continuous_const).div
      (continuous_const.sub (continuous_const.mul continuous_subtypeVal))
      (fun z ↦ diskDenominator_ne_zero ha (norm_le_one z))
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact (continuous_subtypeVal.sub continuous_const).div
      (continuous_const.sub (continuous_const.mul continuous_subtypeVal))
      (fun z ↦ diskDenominator_ne_zero (by simpa using ha) (norm_le_one z))

private theorem diskAutomorphism_sub {a z w : ℂ}
    (hz : 1 - conj a * z ≠ 0) (hw : 1 - conj a * w ≠ 0) :
    diskAutomorphism a z - diskAutomorphism a w =
      (1 - conj a * a) * (z - w) / ((1 - conj a * z) * (1 - conj a * w)) := by
  unfold diskAutomorphism
  rw [div_sub_div (z - a) (w - a) hz hw]
  congr 1
  ring

private theorem diskAutomorphism_distance {a : ℂ} (ha : ‖a‖ < 1) (z w : OpenDisk) :
    diskDistance (openDiskAutomorphism a ha z) (openDiskAutomorphism a ha w) =
      diskDistance z w := by
  have hz := diskDenominator_ne_zero ha (norm_lt_one z).le
  have hw := diskDenominator_ne_zero ha (norm_lt_one w).le
  have ha' : 0 < 1 - ‖a‖ ^ 2 := by nlinarith [norm_nonneg a]
  have hz' : 0 < 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_nonneg z.val, norm_lt_one z]
  have hw' : 0 < 1 - ‖w.val‖ ^ 2 := by nlinarith [norm_nonneg w.val, norm_lt_one w]
  have hnorm : ‖1 - conj a * a‖ = 1 - ‖a‖ ^ 2 := by
    rw [Complex.conj_mul', ← Complex.ofReal_pow, ← Complex.ofReal_one, ← Complex.ofReal_sub,
      Complex.norm_real, Real.norm_eq_abs, abs_of_pos ha']
  unfold diskDistance
  congr 2
  change ‖diskAutomorphism a z - diskAutomorphism a w‖ /
      Real.sqrt ((1 - ‖diskAutomorphism a z‖ ^ 2) * (1 - ‖diskAutomorphism a w‖ ^ 2)) = _
  rw [diskAutomorphism_sub hz hw, norm_div, norm_mul, hnorm, norm_mul,
    diskAutomorphism_norm_identity hz, diskAutomorphism_norm_identity hw]
  rw [div_mul_div_comm]
  rw [show (1 - ‖a‖ ^ 2) * (1 - ‖z.val‖ ^ 2) * ((1 - ‖a‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) =
      (1 - ‖a‖ ^ 2) ^ 2 * ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)) by ring,
    ← mul_pow, Real.sqrt_div (by positivity), Real.sqrt_mul (sq_nonneg _),
    Real.sqrt_sq ha'.le, Real.sqrt_sq (mul_nonneg (norm_nonneg _) (norm_nonneg _))]
  have hscale : 0 < ‖1 - conj a * z.val‖ * ‖1 - conj a * w.val‖ :=
    mul_pos (norm_pos_iff.mpr hz) (norm_pos_iff.mpr hw)
  have hz'' : ‖1 - z.val * conj a‖ ≠ 0 := by rw [mul_comm z.val]; exact norm_ne_zero_iff.mpr hz
  have hw'' : ‖1 - w.val * conj a‖ ≠ 0 := by rw [mul_comm w.val]; exact norm_ne_zero_iff.mpr hw
  field_simp [ha'.ne', hscale.ne', hz'', hw'', (Real.sqrt_pos_of_pos (mul_pos hz' hw')).ne']

private def diskZero : OpenDisk := ⟨0, Metric.mem_ball_self zero_lt_one⟩

private theorem diskDistance_zero (z : OpenDisk) :
    diskDistance z diskZero = 2 * Real.arsinh (‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2)) := by
  simp [diskDistance, diskZero]

private theorem diskRadius_of_fixing_zero {F : Equiv.Perm OpenDisk}
    (hF : ∀ z w : OpenDisk, diskDistance (F z) (F w) = diskDistance z w)
    (hzero : F diskZero = diskZero) (z : OpenDisk) : ‖(F z).val‖ = ‖z.val‖ := by
  have h := hF z diskZero
  rw [hzero, diskDistance_zero, diskDistance_zero] at h
  have hquot : ‖(F z).val‖ / Real.sqrt (1 - ‖(F z).val‖ ^ 2) =
      ‖z.val‖ / Real.sqrt (1 - ‖z.val‖ ^ 2) := Real.arsinh_injective (by linarith only [h])
  have hp : 0 < 1 - ‖(F z).val‖ ^ 2 := by nlinarith [norm_nonneg (F z).val, norm_lt_one (F z)]
  have hq : 0 < 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_nonneg z.val, norm_lt_one z]
  have hsq := congrArg (fun x : ℝ ↦ x ^ 2) hquot
  rw [div_pow, div_pow, Real.sq_sqrt hp.le, Real.sq_sqrt hq.le] at hsq
  have hcross := (div_eq_div_iff hp.ne' hq.ne').mp hsq
  nlinarith [norm_nonneg (F z).val, norm_nonneg z.val]

private theorem diskEuclideanIsometry {F : Equiv.Perm OpenDisk}
    (hF : ∀ z w : OpenDisk, diskDistance (F z) (F w) = diskDistance z w)
    (hr : ∀ z : OpenDisk, ‖(F z).val‖ = ‖z.val‖) : Isometry F := by
  apply Isometry.of_dist_eq
  intro z w
  have h := hF z w
  unfold diskDistance at h
  rw [hr z, hr w] at h
  have he := Real.arsinh_injective (by linarith only [h] :
    Real.arsinh (‖(F z).val - (F w).val‖ /
      Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2))) =
    Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2))))
  have hz : 0 < 1 - ‖z.val‖ ^ 2 := by nlinarith [norm_nonneg z.val, norm_lt_one z]
  have hw : 0 < 1 - ‖w.val‖ ^ 2 := by nlinarith [norm_nonneg w.val, norm_lt_one w]
  simpa only [Subtype.dist_eq, dist_eq_norm] using
    (div_left_inj₀ (Real.sqrt_pos_of_pos (mul_pos hz hw)).ne').mp he

private theorem diskInclusion_isometry : Isometry diskInclusion :=
  Isometry.of_dist_eq fun _ _ ↦ rfl

private theorem diskInclusion_dense : DenseRange diskInclusion := by
  have hrange : (Subtype.val : ClosedDisk → ℂ) '' range diskInclusion = OpenDisk := by
    ext z
    constructor
    · rintro ⟨_, ⟨w, rfl⟩, rfl⟩
      exact w.property
    · intro hz
      exact ⟨diskInclusion ⟨z, hz⟩, ⟨⟨z, hz⟩, rfl⟩, rfl⟩
  intro z
  rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, hrange,
    closure_ball _ one_ne_zero]
  exact z.property

private theorem extendDiskMap (f : OpenDisk → OpenDisk) (hf : Isometry f) :
    ∃ k : ClosedDisk → ClosedDisk, Continuous k ∧
      ∀ z : OpenDisk, k (diskInclusion z) = diskInclusion (f z) := by
  let : CompleteSpace ClosedDisk :=
    Metric.isClosed_closedBall.completeSpace_coe
  let e := diskInclusion_isometry.isUniformInducing
  have h : UniformContinuous (diskInclusion ∘ f) :=
    (diskInclusion_isometry.comp hf).uniformContinuous
  exact ⟨(e.isDenseInducing diskInclusion_dense).extend (diskInclusion ∘ f),
    (uniformContinuous_uniformly_extend e diskInclusion_dense h).continuous,
    uniformly_extend_of_ind e diskInclusion_dense h⟩

private theorem extendEuclideanDiskIsometry (F : Equiv.Perm OpenDisk) (hf : Isometry F)
    (hr : ∀ z : OpenDisk, ‖(F z).val‖ = ‖z.val‖) :
    ∃ A : ClosedDisk ≃ₜ ClosedDisk,
      (∀ z : OpenDisk, A (diskInclusion z) = diskInclusion (F z)) ∧
      ∀ z : ClosedDisk, ‖(A z).val‖ = ‖z.val‖ := by
  have hinv : Isometry F.symm := Isometry.of_dist_eq (fun x y ↦ by
    simpa using (hf.dist_eq (F.symm x) (F.symm y)).symm)
  obtain ⟨k, hk, hkapply⟩ := extendDiskMap F hf
  obtain ⟨l, hl, hlapply⟩ := extendDiskMap F.symm hinv
  have hleft : l ∘ k = id := diskInclusion_dense.equalizer (hl.comp hk) continuous_id
    (funext fun x ↦ by simp [Function.comp_apply, hkapply, hlapply])
  have hright : k ∘ l = id := diskInclusion_dense.equalizer (hk.comp hl) continuous_id
    (funext fun x ↦ by simp [Function.comp_apply, hkapply, hlapply])
  have hnorm : (fun z : ClosedDisk ↦ ‖(k z).val‖) = fun z ↦ ‖z.val‖ :=
    diskInclusion_dense.equalizer (continuous_subtypeVal.comp hk).norm continuous_subtypeVal.norm
      (funext fun z ↦ by
        change ‖(k (diskInclusion z)).val‖ = ‖z.val‖
        rw [hkapply]
        exact hr z)
  exact ⟨⟨⟨k, l, congr_fun hleft, congr_fun hright⟩, hk, hl⟩, hkapply, congr_fun hnorm⟩

private def ExtendsToClosedDisk (F : Equiv.Perm OpenDisk) (A : ClosedDisk ≃ₜ ClosedDisk) : Prop :=
  (∀ z : OpenDisk, (A (diskInclusion z)).val = (F z).val) ∧
  ∀ z : ClosedDisk, ‖z.val‖ = 1 ↔ ‖(A z).val‖ = 1

private theorem diskExtension_unique {F : Equiv.Perm OpenDisk} {A B : ClosedDisk ≃ₜ ClosedDisk}
    (hA : ExtendsToClosedDisk F A) (hB : ExtendsToClosedDisk F B) : A = B := by
  apply Homeomorph.ext
  exact congr_fun (diskInclusion_dense.equalizer A.continuous B.continuous
    (funext fun z ↦ Subtype.ext ((hA.1 z).trans (hB.1 z).symm)))

private theorem diskExtension (F : Equiv.Perm OpenDisk)
    (hF : ∀ z w : OpenDisk, diskDistance (F z) (F w) = diskDistance z w) :
    ∃! A : ClosedDisk ≃ₜ ClosedDisk, ExtendsToClosedDisk F A := by
  let a := (F diskZero).val
  have ha : ‖a‖ < 1 := norm_lt_one (F diskZero)
  let G := F.trans (openDiskAutomorphism a ha)
  have hG : ∀ z w : OpenDisk, diskDistance (G z) (G w) = diskDistance z w :=
    fun z w ↦ (diskAutomorphism_distance ha (F z) (F w)).trans (hF z w)
  have hz : G diskZero = diskZero := Subtype.ext (by
    change diskAutomorphism a a = 0
    simp [diskAutomorphism])
  have hr := diskRadius_of_fixing_zero hG hz
  obtain ⟨K, hK, hnorm⟩ := extendEuclideanDiskIsometry G (diskEuclideanIsometry hG hr) hr
  have haNeg : ‖-a‖ < 1 := by simpa using ha
  let A := K.trans (closedDiskAutomorphism (-a) haNeg)
  have hA : ExtendsToClosedDisk F A := by
    constructor
    · intro z
      change diskAutomorphism (-a) (K (diskInclusion z)).val = (F z).val
      rw [hK z]
      exact diskAutomorphism_inverse ha (norm_lt_one (F z)).le
    · intro z
      change ‖z.val‖ = 1 ↔ ‖diskAutomorphism (-a) (K z).val‖ = 1
      rw [← hnorm z]
      exact diskAutomorphism_boundary haNeg (norm_le_one (K z))
  exact ⟨A, hA, fun B hB ↦ diskExtension_unique hB hA⟩

private def circleInclusion (z : Circle) : ClosedDisk :=
  ⟨z.val, Metric.sphere_subset_closedBall z.property⟩

private def restrictBoundary (A : ClosedDisk ≃ₜ ClosedDisk)
    (hA : ∀ z : ClosedDisk, ‖z.val‖ = 1 ↔ ‖(A z).val‖ = 1) : Circle ≃ₜ Circle := by
  let identify : Circle ≃ₜ {z : ClosedDisk // ‖z.val‖ = 1} :=
    { toFun := fun z ↦ ⟨circleInclusion z, by
        simpa only [circleInclusion, Metric.mem_sphere, dist_zero_right] using z.property⟩
      invFun := fun z ↦ ⟨z.val.val, by
        simpa only [Metric.mem_sphere, dist_zero_right] using z.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := (continuous_subtypeVal.subtype_mk _).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _ }
  exact (identify.trans (A.subtype hA)).trans identify.symm

universe u

/-- The closed-disk extension and its restriction to the circle are compatible with
the original group action. Both are determined by the open-disk maps. -/
theorem poincareDiskBoundary {Γ : Type u} [Group Γ] :
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let d : disk → disk → ℝ := fun z w ↦
      2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
    let preservesDistance : Equiv.Perm disk → Prop := fun F ↦
      ∀ z w : disk, d (F z) (F w) = d z w
    let extendsToClosedDisk : Equiv.Perm disk → (closedDisk ≃ₜ closedDisk) → Prop :=
      fun F A ↦
        (∀ z : disk, (A ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (F z).val) ∧
        ∀ z : closedDisk, ‖z.val‖ = 1 ↔ ‖(A z).val‖ = 1
    (∀ F : Equiv.Perm disk, preservesDistance F →
      ∃! A : closedDisk ≃ₜ closedDisk, extendsToClosedDisk F A) ∧
    ∀ action : Γ →* Equiv.Perm disk, (∀ a : Γ, preservesDistance (action a)) →
      ∃! extension : (Γ →* (closedDisk ≃ₜ closedDisk)) × (Γ →* (circle ≃ₜ circle)),
        (∀ a : Γ, extendsToClosedDisk (action a) (extension.1 a)) ∧
        ∀ (a : Γ) (z : circle),
          (extension.1 a ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (extension.2 a z).val := by
  refine ⟨diskExtension, ?_⟩
  intro action haction
  let F := fun a ↦ Classical.choose (diskExtension (action a) (haction a)).exists
  have hF (a : Γ) : ExtendsToClosedDisk (action a) (F a) :=
    Classical.choose_spec (diskExtension (action a) (haction a)).exists
  have hmul (a b : Γ) : F (a * b) = F a * F b := by
    apply diskExtension_unique (hF (a * b))
    constructor
    · intro z
      have hinner : F b (diskInclusion z) = diskInclusion (action b z) :=
        Subtype.ext (hF b |>.1 z)
      change (F a (F b (diskInclusion z))).val = (action (a * b) z).val
      rw [hinner, hF a |>.1, map_mul]
      rfl
    · intro z
      exact (hF b |>.2 z).trans (hF a |>.2 (F b z))
  have hone : F 1 = 1 := by
    apply diskExtension_unique (hF 1)
    constructor
    · intro z
      rw [map_one]
      rfl
    · intro z
      rfl
  let closedAction : Γ →* (ClosedDisk ≃ₜ ClosedDisk) :=
    { toFun := F, map_one' := hone, map_mul' := hmul }
  let boundary := fun a ↦ restrictBoundary (F a) (hF a |>.2)
  have hboundary (a : Γ) (z : Circle) : (boundary a z).val = (F a (circleInclusion z)).val := rfl
  let circleAction : Γ →* (Circle ≃ₜ Circle) :=
    { toFun := boundary
      map_one' := by
        apply Homeomorph.ext
        intro z
        apply Subtype.ext
        rw [hboundary, hone]
        rfl
      map_mul' := fun a b ↦ by
        apply Homeomorph.ext
        intro z
        apply Subtype.ext
        change (boundary (a * b) z).val = (boundary a (boundary b z)).val
        rw [hboundary, hboundary, hmul]
        have hinner : F b (circleInclusion z) = circleInclusion (boundary b z) :=
          Subtype.ext (hboundary b z).symm
        change (F a (F b (circleInclusion z))).val = (F a (circleInclusion (boundary b z))).val
        rw [hinner] }
  refine ⟨(closedAction, circleAction), ⟨hF, fun a z ↦ (hboundary a z).symm⟩, ?_⟩
  intro other hother
  have hclosed (a : Γ) : other.1 a = F a := diskExtension_unique (hother.1 a) (hF a)
  apply Prod.ext
  · exact MonoidHom.ext hclosed
  · apply MonoidHom.ext
    intro a
    apply Homeomorph.ext
    intro z
    apply Subtype.ext
    change (other.2 a z).val = (boundary a z).val
    calc
      _ = (other.1 a (circleInclusion z)).val := (hother.2 a z).symm
      _ = (F a (circleInclusion z)).val := by rw [hclosed]
      _ = _ := (hboundary a z).symm

end GrassmannianYangyang.Provider
