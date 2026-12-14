-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Horizontal.lean (last changed d40ad8a47, sha256 4c578cea129f208f897ff02041ada94d6953ad95be2bae44b7cbf66908aaf6d0).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Direction
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Frame
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Basic

/-!
# Horizontal lifting and the geodesic equation in angular coordinates

A tangent vector in the angular chart is horizontal exactly when the
unit vector above the projected curve is parallel. Taking the base
velocity to be that unit vector gives the geodesic equation. Taking
its positive normal instead gives the second horizontal field.
-/

@[expose] public section

noncomputable section

open Bundle CovariantDerivative VectorField Set Filter Real TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface

open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E] (e : (B × ℝ) ≃L[ℝ] E)

private theorem lift_components (z w : E) (a b : B → B) (p q : B → ℝ) (r l : ℝ) :
    w = r • liftField e a p z + l • liftField e b q z ↔
      baseCoord e w = r • a (baseCoord e z) + l • b (baseCoord e z) ∧
      angleCoord e w + (r * p (baseCoord e z) + l * q (baseCoord e z)) = 0 := by
  rw [← e.symm.injective.eq_iff]
  simp only [liftField, map_add, map_smul, e.symm_apply_apply, Prod.ext_iff,
    Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  change (_ ∧ angleCoord e w = _) ↔ _
  exact and_congr_right fun _ ↦ by constructor <;> intro h <;> linarith

variable [FiniteDimensional ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]
  {s : Fin 2 → Π x : M, TangentSpace I x} {U : Set M}
  (hs : IsLocalFrameOn I B ∞ s U) (hU : IsOpen U)
  (ho : ∀ y ∈ U, Orthonormal ℝ (fun i ↦ s i y))
  {f : B → M} {z : ℝ → E} {w : E} {t : ℝ}

local notation "D" => leviCivitaConnection I M

include hs hU ho

/-- Characterization of the horizontal lift of r a + l b, with arbitrary real
components. No parallel-transport assumption is imposed on the curve. -/
theorem horizontal_iff (ht : f (baseCoord e (z t)) ∈ U)
    (hf : MDifferentiableAt 𝓘(ℝ, B) I f (baseCoord e (z t)))
    (hi : (mfderiv 𝓘(ℝ, B) I f (baseCoord e (z t))).IsInvertible)
    (hz : HasDerivAt z w t) (r l : ℝ) :
    let γ := f ∘ baseCoord e ∘ z
    let θ := angleCoord e ∘ z
    let A := fun i ↦ liftField e (mpullback 𝓘(ℝ, B) I f (s i)) (spin s i ∘ f)
    w = r • A 0 (z t) + l • A 1 (z t) ↔
      curveVelocity I γ t = r • s 0 (γ t) + l • s 1 (γ t) ∧
      (D).alongCurve γ (fun a ↦ direction s (γ a) (θ a)) t = 0 := by
  let γ := f ∘ baseCoord e ∘ z
  let θ := angleCoord e ∘ z
  have hb : HasDerivAt (baseCoord e ∘ z) (baseCoord e w) t :=
    (baseCoord e).hasFDerivAt.comp_hasDerivAt t hz
  have hd : HasDerivAt θ (angleCoord e w) t :=
    (angleCoord e).hasFDerivAt.comp_hasDerivAt t hz
  have hγ : MDifferentiableAt 𝓘(ℝ) I γ t := hf.comp t hb.differentiableAt.mdifferentiableAt
  have hv : curveVelocity I γ t = mfderiv 𝓘(ℝ, B) I f (baseCoord e (z t)) (baseCoord e w) :=
    hf.curveVelocity_comp_mfderiv (g := baseCoord e ∘ z) hb
  have hmem : γ t ∈ U := ht
  have h₀ : normal s (γ t) (θ t) ≠ 0 :=
    norm_ne_zero_iff.mp (by rw [(direction_inner (ho (γ t) hmem) (θ t)).2.1]; norm_num)
  refine (lift_components e (z t) w (mpullback 𝓘(ℝ, B) I f (s 0))
    (mpullback 𝓘(ℝ, B) I f (s 1)) (spin s 0 ∘ f) (spin s 1 ∘ f) r l).trans ?_
  have hproj : baseCoord e w =
      r • mpullback 𝓘(ℝ, B) I f (s 0) (baseCoord e (z t)) +
      l • mpullback 𝓘(ℝ, B) I f (s 1) (baseCoord e (z t)) ↔
      curveVelocity I γ t = r • s 0 (γ t) + l • s 1 (γ t) := by
    rw [hv, mpullback_apply, mpullback_apply, ← map_smul, ← map_smul, ← map_add]
    exact eq_comm.trans (hi.inverse_apply_eq.trans eq_comm)
  refine (and_congr hproj Iff.rfl).trans ?_
  refine and_congr_right fun he ↦ ?_
  change _ ↔ (D).alongCurve γ (fun a ↦ direction s (γ a) (θ a)) t = 0
  rw [along_direction hs hU ho hmem hγ hd.differentiableAt, hd.deriv, he,
    smul_eq_zero, or_iff_left h₀, map_add, map_smul, map_smul, inner_add_right,
    real_inner_smul_right, real_inner_smul_right]
  rfl

/-- The second horizontal field projects to the positive normal and carries
the represented direction by parallel transport. -/
theorem normalField_iff (ht : f (baseCoord e (z t)) ∈ U)
    (hf : MDifferentiableAt 𝓘(ℝ, B) I f (baseCoord e (z t)))
    (hi : (mfderiv 𝓘(ℝ, B) I f (baseCoord e (z t))).IsInvertible)
    (hz : HasDerivAt z w t) :
    let γ := f ∘ baseCoord e ∘ z
    let θ := angleCoord e ∘ z
    let v := fun i ↦ mpullback 𝓘(ℝ, B) I f (s i)
    w = normalField e (v 0) (v 1) (spin s 0 ∘ f) (spin s 1 ∘ f) (z t) ↔
      curveVelocity I γ t = normal s (γ t) (θ t) ∧
      (D).alongCurve γ (fun a ↦ direction s (γ a) (θ a)) t = 0 :=
  horizontal_iff e hs hU ho ht hf hi hz (-sin (angleCoord e (z t))) (cos (angleCoord e (z t)))

/-- In an angular chart, integral curves of X are precisely the velocity
lifts of geodesics. The normalization is included in the conclusion. -/
theorem geodesicField_iff {J : Set ℝ} (hJ : IsOpen J) (hz : ContDiffOn ℝ 2 z J)
    (hmem : ∀ t ∈ J, f (baseCoord e (z t)) ∈ U)
    (hf : ∀ t ∈ J, ContMDiffAt 𝓘(ℝ, B) I 2 f (baseCoord e (z t)))
    (hi : ∀ t ∈ J, (mfderiv 𝓘(ℝ, B) I f (baseCoord e (z t))).IsInvertible) :
    let γ := f ∘ baseCoord e ∘ z
    let θ := angleCoord e ∘ z
    let v := fun i ↦ mpullback 𝓘(ℝ, B) I f (s i)
    let X := geodesicField e (v 0) (v 1) (spin s 0 ∘ f) (spin s 1 ∘ f)
    (∀ t ∈ J, HasDerivAt z (X (z t)) t) ↔
      IsGeodesicCurveOn I γ J ∧ ∀ t ∈ J,
        curveVelocity I γ t = direction s (γ t) (θ t) ∧ ‖curveVelocity I γ t‖ = 1 := by
  intro γ θ v X
  let V := fun r ↦ direction s (γ r) (θ r)
  have hγ : ContMDiffOn 𝓘(ℝ) I 2 γ J := by
    intro t ht
    have hb := (baseCoord e).contDiff.comp_contDiffOn hz
    exact ((hf t ht).comp t (hb.contDiffAt (hJ.mem_nhds ht)).contMDiffAt).contMDiffWithinAt
  have step (t : ℝ) (ht : t ∈ J) : HasDerivAt z (X (z t)) t ↔
      curveVelocity I γ t = V t ∧ (D).alongCurve γ V t = 0 := by
    have hd := ((hz.contDiffAt (hJ.mem_nhds ht)).differentiableAt (by simp)).hasDerivAt
    have hh : deriv z t = X (z t) ↔ curveVelocity I γ t = V t ∧ (D).alongCurve γ V t = 0 :=
      horizontal_iff e hs hU ho (hmem t ht) ((hf t ht).mdifferentiableAt two_ne_zero)
        (hi t ht) hd (cos (θ t)) (sin (θ t))
    exact (show HasDerivAt z (X (z t)) t ↔ deriv z t = X (z t) from
      ⟨fun h ↦ h.deriv, fun h ↦ h ▸ hd⟩).trans hh
  have hacc (hv : ∀ r ∈ J, curveVelocity I γ r = V r) (t : ℝ) (ht : t ∈ J) :
      (D).acceleration γ t = (D).alongCurve γ V t := by
    rw [acceleration_def]
    exact alongCurve_congr _ γ _ ((hJ.eventually_mem ht).mono hv)
  rw [isGeodesicCurveOn_iff_of_isOpen hJ]
  constructor
  · intro h
    have ha (t) (ht : t ∈ J) := (step t ht).mp (h t ht)
    have hv (t) (ht : t ∈ J) := (ha t ht).1
    refine ⟨⟨hγ, fun t ht ↦ (hacc hv t ht).trans (ha t ht).2⟩, fun t ht ↦ ⟨hv t ht, ?_⟩⟩
    rw [hv t ht]
    exact (direction_inner (ho _ (hmem t ht)) _).1
  · rintro ⟨⟨_, ha⟩, hv⟩ t ht
    exact (step t ht).mpr ⟨(hv t ht).1,
      (hacc (fun r hr ↦ (hv r hr).1) t ht).symm.trans (ha t ht)⟩

end GrassmannianEquidistribution.Surface
