module

public import Grassmannian.Dynamics.Contact.Band.Basic
public import Grassmannian.Paper.Theorem_1_3.Alternative.GeodesicSegments
public import Grassmannian.Paper.Preliminaries.ClosedGeodesics

/-!
# A conformal time step on the fixed unit bundle

The ambient motion normalizes at both ends. Only the initial normalization
affects the projected curve. Its base point stays fixed as the metric varies.
-/

open Bundle CovariantDerivative Filter TauCeti TauCeti.Manifold Set MeasureTheory
open scoped ContDiff Manifold Topology Grassmannian.SmoothMetric

@[expose] public noncomputable section

namespace Grassmannian.NoWidth

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

variable (g : SmoothMetric B M) (f : C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯)

set_option maxHeartbeats 750000

/-- The time-one map is jointly smooth in the conformal parameter and the
initial chart. -/
theorem step_smooth (φ : Space → g.Sphere)
    (hφ : ContMDiffAt 𝓘(ℝ,Space) (IB).tangent ∞ (fun w ↦ (φ w).val) 0) :
    ContMDiffAt 𝓘(ℝ, ℝ × Space) (IB).tangent 1
      (fun q : ℝ × Space ↦ (g.radialFlow (g.conformal (q.1 • f)) 1 (φ q.2)).val) 0 := by
  let h := fun s : ℝ ↦ g.conformal (s • f)
  have hs : ContMDiffAt 𝓘(ℝ,ℝ × Space) 𝓘(ℝ) ∞ Prod.fst 0 :=
    contDiff_fst.contMDiff.contMDiffAt
  have hw : ContMDiffAt 𝓘(ℝ,ℝ × Space) (IB).tangent ∞
      (fun q : ℝ × Space ↦ (φ q.2).val) 0 :=
    hφ.comp_of_eq contDiff_snd.contMDiff.contMDiffAt rfl
  have hm := g.smooth_ambientMotion (CriticalSelection.smooth_conformal_family g f) 0 1 (φ 0)
  have hc := hm.comp_of_eq (hs.prodMk ((contMDiffAt_const (c := (1 : ℝ))).prodMk hw)) rfl
  refine (hc.of_le (by simp)).congr_of_eventuallyEq (Eventually.of_forall fun q ↦ ?_)
  exact (g.ambientMotion_apply (g := h) q.1 1 (φ q.2)).symm

private def variation (p : g.Sphere) (s t : ℝ) : M :=
  g.base (g.radialFlow (g.conformal (s • f)) t p)

private theorem variation_smooth (p : g.Sphere) (t : ℝ) :
    ContMDiffAt 𝓘(ℝ, ℝ × ℝ) IB 2
      (fun q : ℝ × ℝ ↦ variation g f p q.1 q.2) (0, t) := by
  have hs : ContMDiffAt 𝓘(ℝ,ℝ × ℝ) 𝓘(ℝ) ∞ Prod.fst ((0 : ℝ), t) :=
    contDiff_fst.contMDiff.contMDiffAt
  have ht : ContMDiffAt 𝓘(ℝ,ℝ × ℝ) 𝓘(ℝ) ∞ Prod.snd ((0 : ℝ), t) :=
    contDiff_snd.contMDiff.contMDiffAt
  have hm := g.smooth_ambientMotion (CriticalSelection.smooth_conformal_family g f) 0 t p
  have hc := hm.comp_of_eq (hs.prodMk (ht.prodMk (contMDiffAt_const (c := p.val)))) rfl
  refine (((Bundle.contMDiffAt_proj (TangentSpace IB)).comp _ hc).of_le
    (show (2 : WithTop ℕ∞) ≤ ∞ by simp)).congr_of_eventuallyEq (Eventually.of_forall fun q ↦ ?_)
  exact congrArg (fun v : TM ↦ v.proj)
    (g.ambientMotion_apply (g := fun s : ℝ ↦ g.conformal (s • f)) q.1 q.2 p).symm

private theorem step_zero (p : g.Sphere) (t : ℝ) :
    g.radialFlow (g.conformal ((0 : ℝ) • f)) t p = g.flow t p := by
  rw [zero_smul, g.conformal_zero, g.radialFlow_apply, g.radial_self, g.radial_self]

private theorem unit_speed (p : g.Sphere) (s t : ℝ) :
    let h := g.conformal (s • f)
    let v := curveVelocity IB (variation g f p s) t
    h.inner (variation g f p s t) v v = 1 := by
  let h := g.conformal (s • f)
  let z := g.radial h p
  have he : variation g f p s = (fun u ↦ h.base (h.flow u z)) := by
    funext u
    rw [variation, g.radialFlow_apply]
    rfl
  rw [he]
  exact (congrArg (fun w : TM ↦ h.inner w.proj w.snd w.snd)
    (h.flow_is_velocity z t).symm).trans (h.unit_inner _)

/-- The radial time-T motion, paired with the reference contact form at its
endpoint. The minus sign comes from differentiating its squared speed in
the reference metric. -/
theorem action_travel (p : g.Sphere) (T : ℝ) :
    action g (fun s : ℝ ↦ g.radialFlow (g.conformal (s • f)) T p) =
      -(∫ t in (0 : ℝ)..T, f (g.base (g.flow t p))) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := IsContMDiffRiemannianBundle.of_le («IB» := IB) (F := B)
    (E := fun y : M ↦ TangentSpace IB y) (n := ∞) (n' := 1) (by simp)
  let F := variation g f p
  have hinit : (fun s ↦ F s 0) = fun _ ↦ g.base p :=
    funext fun s ↦ congrArg g.base (Flow.map_zero_apply _ _)
  have hstart : curveVelocity IB (fun s ↦ F s 0) 0 = 0 := by
    rw [hinit, curveVelocity_const]
    rfl
  have hcenter : F 0 = fun t ↦ g.base (g.flow t p) :=
    funext fun t ↦ congrArg g.base (step_zero g f p t)
  have hgeo : IsGeodesicCurve IB (F 0) := by
    rw [hcenter]
    exact isGeodesicCurveOn_univ.mp (UnitTangent.geodesic p).isGeodesicCurveOn
  have hs (s t : ℝ) : ‖curveVelocity IB (F s) t‖ ^ 2 =
      Real.exp (-2 * s * 1 * f (F s t)) := by
    have hu := unit_speed g f p s t
    dsimp only at hu
    rw [SmoothMetric.conformal_inner] at hu
    change Real.exp (2 * (s * f (F s t))) *
      g.inner (F s t) (curveVelocity IB (F s) t) (curveVelocity IB (F s) t) = 1 at hu
    rw [g.norm_sq]
    refine (mul_left_cancel₀ (Real.exp_ne_zero (2 * (s * f (F s t))))) ?_
    rw [hu, ← Real.exp_add, show 2 * (s * f (F s t)) + -2 * s * 1 * f (F s t) = 0 by ring,
      Real.exp_zero]
  have hh := CriticalSelection.conformal_boundary (F := F) (a := 1) (b := T) f
    (fun t _ ↦ variation_smooth g f p t) hgeo.acceleration_eq_zero
    (Eventually.of_forall fun s t _ ↦ hs s t)
  rw [hstart, inner_zero_left, sub_zero, neg_one_mul, real_inner_comm] at hh
  let P := fun t ↦ g.radialFlow (g.conformal ((0 : ℝ) • f)) t p
  have hvel : curveVelocity IB (fun t ↦ g.base (P t)) T = (P T).val.snd := by
    rw [show P = (fun t ↦ g.flow t p) from funext (step_zero g f p)]
    exact (TotalSpace.mk_inj.mp (g.flow_is_velocity p T).symm)
  change curveVelocity IB (F 0) T = _ at hvel
  rw [hvel, curveVelocity_apply] at hh
  refine hh.trans ?_
  rw [hcenter]

theorem action_step (p : g.Sphere) :
    action g (fun s : ℝ ↦ g.radialFlow (g.conformal (s • f)) 1 p) =
      -(∫ t in (0 : ℝ)..1, f (g.base (g.flow t p))) :=
  action_travel g f p 1

end Grassmannian.NoWidth
