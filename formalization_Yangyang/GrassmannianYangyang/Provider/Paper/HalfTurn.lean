module

public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.LineProbability
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.AngularCoordinates

/-!
# Angular probability on unoriented tangent lines

The angular integral descends to a half turn because the line projection
identifies antipodal directions. Full support is obtained from the area
probability and the support of the conditional unit-circle laws.
-/

public noncomputable section

open Bundle MeasureTheory Module Real Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric
open GrassmannianEquidistribution (UnitTangent exists_angular_reparametrization)
open GrassmannianEquidistribution (mixture mixture_open_pos)

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)
local notation "S" => UnitSphere g
local notation "Y" => TangentLines g
local notation "Λ" => (lineProbability g : Measure (TangentLines g))
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)

/-- Each nonempty open set of lines has positive mass under the projected mixture. -/
private theorem lineProbability_pos (U : Set Y) (hU : IsOpen U) (hU_nonempty : U.Nonempty) :
    0 < Λ U := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ : Measure.IsOpenPosMeasure (g.areaProbability : Measure M) := g.areaProbability_open_pos
  have : Measure.IsOpenPosMeasure (g.liouville : Measure S) := by
    change Measure.IsOpenPosMeasure (mixture g.areaProbability g.angular : Measure S)
    exact mixture_open_pos _ _ fun z ↦ ⟨z.val.proj, UnitTangent.angularLaw_support z⟩
  obtain ⟨y, hy⟩ := hU_nonempty
  obtain ⟨v, rfl⟩ := g.line_surjective y
  change 0 < Measure.map (lineProjection g) (g.liouville : Measure S) U
  rw [Measure.map_apply (lineProjection g).continuous.measurable hU.measurableSet]
  exact (hU.preimage (lineProjection g).continuous).measure_pos (g.liouville : Measure S) ⟨v, hy⟩

omit [CompactSpace M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Normalized angle in any orthonormal frame induces the same conditional law. -/
private theorem angularLaw_map_frame (x : M) : letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (e : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x),
      (angularLaw g x : Measure S) =
        Measure.map (UnitTangent.framedDirection (I := IB) (M := M) ⟨x, e⟩)
          AddCircle.haarAddCircle := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro e
  let e₀ := UnitTangent.frameAtPoint (I := IB) x
  obtain ⟨σ, hσ, hangle⟩ := exists_angular_reparametrization (e₀.trans e.symm)
  have hframe : UnitTangent.framedDirection (I := IB) (M := M) ⟨x, e₀⟩ =
      UnitTangent.framedDirection (I := IB) (M := M) ⟨x, e⟩ ∘ σ := by
    funext θ
    apply Subtype.ext
    apply TotalSpace.mk_inj.mpr
    exact (e.apply_symm_apply _).symm.trans (congrArg e (hangle θ))
  change Measure.map (UnitTangent.framedDirection (I := IB) (M := M) ⟨x, e₀⟩)
    AddCircle.haarAddCircle = _
  rw [hframe, ← Measure.map_map (UnitTangent.continuous_framedDirection_at _).measurable
    hσ.measurable, hσ.map_eq]

/-- Open-set positivity and the half-turn formula in an arbitrary orthonormal frame. -/
theorem halfTurn : letI : R := ⟨g.toRiemannianMetric⟩
    (∀ U : Set Y, IsOpen U → U.Nonempty → 0 < Λ U) ∧
    ∀ (x : M) (e : ℂ ≃ₗᵢ[ℝ] TangentSpace IB x) (f : C(Y, ℝ)),
      let h := fun t : ℝ ↦ f (lineProjection g (UnitTangent.framedDirection
        (I := IB) (M := M) ⟨x, e⟩ t))
      (∫ t in (0 : ℝ)..2 * π, h t) / (2 * π) = (∫ t in (0 : ℝ)..π, h t) / π ∧
      (∫ t in (0 : ℝ)..π, h t) / π =
        ∫ z, f (lineProjection g z) ∂(angularLaw g x : Measure S) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  refine ⟨lineProbability_pos g, ?_⟩
  intro x e f
  let p : OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace IB x) ℂ := ⟨x, e⟩
  let F : C(S, ℝ) := f.comp (lineProjection g)
  let h : ℝ → ℝ := fun t ↦ F (UnitTangent.framedDirection p t)
  change (∫ t in (0 : ℝ)..2 * π, h t) / (2 * π) = (∫ t in (0 : ℝ)..π, h t) / π ∧
    (∫ t in (0 : ℝ)..π, h t) / π = ∫ z, F z ∂(angularLaw g x : Measure S)
  have hperiod (t : ℝ) : h (t + π) = h t := by
    change F (UnitTangent.framedDirection p ((t + π : ℝ) : AddCircle (2 * π))) = _
    rw [AddCircle.coe_add, UnitTangent.framedDirection_add_pi]
    apply congrArg f
    exact ((g.line_eq_iff _ _).mpr (Or.inr rfl)).symm
  have hcont : Continuous h :=
    (F.continuous.comp (UnitTangent.continuous_framedDirection_at p)).comp
      (AddCircle.continuous_mk' (2 * π))
  have hsecond : (∫ t in π..2 * π, h t) = ∫ t in (0 : ℝ)..π, h t := by
    calc
      _ = (∫ t in (0 : ℝ)..π, h (t + π)) := by
        simpa only [zero_add, two_mul] using
          (intervalIntegral.integral_comp_add_right (a := (0 : ℝ)) (b := π) h π).symm
      _ = _ := intervalIntegral.integral_congr fun t _ ↦ hperiod t
  have hhalf : (∫ t in (0 : ℝ)..2 * π, h t) / (2 * π) =
      (∫ t in (0 : ℝ)..π, h t) / π := by
    have hfirst_integrable : IntervalIntegrable h volume 0 π := hcont.intervalIntegrable _ _
    have hsecond_integrable : IntervalIntegrable h volume Real.pi (2 * Real.pi) :=
      hcont.intervalIntegrable _ _
    have hadd :=
      intervalIntegral.integral_add_adjacent_intervals hfirst_integrable hsecond_integrable
    rw [← hadd, hsecond, ← two_mul]
    exact mul_div_mul_left _ _ two_ne_zero
  refine ⟨hhalf, hhalf.symm.trans ?_⟩
  rw [angularLaw_map_frame g x e,
    integral_map (UnitTangent.continuous_framedDirection_at p).measurable.aemeasurable
      F.continuous.aestronglyMeasurable, AddCircle.integral_haarAddCircle,
    ← AddCircle.integral_preimage (2 * π) 0, intervalIntegral.integral_of_le (by positivity)]
  simp only [zero_add, smul_eq_mul, div_eq_inv_mul, h]

end GrassmannianYangyang.Provider
