-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularCoordinates.lean (last changed 7f9e95840c, sha256 899196f1d41e25e65cd8d2495ec4007c48a94ca7b5a0867371c5f27faf3fd6aa).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.Circle
public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.Moments

/-!
# Measuring angles in a tangent circle

Every measure carried by a single fibre has a unique representative
in any chosen orthonormal frame over that point.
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

omit [IsManifold I ∞ M] in
theorem framedDirection_injective (p : Frames) : Function.Injective (framedDirection p) := by
  intro x y h
  have e : angularVector x = angularVector y :=
    p.frame.injective (TotalSpace.mk_inj.mp (congrArg Subtype.val h))
  have hp : 2 * π ≠ 0 := by positivity
  apply (AddCircle.homeomorphCircle hp).injective
  rw [AddCircle.homeomorphCircle_apply, AddCircle.homeomorphCircle_apply]
  exact Subtype.ext e

omit [IsManifold I ∞ M] in
theorem framedDirection_range (p : Frames) (z : SM) (h : z.val.proj = p.proj) :
    z ∈ Set.range (framedDirection p) := by
  obtain ⟨x, e⟩ := p
  obtain ⟨⟨b, v⟩, hv⟩ := z
  change b = x at h
  subst b
  obtain ⟨t, ht⟩ := angularVector_surjective ((e.symm.norm_map v).trans hv)
  refine ⟨t, Subtype.ext (TotalSpace.mk_inj.mpr ?_)⟩
  exact (congrArg e ht).trans (e.apply_symm_apply _)

theorem framedDirection_add_pi (p : Frames) (t : Θ) :
    framedDirection p (t + (π : Θ)) = reversal I M (framedDirection p t) := by
  apply Subtype.ext
  apply TotalSpace.mk_inj.mpr
  change p.frame (angularVector _) = - p.frame (angularVector t)
  rw [angularVector_add_pi, map_neg]

variable [T2Space M] [MeasurableSpace (UnitTangent I M)] [BorelSpace (UnitTangent I M)]

theorem exists_angleMeasure (p : Frames) (ν : Measure SM)
    [IsProbabilityMeasure ν] (h : ∀ᵐ z ∂ν, z.val.proj = p.proj) :
    ∃ ρ : ProbabilityMeasure Θ, (ρ : Measure Θ).map (framedDirection p) = ν := by
  have hm := (continuous_framedDirection_at p).measurableEmbedding
    (framedDirection_injective p)
  obtain ⟨read, hr, he⟩ := hm.exists_measurable_extend measurable_id (fun _ ↦ inferInstance)
  refine ⟨⟨ν.map read, (Measure.isProbabilityMeasure_map_iff hr.aemeasurable).mpr inferInstance⟩, ?_⟩
  change (ν.map read).map (framedDirection p) = ν
  rw [Measure.map_map hm.measurable hr]
  refine Eq.trans ?_ (Measure.map_id (μ := ν))
  apply Measure.map_congr
  filter_upwards [h] with z hz
  obtain ⟨t, rfl⟩ := framedDirection_range p z hz
  exact congrArg (framedDirection p) (congrFun he t)

theorem angleMeasure_antipodal (p : Frames) (ρ : Measure Θ)
    (h : (ρ.map (framedDirection p)).map (reversal I M) = ρ.map (framedDirection p)) :
    ρ.map (fun θ ↦ θ + (π : Θ)) = ρ := by
  have hm := (continuous_framedDirection_at p).measurableEmbedding
    (framedDirection_injective p)
  apply hm.map_injective
  rw [Measure.map_map hm.measurable (by fun_prop)]
  rw [Measure.map_map (reversal I M).continuous.measurable hm.measurable] at h
  exact (congrArg ρ.map (funext (framedDirection_add_pi p))).trans h

end GrassmannianEquidistribution.UnitTangent
