module

public import GrassmannianEquidistribution.Paper.Section03.Lemma_3_1.GapDerivative
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Gap
public import GrassmannianEquidistribution.Dynamics.Flow.Generator

/-!
# Angular integration by parts away from the pole

Both products extend continuously at zero because the original test
vanishes in a neighborhood of the pole.
-/

@[expose] public noncomputable section

open Filter Set MeasureTheory Real Finset
open scoped Topology

namespace GrassmannianEquidistribution
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _


theorem circle_derivative_integral {F G : Θ → ℂ} (hF : Continuous F) (hG : Continuous G)
    (hd : ∀ θ, HasDerivAt (fun t : ℝ ↦ F (θ + (t : Θ))) (G θ) 0) :
    ∫ θ, G θ ∂𝕙 = 0 := by
  let φ : Flow ℝ Θ := {
    toFun := fun t θ ↦ θ + (t : Θ)
    cont' := continuous_snd.add ((AddCircle.continuous_mk' _).comp continuous_fst)
    map_add' := fun t s θ ↦ by simp only [AddCircle.coe_add]; abel
    map_zero' := fun θ ↦ by simp }
  exact integral_generator_eq_zero (φ := φ)
    (fun t ↦ map_add_right_eq_self _ (t : Θ)) hF hG hd

private theorem circle_positive_continuous {F : Θ → ℂ} (hF : Continuous F)
    (h₀ : F =ᶠ[𝓝 0] 0) :
    Continuous (fun θ ↦ (radialHerglotz 1 θ - 1) * F θ) := by
  rw [continuous_iff_continuousAt]
  intro θ
  have h := continuousAt_positive_kernel_mul continuous_id hF zero_le_one
    (y := θ) (fun ht ↦ (show θ = 0 from ht).symm ▸ h₀)
  exact h.comp (f := fun x ↦ ((1 : ℝ),x)) (x := θ)
    (continuousAt_const.prodMk_nhds continuousAt_id)

theorem circle_herglotz_parts {F G : Θ → ℂ} (hF : Continuous F) (hG : Continuous G)
    (h₀ : F =ᶠ[𝓝 0] 0) (h₁ : G =ᶠ[𝓝 0] 0)
    (hd : ∀ θ, HasDerivAt (fun t : ℝ ↦ F (θ + (t : Θ))) (G θ) 0) :
    (∫ θ, angularHerglotzDerivative 1 1 θ * F θ ∂𝕙) +
      (∫ θ, (radialHerglotz 1 θ - 1) * G θ ∂𝕙) = 0 := by
  have hD : Continuous (fun θ ↦ angularHerglotzDerivative 1 1 θ * F θ) := by
    rw [continuous_iff_continuousAt]
    intro θ
    have h := continuousAt_kernel_mul continuous_id hF 1 zero_le_one (y := θ)
      (fun ht ↦ (show θ = 0 from ht).symm ▸ h₀)
    exact h.comp (f := fun x ↦ ((1 : ℝ),x)) (x := θ)
      (continuousAt_const.prodMk_nhds continuousAt_id)
  have hKG := circle_positive_continuous hG h₁
  rw [← integral_add (hD.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
    (hKG.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
  apply circle_derivative_integral (circle_positive_continuous hF h₀) (hD.add hKG)
  intro θ
  by_cases ht : θ = 0
  · subst θ
    have ha := h₀.self_of_nhds
    have hb := h₁.self_of_nhds
    simp only [Pi.add_apply, ha, hb, Pi.zero_apply, mul_zero, add_zero, zero_add]
    apply (hasDerivAt_const (0 : ℝ) (0 : ℂ)).congr_of_eventuallyEq
    have he : Tendsto (fun t : ℝ ↦ (t : Θ)) (𝓝 0) (𝓝 0) := by
      simpa using (AddCircle.continuous_mk' (2 * π)).tendsto (0 : ℝ)
    filter_upwards [he.eventually h₀] with t ht'
    simp [ht']
  · have hK : HasDerivAt (fun t : ℝ ↦ radialHerglotz 1 (θ + (t : Θ)))
        (angularHerglotzDerivative 1 1 θ) 0 := by
      have h := hasDerivAt_herglotz_boundary 0 (-θ) (by simpa using ht)
      simpa only [sub_neg_eq_add, AddCircle.coe_zero, zero_add, add_comm θ] using h
    have h := (hK.sub_const 1).mul (hd θ)
    simp only [AddCircle.coe_zero, add_zero] at h
    exact h

end GrassmannianEquidistribution
