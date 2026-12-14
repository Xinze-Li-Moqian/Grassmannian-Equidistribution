-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/SymmetricGenerators.lean (last changed 7f9e95840, sha256 51dd142562bfa24a38982cb928a09f5ce275bfc35857a6efc9ee0468a9a16d13).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Geometry.Manifold.Riemannian.Pullback.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.Bilinear.Symmetric
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-! # Analytic families of symmetric two-tensors from an immersion -/

@[expose] public noncomputable section

open Bundle Set Filter Function TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ω M]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

local notation "IB" => 𝓘(ℝ,B)
local notation "IE" => 𝓘(ℝ,E)
local notation "S" => symmetricBilinearMaps ℝ B ℝ
local notation "V" => fun x : M ↦ symmetricBilinearMaps ℝ (TangentSpace 𝓘(ℝ,B) x) ℝ

theorem analytic_symmetric_pullback {ι : M → E} (hι : ContMDiff IB IE ω ι)
    (b : symmetricBilinearMaps ℝ E ℝ) :
    ContMDiff IB ((IB).prod 𝓘(ℝ,S)) ω (fun x ↦ TotalSpace.mk' S (E := V) x
      ((mfderiv IB IE ι x).symmetricBilinearMapsComp b)) := by
  apply contMDiff_symmetricBilinearMaps_iff.mpr
  intro x
  have hc := contMDiffAt_bilinearForm_pullback (I := IB) (J := IE)
    (n := ω) (x₀ := x) (b := fun _ ↦ b.val) (f := ι) (contMDiff_const_bilinearForm b.val _)
    ((hι x).of_le (by simp))
  refine hc.congr_of_eventuallyEq (Eventually.of_forall fun y ↦ ?_)
  apply congrArg (TotalSpace.mk' (E := fun x : M ↦ TangentSpace IB x →L[ℝ]
    TangentSpace IB x →L[ℝ] ℝ) (B →L[ℝ] B →L[ℝ] ℝ) y)
  ext v w
  exact ContinuousLinearMap.symmetricBilinearMapsComp_apply _ _ _ _

variable [FiniteDimensional ℝ E]

omit [IsManifold 𝓘(ℝ,B) ω M] in
theorem symmetric_pullback_surjective {ι : M → E} (x : M)
    (hinj : Injective (mfderiv IB IE ι x)) :
    Surjective ((mfderiv IB IE ι x).symmetricBilinearMapsComp (G := ℝ)) := by
  let A := mfderiv IB IE ι x
  obtain ⟨P,hP⟩ := A.toLinearMap.exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr hinj)
  have h : P.toContinuousLinearMap.comp A = ContinuousLinearMap.id ℝ _ :=
    ContinuousLinearMap.ext fun v ↦ DFunLike.congr_fun hP v
  intro b
  refine ⟨P.toContinuousLinearMap.symmetricBilinearMapsComp b,?_⟩
  change (A.symmetricBilinearMapsComp.comp
    (P.toContinuousLinearMap.symmetricBilinearMapsComp (G := ℝ))) b = b
  rw [← ContinuousLinearMap.symmetricBilinearMapsComp_comp,h,
    ContinuousLinearMap.symmetricBilinearMapsComp_id]
  rfl

end GrassmannianEquidistribution
