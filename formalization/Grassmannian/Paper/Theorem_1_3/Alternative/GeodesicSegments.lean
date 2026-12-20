module

public import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.Persistence.RadialFamily
public import Grassmannian.Analysis.Calculus.CriticalSelection.Segments
public import Grassmannian.Geometry.Riemannian.Conformal
public import TauCeti.Geometry.Manifold.Riemannian.FirstVariation.Basic
public import TauCeti.Dynamics.Flow.ClosedOrbit
import Mathlib.Analysis.Calculus.Deriv.Prod
import TauCeti.Geometry.Manifold.VectorBundle.Scalar
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Smooth segment charts and the first variation along a conformal ray

A segment is parametrized by a point of the tangent bundle and a travel
time. The tangent vector is normalized in the current metric. At a closed
return the velocity at the two endpoints agrees, so a single covector in
a chart of the base gives the boundary term. The derivative in the metric
parameter is computed using the energy of the segment in the fixed central
metric. No continuation of a periodic orbit is needed.
-/

@[expose] public noncomputable section

open Bundle CovariantDerivative Filter TauCeti TauCeti.Manifold Set MeasureTheory
open scoped ContDiff Manifold Topology

namespace Grassmannian.CriticalSelection

variable {D : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D]
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "J₀" => 𝓘(ℝ, B)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace J₀ x)
local notation "TM" => TangentBundle J₀ M
local notation "Tests" => C^∞⟮J₀, M; 𝓘(ℝ), ℝ⟯
local notation "Data" => (B × B) × ℝ
local notation "Param" => ℝ × ((B × B) × ℝ)

section

variable [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] [IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

/-- The first variation in the fixed central metric. The variation
has unit speed for the metric scaled by exp (2 s a f). -/
theorem conformal_boundary {F : ℝ → ℝ → M} {a b : ℝ} (f : Tests)
    (hF : ∀ t ∈ uIcc 0 b, ContMDiffAt 𝓘(ℝ, ℝ × ℝ) J₀ 2
      (fun z : ℝ × ℝ ↦ F z.1 z.2) (0, t))
    (hc : ∀ t, acceleration (leviCivitaConnection J₀ M) (F 0) t = 0)
    (hs : ∀ᶠ s in 𝓝 (0 : ℝ), ∀ t ∈ uIcc 0 b,
      ‖curveVelocity J₀ (F s) t‖ ^ 2 = Real.exp (-2 * s * a * f (F s t))) :
    inner ℝ (curveVelocity J₀ (fun s ↦ F s b) 0) (curveVelocity J₀ (F 0) b) -
      inner ℝ (curveVelocity J₀ (fun s ↦ F s 0) 0) (curveVelocity J₀ (F 0) 0) =
      -a * ∫ t in (0 : ℝ)..b, f (F 0 t) := by
  let G := fun z : ℝ × ℝ ↦ Real.exp (-2 * z.1 * a * f (F z.1 z.2))
  have hfc (t) (ht : t ∈ uIcc 0 b) :
      ContDiffAt ℝ 1 (fun z : ℝ × ℝ ↦ f (F z.1 z.2)) (0, t) := by
    exact contMDiffAt_iff_contDiffAt.mp
      (((f.contMDiff.contMDiffAt.of_le (by simp)).comp (0, t)
        ((hF t ht).of_le (by norm_num))))
  have hG (t) (ht : t ∈ uIcc 0 b) : ContDiffAt ℝ 1 G (0, t) :=
    Real.contDiff_exp.contDiffAt.comp _ (((contDiffAt_const.mul contDiffAt_fst).mul
      contDiffAt_const).mul (hfc t ht))
  have hd (t) (ht : t ∈ uIcc 0 b) :
      HasDerivAt (fun s ↦ G (s, t)) (-2 * a * f (F 0 t)) 0 := by
    have hu : DifferentiableAt ℝ (fun s ↦ f (F s t)) (0 : ℝ) :=
      ((hfc t ht).comp 0 (contDiff_prodMk_left t).contDiffAt).differentiableAt one_ne_zero
    convert ((((hasDerivAt_id' (0:ℝ)).const_mul (-2)).mul_const a).mul hu.hasDerivAt).exp
      using 1
    simp
  have hE := (TauCeti.hasDerivAt_intervalIntegral_of_contDiffAt hG hd).div_const 2
  have hEq : HasDerivAt (fun s ↦ energy J₀ (F s) 0 b)
      (-a * ∫ t in (0 : ℝ)..b, f (F 0 t)) 0 := by
    have h' := hE.congr_of_eventuallyEq (f₁ := fun s ↦ energy J₀ (F s) 0 b) (by
      filter_upwards [hs] with s h
      rw [energy_def, intervalIntegral.integral_congr h])
    refine h'.congr_deriv ?_
    rw [intervalIntegral.integral_const_mul]
    ring
  have h := hasDerivAt_energy_curveVelocity_fst hF
  simp only [hc, inner_zero_right, intervalIntegral.integral_zero, sub_zero] at h
  exact h.unique hEq

end

section
variable [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {C : D → ℝ → M} {τ : D →L[ℝ] ℝ} {p : D} {b : ℝ}

private theorem conformal_boundary_dir (f : Tests)
    (hC : ∀ t ∈ uIcc 0 b, ContMDiffAt 𝓘(ℝ, D × ℝ) J₀ 2
      (fun z : D × ℝ ↦ C z.1 z.2) (p, t))
    (hc : ∀ t, acceleration (leviCivitaConnection J₀ M) (C p) t = 0)
    (hs : ∀ᶠ q in 𝓝 p, ∀ t ∈ uIcc 0 b,
      ‖curveVelocity J₀ (C q) t‖ ^ 2 =
        Real.exp (-2 * (τ q - τ p) * f (C q t))) (v : D) :
    inner ℝ (mfderiv 𝓘(ℝ, D × ℝ) J₀ (fun z : D × ℝ ↦ C z.1 z.2) (p,b) (v,0))
      (curveVelocity J₀ (C p) b) -
      inner ℝ (mfderiv 𝓘(ℝ, D × ℝ) J₀ (fun z : D × ℝ ↦ C z.1 z.2) (p,0) (v,0))
        (curveVelocity J₀ (C p) 0) =
    -τ v * ∫ t in (0:ℝ)..b, f (C p t) := by
  let L : ℝ → D := fun s ↦ p + s • v
  have hL : L 0 = p := by simp [L]
  have hd : HasDerivAt L v 0 := by
    simpa only [one_smul] using ((hasDerivAt_id' (0 : ℝ)).smul_const v).const_add p
  have hF (t) (ht : t ∈ uIcc 0 b) : ContMDiffAt 𝓘(ℝ, ℝ × ℝ) J₀ 2
      (fun z : ℝ × ℝ ↦ C (L z.1) z.2) (0,t) := by
    have ha : ContDiff ℝ 2 (fun z : ℝ × ℝ ↦ (L z.1,z.2)) :=
      (contDiff_const.add (contDiff_fst.smul contDiff_const)).prodMk contDiff_snd
    exact (hC t ht).comp_of_eq ha.contMDiff.contMDiffAt (by simp [hL])
  have hb := conformal_boundary (F := fun s ↦ C (L s)) (a := τ v) f hF
    (by rw [hL]; exact hc) (by
      have htend : Tendsto L (𝓝 0) (𝓝 p) := hL ▸ hd.continuousAt.tendsto
      filter_upwards [htend.eventually hs] with s h
      intro t ht
      rw [h t ht]
      congr 1
      simp only [L,map_add,map_smul,smul_eq_mul,add_sub_cancel_left]
      ring)
  have hu (t) (ht : t ∈ uIcc 0 b) :
      curveVelocity J₀ (fun s ↦ C (L s) t) 0 =
        mfderiv 𝓘(ℝ, D × ℝ) J₀ (fun z : D × ℝ ↦ C z.1 z.2) (L 0,t) (v,0) := by
    apply MDifferentiableAt.curveVelocity_comp_mfderiv
      (f := fun z : D × ℝ ↦ C z.1 z.2) (g := fun s ↦ (L s,t)) _ (hd.prodMk (hasDerivAt_const 0 t))
    rw [hL]
    exact (hC t ht).mdifferentiableAt two_ne_zero
  rw [hu b right_mem_uIcc,hu 0 left_mem_uIcc,hL] at hb
  exact hb

omit [FiniteDimensional ℝ B] [IsManifold 𝓘(ℝ, B) ∞ M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
private theorem pairing_endpoint_derivative {T : D → ℝ} {κ : M → B} {P : B →L[ℝ] ℝ}
    (hC : MDifferentiableAt 𝓘(ℝ, D × ℝ) J₀ (fun z : D × ℝ ↦ C z.1 z.2) (p,T p))
    (hT : DifferentiableAt ℝ T p)
    (hk : MDifferentiableAt J₀ J₀ κ (C p (T p)))
    (hP : ∀ w : TangentSpace J₀ (C p (T p)),
      P (mfderiv J₀ J₀ κ (C p (T p)) w) = inner ℝ w (curveVelocity J₀ (C p) (T p)))
    (hunit : ‖curveVelocity J₀ (C p) (T p)‖ ^ 2 = 1) (v : D) :
    P (fderiv ℝ (fun q ↦ κ (C q (T q))) p v) =
      inner ℝ (mfderiv 𝓘(ℝ, D × ℝ) J₀ (fun z : D × ℝ ↦ C z.1 z.2) (p,T p) (v,0))
        (curveVelocity J₀ (C p) (T p)) + fderiv ℝ T p v := by
  let A : D × ℝ →L[ℝ] TangentSpace J₀ (C p (T p)) := mfderiv 𝓘(ℝ, D × ℝ) J₀ (fun z : D × ℝ ↦ C z.1 z.2) (p,T p)
  let e : TangentSpace J₀ (C p (T p)) →L[ℝ] B := mfderiv J₀ J₀ κ (C p (T p))
  have hpair : HasFDerivAt (fun q ↦ (q, T q))
      ((ContinuousLinearMap.id ℝ D).prod (fderiv ℝ T p)) p :=
    (hasFDerivAt_id (𝕜 := ℝ) p).prodMk hT.hasFDerivAt
  have hcomp : HasFDerivAt (fun q ↦ κ (C q (T q)))
      ((e.comp A).comp
        ((ContinuousLinearMap.id ℝ D).prod (fderiv ℝ T p))) p :=
    by
      have h0 : HasFDerivAt (fun z : D × ℝ ↦ κ (C z.1 z.2)) (e.comp A) (p,T p) :=
        hasMFDerivAt_iff_hasFDerivAt.mp (hk.hasMFDerivAt.comp (p,T p) hC.hasMFDerivAt)
      exact h0.comp p hpair
  have hsum : A (v, fderiv ℝ T p v) =
      A (v,0) + (fderiv ℝ T p v) • curveVelocity J₀ (C p) (T p) := by
    rw [curveVelocity_eq_mfderiv_snd hC]
    change _ = A (v,0) + (fderiv ℝ T p v) • A (0,1)
    rw [← map_smul, ← map_add]
    simp
  rw [hcomp.fderiv]
  change P (mfderiv J₀ J₀ κ (C p (T p)) (A (v, fderiv ℝ T p v))) = _
  rw [hP,hsum,inner_add_left,real_inner_smul_left,real_inner_self_eq_norm_sq,hunit,mul_one]
  rfl

/-- Boundary form of the first variation for a segment with a moving
terminal time. The initial and terminal covectors agree on the central
geodesic. The two endpoints of a neighbouring segment can move independently. -/
theorem firstVariation_of_conformal_speed {T : D → ℝ} {κ : M → B}
    (f : Tests) (hT : DifferentiableAt ℝ T p)
    (hC : ∀ t ∈ uIcc 0 (T p), ContMDiffAt 𝓘(ℝ, D × ℝ) J₀ 2
      (fun z : D × ℝ ↦ C z.1 z.2) (p, t))
    (hc : ∀ t, acceleration (leviCivitaConnection J₀ M) (C p) t = 0)
    (hs : ∀ᶠ q in 𝓝 p, ∀ t ∈ uIcc 0 (T p),
      ‖curveVelocity J₀ (C q) t‖ ^ 2 =
        Real.exp (-2 * (τ q - τ p) * f (C q t)))
    (hcl : (⟨C p (T p),curveVelocity J₀ (C p) (T p)⟩ : TangentBundle J₀ M) =
      ⟨C p 0,curveVelocity J₀ (C p) 0⟩)
    (hk : MDifferentiableAt J₀ J₀ κ (C p 0))
    (hi : (mfderiv J₀ J₀ κ (C p 0)).IsInvertible) :
    ∃ P : B →L[ℝ] ℝ, ∀ v, fderiv ℝ T p v =
      (∫ t in (0:ℝ)..T p, f (C p t)) * τ v +
        P (fderiv ℝ (fun q ↦ κ (C q (T q))) p v -
          fderiv ℝ (fun q ↦ κ (C q 0)) p v) := by
  let e : TangentSpace J₀ (C p 0) →L[ℝ] B := mfderiv J₀ J₀ κ (C p 0)
  let P : B →L[ℝ] ℝ := (innerSL ℝ (curveVelocity J₀ (C p) 0)).comp e.inverse
  have hP : ∀ w : TangentSpace J₀ (C p 0),
      P (mfderiv J₀ J₀ κ (C p 0) w) = inner ℝ w (curveVelocity J₀ (C p) 0) := by
    intro w
    change inner ℝ (curveVelocity J₀ (C p) 0) (e.inverse (e w)) = _
    have hinv : e.IsInvertible := hi
    rw [show e.inverse (e w) = w from hinv.inverse_apply_eq.mpr rfl]
    exact real_inner_comm _ _
  have hPT : ∀ w : TangentSpace J₀ (C p (T p)),
      P (mfderiv J₀ J₀ κ (C p (T p)) w) = inner ℝ w (curveVelocity J₀ (C p) (T p)) :=
    Eq.mpr (congrArg (fun z : TangentBundle J₀ M ↦
      ∀ w : TangentSpace J₀ z.1, P (mfderiv J₀ J₀ κ z.1 w) = inner ℝ w z.2) hcl) hP
  have hkT : MDifferentiableAt J₀ J₀ κ (C p (T p)) :=
    Eq.mpr (congrArg (fun z : TangentBundle J₀ M ↦ MDifferentiableAt J₀ J₀ κ z.1) hcl) hk
  have hunit (t) (ht : t ∈ uIcc 0 (T p)) : ‖curveVelocity J₀ (C p) t‖ ^ 2 = 1 := by
    simpa using hs.self_of_nhds t ht
  refine ⟨P,fun v ↦ ?_⟩
  have h0 := pairing_endpoint_derivative (T := fun _ ↦ 0) (C := C)
    ((hC 0 left_mem_uIcc).mdifferentiableAt two_ne_zero)
    (differentiableAt_const 0) hk hP (hunit 0 left_mem_uIcc) v
  simp at h0
  have h1 := pairing_endpoint_derivative (T := T) (C := C)
    ((hC (T p) right_mem_uIcc).mdifferentiableAt two_ne_zero)
    hT hkT hPT (hunit _ right_mem_uIcc) v
  rw [map_sub,h1,h0]
  linarith only [conformal_boundary_dir f hC hc hs v]

end

variable (g : SmoothMetric B M) (f : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)

omit [FiniteDimensional ℝ B] in
theorem smooth_conformal_family :
    IsSmoothMetricFamilyOn (fun t : ℝ ↦ g.conformal (t • f)) univ := by
  apply isSmoothMetricFamilyOn_univ.mpr
  have hc : ContMDiff (𝓘(ℝ).prod J₀) 𝓘(ℝ) ∞
      (fun p : ℝ × M ↦ Real.exp (2 * (p.1 • f) p.2)) :=
    Real.contDiff_exp.comp_contMDiff (contMDiff_const.mul
      (contMDiff_fst.mul (f.contMDiff.comp contMDiff_snd)))
  have he (t : ℝ) (x : M) : (g.conformal (t • f)).inner x =
      Real.exp (2 * (t • f) x) • g.inner x := by
    ext v w
    simp [SmoothMetric.conformal_inner]
  simp_rw [he]
  exact hc.smul_totalSpace (g.contMDiff.comp contMDiff_snd)

variable [CompactSpace M] [T2Space M]

/-- Unnormalized tangent data and the travel time. -/
def tangentData (x : M) (p : Param) : TM :=
  (extChartAt (J₀).tangent (TotalSpace.mk' B x (0 : TangentSpace J₀ x))).symm p.2.1

/-- The raw parameters need not define a unit vector. Normalization is smooth
on a neighbourhood of every unit vector. -/
def segmentCurve (x : M) (p : Param) (t : ℝ) : M :=
  let h := g.conformal (p.1 • f)
  (metricSprayFlow h t (h.normalizeVector (tangentData x p))).proj

def segment (x : M) : SegmentModel Data B where
  length p := p.2.2
  initial p := extChartAt J₀ x (segmentCurve g f x p 0)
  final p := extChartAt J₀ x (segmentCurve g f x p p.2.2)

set_option maxHeartbeats 900000 in
private theorem segmentCurve_smooth (x : M) (p : Param)
    (h : p.2.1 ∈ (extChartAt (J₀).tangent (TotalSpace.mk' B x (0 : TangentSpace J₀ x))).target)
    (hn : (tangentData x p).snd ≠ 0) (t : ℝ) :
    ContMDiffAt 𝓘(ℝ, Param × ℝ) J₀ ∞
      (fun q : Param × ℝ ↦ segmentCurve g f x q.1 q.2) (p,t) := by
  have hf := smooth_conformal_family g f
  have hs : ContMDiffAt 𝓘(ℝ, Param × ℝ) 𝓘(ℝ) ∞ (fun q : Param × ℝ ↦ q.1.1) (p,t) :=
    (contDiff_fst.comp contDiff_fst).contMDiff.contMDiffAt
  have ht : ContMDiffAt 𝓘(ℝ, Param × ℝ) 𝓘(ℝ) ∞ (fun q : Param × ℝ ↦ q.2) (p,t) :=
    contDiff_snd.contMDiff.contMDiffAt
  have hd : ContMDiffAt 𝓘(ℝ, Param × ℝ) (J₀).tangent ∞
      (fun q : Param × ℝ ↦ tangentData x q.1) (p,t) := by
    exact ((contMDiffOn_extChartAt_symm (I := (J₀).tangent) (x := TotalSpace.mk' B x (0 : TangentSpace J₀ x))).contMDiffAt
      ((isOpen_extChartAt_target (I := (J₀).tangent) _).mem_nhds h)).comp_of_eq
      (contDiff_fst.comp (contDiff_snd.comp contDiff_fst)).contMDiff.contMDiffAt rfl
  have ha := SmoothMetric.normalizeVector_smooth hf hs hd hn
  exact (Bundle.contMDiff_proj (fun y : M ↦ TangentSpace J₀ y) (n := ∞)).contMDiffAt.comp (p,t)
    ((smooth_metricSprayFlow hf).contMDiffAt.comp (p,t) (hs.prodMk (ht.prodMk ha)))

private theorem segmentCurve_velocity (x : M) (p : Param) (t : ℝ) :
    let h := g.conformal (p.1 • f)
    TotalSpace.mk' B (segmentCurve g f x p t) (curveVelocity J₀ (segmentCurve g f x p) t) =
      metricSprayFlow h t (h.normalizeVector (tangentData x p)) := by
  let h := g.conformal (p.1 • f)
  let w := h.normalizeVector (tangentData x p)
  let _ : R := ⟨h.toRiemannianMetric⟩
  have hc : segmentCurve g f x p = maximalGeodesic J₀ M w.proj w.snd :=
    funext fun s ↦ by
      have hv := congrArg TotalSpace.proj (UnitTangent.sprayFlow_eq s w)
      exact hv
  rw [hc]
  exact (UnitTangent.sprayFlow_eq t w).symm

private theorem segmentCurve_unit (x : M) (p : Param) (hn : (tangentData x p).snd ≠ 0)
    (t : ℝ) :
    let h := g.conformal (p.1 • f)
    let v := curveVelocity J₀ (segmentCurve g f x p) t
    h.inner (segmentCurve g f x p t) v v = 1 := by
  let h := g.conformal (p.1 • f)
  let z : h.Sphere := ⟨h.normalizeVector (tangentData x p),
    (h.unit_iff _).mpr (h.normalizeVector_unit _ hn)⟩
  exact (congrArg (fun z : TM ↦ h.inner z.proj z.snd z.snd)
    (segmentCurve_velocity g f x p t)).trans (h.unit_inner (h.flow t z))

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
private theorem conformal_square {x : M} {v : TangentSpace J₀ x} (a b : ℝ)
    (h : (g.conformal (b • f)).inner x v v = 1) :
    (g.conformal (a • f)).inner x v v = Real.exp (-2 * (b-a) * f x) := by
  rw [SmoothMetric.conformal_inner] at h ⊢
  change Real.exp (2 * (b * f x)) * g.inner x v v = 1 at h
  change Real.exp (2 * (a * f x)) * _ = _
  rw [show (2 : ℝ) * (a * f x) = -2 * (b-a) * f x + 2 * (b * f x) by ring,
    Real.exp_add,mul_assoc,h,mul_one]

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
include g f in
private theorem near_nonzero (x : M) (p : Param)
    (h : p.2.1 ∈ (extChartAt (J₀).tangent (TotalSpace.mk' B x (0 : TangentSpace J₀ x))).target)
    (hn : (tangentData x p).snd ≠ 0) :
    ∀ᶠ q in 𝓝 p, (tangentData x q).snd ≠ 0 := by
  have hd : ContMDiffAt 𝓘(ℝ, Param) (J₀).tangent ∞ (tangentData x) p := by
    exact ((contMDiffOn_extChartAt_symm (I := (J₀).tangent)
      (x := TotalSpace.mk' B x (0 : TangentSpace J₀ x))).contMDiffAt
      ((isOpen_extChartAt_target (I := (J₀).tangent) _).mem_nhds h)).comp_of_eq
      (contDiff_fst.comp contDiff_snd).contMDiff.contMDiffAt rfl
  have hc := (smooth_conformal_family g f).contMDiffAt_inner_comp
    (b := fun q : Param ↦ (tangentData x q).proj)
    (v := fun q : Param ↦ (tangentData x q).snd)
    (w := fun q : Param ↦ (tangentData x q).snd) le_rfl
    (c := fun q : Param ↦ q.1) contDiff_fst.contMDiff.contMDiffAt
    (Eventually.of_forall fun _ ↦ mem_univ _) hd hd
  filter_upwards [hc.continuousAt.eventually_ne
    ((g.conformal (p.1 • f)).pos _ _ hn).ne'] with q hq
  intro he
  simp [he] at hq

set_option maxHeartbeats 1000000 in
private theorem realize_segment (x : M) (s : ℝ) (z : (g.conformal (s • f)).Sphere)
    {T : ℝ} (hT : 0 < T) (hper : (g.conformal (s • f)).flow T z = z)
    (hx : z.val.proj ∈ (chartAt B x).source) :
    let h := g.conformal (s • f)
    (segment g f x).Realizes s T ((∫ t in (0:ℝ)..T, f (h.base (h.flow t z))) / T) := by
  let h := g.conformal (s • f)
  let e := extChartAt (J₀).tangent (TotalSpace.mk' B x (0 : TangentSpace J₀ x))
  let p : Param := (s,e z.val,T)
  let C := segmentCurve g f x
  have hz : z.val ∈ e.source := by
    unfold e
    rw [extChartAt_source]
    exact (TangentBundle.mem_chart_source_iff _ _).mpr hx
  have htar : p.2.1 ∈ e.target := e.map_source hz
  have hraw : tangentData x p = z.val := e.left_inv hz
  have hn : (tangentData x p).snd ≠ 0 := by rw [hraw]; exact h.unit_ne_zero z
  have hu : h.normalizeVector (tangentData x p) = z.val := by
    rw [hraw]
    exact congrArg Subtype.val (h.radial_self z)
  have hs (t) : ContMDiffAt 𝓘(ℝ, Param × ℝ) J₀ ∞
      (fun q : Param × ℝ ↦ C q.1 q.2) (p,t) := segmentCurve_smooth g f x p htar hn t
  have hvel (t) :
      TotalSpace.mk' B (C p t) (curveVelocity J₀ (C p) t) = (h.flow t z).val := by
    apply (segmentCurve_velocity g f x p t).trans
    change metricSprayFlow h t (h.normalizeVector (tangentData x p)) = _
    rw [hu]
    rfl
  have hbase (t) : C p t = h.base (h.flow t z) := by
    have hv := congrArg TotalSpace.proj (hvel t)
    exact hv
  have hzero : C p 0 = z.val.proj := by rw [hbase,h.flow.map_zero]; rfl
  have hend : C p T = C p 0 := by rw [hbase,hper,hzero]; rfl
  have hloc : C p 0 ∈ (chartAt B x).source := hzero.symm ▸ hx
  have hchart := contMDiffAt_extChartAt' (I := J₀) (n := ∞) hloc
  have hl : ContDiff ℝ ∞ (fun q : Param ↦ q.2.2) := contDiff_snd.comp contDiff_snd
  have hX : ContDiffAt ℝ ∞ (segment g f x).initial p :=
    (hchart.comp p ((hs 0).comp p (contDiff_id.prodMk contDiff_const).contMDiff.contMDiffAt)).contDiffAt
  have hY₀ : ContMDiffAt 𝓘(ℝ, Param) J₀ ∞ (fun q : Param ↦ C q q.2.2) p :=
    (hs p.2.2).comp p (contDiff_id.prodMk hl).contMDiff.contMDiffAt
  have hY : ContDiffAt ℝ ∞ (segment g f x).final p :=
    (hchart.comp_of_eq hY₀ hend).contDiffAt
  let _ : R := ⟨h.toRiemannianMetric⟩
  let _ := IsContMDiffRiemannianBundle.of_le (IB := J₀) (F := B)
    (E := fun y : M ↦ TangentSpace J₀ y) (n := ∞) (n' := 1) (by simp)
  have hg : IsGeodesicCurve J₀ (C p) := by
    rw [show C p = (fun t ↦ h.base (h.flow t z)) from funext hbase]
    exact isGeodesicCurveOn_univ.mp (UnitTangent.geodesic z).isGeodesicCurveOn
  have hspeed : ∀ᶠ q in 𝓝 p, ∀ t ∈ uIcc 0 T, ‖curveVelocity J₀ (C q) t‖ ^ 2 =
      Real.exp (-2 * (q.1 - s) * f (C q t)) := by
    filter_upwards [near_nonzero g f x p htar hn] with q hq
    intro t _
    rw [h.norm_sq]
    exact conformal_square g f s q.1 (segmentCurve_unit g f x q hq t)
  have he : TotalSpace.mk' B (C p T) (curveVelocity J₀ (C p) T) =
      TotalSpace.mk' B (C p 0) (curveVelocity J₀ (C p) 0) := by
    rw [hvel,hvel,hper,h.flow.map_zero]
    rfl
  obtain ⟨P,hP⟩ := firstVariation_of_conformal_speed (C := C) (p := p)
    (T := fun q : Param ↦ q.2.2) (τ := ContinuousLinearMap.fst ℝ ℝ Data)
    (κ := extChartAt J₀ x) f (hl.differentiable (by simp) p)
    (fun t _ ↦ (hs t).of_le (by simp)) hg.acceleration_eq_zero hspeed he
    (hchart.mdifferentiableAt (by simp))
    (isInvertible_mfderiv_extChartAt (by simpa using hloc))
  refine ⟨p.2,P,rfl,congrArg (extChartAt J₀ x) hend,hl.contDiffAt,hX,hY,?_⟩
  intro v
  rw [mul_div_cancel₀ _ hT.ne']
  have heq := hP v
  rw [show C p = (fun t ↦ h.base (h.flow t z)) from funext hbase] at heq
  exact heq

/-- A common countable family of configuration charts realizes all positive
marked returns at all parameters of a conformal ray. There is no smooth
selection of the marked returns in this assertion. -/
theorem exists_segment_models [Nonempty M] :
    ∃ L : ℕ → SegmentModel Data B, ∀ s : ℝ,
      let h := g.conformal (s • f)
      ∀ γ : h.flow.PeriodicTrajectory, ∃ i, (L i).Realizes s γ.period
        ((∫ t in (0:ℝ)..γ.period, f (h.base (h.flow t γ.point))) / γ.period) := by
  let U := fun x : M ↦ (chartAt B x).source
  have hcov : (univ : Set M) ⊆ ⋃ x, U x := fun x _ ↦ mem_iUnion.mpr ⟨x,mem_chart_source B x⟩
  obtain ⟨J,hJ⟩ := isCompact_univ.elim_finite_subcover U (fun x ↦ (chartAt B x).open_source) hcov
  obtain ⟨x,hx,_⟩ := mem_iUnion₂.mp (hJ (mem_univ (Classical.arbitrary M)))
  let _ : Nonempty J := ⟨⟨x,hx⟩⟩
  obtain ⟨a,ha⟩ := exists_surjective_nat J
  refine ⟨fun n ↦ segment g f (a n).val,fun s γ ↦ ?_⟩
  obtain ⟨y,hy,hy'⟩ := mem_iUnion₂.mp (hJ (mem_univ γ.point.val.proj))
  obtain ⟨n,hn⟩ := ha ⟨y,hy⟩
  refine ⟨n,?_⟩
  beta_reduce
  rw [hn]
  exact realize_segment g f y s γ.point γ.period_pos γ.apply_period hy'

end Grassmannian.CriticalSelection
