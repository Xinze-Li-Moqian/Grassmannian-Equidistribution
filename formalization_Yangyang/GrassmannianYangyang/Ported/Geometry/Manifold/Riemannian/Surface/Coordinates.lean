-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Coordinates.lean (last changed 7f9e95840c, sha256 fafc00bfe134eeefdca2e4d448438d18a3951ee7b8d0e842e7ffb512b56b636f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Connection
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Frame
import TauCeti.Geometry.Manifold.VectorField.LieBracket

/-!
# Reading the structure equations in coordinates

The map f goes from coordinate space to the manifold. The vectors pull
back by the inverse derivative, while the scalar coefficients compose
with f. The same formulas apply to any local parametrization.
-/

@[expose] public section

noncomputable section

open Bundle CovariantDerivative VectorField Set
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface

open Microlocal

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]

/-- The continuous scalar coefficient in the normal Jacobi equation along a curve. -/
theorem continuous_gauss_along {γ : ℝ → M} (hγ : Continuous γ) :
    Continuous fun t ↦ (leviCivitaConnection I M).scalarCurvature (γ t) / 2 :=
  (((leviCivitaConnection I M).contMDiff_scalarCurvature (n := ⊤)).continuous.comp hγ).div_const 2

variable {s : Fin 2 → Π x : M, TangentSpace I x} {U : Set M}
  {f : B → M} {y : B}

omit [FiniteDimensional ℝ B] [IsManifold I ∞ M] [T2Space M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)] in
/-- Differentiating a scalar observable along a vector in coordinates. -/
theorem directional_pullback {g : M → ℝ} (hg : MDifferentiableAt I 𝓘(ℝ) g (f y))
    (hf : MDifferentiableAt 𝓘(ℝ, B) I f y) (hi : (mfderiv 𝓘(ℝ, B) I f y).IsInvertible)
    (v : Π x : M, TangentSpace I x) :
    fderiv ℝ (g ∘ f) y (mpullback 𝓘(ℝ, B) I f v y) = mvfderiv I g (f y) (v (f y)) := by
  have h := mvfderiv_comp_apply y hg hf (mpullback 𝓘(ℝ, B) I f v y)
  rw [mpullback_apply, hi.self_apply_inverse, mvfderiv_eq_fderiv] at h
  exact h

/-- The coordinate input to the three horizontal and vertical bracket identities,
constructed directly from a Riemannian metric and an orthonormal frame. -/
theorem surfaceFrameAt (hs : IsLocalFrameOn I B ∞ s U) (hU : IsOpen U)
    (ho : ∀ x ∈ U, Orthonormal ℝ (fun i ↦ s i x)) (hy : f y ∈ U)
    (hf : ContMDiffAt 𝓘(ℝ, B) I ∞ f y) (hi : (mfderiv 𝓘(ℝ, B) I f y).IsInvertible) :
    SurfaceFrameAt y ((leviCivitaConnection I M).scalarCurvature (f y) / 2)
      (mpullback 𝓘(ℝ, B) I f (s 0)) (mpullback 𝓘(ℝ, B) I f (s 1))
      (spin s 0 ∘ f) (spin s 1 ∘ f) := by
  have hd (i : Fin 2) := hs.contMDiffAt hU hy i
  have dv (i : Fin 2) : DifferentiableAt ℝ (mpullback 𝓘(ℝ, B) I f (s i)) y :=
    (contMDiffAt_vectorSpace_iff_contDiffAt.mp
      ((hd i).mpullback_vectorField_preimage hf hi le_rfl)).differentiableAt (by simp)
  have hp (i : Fin 2) := (contMDiffOn_spin hs hU i).contMDiffAt (hU.mem_nhds hy)
  have dp (i : Fin 2) : DifferentiableAt ℝ (spin s i ∘ f) y :=
    ((hp i).comp y hf).contDiffAt.differentiableAt (by simp)
  refine ⟨dv 0, dv 1, dp 0, dp 1, ?_, ?_, ?_⟩
  · intro w
    let L := mfderiv 𝓘(ℝ, B) I f y
    have h := hs.sum_inner_smul_eq hy (ho _ hy) (L w)
    rw [Fin.sum_univ_two] at h
    refine ⟨inner ℝ (s 0 (f y)) (L w), inner ℝ (s 1 (f y)) (L w), ?_⟩
    have hw := congrArg L.inverse h
    rw [map_add, map_smul, map_smul] at hw
    exact (hi.inverse_apply_self w).symm.trans hw.symm
  · have : IsManifold I (minSmoothness ℝ 2) M := .of_le (n := ∞) (by simp)
    have h := mpullback_mlieBracket
      ((hd 0).mdifferentiableAt (by simp)) ((hd 1).mdifferentiableAt (by simp)) hf (by simp)
    rw [mlieBracket_eq_lieBracket] at h
    rw [← h, mpullback_apply, bracket hs hU ho hy, map_add, map_smul, map_smul]
    rfl
  · have h (i j : Fin 2) := directional_pullback ((hp i).mdifferentiableAt (by simp))
      (hf.mdifferentiableAt (by simp)) hi (s j)
    rw [h 1 0, h 0 1]
    exact curvature hs hU ho hy

end GrassmannianEquidistribution.Surface
