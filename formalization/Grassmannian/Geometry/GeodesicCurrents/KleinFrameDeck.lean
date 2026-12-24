module

public import Grassmannian.Geometry.GeodesicCurrents.FrameCayley
public import Grassmannian.Geometry.GeodesicCurrents.FrameIncidence
public import Grassmannian.Geometry.GeodesicCurrents.FrameQuotient
public import Grassmannian.Geometry.GeodesicCurrents.FrameDynamics
public import Mathlib.Analysis.Complex.UpperHalfPlane.FixedPoints

@[expose] public noncomputable section

open Complex Set
open scoped Matrix MatrixGroups UpperHalfPlane Topology

namespace Grassmannian.Surfaces.Measures

open ClosingMatrix

/-- Cayley and Klein coordinates on the upper half-plane. -/
def halfPlaneKlein : ℍ ≃ₜ Disk := cayleyHomeo.symm.trans kleinDiskHomeo

/-- The action of real determinant-one matrices on the Klein disk. -/
def kleinFrameAction : Frame →* (Disk ≃ₜ Disk) where
  toFun g := (halfPlaneKlein.symm.trans (Homeomorph.smul g)).trans halfPlaneKlein
  map_one' := by ext z; simp
  map_mul' g h := by ext z; simp [mul_smul]

theorem kleinFrameAction_apply (g : Frame) (z : ℍ) :
    kleinFrameAction g (halfPlaneKlein z) = halfPlaneKlein (g • z) := by
  simp [kleinFrameAction]

theorem kleinFrameAction_surjects_isometries (D : Disk ≃ₜ Disk)
    (hD : ∀ x y, kleinCoshSq (D x) (D y) = kleinCoshSq x y)
    (harea : ∀ x y z : Disk, 0 < kleinArea (y.val - x.val) (z.val - x.val) →
      0 < kleinArea ((D y).val - (D x).val) ((D z).val - (D x).val)) :
    ∃ g : Frame, kleinFrameAction g = D := by
  obtain ⟨a, u, hu⟩ := klein_isometry_is_holomorphic D hD harea
  obtain ⟨g, hg⟩ := exists_real_matrix_of_disk_mobius a u
  refine ⟨g, Homeomorph.ext ?_⟩
  intro x
  obtain ⟨z, rfl⟩ := halfPlaneKlein.surjective x
  rw [kleinFrameAction_apply]
  apply halfPlaneKlein.symm.injective
  simp only [Homeomorph.symm_apply_apply]
  apply UpperHalfPlane.ext
  let w := cayleyHomeo.symm z
  change (↑(g • z) : ℂ) =
    cayleyFun (kleinDiskHomeo.symm (D (kleinDiskHomeo (cayleyHomeo.symm z)))).val
  rw [hu, cayleyFun]
  simpa [w] using hg w

private theorem frame_acts_trivially_iff (g : Frame) :
    (∀ z : ℍ, g • z = z) ↔ g = 1 ∨ g = -1 := by
  constructor
  · intro h
    have he (z : ℍ) : (g 0 0 : ℂ) * (z : ℂ) + (g 0 1 : ℂ) =
        (z : ℂ) * ((g 1 0 : ℂ) * (z : ℂ) + (g 1 1 : ℂ)) := by
      have hh := UpperHalfPlane.coe_specialLinearGroup_apply g z
      rw [h z] at hh
      exact ((div_eq_iff (by simpa [UpperHalfPlane.denom] using
        UpperHalfPlane.denom_ne_zero g z)).mp hh.symm)
    let z₂ : ℍ := ⟨2 * I, by norm_num [Complex.mul_im]⟩
    have hr₁ := congrArg Complex.re (he UpperHalfPlane.I)
    have hi₁ := congrArg Complex.im (he UpperHalfPlane.I)
    have hr₂ := congrArg Complex.re (he z₂)
    norm_num [z₂, Complex.mul_re, Complex.mul_im] at hr₁ hi₁ hr₂
    have hc : g 1 0 = 0 := by linarith
    have hb : g 0 1 = 0 := by linarith
    have hd : g 1 1 = g 0 0 := by linarith
    have hm : g 0 0 * g 0 0 = 1 := by
      have hg : (g : Matrix (Fin 2) (Fin 2) ℝ).det = 1 := g.property
      rw [Matrix.det_fin_two] at hg
      change g 0 0 * g 1 1 - g 0 1 * g 1 0 = 1 at hg
      simpa [hb, hc, hd] using hg
    rw [mul_self_eq_one_iff] at hm
    rcases hm with ha | ha
    · left
      apply Subtype.ext
      ext i j
      fin_cases i <;> fin_cases j <;> simp [ha, hb, hc, hd]
    · right
      apply Subtype.ext
      ext i j
      fin_cases i <;> fin_cases j <;> simp [ha, hb, hc, hd]
  · rintro (rfl | rfl) z
    · exact one_smul _ _
    · change ((-(1 : Matrix.GeneralLinearGroup (Fin 2) ℝ)) • z) = z
      rw [UpperHalfPlane.neg_smul, one_smul]

theorem kleinFrameAction_eq_iff (g h : Frame) :
    kleinFrameAction g = kleinFrameAction h ↔ g = h ∨ g = -h := by
  have triv : ∀ s : Frame, kleinFrameAction s = 1 ↔ ∀ z : ℍ, s • z = z := by
    intro s
    constructor
    · intro hh z
      apply halfPlaneKlein.injective
      rw [← kleinFrameAction_apply, hh, Homeomorph.one_apply]
    · intro hh
      apply Homeomorph.ext
      intro z
      obtain ⟨x, rfl⟩ := halfPlaneKlein.surjective z
      rw [kleinFrameAction_apply, hh, Homeomorph.one_apply]
  have he : kleinFrameAction g = kleinFrameAction h ↔ kleinFrameAction (g * h⁻¹) = 1 := by
    rw [map_mul, map_inv, mul_inv_eq_one]
  rw [he, triv, frame_acts_trivially_iff]
  constructor
  · rintro (hh | hh)
    · exact Or.inl (mul_inv_eq_one.mp hh)
    · exact Or.inr (by
        have he := congrArg (· * h) hh
        simpa using he)
  · rintro (rfl | rfl)
    · simp
    · simp

variable {Γ : Type*} [Group Γ]

/-- Determinant-one lifts of all disk deck transformations. -/
def frameDeck (D : Γ →* (Disk ≃ₜ Disk)) : Subgroup Frame :=
  D.range.comap kleinFrameAction

/-- The disk deck transformation represented by a frame deck element. -/
def frameDeckLabel (D : Γ →* (Disk ≃ₜ Disk)) (g : frameDeck D) : Γ :=
  Classical.choose g.property

theorem frameDeckLabel_spec (D : Γ →* (Disk ≃ₜ Disk)) (g : frameDeck D) :
    D (frameDeckLabel D g) = kleinFrameAction g.val :=
  Classical.choose_spec g.property

theorem frameDeckLabel_surjective (D : Γ →* (Disk ≃ₜ Disk)) (hD : Function.Injective D)
    (hlift : ∀ b, ∃ g, kleinFrameAction g = D b) :
    Function.Surjective (frameDeckLabel D) := by
  intro b
  obtain ⟨g, hg⟩ := hlift b
  let s : frameDeck D := ⟨g, b, hg.symm⟩
  exact ⟨s, hD ((frameDeckLabel_spec D s).trans hg)⟩

theorem frameDeckLabel_finite (D : Γ →* (Disk ≃ₜ Disk)) (b : Γ) :
    ((frameDeckLabel D) ⁻¹' {b}).Finite := by
  let S := ((frameDeckLabel D) ⁻¹' {b})
  rcases S.eq_empty_or_nonempty with hS | ⟨g, hg⟩
  · change S.Finite
    rw [hS]
    exact Set.finite_empty
  have hsub : Subtype.val '' S ⊆ {g.val, -g.val} := by
    rintro _ ⟨h, hh, rfl⟩
    have hsame : kleinFrameAction h.val = kleinFrameAction g.val := by
      rw [← frameDeckLabel_spec, ← frameDeckLabel_spec,
        show frameDeckLabel D h = b from hh, show frameDeckLabel D g = b from hg]
    simpa using (kleinFrameAction_eq_iff _ _).mp hsame
  exact ((Set.toFinite _).subset hsub).of_finite_image Subtype.val_injective.injOn

theorem countable_frameDeck [Countable Γ] (D : Γ →* (Disk ≃ₜ Disk)) : Countable (frameDeck D) := by
  have h : (⋃ b : Γ, (frameDeckLabel D) ⁻¹' {b}).Countable :=
    Set.countable_iUnion (fun b ↦ (frameDeckLabel_finite D b).countable)
  have hu : (⋃ b : Γ, (frameDeckLabel D) ⁻¹' {b}) = Set.univ := by ext g; simp
  rw [hu] at h
  exact Set.countable_univ_iff.mp h

theorem neg_one_mem_frameDeck (D : Γ →* (Disk ≃ₜ Disk)) : (-1 : Frame) ∈ frameDeck D := by
  exact ⟨1, (map_one D).trans (((kleinFrameAction_eq_iff (-1) 1).mpr (Or.inr rfl)).trans
    (map_one kleinFrameAction)).symm⟩

theorem frameDeck_action (D : Γ →* (Disk ≃ₜ Disk)) (g : frameDeck D) (z : ℍ) :
    halfPlaneKlein (g.val • z) = D (frameDeckLabel D g) (halfPlaneKlein z) := by
  rw [frameDeckLabel_spec, kleinFrameAction_apply]

theorem frameDeck_proper (D : Γ →* (Disk ≃ₜ Disk))
    (hproper : ∀ K : Set Disk, IsCompact K → {b : Γ | (D b '' K ∩ K).Nonempty}.Finite) :
    ProperlyDiscontinuousSMul (frameDeck D) Frame := by
  let e := halfPlaneKlein
  let act (b : Γ) (z : ℍ) := e.symm (D b (e z))
  refine frameAction_properlyDiscontinuous_of_finite_lifts act (frameDeck D)
    (frameDeckLabel D) ?_ (fun g z ↦ e.injective ?_) (frameDeckLabel_finite D)
  · intro K hK
    apply (hproper (e '' K) (hK.image e.continuous)).subset
    rintro b ⟨x, ⟨y, hy, rfl⟩, hx⟩
    exact ⟨e (act b y), ⟨e y, mem_image_of_mem _ hy, (e.apply_symm_apply _).symm⟩, mem_image_of_mem _ hx⟩
  · simpa [act, e] using frameDeck_action D g z

theorem frameBase_mul (g h : Frame) :
    frameBase (g * h) = kleinFrameAction g (frameBase h) := by
  change halfPlaneKlein ((g * h) • UpperHalfPlane.I) =
    kleinFrameAction g (halfPlaneKlein (h • UpperHalfPlane.I))
  rw [mul_smul, kleinFrameAction_apply]

theorem frameDeck_base (D : Γ →* (Disk ≃ₜ Disk)) (g : frameDeck D) (h : Frame) :
    frameBase (g.val * h) = D (frameDeckLabel D g) (frameBase h) := by
  rw [frameBase_mul, frameDeckLabel_spec]

theorem frameDeck_line (D : Γ →* (Disk ≃ₜ Disk)) (a : Γ →* (KleinLine ≃ₜ KleinLine))
    (hon : ∀ b l x, onLine (a b l) (D b x) ↔ onLine l x)
    (g : frameDeck D) (h : Frame) :
    frameLine (g.val * h) = a (frameDeckLabel D g) (frameLine h) := by
  let z (t : ℝ) := frameBase ((g.val * h) * frameTranslation t)
  have hne : z 0 ≠ z 1 := fun he ↦ zero_ne_one (frameBase_translate_injective _ he)
  have hline (t : ℝ) : onLine (a (frameDeckLabel D g) (frameLine h)) (z t) := by
    unfold z
    rw [mul_assoc, frameDeck_base, hon]
    exact onLine_frameBase_translate h t
  exact kleinLine_eq_of_two_points hne (onLine_frameBase_translate _ _)
    (onLine_frameBase_translate _ _) (hline 0) (hline 1)

/-- A frame-period return gives a nonidentity deck element fixing the line,
and a compact fundamental segment for that cyclic stabilizer action. -/
theorem frameDeck_period_axis (D : Γ →* (Disk ≃ₜ Disk)) (a : Γ →* (KleinLine ≃ₜ KleinLine))
    (hon : ∀ b l x, onLine (a b l) (D b x) ↔ onLine l x)
    (h : Frame) {P : ℝ} (hP : 0 < P)
    (hper : quotientFrameFlow (frameDeck D) P (frameQuotientMk _ h) = frameQuotientMk _ h) :
    (∃ b : Γ, b ≠ 1 ∧ a b (frameLine h) = frameLine h) ∧
    ∃ K : Set Disk, IsCompact K ∧
      ∀ x : Disk, onLine (frameLine h) x →
        ∃ b : Γ, a b (frameLine h) = frameLine h ∧ D b x ∈ K := by
  rw [quotientFrameFlow_mk, frameQuotientMk_eq_iff] at hper
  obtain ⟨g, hg⟩ := hper
  have hab : a (frameDeckLabel D g) (frameLine h) = frameLine h := by
    rw [← frameDeck_line D a hon, ← hg, frameLine_translate]
  have hnot : frameDeckLabel D g ≠ 1 := by
    intro he
    have hs : kleinFrameAction g.val = kleinFrameAction 1 := by
      rw [← frameDeckLabel_spec, he, map_one, map_one]
    rcases (kleinFrameAction_eq_iff _ _).mp hs with hg' | hg'
    · rw [hg', one_mul] at hg
      have ht := congrArg frameTime hg
      rw [frameTime_translate] at ht
      linarith
    · rw [hg', neg_mul, one_mul] at hg
      have ht := congrArg frameTime hg
      rw [frameTime_translate, frameTime_neg] at ht
      linarith
  refine ⟨⟨_, hnot, hab⟩, ?_⟩
  let f (t : ℝ) := frameBase (h * frameTranslation t)
  have hf : Continuous f := continuous_frameBase.comp (continuous_const.mul continuous_frameTranslation)
  refine ⟨f '' Icc 0 P, isCompact_Icc.image hf, ?_⟩
  have hone (t : ℝ) : g.val * (h * frameTranslation t) = h * frameTranslation (P + t) := by
    rw [← mul_assoc, ← hg, mul_assoc, ← frameTranslation_mul]
  have hshift (n : ℤ) (t : ℝ) :
      (g ^ n).val * (h * frameTranslation t) = h * frameTranslation (t + (n : ℝ) * P) := by
    induction n using Int.induction_on generalizing t with
    | zero => simp
    | succ n ih =>
      rw [zpow_add_one, Subgroup.coe_mul, mul_assoc, hone, ih]
      push_cast
      ring_nf
    | pred n ih =>
      have hh : g.val⁻¹ * (h * frameTranslation t) = h * frameTranslation (t - P) := by
        apply mul_left_cancel (a := g.val)
        rw [← mul_assoc, mul_inv_cancel, one_mul, hone]
        congr 2
        ring
      have he : (g ^ (-(n : ℤ) - 1)).val * (h * frameTranslation t) =
          (g ^ (-(n : ℤ))).val * (h * frameTranslation (t - P)) := by
        rw [zpow_sub_one, Subgroup.coe_mul, Subgroup.coe_inv, mul_assoc, hh]
      rw [he, ih]
      push_cast
      ring_nf
  intro x hx
  obtain ⟨t, ht⟩ := exists_frameBase_translate_of_onLine h x hx
  let n : ℤ := -⌊t / P⌋
  have hm : t + (n : ℝ) * P ∈ Icc 0 P := by
    have hl := (Int.floor_le (t / P))
    have hu := (Int.lt_floor_add_one (t / P))
    rw [le_div_iff₀ hP] at hl
    rw [div_lt_iff₀ hP] at hu
    constructor <;> dsimp [n] <;> push_cast <;> linarith
  refine ⟨frameDeckLabel D (g ^ n), ?_, ?_⟩
  · have he := hshift n 0
    rw [frameTranslation_zero, mul_one, zero_add] at he
    rw [← frameDeck_line D a hon, he, frameLine_translate]
  · rw [← ht, ← frameDeck_base, hshift]
    exact ⟨_, hm, rfl⟩


end Grassmannian.Surfaces.Measures
