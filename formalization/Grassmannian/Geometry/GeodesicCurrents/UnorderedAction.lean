module

public import Grassmannian.Geometry.GeodesicCurrents.GeodesicCurrent

public noncomputable section

open Set Topology TopologicalSpace

namespace Grassmannian.Surfaces

local notation "Circle" => Metric.sphere (0 : ℂ) 1
local notation "Ends" => {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

private def pairCoefficients (p : Circle × Circle) : ℂ × ℂ :=
  (p.1.val + p.2.val, p.1.val * p.2.val)

private abbrev Pairs := Set.range pairCoefficients

private def coefficients (p : Circle × Circle) : Pairs :=
  ⟨pairCoefficients p, mem_range_self p⟩

private theorem coefficients_quotient : IsQuotientMap coefficients := by
  have hc : Continuous coefficients :=
    ((continuous_subtypeVal.comp continuous_fst).add (continuous_subtypeVal.comp continuous_snd)
      |>.prodMk ((continuous_subtypeVal.comp continuous_fst).mul
        (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
  exact (hc.isClosedMap).isQuotientMap hc
    (fun ⟨_, h⟩ ↦ let ⟨p, hp⟩ := h; ⟨p, Subtype.ext hp⟩)

private theorem coefficients_eq {p q : Circle × Circle}
    (h : pairCoefficients p = pairCoefficients q) :
    p = q ∨ p = q.swap := by
  have hsum : p.1.val + p.2.val = q.1.val + q.2.val := congrArg Prod.fst h
  have hprod : p.1.val * p.2.val = q.1.val * q.2.val := congrArg Prod.snd h
  have hz : (p.1.val - q.1.val) * (p.1.val - q.2.val) = 0 := by
    calc
      _ = p.1.val ^ 2 - (q.1.val + q.2.val) * p.1.val + q.1.val * q.2.val := by ring
      _ = 0 := by rw [← hsum, ← hprod]; ring
  rcases mul_eq_zero.mp hz with he | he
  · have h1 := sub_eq_zero.mp he
    exact Or.inl (Prod.ext (Subtype.ext h1) (Subtype.ext (by rwa [h1, add_right_inj] at hsum)))
  · have h1 := sub_eq_zero.mp he
    refine Or.inr (Prod.ext (Subtype.ext h1) (Subtype.ext ?_))
    rw [h1, add_comm q.1.val, add_right_inj] at hsum
    exact hsum

private def mapCoefficients (f : Circle ≃ₜ Circle) (x : Pairs) : Pairs :=
  coefficients (Prod.map f f (Classical.choose x.property))

private theorem mapCoefficients_pair (f : Circle ≃ₜ Circle) (p : Circle × Circle) :
    mapCoefficients f (coefficients p) = coefficients (Prod.map f f p) := by
  have h := Classical.choose_spec (coefficients p).property
  rcases coefficients_eq h with he | he
  · unfold mapCoefficients
    rw [he]
  · unfold mapCoefficients
    rw [he]
    exact Subtype.ext (Prod.ext (add_comm _ _) (mul_comm _ _))

private theorem continuous_mapCoefficients (f : Circle ≃ₜ Circle) :
    Continuous (mapCoefficients f) := by
  apply coefficients_quotient.continuous_iff.mpr
  change Continuous (fun p ↦ mapCoefficients f (coefficients p))
  simp_rw [mapCoefficients_pair]
  exact coefficients_quotient.continuous.comp (f.continuous.prodMap f.continuous)

private def includeEnds (q : Ends) : Pairs :=
  ⟨q.val, by
    obtain ⟨a, b, ha, hb, _, hq⟩ := q.property
    exact ⟨(⟨a, by simpa only [Metric.mem_sphere, dist_zero_right] using ha⟩,
      ⟨b, by simpa only [Metric.mem_sphere, dist_zero_right] using hb⟩), hq⟩⟩

private theorem exists_pair (q : Ends) :
    ∃ a b : Circle, a ≠ b ∧ includeEnds q = coefficients (a, b) := by
  obtain ⟨a, b, ha, hb, hab, hq⟩ := q.property
  refine ⟨⟨a, by simpa only [Metric.mem_sphere, dist_zero_right] using ha⟩,
    ⟨b, by simpa only [Metric.mem_sphere, dist_zero_right] using hb⟩,
    fun he ↦ hab (congrArg Subtype.val he), Subtype.ext hq.symm⟩

private def mapEnds (f : Circle ≃ₜ Circle) (q : Ends) : Ends :=
  ⟨(mapCoefficients f (includeEnds q)).val, by
    obtain ⟨a, b, hab, hq⟩ := exists_pair q
    rw [hq, mapCoefficients_pair]
    exact ⟨(f a).val, (f b).val,
      by simpa only [Metric.mem_sphere, dist_zero_right] using (f a).property,
      by simpa only [Metric.mem_sphere, dist_zero_right] using (f b).property,
      fun h ↦ hab (f.injective (Subtype.ext h)), rfl⟩⟩

private theorem mapEnds_val (f : Circle ≃ₜ Circle) (q : Ends) (a b : Circle)
    (h : q.val = pairCoefficients (a, b)) :
    (mapEnds f q).val = pairCoefficients (f a, f b) := by
  change (mapCoefficients f (includeEnds q)).val = _
  rw [show includeEnds q = coefficients (a, b) from Subtype.ext h, mapCoefficients_pair]
  rfl

private def endsHomeomorph (f : Circle ≃ₜ Circle) : Ends ≃ₜ Ends where
  toFun := mapEnds f
  invFun := mapEnds f.symm
  left_inv q := by
    obtain ⟨a, b, _, hq⟩ := exists_pair q
    have hv : q.val = pairCoefficients (a, b) := by
      simpa only [includeEnds, coefficients] using congrArg Subtype.val hq
    apply Subtype.ext
    rw [mapEnds_val f.symm _ (f a) (f b) (mapEnds_val f q a b hv)]
    simpa only [Homeomorph.symm_apply_apply, Homeomorph.apply_symm_apply] using hv.symm
  right_inv q := by
    obtain ⟨a, b, _, hq⟩ := exists_pair q
    have hv : q.val = pairCoefficients (a, b) := by
      simpa only [includeEnds, coefficients] using congrArg Subtype.val hq
    apply Subtype.ext
    rw [mapEnds_val f _ (f.symm a) (f.symm b) (mapEnds_val f.symm q a b hv)]
    simpa only [Homeomorph.symm_apply_apply, Homeomorph.apply_symm_apply] using hv.symm
  continuous_toFun :=
    (continuous_subtypeVal.comp ((continuous_mapCoefficients f).comp
      (continuous_subtypeVal.subtype_mk _))).subtype_mk _
  continuous_invFun :=
    (continuous_subtypeVal.comp ((continuous_mapCoefficients f.symm).comp
      (continuous_subtypeVal.subtype_mk _))).subtype_mk _

/-- Boundary homeomorphisms act on distinct unordered pairs of ideal endpoints. -/
def unorderedEndpointAction {Γ : Type*} [Group Γ]
    (boundary : Γ →* (Circle ≃ₜ Circle)) : Γ →* (Ends ≃ₜ Ends) where
  toFun δ := endsHomeomorph (boundary δ)
  map_one' := by
    apply Homeomorph.ext
    intro q
    obtain ⟨a, b, _, hq⟩ := exists_pair q
    have hv : q.val = pairCoefficients (a, b) := by
      simpa only [includeEnds, coefficients] using congrArg Subtype.val hq
    apply Subtype.ext
    change (mapEnds (boundary 1) q).val = q.val
    rw [mapEnds_val _ _ a b hv, map_one]
    exact hv.symm
  map_mul' δ γ := by
    apply Homeomorph.ext
    intro q
    obtain ⟨a, b, _, hq⟩ := exists_pair q
    have hv : q.val = pairCoefficients (a, b) := by
      simpa only [includeEnds, coefficients] using congrArg Subtype.val hq
    apply Subtype.ext
    change (mapEnds (boundary (δ * γ)) q).val =
      (mapEnds (boundary δ) (mapEnds (boundary γ) q)).val
    rw [mapEnds_val _ _ a b hv, mapEnds_val _ _ (boundary γ a) (boundary γ b)
      (mapEnds_val _ _ a b hv), map_mul]
    rfl

theorem unorderedEndpointAction_val {Γ : Type*} [Group Γ]
    (boundary : Γ →* (Circle ≃ₜ Circle)) (δ : Γ) (a b : Circle) (q : Ends)
    (hq : q.val = (a.val + b.val, a.val * b.val)) :
    (unorderedEndpointAction boundary δ q).val =
      ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val) :=
  mapEnds_val _ _ _ _ hq

end Grassmannian.Surfaces
