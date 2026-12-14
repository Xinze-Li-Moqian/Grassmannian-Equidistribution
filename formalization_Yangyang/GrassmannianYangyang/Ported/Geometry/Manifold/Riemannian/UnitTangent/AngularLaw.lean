-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/AngularLaw.lean (last changed 7f9e95840, sha256 5d747c5f2905a0547e01023c05a99f0494fe332674028b38b05b47e3aaef2a02).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.Reversal
public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.CircleMeasure
public import GrassmannianYangyang.Ported.MeasureTheory.Measure.Parametric
public import TauCeti.Topology.VectorBundle.OrthonormalFrame.Basic

/-!
# Uniform conditional probabilities on the unit circles of a surface

A frame is a real-linear isometry from the complex plane. Projecting a
frame to its base is a quotient map, so no continuous global frame is needed.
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

def framedDirection (p : Frames) (θ : Θ) : SM :=
  ⟨⟨p.proj, p.frame (angularVector θ)⟩, (p.frame.norm_map _).trans (angularVector_norm θ)⟩

theorem continuous_framedDirection :
    Continuous (Function.uncurry (framedDirection (I := I) (M := M))) :=
  (OrthonormalFrameBundle.continuous_totalSpaceMk_frame_apply.comp
    (continuous_fst.prodMk (angularVector.continuous.comp continuous_snd))).subtype_mk _

theorem continuous_framedDirection_at (p : Frames) : Continuous (framedDirection p) :=
  continuous_framedDirection.comp (continuous_const.prodMk continuous_id)

variable [MeasurableSpace (UnitTangent I M)] [BorelSpace (UnitTangent I M)]

def framedLaw (p : Frames) : ProbabilityMeasure SM :=
  (@AddCircle.haarAddCircle (2 * π) _).toProbabilityMeasure.map (framedDirection p)

theorem continuous_framedLaw :
    Continuous (framedLaw (I := I) (M := M)) :=
  (continuous_probability_map_compact continuous_framedDirection).comp
    (continuous_id.prodMk continuous_const)

/-- Invariance under all of O(2), including the orientation-reversing component. -/
theorem framedLaw_eq (p q : Frames) (h : p.proj = q.proj) :
    framedLaw p = framedLaw q := by
  obtain ⟨x, e⟩ := p
  obtain ⟨y, f⟩ := q
  change x = y at h
  subst y
  obtain ⟨σ, hσ, hs⟩ := exists_angular_reparametrization (e.trans f.symm)
  have he : framedDirection (I := I) (M := M) ⟨x, e⟩ =
      framedDirection (I := I) (M := M) ⟨x, f⟩ ∘ σ := by
    funext θ
    apply Subtype.ext
    apply TotalSpace.mk_inj.mpr
    exact ((f.apply_symm_apply _).symm.trans (congrArg f (hs θ)))
  apply ProbabilityMeasure.toMeasure_injective
  change Measure.map (framedDirection (I := I) (M := M) ⟨x, e⟩) AddCircle.haarAddCircle = _
  rw [he, ← Measure.map_map (continuous_framedDirection_at _).measurable
    hσ.measurable, hσ.map_eq]
  rfl

variable [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]

def frameAtPoint (x : M) : ℂ ≃ₗᵢ[ℝ] TangentSpace I x :=
  Complex.isometryOfOrthonormal ((stdOrthonormalBasis ℝ (TangentSpace I x)).reindex
    (finCongr (show finrank ℝ (TangentSpace I x) = 2 from
      (Fact.out : finrank ℝ B = 2))))

def angularLaw (x : M) : ProbabilityMeasure SM :=
  framedLaw (I := I) (M := M) ⟨x, frameAtPoint x⟩

theorem angularLaw_eq (p : Frames) : angularLaw p.proj = framedLaw p :=
  framedLaw_eq _ _ rfl

variable [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace I x)]

theorem continuous_angularLaw : Continuous (angularLaw (I := I) (M := M)) := by
  have hs : Function.Surjective (OrthonormalFrameBundle.proj : Frames → M) :=
    fun x ↦ ⟨⟨x, frameAtPoint x⟩, rfl⟩
  apply (OrthonormalFrameBundle.isProperMap_proj.isClosedMap.isQuotientMap
    OrthonormalFrameBundle.continuous_proj hs).continuous_iff.mpr
  exact continuous_framedLaw.congr fun p ↦ (angularLaw_eq p).symm

end GrassmannianEquidistribution.UnitTangent
