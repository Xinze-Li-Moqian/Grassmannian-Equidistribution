-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Reversal.lean (last changed 7f9e95840c, sha256 c4c8062ed9936768cfbc73581e26d40e374c9d869654ab0db1ed44ec181730a6).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.Compact
import TauCeti.Topology.VectorBundle.Smul

/-!
# Reversibility and absence of fixed directions of the geodesic flow
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution.UnitTangent

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [FiniteDimensional ℝ B] [I.Boundaryless] [IsManifold I ∞ M]
  [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]
  [T2Space M] [CompactSpace M]

variable (I M) in
def footpoint : C(UnitTangent I M, M) :=
  ⟨fun z ↦ z.val.proj, (FiberBundle.continuous_proj B
    (fun x : M ↦ TangentSpace I x)).comp continuous_subtypeVal⟩

variable (I M) in
def reversal : C(UnitTangent I M, UnitTangent I M) where
  toFun z := ⟨⟨z.val.proj, -z.val.snd⟩, (norm_neg _).trans z.property⟩
  continuous_toFun := by
    apply Continuous.subtype_mk
    have hc := (continuous_const (y := (-1 : ℝ))).smul_totalSpace
      (continuous_subtypeVal (p := fun z : TangentBundle I M ↦ ‖z.snd‖ = 1))
    simpa only [neg_one_smul] using hc

omit [FiniteDimensional ℝ B] [I.Boundaryless]
    [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]
    [T2Space M] [CompactSpace M] in
theorem reversal_involutive : Function.Involutive (reversal I M) := by
  rintro ⟨⟨p, v⟩, h⟩
  apply Subtype.ext
  exact TotalSpace.mk_inj.mpr (neg_neg v)

theorem maximalGeodesic_neg (p : M) (v : TangentSpace I p) :
    maximalGeodesic I M p (-v) = fun t ↦ maximalGeodesic I M p v (0 - t) := by
  ext t
  have h : t ∈ geodesicInterval I M p ((-1 : ℝ) • v) := by
    rw [(isGeodesicallyCompleteAt_of_compactSpace (I := I) p).geodesicInterval_eq_univ]
    exact mem_univ _
  simpa only [neg_one_smul, neg_one_mul, zero_sub] using maximalGeodesic_smul h

theorem flow_reversal (t : ℝ) (z : UnitTangent I M) :
    flow I M t (reversal I M z) = reversal I M (flow I M (-t) z) := by
  apply Subtype.ext
  rw [velocity_lift]
  change TotalSpace.mk' B (maximalGeodesic I M z.val.proj (-z.val.snd) t)
    (curveVelocity I (maximalGeodesic I M z.val.proj (-z.val.snd)) t) =
    TotalSpace.mk' B (flow I M (-t) z).val.proj (-(flow I M (-t) z).val.snd)
  rw [velocity_lift, maximalGeodesic_neg, curveVelocity_comp_const_sub]
  rw [← zero_sub t]

theorem exists_flow_ne (z : UnitTangent I M) : ∃ t, flow I M t z ≠ z := by
  by_contra! h
  have he : maximalGeodesic I M z.val.proj z.val.snd = fun _ ↦ z.val.proj := by
    funext t
    exact congrArg TotalSpace.proj ((velocity_lift z t).symm.trans (congrArg Subtype.val (h t)))
  have hn := (flow I M 0 z).property
  rw [velocity_lift, he] at hn
  simp only [curveVelocity_const, norm_zero] at hn
  exact zero_ne_one hn

end GrassmannianEquidistribution.UnitTangent
