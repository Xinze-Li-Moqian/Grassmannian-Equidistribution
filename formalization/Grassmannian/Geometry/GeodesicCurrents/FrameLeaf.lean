module

public import Grassmannian.Geometry.GeodesicCurrents.KleinCoverSection
public import Grassmannian.Geometry.GeodesicCurrents.KleinModel
public import Grassmannian.Geometry.GeodesicCurrents.ClosedCurveCurrent

@[expose] public section

open MeasureTheory Set
open scoped ENNReal ComplexConjugate Topology

namespace Grassmannian.Surfaces.Measures

noncomputable section

private def kleinFoot (l : KleinLine) : Disk :=
  ⟨l.val.1, by simpa only [Metric.mem_ball, dist_zero_right] using l.property.1⟩

private theorem onLine_kleinFoot (l : KleinLine) : onLine l (kleinFoot l) := by
  simp [onLine, kleinFoot]

private theorem continuous_kleinFoot : Continuous kleinFoot :=
  (continuous_fst.comp continuous_subtypeVal).subtype_mk _

/-- A line whose stabilizer acts cocompactly on the line has only finitely many
translates meeting a compact family of lines. Its counting current is Radon. -/
theorem regular_count_orbit_of_cocompact_stabilizer {Γ : Type*} [Group Γ]
    (d : Γ →* (Disk ≃ₜ Disk)) (a : Γ →* (KleinLine ≃ₜ KleinLine))
    (hproper : ∀ K : Set Disk, IsCompact K →
      {b : Γ | (d b '' K ∩ K).Nonempty}.Finite)
    (honLine : ∀ (b : Γ) (l : KleinLine) (x : Disk), onLine (a b l) (d b x) ↔ onLine l x)
    (l : KleinLine) (K : Set Disk) (hK : IsCompact K)
    (hcover : ∀ x : Disk, onLine l x → ∃ b : Γ, a b l = l ∧ d b x ∈ K) :
    ((Measure.count : Measure KleinLine).restrict (range fun b : Γ ↦ a b l)).Regular := by
  let _ := KleinCover.ends_locallyCompact
  let _ : LocallyCompactSpace KleinLine := endpointLineHomeo.symm.isClosedEmbedding.locallyCompactSpace
  have _ : SigmaCompactSpace KleinLine := sigmaCompactSpace_of_locallyCompact_secondCountable
  let S := range fun b : Γ ↦ a b l
  have _ : IsFiniteMeasureOnCompacts ((Measure.count : Measure KleinLine).restrict S) := by
    constructor
    intro T hT
    let B := K ∪ kleinFoot '' T
    let F := {b : Γ | (d b '' B ∩ B).Nonempty}
    have hF : F.Finite := hproper B (hK.union (hT.image continuous_kleinFoot))
    have hfin : (T ∩ S).Finite := (hF.image (fun b ↦ a b l)).subset (by
      rintro L ⟨hLT, b, rfl⟩
      let x := kleinFoot (a b l)
      let y := d b⁻¹ x
      have hby : d b y = x := by
        dsimp [y]
        rw [← Homeomorph.mul_apply, ← map_mul, mul_inv_cancel, map_one, Homeomorph.one_apply]
      have hyl : onLine l y := (honLine b l y).mp (hby.symm ▸ onLine_kleinFoot (a b l))
      obtain ⟨c, hcl, hcy⟩ := hcover y hyl
      have hbc : d (b * c⁻¹) (d c y) = x := by
        rw [← Homeomorph.mul_apply, ← map_mul, mul_assoc, inv_mul_cancel, mul_one, hby]
      have hbcL : a (b * c⁻¹) l = a b l := by
        have hinv : a c⁻¹ l = l := by
          calc
            a c⁻¹ l = a c⁻¹ (a c l) := congrArg (a c⁻¹) hcl.symm
            _ = l := by rw [← Homeomorph.mul_apply, ← map_mul, inv_mul_cancel, map_one, Homeomorph.one_apply]
        rw [map_mul, Homeomorph.mul_apply, hinv]
      refine ⟨b * c⁻¹, ⟨x, ⟨d c y, Or.inl hcy, hbc⟩, Or.inr ⟨_, hLT, rfl⟩⟩, hbcL⟩)
    rw [Measure.restrict_apply hT.isClosed.measurableSet]
    exact Measure.count_apply_lt_top.mpr hfin
  infer_instance

end

end Grassmannian.Surfaces.Measures
