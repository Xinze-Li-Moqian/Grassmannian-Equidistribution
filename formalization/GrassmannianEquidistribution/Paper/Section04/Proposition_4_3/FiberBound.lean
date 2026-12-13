module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.AbsoluteSine
public import GrassmannianEquidistribution.Paper.Section04.Proposition_4_3.AngularFourier

/-!
# `eq:angular-bound` on a single unit tangent fibre
-/

@[expose] public noncomputable section

open Bundle Set TauCeti MeasureTheory Module Real
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution.UnitTangent

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]

local notation "SM" => UnitTangent I M
local notation "Frames" => OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace I x) ℂ
local notation "Θ" => AddCircle (2 * π)

variable [T2Space M] [MeasurableSpace (UnitTangent I M)] [BorelSpace (UnitTangent I M)]
  [SecondCountableTopology (UnitTangent I M)]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace I x)]

def meanSine (ν : Measure SM) : ℝ :=
  ∫ z, ∫ w, absoluteSine z w ∂ν ∂ν

theorem meanSine_map (p : Frames) (ρ : Measure Θ) [IsProbabilityMeasure ρ] :
    meanSine (ρ.map (framedDirection p)) = sineAverage ρ ρ := by
  have hc := (continuous_framedDirection_at p).measurable
  have hm := measurable_absoluteSine (I := I) (M := M)
  have := (Measure.isProbabilityMeasure_map_iff hc.aemeasurable (μ := ρ)).mpr inferInstance
  rw [meanSine, integral_map (f := fun z ↦ ∫ w, absoluteSine z w ∂ρ.map (framedDirection p))
    hc.aemeasurable hm.stronglyMeasurable.integral_prod_right'.aestronglyMeasurable]
  apply integral_congr_ae
  filter_upwards with θ
  rw [integral_map (f := absoluteSine (framedDirection p θ)) hc.aemeasurable
    (hm.comp ((measurable_const (a := framedDirection p θ)).prodMk measurable_id)).aestronglyMeasurable]
  exact integral_congr_ae (Filter.Eventually.of_forall (absoluteSine_frame p θ))

variable [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]

theorem meanSine_bound_and_rigidity (x : M) (ν : Measure SM) [IsProbabilityMeasure ν]
    (hx : ∀ᵐ z ∂ν, z.val.proj = x) (hr : ν.map (reversal I M) = ν) :
    meanSine ν ∈ Icc 0 (2 / π) ∧
      (meanSine ν = 2 / π → ν = (angularLaw (I := I) x : Measure SM)) := by
  let p : Frames := ⟨x, frameAtPoint x⟩
  obtain ⟨ρ, hρ⟩ := exists_angleMeasure p ν hx
  have hR : (ρ : Measure Θ).map (fun t ↦ t + (π : Θ)) = ρ :=
    angleMeasure_antipodal p ρ (by rwa [hρ])
  have e := meanSine_map p ρ
  rw [hρ] at e
  rw [e]
  refine ⟨⟨integral_nonneg fun _ ↦ integral_nonneg fun _ ↦ abs_nonneg _, sineAverage_le _⟩, ?_⟩
  intro he
  have h0 := angularMeasure_eq_haar_of_sineAverage _ hR he.ge
  rw [← hρ, h0]
  rfl

end GrassmannianEquidistribution.UnitTangent
