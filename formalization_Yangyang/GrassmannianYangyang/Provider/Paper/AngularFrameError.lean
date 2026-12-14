module

public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Connection
import TauCeti.Geometry.Manifold.Riemannian.Distance
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Gauss.Basic
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Minimizing
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.HopfRinow
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.InjectivityRadius.Basic
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Guenther
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Ricci
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Ricci.Bounds
import TauCeti.Geometry.Manifold.VectorBundle.GramSchmidt
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Metric
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.AlongCurve.Pullback
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.MeasureTheory.Measure.Lebesgue.VolumeOfBalls
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Analysis.Complex.ExponentialBounds

/-!
# Remove short parallel transport (`GE-S4-frame`)

Proves `GrassmannianYangyang.angularFrameError`:
1. Identifies the geodesic-infimum function `d x y` with the Riemannian distance `dist x y`.
2. Proves the uniform ball area expansion `1 + O(ε²)` via Günther and Bishop–Ricci bounds.
3. Constructs a finite smooth orthonormal frame cover, subordinate partition of unity, and collars.
4. Bounds the pointwise angle error `|angular i z w - sine z (T (p z) w)| ≤ C * d (p z) (p w)` via
   the geodesic-velocity frame-rotation ODE and connectedness of the normal component.
5. Integrates the bound uniformly over all finite measures `ρ` with `ρ.map p = A₀`.
-/

public noncomputable section

open Bundle MeasureTheory Filter TopologicalSpace Module Set TauCeti TauCeti.Manifold
open CovariantDerivative GrassmannianEquidistribution
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology RealInnerProductSpace
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open Real Classical
open scoped ENNReal

section Elementary

/-- If `f 0 = 0` and `f' ≥ 0` on `[0, ∞)`, then `f x ≥ 0` for `x ≥ 0`. -/
private theorem nonneg_of_hasDerivAt_Ici {f f' : ℝ → ℝ} (hf0 : f 0 = 0)
    (hd : ∀ s, HasDerivAt f (f' s) s) (hpos : ∀ s, 0 ≤ s → 0 ≤ f' s) {x : ℝ} (hx : 0 ≤ x) :
    0 ≤ f x := by
  have hmono : MonotoneOn f (Ici 0) :=
    monotoneOn_of_deriv_nonneg (convex_Ici 0) (fun s _ ↦ (hd s).continuousAt.continuousWithinAt)
      (fun s _ ↦ (hd s).differentiableAt.differentiableWithinAt)
      (fun s hs ↦ by rw [(hd s).deriv]; exact hpos s (interior_subset hs))
  simpa [hf0] using hmono (le_rfl : (0 : ℝ) ∈ Ici 0) hx hx

/-- If `f 0 = 0` and `f' ≥ 0` on `[0, 1]`, then `f x ≥ 0` for `x ∈ [0, 1]`. -/
private theorem nonneg_of_hasDerivAt_Icc {f f' : ℝ → ℝ} (hf0 : f 0 = 0)
    (hd : ∀ s, HasDerivAt f (f' s) s) (hpos : ∀ s ∈ Icc (0 : ℝ) 1, 0 ≤ f' s)
    {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) : 0 ≤ f x := by
  have hmono : MonotoneOn f (Icc 0 1) :=
    monotoneOn_of_deriv_nonneg (convex_Icc 0 1) (fun s _ ↦ (hd s).continuousAt.continuousWithinAt)
      (fun s _ ↦ (hd s).differentiableAt.differentiableWithinAt)
      (fun s hs ↦ by rw [(hd s).deriv]; exact hpos s (interior_subset hs))
  simpa [hf0] using hmono ⟨le_rfl, zero_le_one⟩ hx hx.1

/-- Elementary lower bound `u² / 2 - u⁴ / 24 ≤ 1 - cos u` for all real `u`. -/
private theorem one_sub_cos_ge (u : ℝ) : u ^ 2 / 2 - u ^ 4 / 24 ≤ 1 - Real.cos u := by
  suffices h : ∀ x : ℝ, 0 ≤ x → 0 ≤ 1 - Real.cos x - x ^ 2 / 2 + x ^ 4 / 24 by
    have h0 := h |u| (abs_nonneg u)
    rw [Real.cos_abs, sq_abs] at h0
    have h4 : |u| ^ 4 = u ^ 4 := by
      calc |u| ^ 4 = (|u| ^ 2) ^ 2 := by ring
        _ = (u ^ 2) ^ 2 := by rw [sq_abs]
        _ = u ^ 4 := by ring
    rw [h4] at h0; linarith
  have h1 : ∀ t : ℝ, 0 ≤ t → 0 ≤ t - Real.sin t := fun t ht ↦ sub_nonneg.mpr (Real.sin_le ht)
  have h2 : ∀ t : ℝ, 0 ≤ t → 0 ≤ Real.cos t - 1 + t ^ 2 / 2 := fun _ ht ↦
    nonneg_of_hasDerivAt_Ici (f := fun r ↦ Real.cos r - 1 + r ^ 2 / 2) (by simp) (fun s ↦ by
      convert ((Real.hasDerivAt_cos s).sub_const 1).add ((hasDerivAt_pow 2 s).div_const 2) using 1
      ring) h1 ht
  have h3 : ∀ t : ℝ, 0 ≤ t → 0 ≤ Real.sin t - t + t ^ 3 / 6 := fun _ ht ↦
    nonneg_of_hasDerivAt_Ici (f := fun r ↦ Real.sin r - r + r ^ 3 / 6) (by simp) (fun s ↦ by
      convert ((Real.hasDerivAt_sin s).sub (hasDerivAt_id' s)).add
        ((hasDerivAt_pow 3 s).div_const 6) using 1; ring) h2 ht
  exact fun _ hx ↦ nonneg_of_hasDerivAt_Ici (f := fun r ↦ 1 - Real.cos r - r ^ 2 / 2 + r ^ 4 / 24)
    (by simp) (fun s ↦ by
      convert (((hasDerivAt_const s 1).sub (Real.hasDerivAt_cos s)).sub
        ((hasDerivAt_pow 2 s).div_const 2)).add ((hasDerivAt_pow 4 s).div_const 24) using 1
      ring) h3 hx

/-- Elementary upper bound `cosh u - 1 ≤ u² / 2 + u⁴ / 12` for `0 ≤ u ≤ 1`. -/
private theorem cosh_sub_one_le {u : ℝ} (hu0 : 0 ≤ u) (hu1 : u ≤ 1) :
    Real.cosh u - 1 ≤ u ^ 2 / 2 + u ^ 4 / 12 := by
  have h0 : ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ 2 - Real.cosh t := fun t ht ↦ by
    have hcosh1 : Real.cosh 1 ≤ 2 := by
      rw [Real.cosh_eq]
      have he1 : Real.exp 1 < 3 := lt_trans Real.exp_one_lt_d9 (by norm_num)
      have he2 : Real.exp (-1) ≤ 1 := Real.exp_le_one_iff.mpr (by norm_num)
      linarith
    have hle : Real.cosh t ≤ Real.cosh 1 := by
      rw [Real.cosh_le_cosh, abs_of_nonneg ht.1, abs_of_nonneg zero_le_one]; exact ht.2
    linarith
  have h1 : ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ 2 * t - Real.sinh t := fun _ ht ↦
    nonneg_of_hasDerivAt_Icc (f := fun r ↦ 2 * r - Real.sinh r) (by simp) (fun s ↦ by
      convert ((hasDerivAt_id' s).const_mul 2).sub (Real.hasDerivAt_sinh s) using 1; ring) h0 ht
  have h2 : ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ 1 + t ^ 2 - Real.cosh t := fun _ ht ↦
    nonneg_of_hasDerivAt_Icc (f := fun r ↦ 1 + r ^ 2 - Real.cosh r) (by simp) (fun s ↦ by
      convert ((hasDerivAt_const s 1).add (hasDerivAt_pow 2 s)).sub
        (Real.hasDerivAt_cosh s) using 1; ring) h1 ht
  have h3 : ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ t + t ^ 3 / 3 - Real.sinh t := fun _ ht ↦
    nonneg_of_hasDerivAt_Icc (f := fun r ↦ r + r ^ 3 / 3 - Real.sinh r) (by simp) (fun s ↦ by
      convert ((hasDerivAt_id' s).add ((hasDerivAt_pow 3 s).div_const 3)).sub
        (Real.hasDerivAt_sinh s) using 1; ring) h2 ht
  have h4 := nonneg_of_hasDerivAt_Icc
    (f := fun r ↦ r ^ 2 / 2 + r ^ 4 / 12 - (Real.cosh r - 1)) (by simp) (fun s ↦ by
      convert (((hasDerivAt_pow 2 s).div_const 2).add ((hasDerivAt_pow 4 s).div_const 12)).sub
        ((Real.hasDerivAt_cosh s).sub_const 1) using 1; ring) h3 ⟨hu0, hu1⟩
  linarith

/-- Connectedness sign-constancy for a continuous normal component `s` with `c² + s² = 1`. -/
private theorem normal_component_const {s : ℝ → ℝ} {c L : ℝ} (hL : 0 ≤ L)
    (hs_cont : ContinuousOn s (Icc 0 L))
    (hsq : ∀ t ∈ Icc (0 : ℝ) L, c ^ 2 + s t ^ 2 = 1) : s L = s 0 := by
  have hmem : ∀ t ∈ Icc (0 : ℝ) L, s t = s 0 ∨ s t = -s 0 := by
    intro t ht
    have h1 := hsq t ht
    have h0 := hsq 0 ⟨le_rfl, hL⟩
    have : (s t - s 0) * (s t + s 0) = 0 := by nlinarith
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl (sub_eq_zero.mp h)
    · exact Or.inr (eq_neg_of_add_eq_zero_left h)
  have hconn : IsPreconnected (s '' Icc 0 L) := isPreconnected_Icc.image s hs_cont
  by_contra hne
  have hL_neg : s L = -s 0 := (hmem L ⟨hL, le_rfl⟩).resolve_left hne
  have hs0_ne : s 0 ≠ 0 := fun h0 ↦ by rw [h0, neg_zero] at hL_neg; exact hne (hL_neg.trans h0.symm)
  have hzero_mem : (0 : ℝ) ∈ s '' Icc 0 L := by
    rcases lt_or_gt_of_ne hs0_ne with hlt | hgt
    · exact hconn.Icc_subset ⟨0, ⟨le_rfl, hL⟩, rfl⟩ ⟨L, ⟨hL, le_rfl⟩, hL_neg⟩ ⟨hlt.le, by linarith⟩
    · exact hconn.Icc_subset ⟨L, ⟨hL, le_rfl⟩, hL_neg⟩ ⟨0, ⟨le_rfl, hL⟩, rfl⟩ ⟨by linarith, hgt.le⟩
  obtain ⟨t, ht, hst⟩ := hzero_mem
  rcases hmem t ht with h | h
  · exact hs0_ne (h.symm.trans hst)
  · exact hs0_ne (neg_eq_zero.mp (h.symm.trans hst))

/-- Algebraic identity for the 2D cross-product / sine error in an orthonormal basis. -/
private theorem abs_det_sub_le {ze zf ue0 uf0 ueL ufL : ℝ} (hz : ze ^ 2 + zf ^ 2 = 1) :
    abs (|ze * uf0 - zf * ue0| - |ze * ufL - zf * ueL|) ≤
      √((ueL - ue0) ^ 2 + (ufL - uf0) ^ 2) := by
  have htri : abs (|ze * uf0 - zf * ue0| - |ze * ufL - zf * ueL|) ≤
      |(ze * uf0 - zf * ue0) - (ze * ufL - zf * ueL)| := abs_abs_sub_abs_le _ _
  refine htri.trans ?_
  have hcs : ((ze * (uf0 - ufL) - zf * (ue0 - ueL)) ^ 2) ≤
      (ze ^ 2 + zf ^ 2) * ((ueL - ue0) ^ 2 + (ufL - uf0) ^ 2) := by
    nlinarith [sq_nonneg (ze * (ueL - ue0) + zf * (ufL - uf0))]
  rw [hz, one_mul] at hcs
  have hrew : (ze * uf0 - zf * ue0) - (ze * ufL - zf * ueL) =
      ze * (uf0 - ufL) - zf * (ue0 - ueL) := by ring
  rw [hrew, ← Real.sqrt_sq_eq_abs]
  exact Real.sqrt_le_sqrt hcs

/-- Rotation-invariance of the Euclidean coordinate difference when tangential and normal
components `(c, s₀)` are preserved. -/
private theorem frame_coords_diff_sq {a0 b0 aL bL ue0 uf0 ueL ufL c s0 : ℝ}
    (ha0 : a0 ^ 2 + b0 ^ 2 = 1) (haL : aL ^ 2 + bL ^ 2 = 1)
    (hc0 : a0 * ue0 + b0 * uf0 = c) (hcL : aL * ueL + bL * ufL = c)
    (hs0_eq : -b0 * ue0 + a0 * uf0 = s0) (hsL_eq : -bL * ueL + aL * ufL = s0)
    (hcs : c ^ 2 + s0 ^ 2 = 1) :
    (ueL - ue0) ^ 2 + (ufL - uf0) ^ 2 = (aL - a0) ^ 2 + (bL - b0) ^ 2 := by
  have hue0 : ue0 = c * a0 - s0 * b0 := by
    rw [← hc0, ← hs0_eq]; linear_combination -ue0 * ha0
  have huf0 : uf0 = c * b0 + s0 * a0 := by
    rw [← hc0, ← hs0_eq]; linear_combination -uf0 * ha0
  have hueL : ueL = c * aL - s0 * bL := by
    rw [← hcL, ← hsL_eq]; linear_combination -ueL * haL
  have hufL : ufL = c * bL + s0 * aL := by
    rw [← hcL, ← hsL_eq]; linear_combination -ufL * haL
  rw [hue0, huf0, hueL, hufL]
  calc (c * aL - s0 * bL - (c * a0 - s0 * b0)) ^ 2 +
        (c * bL + s0 * aL - (c * b0 + s0 * a0)) ^ 2
      = (c ^ 2 + s0 ^ 2) * ((aL - a0) ^ 2 + (bL - b0) ^ 2) := by ring
    _ = (aL - a0) ^ 2 + (bL - b0) ^ 2 := by rw [hcs, one_mul]

end Elementary

section Helpers

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [MetricSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent IB M
local notation "fp" => UnitTangent.footpoint IB M
local notation "fl" => UnitTangent.flow IB M

/-- Fibrewise inner product extended by zero off the fibre product. -/
private def pairDot (z w : SM) : ℝ :=
  if h : z.val.proj = w.val.proj then
    inner ℝ z.val.snd (h.symm ▸ w.val.snd : TangentSpace IB z.val.proj)
  else 0

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Evaluating `pairDot` when both unit vectors have known fibre coordinates at the same point. -/
private theorem pairDot_eq_inner_of_vals {z w : SM} {x : M} {a b : TangentSpace IB x}
    (hz : z.val = TotalSpace.mk' B x a) (hw : w.val = TotalSpace.mk' B x b) :
    pairDot z w = inner ℝ a b := by
  rcases z with ⟨⟨x₁, v₁⟩, _⟩; rcases w with ⟨⟨x₂, v₂⟩, _⟩
  cases hz; cases hw; simp [pairDot]

omit [FiniteDimensional ℝ B] [CompactSpace M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Every point of the 2-dimensional manifold has at least one unit tangent vector. -/
private theorem exists_unit_over (x : M) : ∃ z : SM, fp z = x := by
  have hdim : finrank ℝ (TangentSpace IB x) = 2 := by
    simp [Fact.out (p := finrank ℝ B = 2)]
  have hpos : 0 < finrank ℝ (TangentSpace IB x) := by omega
  have : Nontrivial (TangentSpace IB x) := Module.nontrivial_of_finrank_pos hpos
  obtain ⟨v, hv⟩ := exists_ne (0 : TangentSpace IB x)
  refine ⟨⟨TotalSpace.mk' B x (‖v‖⁻¹ • v), ?_⟩, rfl⟩
  change ‖‖v‖⁻¹ • v‖ = 1
  rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv)]

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
/-- Step 1: The geodesic-infimum function equals the Riemannian distance `dist x y`. -/
private theorem dist_eq_geodesic_sInf (x y : M) :
    sInf {t : ℝ | 0 ≤ t ∧ ∃ z : SM,
      fp z = x ∧
      fp (fl t z) = y} = dist x y := by
  let Sset := {t : ℝ | 0 ≤ t ∧ ∃ z : SM,
    fp z = x ∧
    fp (fl t z) = y}
  have hmem : dist x y ∈ Sset := by
    refine ⟨dist_nonneg, ?_⟩
    by_cases hxy : x = y
    · subst hxy
      obtain ⟨z, hz⟩ := exists_unit_over (B := B) x
      exact ⟨z, hz, by simpa [dist_self] using hz⟩
    · have hdom : expDomain IB M x = univ := expDomain_eq_univ_of_completeSpace x
      obtain ⟨v, hv_exp, hv_norm⟩ := exists_riemannianExp_eq_and_norm_eq_dist hdom y
      have hv_ne : v ≠ 0 := by
        intro h0; rw [h0, norm_zero] at hv_norm
        exact hxy (dist_eq_zero.mp hv_norm.symm)
      let u : TangentSpace IB x := ‖v‖⁻¹ • v
      have hu : ‖u‖ = 1 := by
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr hv_ne)]
      let z : SM := ⟨TotalSpace.mk' B x u, hu⟩
      refine ⟨z, rfl, ?_⟩
      have hflow : fp (fl (dist x y) z) =
          maximalGeodesic IB M x u (dist x y) :=
        congrArg TotalSpace.proj (UnitTangent.velocity_lift z (dist x y))
      rw [hflow, ← riemannianExp_smul (I := IB) (M := M), ← hv_norm,
        smul_inv_smul₀ (norm_ne_zero_iff.mpr hv_ne) v, hv_exp]
  apply le_antisymm
  · exact csInf_le ⟨0, fun t ht ↦ ht.1⟩ hmem
  · refine le_csInf ⟨dist x y, hmem⟩ ?_
    rintro t ⟨ht0, z, hzx, hzy⟩
    let γ : ℝ → M := fun s ↦ fp (fl s z)
    have hC1 : ContMDiffOn 𝓘(ℝ, ℝ) IB 1 γ (Icc 0 t) :=
      ((UnitTangent.geodesic z).isGeodesicCurveOn.contMDiffOn.mono (subset_univ _)).of_le (by simp)
    have hlen : Manifold.pathELength IB γ 0 t = ENNReal.ofReal t := by
      have hvel : ∀ s ∈ Icc 0 t, ‖curveVelocity IB γ s‖ = 1 := fun s _ ↦ by
        have heq : γ = maximalGeodesic IB M z.val.proj z.val.snd :=
          funext fun r ↦ congrArg TotalSpace.proj (UnitTangent.velocity_lift z r)
        rw [heq]
        have hi := (isGeodesicallyCompleteAt_of_compactSpace (I := IB)
          z.val.proj).geodesicInterval_eq_univ z.val.snd
        exact (norm_curveVelocity_maximalGeodesic (t := s)
          (hi.symm ▸ mem_univ _ : s ∈ geodesicInterval IB M z.val.proj z.val.snd)).trans z.property
      rw [Manifold.pathELength_eq_lintegral_mfderiv_Icc]
      calc ∫⁻ s in Icc 0 t, ‖mfderiv 𝓘(ℝ, ℝ) IB γ s 1‖ₑ
          = ∫⁻ _ in Icc 0 t, (1 : ℝ≥0∞) := setLIntegral_congr_fun measurableSet_Icc fun s hs ↦ by
              have hv1 : ‖mfderiv 𝓘(ℝ, ℝ) IB γ s 1‖ = 1 := by
                have h := hvel s hs; rw [curveVelocity_apply] at h; exact h
              rw [eNorm_eq_nnNorm]; exact ENNReal.coe_eq_one.mpr (Subtype.ext hv1)
        _ = ENNReal.ofReal t := by simp [Real.volume_Icc]
    have hdist := IsRiemannianManifold.dist_le_toReal_pathELength IB hC1
      (by simpa [γ] using hzx) hzy ht0 (by rw [hlen]; exact ENNReal.ofReal_ne_top)
    rwa [hlen, ENNReal.toReal_ofReal ht0] at hdist

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Uniform scalar and Ricci curvature bound `Λ > 0` on compact 2-manifold `M`. -/
private theorem exists_curvature_bound :
    ∃ Λ : ℝ, 0 < Λ ∧
      (∀ x : M, |(leviCivitaConnection IB M).scalarCurvature x / 2| ≤ Λ) ∧
      (∀ x : M, ∀ v : TangentSpace IB x,
        -Λ * ‖v‖ ^ 2 ≤ (leviCivitaConnection IB M).ricciTensor x v v) := by
  have : ContMDiffCovariantDerivative (leviCivitaConnection IB M) ∞ :=
    ⟨contMDiffCovariantDerivativeOn_leviCivitaConnection (m := ∞) (k := ∞) isOpen_univ
      (by simp) (by simp)⟩
  have hsc_cont : Continuous (fun x : M ↦ (leviCivitaConnection IB M).scalarCurvature x / 2) :=
    ((leviCivitaConnection IB M).contMDiff_scalarCurvature (n := (⊤ : ℕ∞))).continuous.div_const 2
  obtain ⟨C₁, hC₁⟩ := isCompact_univ.exists_bound_of_continuousOn hsc_cont.continuousOn
  obtain ⟨C₂, _, hC₂⟩ :=
    (leviCivitaConnection IB M).exists_bound_abs_ricciTensor_unit_of_isCompact isCompact_univ
  refine ⟨max 1 (max C₁ C₂), by positivity, fun x ↦ ?_, fun x v ↦ ?_⟩
  · have h := hC₁ x (mem_univ x); rw [Real.norm_eq_abs] at h
    exact h.trans ((le_max_left C₁ C₂).trans (le_max_right 1 _))
  · by_cases hv : v = 0
    · simp [hv]
    · have hnorm : 0 < ‖v‖ := norm_pos_iff.mpr hv
      let u : TangentSpace IB x := ‖v‖⁻¹ • v
      have hu : ‖u‖ = 1 := by
        rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hnorm.ne']
      have hscale : (leviCivitaConnection IB M).ricciTensor x v v =
          ‖v‖ ^ 2 * (leviCivitaConnection IB M).ricciTensor x u u := by
        have hvu : v = ‖v‖ • u := (smul_inv_smul₀ hnorm.ne' v).symm
        conv_lhs => rw [hvu]
        simp only [map_smul, LinearMap.smul_apply, smul_eq_mul]; ring
      rw [hscale]
      have h1 := neg_le_of_abs_le (hC₂ x (mem_univ x) u hu)
      have h2 : C₂ ≤ max 1 (max C₁ C₂) := (le_max_right C₁ C₂).trans (le_max_right 1 _)
      nlinarith [sq_nonneg ‖v‖]

omit [ConnectedSpace M] in
/-- Step 2a: Günther lower bound and Bishop–Ricci upper bound on normal balls in dimension 2. -/
private theorem guenther_bishop_ball_bounds {Λ ε : ℝ} (hΛ : 0 < Λ) (hε : 0 < ε)
    (hε_pi : ε ≤ π / √Λ)
    (hK_bound : ∀ x : M, |(leviCivitaConnection IB M).scalarCurvature x / 2| ≤ Λ)
    (hRic_bound : ∀ x : M, ∀ v : TangentSpace IB x,
      -Λ * ‖v‖ ^ 2 ≤ (leviCivitaConnection IB M).ricciTensor x v v)
    {x : M} (hnorm_dom : IsNormalDomain IB M x (Metric.ball 0 ε)) :
    2 * ((1 - Real.cos (√Λ * ε)) / Λ) * π ≤
      (riemannianVolume IB M (Metric.ball x ε)).toReal ∧
    (riemannianVolume IB M (Metric.ball x ε)).toReal ≤
      2 * ((Real.cosh (√Λ * ε) - 1) / Λ) * π := by
  have : Nonempty (Fin (finrank ℝ B)) := by
    rw [Fact.out (p := finrank ℝ B = 2)]; infer_instance
  have hvol_unit :
      volume (Metric.ball (0 : EuclideanSpace ℝ (Fin (finrank ℝ B))) 1) = ENNReal.ofReal π := by
    rw [EuclideanSpace.volume_ball]
    simp [Fact.out (p := finrank ℝ B = 2), Real.Gamma_add_one (by norm_num : (1 : ℝ) ≠ 0),
      Real.Gamma_one, Real.sq_sqrt Real.pi_pos.le]
  have hguenther : ENNReal.ofReal (2 * ((1 - Real.cos (√Λ * ε)) / Λ)) * ENNReal.ofReal π ≤
      riemannianVolume IB M (Metric.ball x ε) := by
    have hG := guenther_of_sectionalCurvature_le (I := IB) (M := M) x (κ := Λ) hε
      (fun _ ↦ hε_pi) hnorm_dom.injOn (fun v _ t _ u hlin ↦ by
        have hdim : finrank ℝ (TangentSpace IB (riemannianExp IB M x (t • v))) = 2 := by
          simp [Fact.out (p := finrank ℝ B = 2)]
        rw [((leviCivitaConnection IB M).hasSectionalCurvatureAt_scalarCurvature_div_two
          (isMetricCompatible_leviCivitaConnection IB) hdim).sectionalCurvature_eq _ _ hlin]
        exact (le_abs_self _).trans (hK_bound _))
    rw [hvol_unit, Fact.out (p := finrank ℝ B = 2), modelBallVolume_two_dim_of_pos hΛ] at hG
    simpa using hG
  have hbishop : riemannianVolume IB M (Metric.ball x ε) ≤
      ENNReal.ofReal (2 * ((Real.cosh (√Λ * ε) - 1) / Λ)) * ENNReal.ofReal π := by
    have hB := hnorm_dom.riemannianVolume_ball_le_model_of_ricci
      (by simp [Fact.out (p := finrank ℝ B = 2)]) (κ := -Λ) (r := ε) subset_rfl
      (fun v _ t ht ↦ by
        have hdom : t • v ∈ expDomain IB M x := by
          rw [expDomain_eq_univ_of_completeSpace]; trivial
        have hnorm :
            ‖mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB M x) (t • v) v‖ = ‖v‖ := by
          have h1 := norm_mfderiv_riemannianExp_radial (I := IB) (M := M) hdom
          have hsmul : (mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB M x) (t • v)) (t • v) =
              t • (mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB M x) (t • v)) v :=
            map_smul _ t v
          rw [hsmul, norm_smul, norm_smul] at h1
          exact mul_left_cancel₀ (norm_ne_zero_iff.mpr ht.1.ne') h1
        have hric := hRic_bound (riemannianExp IB M x (t • v))
          (mfderiv 𝓘(ℝ, TangentSpace IB x) IB (riemannianExp IB M x) (t • v) v)
        rw [hnorm] at hric
        simpa [Fact.out (p := finrank ℝ B = 2)] using hric)
    rw [hvol_unit, Fact.out (p := finrank ℝ B = 2),
      modelBallVolume_two_dim_of_neg (neg_lt_zero.mpr hΛ)] at hB
    simpa [neg_neg] using hB
  have hfin : riemannianVolume IB M (Metric.ball x ε) ≠ ⊤ := measure_ne_top _ _
  have hnn1 : 0 ≤ 2 * ((1 - Real.cos (√Λ * ε)) / Λ) := by
    have := Real.cos_le_one (√Λ * ε); positivity
  have hnn2 : 0 ≤ 2 * ((Real.cosh (√Λ * ε) - 1) / Λ) := by
    have := Real.one_le_cosh (√Λ * ε); positivity
  rw [← ENNReal.ofReal_mul hnn1] at hguenther
  rw [← ENNReal.ofReal_mul hnn2] at hbishop
  exact ⟨by simpa [ENNReal.toReal_ofReal (mul_nonneg hnn1 Real.pi_pos.le)] using
      ENNReal.toReal_mono hfin hguenther,
    by simpa [ENNReal.toReal_ofReal (mul_nonneg hnn2 Real.pi_pos.le)] using
      ENNReal.toReal_mono ENNReal.ofReal_ne_top hbishop⟩

omit [ConnectedSpace M] in
/-- Step 2b: Uniform ball area expansion `|(∫ y, ball ε x y ∂riemannianVolume) - 1| ≤ C₀ * ε²`. -/
private theorem uniform_ball_area :
    ∃ C₀ : ℝ, 0 < C₀ ∧ ∃ ε₀ : ℝ, 0 < ε₀ ∧ ∀ ε ∈ Ioo (0 : ℝ) ε₀, ∀ x : M,
      |(∫ y, (if dist x y < ε then 1 / (π * ε ^ 2) else 0) ∂(riemannianVolume IB M)) - 1| ≤
        C₀ * ε ^ 2 := by
  obtain ⟨r_inj, hr_inj_pos, hr_inj_le⟩ :=
    (isCompact_univ (X := M)).exists_pos_forall_le_injectivityRadiusAt (I := IB)
  obtain ⟨Λ, hΛ_pos, hK_bound, hRic_bound⟩ := exists_curvature_bound (B := B) (M := M)
  have hsqrtΛ : 0 < √Λ := Real.sqrt_pos.mpr hΛ_pos
  let ε₀ : ℝ := min r_inj (min (π / √Λ) (1 / √Λ))
  have hε₀_pos : 0 < ε₀ :=
    lt_min hr_inj_pos (lt_min (div_pos Real.pi_pos hsqrtΛ) (div_pos one_pos hsqrtΛ))
  refine ⟨Λ / 6, by positivity, ε₀, hε₀_pos, fun ε hε x ↦ ?_⟩
  have hε_pos : 0 < ε := hε.1
  have hε_rinj : ε < r_inj := lt_of_lt_of_le hε.2 (min_le_left _ _)
  have hε_pi : ε ≤ π / √Λ := le_trans hε.2.le (le_trans (min_le_right _ _) (min_le_left _ _))
  have hε_one : ε ≤ 1 / √Λ := le_trans hε.2.le (le_trans (min_le_right _ _) (min_le_right _ _))
  have hnorm_dom : IsNormalDomain IB M x (Metric.ball 0 ε) :=
    isNormalDomain_ball_of_lt_injectivityRadiusAt hε_pos
      (((ENNReal.ofReal_lt_ofReal_iff hr_inj_pos).mpr hε_rinj).trans_le (hr_inj_le x (mem_univ x)))
  obtain ⟨hlow_real, hup_real⟩ :=
    guenther_bishop_ball_bounds hΛ_pos hε_pos hε_pi hK_bound hRic_bound hnorm_dom
  have hint : ∫ y, (if dist x y < ε then 1 / (π * ε ^ 2) else 0) ∂(riemannianVolume IB M) =
      (riemannianVolume IB M (Metric.ball x ε)).toReal / (π * ε ^ 2) := by
    have heq : (fun y : M ↦ if dist x y < ε then 1 / (π * ε ^ 2) else 0) =
        (Metric.ball x ε).indicator (fun _ ↦ 1 / (π * ε ^ 2)) := by
      ext y; simp [Set.indicator, Metric.mem_ball, dist_comm]
    rw [heq, integral_indicator Metric.isOpen_ball.measurableSet, integral_const, smul_eq_mul,
      Measure.real, Measure.restrict_apply_univ]
    ring
  rw [hint]
  have hu1 : √Λ * ε ≤ 1 := by
    calc √Λ * ε ≤ √Λ * (1 / √Λ) := mul_le_mul_of_nonneg_left hε_one hsqrtΛ.le
      _ = 1 := by field_simp
  have hcos := one_sub_cos_ge (√Λ * ε)
  have hcosh := cosh_sub_one_le (by positivity) hu1
  have hsq : (√Λ * ε) ^ 2 = Λ * ε ^ 2 := by rw [mul_pow, Real.sq_sqrt hΛ_pos.le]
  have h4 : (√Λ * ε) ^ 4 = Λ ^ 2 * ε ^ 4 := by
    calc (√Λ * ε) ^ 4 = ((√Λ * ε) ^ 2) ^ 2 := by ring
      _ = Λ ^ 2 * ε ^ 4 := by rw [hsq]; ring
  rw [hsq, h4] at hcos hcosh
  have hden : 0 < π * ε ^ 2 := by positivity
  rw [abs_le]
  constructor
  · rw [le_sub_iff_add_le, le_div_iff₀ hden]
    have h2 := div_le_div_of_nonneg_right hcos hΛ_pos.le
    have h3 : 2 * ((Λ * ε ^ 2 / 2 - Λ ^ 2 * ε ^ 4 / 24) / Λ) * π =
        (1 - Λ / 12 * ε ^ 2) * (π * ε ^ 2) := by field_simp; ring
    nlinarith [Real.pi_pos, sq_nonneg ε, hΛ_pos]
  · rw [sub_le_iff_le_add, div_le_iff₀ hden]
    have h2 := div_le_div_of_nonneg_right hcosh hΛ_pos.le
    have h3 : 2 * ((Λ * ε ^ 2 / 2 + Λ ^ 2 * ε ^ 4 / 12) / Λ) * π =
        (Λ / 6 * ε ^ 2 + 1) * (π * ε ^ 2) := by field_simp; ring
    nlinarith [Real.pi_pos]

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Step 3: Finite smooth orthonormal frame cover, subordinate partition of unity, and collars. -/
private theorem exists_frame_partition :
    ∃ (n : ℕ) (U K : Fin n → Set M) (φ : Fin n → M → ℝ)
      (u : Fin n → Fin 2 → Π x : M, TangentSpace IB x) (r_cov : ℝ),
      0 < r_cov ∧
      (∀ x : M, ∑ i : Fin n, φ i x = 1) ∧
      (∀ i : Fin n, IsOpen (U i) ∧ IsCompact (K i) ∧ K i ⊆ U i ∧
        ContMDiff IB 𝓘(ℝ) ∞ (φ i) ∧ (∀ x : M, 0 ≤ φ i x) ∧
        IsCompact (tsupport (φ i)) ∧ tsupport (φ i) ⊆ U i ∧
        IsLocalFrameOn IB B ∞ (u i) (U i) ∧
        (∀ x ∈ U i, Orthonormal ℝ (fun k : Fin 2 ↦ u i k x)) ∧
        ∀ x y : M, x ∈ tsupport (φ i) → dist x y < r_cov → y ∈ K i) := by
  have hloc : ∀ x₀ : M, ∃ U : Set M, IsOpen U ∧ x₀ ∈ U ∧
      ∃ u : Fin 2 → Π x : M, TangentSpace IB x,
        IsLocalFrameOn IB B ∞ u U ∧ ∀ x ∈ U, Orthonormal ℝ (fun k ↦ u k x) := by
    intro x₀
    obtain ⟨U, hU, hx₀, v, hv_frame, hv_orth⟩ :=
      TauCeti.exists_isLocalFrameOn_orthonormal (I := IB) (F := B)
        (V := fun x : M ↦ TangentSpace IB x) (n := ∞) x₀
    let eFin : Fin 2 ≃ Fin (finrank ℝ B) := finCongr (Fact.out (p := finrank ℝ B = 2)).symm
    refine ⟨U, hU, hx₀, fun k x ↦ v (eFin k) x, ?_, fun x hx ↦ (hv_orth x hx).comp _ eFin.injective⟩
    refine ⟨fun hx ↦ (hv_frame.linearIndependent hx).comp _ eFin.injective, fun {x} hx ↦ ?_,
      fun k ↦ hv_frame.contMDiffOn (eFin k)⟩
    have hrange : Set.range (fun k : Fin 2 ↦ v (eFin k) x) = Set.range (fun j ↦ v j x) := by
      ext y; simp only [Set.mem_range]; constructor
      · rintro ⟨k, rfl⟩; exact ⟨eFin k, rfl⟩
      · rintro ⟨j, rfl⟩; exact ⟨eFin.symm j, by simp⟩
    rw [hrange]; exact hv_frame.generating hx
  choose U₀ hU₀_open hx₀_mem u₀ hu₀_frame hu₀_orth using hloc
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U₀ hU₀_open
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx₀_mem x⟩)
  let eIdx : Fin t.card ≃ t := t.equivFin.symm
  let U : Fin t.card → Set M := fun i ↦ U₀ (eIdx i).1
  let u : Fin t.card → Fin 2 → Π x : M, TangentSpace IB x := fun i ↦ u₀ (eIdx i).1
  have hU_open : ∀ i, IsOpen (U i) := fun i ↦ hU₀_open (eIdx i).1
  have hcover : (univ : Set M) ⊆ ⋃ i : Fin t.card, U i := by
    intro x hx
    obtain ⟨y, hy⟩ := mem_iUnion.mp (ht hx)
    obtain ⟨hy_t, hxy⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨eIdx.symm ⟨y, hy_t⟩, by simpa [U] using hxy⟩
  obtain ⟨φ, hφ_sub⟩ := SmoothPartitionOfUnity.exists_isSubordinate (I := IB) isClosed_univ
    U hU_open hcover
  have hcollar : ∀ i : Fin t.card, ∃ r_i : ℝ, 0 < r_i ∧
      Metric.cthickening r_i (tsupport (φ i)) ⊆ U i := fun i ↦
    ((isClosed_tsupport _).isCompact).exists_cthickening_subset_open (hU_open i) (hφ_sub i)
  choose r_i hr_i_pos hr_i_sub using hcollar
  let r_cov : ℝ := if h : (Finset.univ : Finset (Fin t.card)).Nonempty then
    (Finset.univ.inf' h r_i) / 2 else 1
  have hr_cov_pos : 0 < r_cov := by
    dsimp only [r_cov]; split_ifs with h
    · exact half_pos ((Finset.lt_inf'_iff h).mpr fun i _ ↦ hr_i_pos i)
    · exact one_pos
  have hr_cov_le : ∀ i : Fin t.card, r_cov ≤ r_i i := by
    intro i
    have hne : (Finset.univ : Finset (Fin t.card)).Nonempty := ⟨i, Finset.mem_univ i⟩
    simp only [r_cov, dite_eq_left hne]
    linarith [Finset.inf'_le r_i (Finset.mem_univ i), hr_i_pos i]
  refine ⟨t.card, U, fun i ↦ Metric.cthickening (r_i i) (tsupport (φ i)), fun i ↦ φ i, u, r_cov,
    hr_cov_pos, fun x ↦ by simpa [finsum_eq_sum_of_fintype] using φ.sum_eq_one (mem_univ x),
    fun i ↦ ?_⟩
  refine ⟨hU_open i, Metric.isClosed_cthickening.isCompact, hr_i_sub i, (φ i).contMDiff,
    fun x ↦ φ.nonneg i x, (isClosed_tsupport _).isCompact, hφ_sub i, hu₀_frame (eIdx i).1,
    hu₀_orth (eIdx i).1, fun x y hx hxy ↦ ?_⟩
  exact Metric.mem_cthickening_of_dist_le y x (r_i i) (tsupport (φ i)) hx
    (by rw [dist_comm]; exact hxy.le.trans (hr_cov_le i))

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Uniform bound on `|spin u 0 x| + |spin u 1 x|` over a compact subset `K ⊆ U`. -/
private theorem exists_spin_bound
    {U K : Set M} {u : Fin 2 → Π x : M, TangentSpace IB x}
    (hU : IsOpen U) (hK : IsCompact K) (hKU : K ⊆ U)
    (hframe : IsLocalFrameOn IB B ∞ u U) :
    ∃ C_u : ℝ, 0 ≤ C_u ∧ ∀ x ∈ K,
      |Surface.spin (I := IB) u 0 x| + |Surface.spin (I := IB) u 1 x| ≤ C_u := by
  have h0 : ContinuousOn (Surface.spin (I := IB) u 0) K :=
    (Surface.contMDiffOn_spin hframe hU 0).continuousOn.mono hKU
  have h1 : ContinuousOn (Surface.spin (I := IB) u 1) K :=
    (Surface.contMDiffOn_spin hframe hU 1).continuousOn.mono hKU
  obtain ⟨M₀, hM₀⟩ := hK.exists_bound_of_continuousOn (h0.abs.add h1.abs)
  refine ⟨max M₀ 0, le_max_right _ _, fun x hx ↦ ?_⟩
  have h := hM₀ x hx
  rw [Real.norm_eq_abs, abs_of_nonneg (add_nonneg (abs_nonneg _) (abs_nonneg _))] at h
  exact h.trans (le_max_left _ _)

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Norm bound on the complex spin-rotation derivative `⟨rot * b, -(rot * a)⟩`. -/
private theorem norm_spin_deriv_le
    {U : Set M} {u : Fin 2 → Π x : M, TangentSpace IB x}
    (hframe : IsLocalFrameOn IB B ∞ u U) (horth : ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x))
    {x : M} (hxU : x ∈ U) {v : TangentSpace IB x} (hv : ‖v‖ = 1) {C_u : ℝ}
    (hspin : |Surface.spin (I := IB) u 0 x| + |Surface.spin (I := IB) u 1 x| ≤ C_u) :
    let rot : ℝ := inner ℝ (u 1 x) (leviCivitaConnection IB M (u 0) x v)
    let a0 : ℝ := inner ℝ v (u 0 x)
    let b0 : ℝ := inner ℝ v (u 1 x)
    ‖(⟨rot * b0, -(rot * a0)⟩ : ℂ)‖ ≤ C_u := by
  intro rot a0 b0
  have hexp : v = a0 • u 0 x + b0 • u 1 x := by
    simpa [Fin.sum_univ_two, a0, b0, real_inner_comm] using
      (hframe.sum_inner_smul_eq hxU (horth x hxU) v).symm
  have hab_sq : a0 ^ 2 + b0 ^ 2 = 1 := by
    have h1 := real_inner_self_eq_norm_sq v
    rw [hv, one_pow] at h1
    conv_lhs at h1 => rw [hexp]
    have ho := horth x hxU
    have h00 : inner ℝ (u 0 x) (u 0 x) = 1 := by
      rw [real_inner_self_eq_norm_sq, ho.1 0, one_pow]
    have h11 : inner ℝ (u 1 x) (u 1 x) = 1 := by
      rw [real_inner_self_eq_norm_sq, ho.1 1, one_pow]
    have h01 : inner ℝ (u 0 x) (u 1 x) = 0 := ho.2 (by decide)
    have h10 : inner ℝ (u 1 x) (u 0 x) = 0 := ho.2 (by decide)
    simp only [inner_add_left, inner_add_right, inner_smul_left, inner_smul_right,
      RCLike.conj_to_real, h00, h11, h01, h10] at h1
    linarith
  have hrot_eq : rot = a0 * Surface.spin (I := IB) u 0 x + b0 * Surface.spin (I := IB) u 1 x := by
    dsimp only [rot, Surface.spin]; conv_lhs => rw [hexp]
    simp only [map_add, map_smul, inner_add_right, inner_smul_right]
  have ha_le : |a0| ≤ 1 := by nlinarith [sq_abs a0, sq_nonneg b0]
  have hb_le : |b0| ≤ 1 := by nlinarith [sq_abs b0, sq_nonneg a0]
  have hrot_le : |rot| ≤ C_u := by
    rw [hrot_eq]
    calc |a0 * Surface.spin (I := IB) u 0 x + b0 * Surface.spin (I := IB) u 1 x|
        ≤ |a0 * Surface.spin (I := IB) u 0 x| + |b0 * Surface.spin (I := IB) u 1 x| :=
          abs_add_le _ _
      _ = |a0| * |Surface.spin (I := IB) u 0 x| + |b0| * |Surface.spin (I := IB) u 1 x| := by
          rw [abs_mul, abs_mul]
      _ ≤ 1 * |Surface.spin (I := IB) u 0 x| + 1 * |Surface.spin (I := IB) u 1 x| :=
          add_le_add (mul_le_mul_of_nonneg_right ha_le (abs_nonneg _))
            (mul_le_mul_of_nonneg_right hb_le (abs_nonneg _))
      _ ≤ C_u := by simpa using hspin
  have hnorm_dF : ‖(⟨rot * b0, -(rot * a0)⟩ : ℂ)‖ = |rot| := by
    rw [Complex.norm_def, Complex.normSq_apply]
    have : (rot * b0) * (rot * b0) + -(rot * a0) * -(rot * a0) = rot ^ 2 := by
      calc (rot * b0) * (rot * b0) + -(rot * a0) * -(rot * a0)
          = rot ^ 2 * (a0 ^ 2 + b0 ^ 2) := by ring
        _ = rot ^ 2 := by rw [hab_sq, mul_one]
    rw [this, Real.sqrt_sq_eq_abs]
  rwa [hnorm_dF]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Step 4a: Derivative of the complex frame coordinates of a geodesic velocity. -/
private theorem hasDerivAt_geodesic_frame
    {U : Set M} {u : Fin 2 → Π x : M, TangentSpace IB x}
    (hU : IsOpen U) (hframe : IsLocalFrameOn IB B ∞ u U)
    (horth : ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x))
    (z₀ : SM) {t C_u : ℝ}
    (hγt : fp (fl t z₀) ∈ U)
    (hspin : |Surface.spin (I := IB) u 0 (fp (fl t z₀))| +
      |Surface.spin (I := IB) u 1 (fp (fl t z₀))| ≤
      C_u) :
    ∃ dF : ℂ, HasDerivAt
      (fun r : ℝ ↦ (⟨inner ℝ (fl r z₀).val.snd
          (u 0 (fp (fl r z₀))),
        inner ℝ (fl r z₀).val.snd
          (u 1 (fp (fl r z₀)))⟩ : ℂ)) dF t ∧
      ‖dF‖ ≤ C_u := by
  let γ : ℝ → M := fun r ↦ fp (fl r z₀)
  let V : ∀ r : ℝ, TangentSpace IB (γ r) := fun r ↦ (fl r z₀).val.snd
  have hgeod : IsGeodesicCurveOnFrom IB γ univ z₀.val.proj z₀.val.snd := UnitTangent.geodesic z₀
  have hV_eq : ∀ r : ℝ, V r = curveVelocity IB γ r := fun r ↦ by
    have heq : γ = maximalGeodesic IB M z₀.val.proj z₀.val.snd :=
      funext fun s ↦ congrArg TotalSpace.proj (UnitTangent.velocity_lift z₀ s)
    have h1 : (fl r z₀).val = TotalSpace.mk' B (γ r) (curveVelocity IB γ r) := by
      rw [heq]; exact UnitTangent.velocity_lift z₀ r
    exact congrArg TotalSpace.snd h1
  have hγ_mdiff : MDifferentiableAt 𝓘(ℝ, ℝ) IB γ t :=
    (hgeod.isGeodesicCurveOn.contMDiffOn.contMDiffAt
      (isOpen_univ.mem_nhds (mem_univ t))).mdifferentiableAt (by simp)
  have hV_diff : DifferentiableAt ℝ (sectionCoord ℝ (F := B) γ V (γ t)) t := by
    have hV_smooth :
        ContMDiffAt 𝓘(ℝ, ℝ) (IB).tangent ∞ (fun r ↦ TotalSpace.mk' B (γ r) (V r)) t := by
      rw [show (fun r ↦ TotalSpace.mk' B (γ r) (V r)) = fun r ↦ UnitTangent.sprayFlow IB M r z₀.val
        from funext fun r ↦ UnitTangent.flow_val r z₀]
      exact (UnitTangent.smooth_sprayFlow.comp (contMDiff_id.prodMk contMDiff_const)).contMDiffAt
    exact differentiableAt_sectionCoord γ V (hV_smooth.mdifferentiableAt (by simp))
      (FiberBundle.mem_baseSet_trivializationAt' (γ t))
  have hW_diff : ∀ k : Fin 2,
      DifferentiableAt ℝ (sectionCoord ℝ (F := B) γ (fun r ↦ u k (γ r)) (γ t)) t := fun k ↦
    differentiableAt_sectionCoord γ (fun r ↦ u k (γ r))
      (((hframe.contMDiffAt hU hγt k).mdifferentiableAt (by simp)).comp t hγ_mdiff)
      (FiberBundle.mem_baseSet_trivializationAt' (γ t))
  have hcov := isMetricCompatible_leviCivitaConnection (M := M) IB
  have hV_zero : alongCurve (leviCivitaConnection IB M) γ V t = 0 := by
    rw [alongCurve_congr (leviCivitaConnection IB M) γ (t := t) (V := V)
      (W := curveVelocity IB γ) (Filter.Eventually.of_forall hV_eq)]
    simpa [accelerationWithin_univ, acceleration_def] using
      hgeod.isGeodesicCurveOn.accelerationWithin_eq_zero t (mem_univ t)
  have hW_along : ∀ k : Fin 2, alongCurve (leviCivitaConnection IB M) γ (fun r ↦ u k (γ r)) t =
      leviCivitaConnection IB M (u k) (γ t) (V t) := fun k ↦ by
    rw [hV_eq t]
    exact alongCurve_pullback (leviCivitaConnection IB M) γ (u k)
      (hasMFDerivAt_curveVelocity hγ_mdiff)
      ((hframe.contMDiffAt hU hγt k).mdifferentiableAt (by simp))
  have hfd := Surface.covariant_frame hframe hU horth hγt (V t)
  let rot : ℝ := inner ℝ (u 1 (γ t)) (leviCivitaConnection IB M (u 0) (γ t) (V t))
  let a0 : ℝ := inner ℝ (V t) (u 0 (γ t))
  let b0 : ℝ := inner ℝ (V t) (u 1 (γ t))
  have ha_deriv : HasDerivAt (fun r ↦ inner ℝ (V r) (u 0 (γ r))) (rot * b0) t := by
    have h := hcov.hasDerivAt_inner_alongCurve hγ_mdiff hV_diff (hW_diff 0)
    rw [hV_zero, inner_zero_left, zero_add, hW_along 0, hfd.1, inner_smul_right] at h
    exact h
  have hb_deriv : HasDerivAt (fun r ↦ inner ℝ (V r) (u 1 (γ r))) (-(rot * a0)) t := by
    have h := hcov.hasDerivAt_inner_alongCurve hγ_mdiff hV_diff (hW_diff 1)
    rw [hV_zero, inner_zero_left, zero_add, hW_along 1, hfd.2, inner_smul_right] at h
    convert h using 1; ring
  have hF_deriv : HasDerivAt (fun r : ℝ ↦ (⟨inner ℝ (V r) (u 0 (γ r)),
      inner ℝ (V r) (u 1 (γ r))⟩ : ℂ)) ⟨rot * b0, -(rot * a0)⟩ t := by
    have h := (ha_deriv.ofReal_comp).add ((hb_deriv.ofReal_comp).mul_const Complex.I)
    convert h using 1
    · ext r; apply Complex.ext <;> simp
    · apply Complex.ext <;> simp
  exact ⟨⟨rot * b0, -(rot * a0)⟩, hF_deriv,
    norm_spin_deriv_le hframe horth hγt (fl t z₀).property hspin⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Step 4b: Mean-value bound on geodesic-velocity frame rotation over `[0, L]`. -/
private theorem geodesic_frame_rotation_bound
    {U : Set M} {u : Fin 2 → Π x : M, TangentSpace IB x}
    (hU : IsOpen U) (hframe : IsLocalFrameOn IB B ∞ u U)
    (horth : ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x))
    (z₀ : SM) {L C_u : ℝ} (hL : 0 ≤ L)
    (hγU : ∀ t ∈ Icc (0 : ℝ) L, fp (fl t z₀) ∈ U)
    (hspin : ∀ t ∈ Icc (0 : ℝ) L,
      |Surface.spin (I := IB) u 0 (fp (fl t z₀))| +
      |Surface.spin (I := IB) u 1 (fp (fl t z₀))| ≤ C_u) :
    let a (t : ℝ) : ℝ := inner ℝ (fl t z₀).val.snd
      (u 0 (fp (fl t z₀)))
    let b (t : ℝ) : ℝ := inner ℝ (fl t z₀).val.snd
      (u 1 (fp (fl t z₀)))
    √((a L - a 0) ^ 2 + (b L - b 0) ^ 2) ≤ C_u * L := by
  intro a b
  let F : ℝ → ℂ := fun t ↦ ⟨a t, b t⟩
  have hmvt : ‖F L - F 0‖ ≤ C_u * ‖L - 0‖ := by
    apply Convex.norm_image_sub_le_of_norm_hasDerivWithin_le (f' := fun t ↦ deriv F t)
    · intro t ht
      obtain ⟨dF, hdF, _⟩ := hasDerivAt_geodesic_frame hU hframe horth z₀ (hγU t ht) (hspin t ht)
      rw [hdF.deriv]; exact hdF.hasDerivWithinAt
    · intro t ht
      obtain ⟨dF, hdF, hle⟩ := hasDerivAt_geodesic_frame hU hframe horth z₀ (hγU t ht) (hspin t ht)
      rw [hdF.deriv]; exact hle
    · exact convex_Icc 0 L
    · exact ⟨le_rfl, hL⟩
    · exact ⟨hL, le_rfl⟩
  have hnorm_diff : ‖F L - F 0‖ = √((a L - a 0) ^ 2 + (b L - b 0) ^ 2) := by
    rw [Complex.norm_def, Complex.normSq_apply]; simp [F, sq]
  rwa [hnorm_diff, sub_zero, Real.norm_of_nonneg hL] at hmvt

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Frame-coordinate identities for two unit vectors at the same basepoint in `U`. -/
private theorem frame_coords_same_base
    {U : Set M} {u : Fin 2 → Π x : M, TangentSpace IB x}
    (hframe : IsLocalFrameOn IB B ∞ u U) (horth : ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x))
    {q₁ q₂ : SM} (hp : q₁.val.proj = q₂.val.proj) (hU1 : q₁.val.proj ∈ U) :
    let a₁ := inner ℝ q₁.val.snd (u 0 q₁.val.proj)
    let b₁ := inner ℝ q₁.val.snd (u 1 q₁.val.proj)
    let a₂ := inner ℝ q₂.val.snd (u 0 q₂.val.proj)
    let b₂ := inner ℝ q₂.val.snd (u 1 q₂.val.proj)
    a₁ ^ 2 + b₁ ^ 2 = 1 ∧ a₂ ^ 2 + b₂ ^ 2 = 1 ∧
      pairDot q₁ q₂ = a₁ * a₂ + b₁ * b₂ ∧ √(1 - pairDot q₁ q₂ ^ 2) = |a₁ * b₂ - b₁ * a₂| := by
  rcases q₁ with ⟨⟨x, v₁⟩, hv₁⟩; rcases q₂ with ⟨⟨y, v₂⟩, hv₂⟩
  change x = y at hp; subst hp
  intro a₁ b₁ a₂ b₂
  have ho := horth x hU1
  have h00 : inner ℝ (u 0 x) (u 0 x) = 1 := by rw [real_inner_self_eq_norm_sq, ho.1 0, one_pow]
  have h11 : inner ℝ (u 1 x) (u 1 x) = 1 := by rw [real_inner_self_eq_norm_sq, ho.1 1, one_pow]
  have h01 : inner ℝ (u 0 x) (u 1 x) = 0 := ho.2 (by decide)
  have h10 : inner ℝ (u 1 x) (u 0 x) = 0 := ho.2 (by decide)
  have hexp : ∀ v : TangentSpace IB x,
      v = inner ℝ v (u 0 x) • u 0 x + inner ℝ v (u 1 x) • u 1 x := fun v ↦ by
    have h := (hframe.sum_inner_smul_eq hU1 ho v).symm
    rwa [Fin.sum_univ_two, real_inner_comm v, real_inner_comm v] at h
  have hsq : ∀ (v : TangentSpace IB x), ‖v‖ = 1 →
      inner ℝ v (u 0 x) ^ 2 + inner ℝ v (u 1 x) ^ 2 = 1 := fun v hv ↦ by
    have h1 := real_inner_self_eq_norm_sq v
    rw [hv, one_pow] at h1; conv_lhs at h1 => rw [hexp v]
    simp only [inner_add_left, inner_add_right, inner_smul_left, inner_smul_right,
      RCLike.conj_to_real, h00, h11, h01, h10] at h1
    linarith
  have hsq1 : a₁ ^ 2 + b₁ ^ 2 = 1 := hsq v₁ hv₁
  have hsq2 : a₂ ^ 2 + b₂ ^ 2 = 1 := hsq v₂ hv₂
  have hdot_eq : pairDot ⟨⟨x, v₁⟩, hv₁⟩ ⟨⟨x, v₂⟩, hv₂⟩ = a₁ * a₂ + b₁ * b₂ := by
    have h1 : pairDot ⟨⟨x, v₁⟩, hv₁⟩ ⟨⟨x, v₂⟩, hv₂⟩ = inner ℝ v₁ v₂ := by simp [pairDot]
    rw [h1]
    conv_lhs => rw [hexp v₁, hexp v₂]
    simp only [inner_add_left, inner_add_right, inner_smul_left, inner_smul_right,
      RCLike.conj_to_real, h00, h11, h01, h10]
    dsimp only [a₁, b₁, a₂, b₂]; ring
  refine ⟨hsq1, hsq2, hdot_eq, ?_⟩
  rw [hdot_eq]
  have hlag : 1 - (a₁ * a₂ + b₁ * b₂) ^ 2 = (a₁ * b₂ - b₁ * a₂) ^ 2 := by nlinarith
  rw [hlag, Real.sqrt_sq_eq_abs]

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Continuity of frame coordinate `t ↦ ⟪(v t).val.snd, u k (p (v t))⟫` along a curve in `U`. -/
private theorem continuousOn_frame_coord
    {U : Set M} {u : Fin 2 → Π x : M, TangentSpace IB x}
    (hframe : IsLocalFrameOn IB B ∞ u U) (k : Fin 2)
    {v : ℝ → SM} (hv_cont : Continuous v) {s : Set ℝ}
    (hvU : ∀ t ∈ s, fp (v t) ∈ U) :
    ContinuousOn (fun t ↦ inner ℝ (v t).val.snd (u k (fp (v t)))) s := by
  have h1 : ContinuousOn (fun t ↦ (v t).val) s := (continuous_subtypeVal.comp hv_cont).continuousOn
  have h2 : ContinuousOn (fun t ↦ TotalSpace.mk' B (fp (v t))
      (u k (fp (v t)))) s :=
    (hframe.contMDiffOn k).continuousOn.comp
      ((fp).continuous.comp hv_cont).continuousOn hvU
  exact h1.inner_bundle h2

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Step 4c: Pointwise angle error in the non-degenerate case `p w ≠ p z`. -/
private theorem pointwise_angle_error_ne
    {U K : Set M} {u : Fin 2 → Π x : M, TangentSpace IB x}
    (hU : IsOpen U) (hKU : K ⊆ U) (hframe : IsLocalFrameOn IB B ∞ u U)
    (horth : ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x)) {C_u r_cov : ℝ}
    (hspin : ∀ x ∈ K, |Surface.spin (I := IB) u 0 x| + |Surface.spin (I := IB) u 1 x| ≤ C_u)
    {z w z₀ wL : SM} {v : ℝ → SM}
    (hballK : ∀ y : M, dist (fp z) y < r_cov → y ∈ K) (hL_cov : dist (fp z) (fp w) < r_cov)
    (hΦL_x : fp (fl (dist (fp z) (fp w)) z₀) = fp z) (hv0 : v 0 = w)
    (hvL : v (dist (fp z) (fp w)) = wL) (hv_cont : Continuous v)
    (hv_prop : ∀ t : ℝ, fp (v t) = fp (fl t z₀) ∧ pairDot (v t) (fl t z₀) = pairDot w z₀) :
    abs (|inner ℝ z.val.snd (u 0 z.val.proj) * inner ℝ w.val.snd (u 1 w.val.proj) -
      inner ℝ z.val.snd (u 1 z.val.proj) * inner ℝ w.val.snd (u 0 w.val.proj)| -
      √(1 - pairDot z wL ^ 2)) ≤ C_u * dist (fp z) (fp w) := by
  set x : M := fp z; set L : ℝ := dist x (fp w)
  have hxU : x ∈ U := hKU (hballK x (by rw [dist_self]; exact lt_of_le_of_lt dist_nonneg hL_cov))
  let γ : ℝ → M := fun t ↦ fp (fl t z₀)
  have hγK : ∀ t ∈ Icc (0 : ℝ) L, γ t ∈ K := fun t ht ↦ by
    apply hballK (γ t)
    have hrev : dist (γ t) x ≤ L - t := by
      rw [← dist_eq_geodesic_sInf (B := B) (M := M)]
      refine csInf_le ⟨0, fun r hr ↦ hr.1⟩ ⟨sub_nonneg.mpr ht.2, fl t z₀, rfl, ?_⟩
      rw [← (fl).map_add, sub_add_cancel]; exact hΦL_x
    rw [dist_comm]; linarith [ht.1]
  have hγU : ∀ t ∈ Icc (0 : ℝ) L, γ t ∈ U := fun t ht ↦ hKU (hγK t ht)
  let a (t : ℝ) : ℝ := inner ℝ (fl t z₀).val.snd (u 0 (γ t))
  let b (t : ℝ) : ℝ := inner ℝ (fl t z₀).val.snd (u 1 (γ t))
  have hrot : √((a L - a 0) ^ 2 + (b L - b 0) ^ 2) ≤ C_u * L :=
    geodesic_frame_rotation_bound hU hframe horth z₀ dist_nonneg hγU
      (fun t ht ↦ hspin (γ t) (hγK t ht))
  let c : ℝ := pairDot w z₀
  let ue (t : ℝ) : ℝ := inner ℝ (v t).val.snd (u 0 (fp (v t)))
  let uf (t : ℝ) : ℝ := inner ℝ (v t).val.snd (u 1 (fp (v t)))
  let s (t : ℝ) : ℝ := -b t * ue t + a t * uf t
  have hfc : Continuous (fun t : ℝ ↦ fl t z₀) := (fl).continuous continuous_id continuous_const
  have hs_cont : ContinuousOn s (Icc 0 L) :=
    (((continuousOn_frame_coord hframe 1 hfc hγU).neg).mul
      (continuousOn_frame_coord hframe 0 hv_cont
        (fun t ht ↦ by rw [(hv_prop t).1]; exact hγU t ht))).add
    ((continuousOn_frame_coord hframe 0 hfc hγU).mul
      (continuousOn_frame_coord hframe 1 hv_cont
        (fun t ht ↦ by rw [(hv_prop t).1]; exact hγU t ht)))
  have hrel : ∀ t ∈ Icc (0 : ℝ) L,
      a t ^ 2 + b t ^ 2 = 1 ∧ ue t ^ 2 + uf t ^ 2 = 1 ∧ a t * ue t + b t * uf t = c := by
    intro t ht
    have hpt : (v t).val.proj = (fl t z₀).val.proj := (hv_prop t).1
    obtain ⟨h1, h2, hdot_t, _⟩ :=
      frame_coords_same_base hframe horth hpt (by rw [hpt]; exact hγU t ht)
    have hdot' : pairDot (v t) (fl t z₀) = ue t * a t + uf t * b t := hdot_t
    have hc' : pairDot (v t) (fl t z₀) = c := (hv_prop t).2
    exact ⟨h2, h1, by linarith⟩
  have hs_sq : ∀ t ∈ Icc (0 : ℝ) L, c ^ 2 + s t ^ 2 = 1 := fun t ht ↦ by
    obtain ⟨h1, h2, h3⟩ := hrel t ht
    change c ^ 2 + (-b t * ue t + a t * uf t) ^ 2 = 1
    rw [← h3]
    calc (a t * ue t + b t * uf t) ^ 2 + (-b t * ue t + a t * uf t) ^ 2
        = (a t ^ 2 + b t ^ 2) * (ue t ^ 2 + uf t ^ 2) := by ring
      _ = 1 := by rw [h1, h2, mul_one]
  have hs_eq : s L = s 0 := normal_component_const dist_nonneg hs_cont hs_sq
  have hdiff_eq : (ue L - ue 0) ^ 2 + (uf L - uf 0) ^ 2 = (a L - a 0) ^ 2 + (b L - b 0) ^ 2 := by
    obtain ⟨ha0, _, hc0⟩ := hrel 0 ⟨le_rfl, dist_nonneg⟩
    obtain ⟨haL, _, hcL⟩ := hrel L ⟨dist_nonneg, le_rfl⟩
    exact frame_coords_diff_sq ha0 haL hc0 hcL rfl hs_eq (hs_sq 0 ⟨le_rfl, dist_nonneg⟩)
  have hpzL : z.val.proj = wL.val.proj := by
    have : fp (v L) = x := by rw [(hv_prop L).1]; exact hΦL_x
    rw [← hvL]; exact this.symm
  obtain ⟨hz_sq, _, _, hsine_eq⟩ := frame_coords_same_base hframe horth hpzL hxU
  rw [show inner ℝ w.val.snd (u 0 w.val.proj) = ue 0 by dsimp only [ue]; rw [hv0]; rfl,
    show inner ℝ w.val.snd (u 1 w.val.proj) = uf 0 by dsimp only [uf]; rw [hv0]; rfl, hsine_eq,
    show inner ℝ wL.val.snd (u 1 wL.val.proj) = uf L by dsimp only [uf]; rw [hvL]; rfl,
    show inner ℝ wL.val.snd (u 0 wL.val.proj) = ue L by dsimp only [ue]; rw [hvL]; rfl]
  exact (abs_det_sub_le hz_sq).trans (by rw [hdiff_eq]; exact hrot)

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Pointwise bound `|pairDot z w| ≤ 1` for unit tangent vectors. -/
private theorem abs_pairDot_le_one (z w : SM) : |pairDot z w| ≤ 1 := by
  dsimp only [pairDot]
  split_ifs with h
  · have h1 := abs_real_inner_le_norm z.val.snd (h.symm ▸ w.val.snd : TangentSpace IB z.val.proj)
    have hb : ‖(h.symm ▸ w.val.snd : TangentSpace IB z.val.proj)‖ = 1 := by
      rcases z with ⟨⟨x₁, v₁⟩, _⟩; rcases w with ⟨⟨x₂, v₂⟩, h2⟩
      change x₁ = x₂ at h; subst h; exact h2
    simpa [z.property, hb] using h1
  · simp

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Construct smooth unit-sphere sections `e, f` and uniform spin bound `C` from a frame cover. -/
private theorem exists_frame_sections_with_spin_bound :
    ∃ (n : ℕ) (U K : Fin n → Set M) (φ : Fin n → M → ℝ)
      (u : Fin n → Fin 2 → Π x : M, TangentSpace IB x) (e f : Fin n → M → SM)
      (C r_cov : ℝ), 0 < C ∧ 0 < r_cov ∧ (∀ x : M, ∑ i : Fin n, φ i x = 1) ∧
      (∀ i : Fin n, IsOpen (U i) ∧ IsCompact (K i) ∧ K i ⊆ U i ∧
        ContMDiff IB 𝓘(ℝ) ∞ (φ i) ∧ (∀ x : M, 0 ≤ φ i x) ∧
        IsCompact (tsupport (φ i)) ∧ tsupport (φ i) ⊆ U i ∧
        IsLocalFrameOn IB B ∞ (u i) (U i) ∧
        (∀ x ∈ U i, Orthonormal ℝ (fun k : Fin 2 ↦ u i k x)) ∧
        (∀ x ∈ U i, (e i x).val = TotalSpace.mk' B x (u i 0 x) ∧
          (f i x).val = TotalSpace.mk' B x (u i 1 x)) ∧
        (∀ x ∈ K i, |Surface.spin (I := IB) (u i) 0 x| +
          |Surface.spin (I := IB) (u i) 1 x| ≤ C) ∧
        ContMDiffOn IB (IB).tangent ∞ (fun x ↦ (e i x).val) (U i) ∧
        ContMDiffOn IB (IB).tangent ∞ (fun x ↦ (f i x).val) (U i) ∧
        (∀ x ∈ U i, fp (e i x) = x ∧ fp (f i x) = x ∧ pairDot (e i x) (f i x) = 0) ∧
        ∀ x y : M, x ∈ tsupport (φ i) → dist x y < r_cov → y ∈ K i) := by
  obtain ⟨n, U, K, φ, u, r_cov, hr_cov_pos, hsum, hcov⟩ := exists_frame_partition (B := B) (M := M)
  have hspin_all : ∀ i : Fin n, ∃ M_i : ℝ, 0 ≤ M_i ∧ ∀ x ∈ K i,
      |Surface.spin (I := IB) (u i) 0 x| + |Surface.spin (I := IB) (u i) 1 x| ≤ M_i := fun i ↦
    exists_spin_bound (hcov i).1 (hcov i).2.1 (hcov i).2.2.1 (hcov i).2.2.2.2.2.2.2.1
  choose M_i hM_nn hM_i_bound using hspin_all
  let C : ℝ := 1 + ∑ i : Fin n, M_i i
  have hC_pos : 0 < C := by
    have : 0 ≤ ∑ i : Fin n, M_i i := Finset.sum_nonneg fun i _ ↦ hM_nn i
    linarith
  have hC_ge : ∀ i : Fin n, M_i i ≤ C := fun i ↦ by
    have hle := Finset.single_le_sum (fun j _ ↦ hM_nn j) (Finset.mem_univ i)
    linarith
  let e : Fin n → M → SM := fun i x ↦
    if hx : x ∈ U i then ⟨TotalSpace.mk' B x (u i 0 x), ((hcov i).2.2.2.2.2.2.2.2.1 x hx).1 0⟩
    else (exists_unit_over (B := B) x).choose
  let f : Fin n → M → SM := fun i x ↦
    if hx : x ∈ U i then ⟨TotalSpace.mk' B x (u i 1 x), ((hcov i).2.2.2.2.2.2.2.2.1 x hx).1 1⟩
    else (exists_unit_over (B := B) x).choose
  have he_eq : ∀ i x, x ∈ U i → (e i x).val = TotalSpace.mk' B x (u i 0 x) := fun i x hx ↦ by
    simp [e, hx]
  have hf_eq : ∀ i x, x ∈ U i → (f i x).val = TotalSpace.mk' B x (u i 1 x) := fun i x hx ↦ by
    simp [f, hx]
  refine ⟨n, U, K, φ, u, e, f, C, r_cov, hC_pos, hr_cov_pos, hsum, fun i ↦
    ⟨(hcov i).1, (hcov i).2.1, (hcov i).2.2.1, (hcov i).2.2.2.1, (hcov i).2.2.2.2.1,
      (hcov i).2.2.2.2.2.1, (hcov i).2.2.2.2.2.2.1, (hcov i).2.2.2.2.2.2.2.1,
      (hcov i).2.2.2.2.2.2.2.2.1, fun x hx ↦ ⟨he_eq i x hx, hf_eq i x hx⟩,
      fun x hx ↦ (hM_i_bound i x hx).trans (hC_ge i),
      ((hcov i).2.2.2.2.2.2.2.1.contMDiffOn 0).congr (fun x hx ↦ he_eq i x hx),
      ((hcov i).2.2.2.2.2.2.2.1.contMDiffOn 1).congr (fun x hx ↦ hf_eq i x hx),
      fun x hx ↦ ⟨by simp [e, hx]; rfl, by simp [f, hx]; rfl, by
        rw [pairDot_eq_inner_of_vals (he_eq i x hx) (hf_eq i x hx)]
        exact ((hcov i).2.2.2.2.2.2.2.2.1 x hx).2 (by decide : (0 : Fin 2) ≠ 1)⟩,
      (hcov i).2.2.2.2.2.2.2.2.2⟩⟩

section MeasurableHelpers

variable [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]

/-- Normalized ball indicator `1_{dist x y < ε} / (π ε²)`. -/
private abbrev ballKer (ε : ℝ) (x y : M) : ℝ :=
  if dist x y < ε then 1 / (π * ε ^ 2) else 0

/-- Partition-weighted angular determinant sum `F z w`. -/
private abbrev frameSum {n : ℕ} (φ : Fin n → M → ℝ) (e f : Fin n → M → SM) (z w : SM) : ℝ :=
  ∑ i : Fin n, φ i (fp z) *
    |pairDot z (e i (fp z)) * pairDot w (f i (fp w)) -
     pairDot z (f i (fp z)) * pairDot w (e i (fp w))|

/-- Bundled regularity properties of the finite frame partition used in Step 5. -/
private structure FramePart {n : ℕ} (U : Fin n → Set M) (φ : Fin n → M → ℝ)
    (e f : Fin n → M → SM) (r : ℝ) : Prop where
  sum_one : ∀ x : M, ∑ i : Fin n, φ i x = 1
  open_U : ∀ i, IsOpen (U i)
  cont_φ : ∀ i, Continuous (φ i)
  nonneg_φ : ∀ i x, 0 ≤ φ i x
  tsupp_sub : ∀ i, tsupport (φ i) ⊆ U i
  cont_e : ∀ i, ContinuousOn (fun x ↦ (e i x).val) (U i)
  cont_f : ∀ i, ContinuousOn (fun x ↦ (f i x).val) (U i)
  proj_e : ∀ i x, x ∈ U i → fp (e i x) = x
  proj_f : ∀ i x, x ∈ U i → fp (f i x) = x
  collar : ∀ i x y, x ∈ tsupport (φ i) → dist x y < r → y ∈ U i

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Joint Borel measurability of `pairDot` on `SM × SM`. -/
private theorem measurable_pairDot [SecondCountableTopology (UnitTangent 𝓘(ℝ, B) M)] :
    Measurable (Function.uncurry (pairDot (B := B) (M := M))) := by
  let s : Set (SM × SM) := {q | q.1.val.proj = q.2.val.proj}
  have hs : MeasurableSet s :=
    (isClosed_eq ((fp).continuous.comp continuous_fst)
      ((fp).continuous.comp continuous_snd)).measurableSet
  apply measurable_of_restrict_of_restrict_compl hs
  · let w' (q : s) : TangentSpace IB q.val.1.val.proj :=
      (show q.val.1.val.proj = q.val.2.val.proj from q.property).symm ▸ q.val.2.val.snd
    have hv : Continuous (fun q : s ↦ TotalSpace.mk' B q.val.1.val.proj q.val.1.val.snd) :=
      continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)
    have hw : Continuous (fun q : s ↦ TotalSpace.mk' B q.val.1.val.proj (w' q)) :=
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)).congr fun q ↦ by
        obtain ⟨⟨⟨⟨x, a⟩, ha⟩, ⟨⟨y, b⟩, hb⟩⟩, h⟩ := q; change x = y at h; subst y; rfl
    exact ((hv.inner_bundle hw).congr fun q ↦ by
      dsimp only [Set.domRestrict_apply, Function.uncurry, pairDot]
      rw [dite_eq_left (show q.val.1.val.proj = q.val.2.val.proj from q.property)]).measurable
  · exact ((continuous_const (y := (0 : ℝ))).congr fun q ↦ by
      dsimp only [Set.domRestrict_apply, Function.uncurry, pairDot]
      rw [dite_eq_right (show q.val.1.val.proj ≠ q.val.2.val.proj from q.property)]).measurable

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Measurability of the `U`-masked frame coordinate `z ↦ if p z ∈ U then pairDot z (e (p z))`. -/
private theorem measurable_masked_frame_coord {U : Set M} (hU : IsOpen U) (e : M → SM)
    (he_cont : ContinuousOn (fun x ↦ (e x).val) U) (he_proj : ∀ x ∈ U, fp (e x) = x) :
    Measurable (fun z : SM ↦ if fp z ∈ U then pairDot z (e (fp z)) else 0) := by
  let s : Set SM := fp ⁻¹' U
  apply measurable_of_restrict_of_restrict_compl (hU.preimage (fp).continuous).measurableSet
  · have hv : Continuous (fun q : s ↦ TotalSpace.mk' B q.val.val.proj q.val.val.snd) :=
      continuous_subtypeVal.comp continuous_subtypeVal
    let hp (q : s) : (e (fp q.val)).val.proj = q.val.val.proj := he_proj (fp q.val) q.property
    let w' (q : s) : TangentSpace IB q.val.val.proj := hp q ▸ (e (fp q.val)).val.snd
    have hw : Continuous (fun q : s ↦ TotalSpace.mk' B q.val.val.proj (w' q)) :=
      (he_cont.comp_continuous ((fp).continuous.comp continuous_subtypeVal) fun q ↦
        q.property).congr fun q ↦ by
          have hcast : ∀ (a b : TangentBundle IB M) (h : a.proj = b.proj),
              a = TotalSpace.mk' B b.proj (h ▸ a.snd) := by
            rintro ⟨x, v⟩ ⟨y, w⟩ (rfl : x = y); rfl
          exact hcast (e (fp q.val)).val q.val.val (hp q)
    exact ((hv.inner_bundle hw).congr fun q ↦ by
      dsimp only [Set.domRestrict_apply, pairDot]
      rw [ite_eq_left (show fp q.val ∈ U from q.property), dite_eq_left (hp q).symm]).measurable
  · exact ((continuous_const (y := (0 : ℝ))).congr fun q ↦ by
      dsimp only [Set.domRestrict_apply]
      rw [ite_eq_right (show fp q.val ∉ U from q.property)]).measurable

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [ConnectedSpace M]
  [SecondCountableTopology M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Measurability and pointwise bound `|Fmask z w| ≤ 2` for the `U`-masked angular sum. -/
private theorem measurable_and_bound_Fmask {n : ℕ} {U : Fin n → Set M} {φ : Fin n → M → ℝ}
    {e f : Fin n → M → SM} {r : ℝ} (hp : FramePart U φ e f r) :
    let Fmask (z w : SM) : ℝ := ∑ i : Fin n, φ i (fp z) *
      |(if fp z ∈ U i then pairDot z (e i (fp z)) else 0) *
        (if fp w ∈ U i then pairDot w (f i (fp w)) else 0) -
       (if fp z ∈ U i then pairDot z (f i (fp z)) else 0) *
        (if fp w ∈ U i then pairDot w (e i (fp w)) else 0)|
    Measurable (Function.uncurry Fmask) ∧ ∀ z w : SM, |Fmask z w| ≤ 2 := by
  intro Fmask
  refine ⟨Finset.measurable_sum Finset.univ fun i _ ↦ ?_, fun z w ↦ ?_⟩
  · have hφm : Measurable (fun q : SM × SM ↦ φ i (fp q.1)) :=
      ((hp.cont_φ i).measurable.comp (fp).continuous.measurable).comp measurable_fst
    have hem := measurable_masked_frame_coord (hp.open_U i) (e i) (hp.cont_e i) (hp.proj_e i)
    have hfm := measurable_masked_frame_coord (hp.open_U i) (f i) (hp.cont_f i) (hp.proj_f i)
    exact hφm.mul ((((hem.comp measurable_fst).mul (hfm.comp measurable_snd)).sub
      ((hfm.comp measurable_fst).mul (hem.comp measurable_snd))).norm)
  · calc |Fmask z w| ≤ ∑ i : Fin n, φ i (fp z) * 2 := by
          refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ ↦ ?_)
          rw [abs_mul, abs_of_nonneg (hp.nonneg_φ i _), abs_abs]
          refine mul_le_mul_of_nonneg_left ?_ (hp.nonneg_φ i _)
          have h2 : ∀ a b c d : ℝ, |a| ≤ 1 → |b| ≤ 1 → |c| ≤ 1 → |d| ≤ 1 →
              |a * b - c * d| ≤ 2 := fun a b c d ha hb hc hd ↦ by
            calc |a * b - c * d| ≤ |a * b| + |c * d| := abs_sub _ _
              _ = |a| * |b| + |c| * |d| := by rw [abs_mul, abs_mul]
              _ ≤ 1 * 1 + 1 * 1 := add_le_add (mul_le_mul ha hb (abs_nonneg _) zero_le_one)
                  (mul_le_mul hc hd (abs_nonneg _) zero_le_one)
              _ = 2 := by norm_num
          exact h2 _ _ _ _ (by split_ifs <;> [exact abs_pairDot_le_one _ _; simp])
            (by split_ifs <;> [exact abs_pairDot_le_one _ _; simp])
            (by split_ifs <;> [exact abs_pairDot_le_one _ _; simp])
            (by split_ifs <;> [exact abs_pairDot_le_one _ _; simp])
      _ = 2 := by rw [← Finset.sum_mul, hp.sum_one, one_mul]

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Step 5a: Joint measurability and integrability of the `kernel` integrand. -/
private theorem integrable_ball_kernel [SecondCountableTopology SM] {ε : ℝ} (hε_pos : 0 < ε)
    (T : M → SM → SM) (hT_meas : Measurable (Function.uncurry T))
    (ρ : Measure SM) [IsFiniteMeasure ρ] :
    (∀ z : SM, Integrable (fun w ↦ ballKer ε (fp z) (fp w) *
        √(1 - pairDot z (T (fp z) w) ^ 2)) ρ) ∧
    Integrable (fun z ↦ ∫ w, ballKer ε (fp z) (fp w) *
        √(1 - pairDot z (T (fp z) w) ^ 2) ∂ρ) ρ := by
  have hbm : Measurable (fun q : M × M ↦ ballKer ε q.1 q.2) :=
    measurable_const.ite (isOpen_lt continuous_dist continuous_const).measurableSet measurable_const
  have hker_meas : Measurable (fun q : SM × SM ↦
      ballKer ε (fp q.1) (fp q.2) * √(1 - pairDot q.1 (T (fp q.1) q.2) ^ 2)) :=
    (hbm.comp ((fp).continuous.measurable.prodMap (fp).continuous.measurable)).mul
      (((measurable_const.sub ((measurable_pairDot (B := B) (M := M)).pow_const 2)).sqrt).comp
        (measurable_fst.prodMk (hT_meas.comp
          (((fp).continuous.measurable.comp measurable_fst).prodMk measurable_snd))))
  have hker_bd : ∀ z w : SM,
      |ballKer ε (fp z) (fp w) * √(1 - pairDot z (T (fp z) w) ^ 2)| ≤ 1 / (π * ε ^ 2) := by
    intro z w
    have hnn : 0 ≤ ballKer ε (fp z) (fp w) := by dsimp only [ballKer]; split_ifs <;> positivity
    have hle : ballKer ε (fp z) (fp w) ≤ 1 / (π * ε ^ 2) := by
      dsimp only [ballKer]; split_ifs
      · exact le_rfl
      · positivity
    rw [abs_mul, abs_of_nonneg hnn, abs_of_nonneg (Real.sqrt_nonneg _)]
    exact (mul_le_mul_of_nonneg_left (Real.sqrt_le_one.mpr (sub_le_self _ (sq_nonneg _))) hnn).trans
      (by simpa using hle)
  exact ⟨fun z ↦ Integrable.of_bound
      (hker_meas.comp (measurable_const.prodMk measurable_id)).aestronglyMeasurable
      (1 / (π * ε ^ 2)) (Filter.Eventually.of_forall fun w ↦ by
        rw [Real.norm_eq_abs]; exact hker_bd z w),
    Integrable.of_bound (hker_meas.stronglyMeasurable.integral_prod_right').aestronglyMeasurable
      ((1 / (π * ε ^ 2)) * ρ.real univ) (Filter.Eventually.of_forall fun z ↦ by
        rw [Real.norm_eq_abs]
        exact abs_integral_le_integral_abs.trans
          ((integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ ↦ abs_nonneg _)
            (integrable_const _) (Filter.Eventually.of_forall (hker_bd z))).trans
            (by rw [integral_const, smul_eq_mul, mul_comm])))⟩

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Step 5b: Joint measurability and integrability of the `ball * F` integrand. -/
private theorem integrable_ball_F {n : ℕ} {U : Fin n → Set M} {φ : Fin n → M → ℝ}
    {e f : Fin n → M → SM} {r ε : ℝ} (hε_pos : 0 < ε) (hε_r : ε < r)
    (hp : FramePart U φ e f r) (ρ : Measure SM) [IsFiniteMeasure ρ] :
    (∀ z : SM, Integrable (fun w ↦ ballKer ε (fp z) (fp w) * frameSum φ e f z w) ρ) ∧
    Integrable (fun z ↦ ∫ w, ballKer ε (fp z) (fp w) * frameSum φ e f z w ∂ρ) ρ := by
  have hbm : Measurable (fun q : M × M ↦ ballKer ε q.1 q.2) :=
    measurable_const.ite (isOpen_lt continuous_dist continuous_const).measurableSet measurable_const
  have hbp : Measurable (fun q : SM × SM ↦ ballKer ε (fp q.1) (fp q.2)) :=
    hbm.comp ((fp).continuous.measurable.prodMap (fp).continuous.measurable)
  obtain ⟨hFmask_meas, hFmask_le⟩ := measurable_and_bound_Fmask hp
  let Fmask (z w : SM) : ℝ := ∑ i : Fin n, φ i (fp z) *
    |(if fp z ∈ U i then pairDot z (e i (fp z)) else 0) *
      (if fp w ∈ U i then pairDot w (f i (fp w)) else 0) -
     (if fp z ∈ U i then pairDot z (f i (fp z)) else 0) *
      (if fp w ∈ U i then pairDot w (e i (fp w)) else 0)|
  have hFmask_eq : ∀ z w : SM,
      ballKer ε (fp z) (fp w) * frameSum φ e f z w = ballKer ε (fp z) (fp w) * Fmask z w := by
    intro z w
    by_cases hlt : dist (fp z) (fp w) < ε
    · congr 1; refine Finset.sum_congr rfl fun i _ ↦ ?_
      by_cases hφ : φ i (fp z) = 0
      · simp [hφ]
      · have hz_tsupp : fp z ∈ tsupport (φ i) := subset_tsupport _ (Function.mem_support.mpr hφ)
        simp [hp.tsupp_sub i hz_tsupp, hp.collar i _ _ hz_tsupp (hlt.trans hε_r)]
    · simp [ballKer, hlt]
  have hFmask_bd : ∀ z w : SM, |ballKer ε (fp z) (fp w) * Fmask z w| ≤ 2 / (π * ε ^ 2) := by
    intro z w
    have hnn : 0 ≤ ballKer ε (fp z) (fp w) := by dsimp only [ballKer]; split_ifs <;> positivity
    have hle : ballKer ε (fp z) (fp w) ≤ 1 / (π * ε ^ 2) := by
      dsimp only [ballKer]; split_ifs
      · exact le_rfl
      · positivity
    rw [abs_mul, abs_of_nonneg hnn]
    calc ballKer ε (fp z) (fp w) * |Fmask z w|
        ≤ (1 / (π * ε ^ 2)) * 2 :=
          mul_le_mul hle (hFmask_le z w) (abs_nonneg _) (by positivity)
      _ = 2 / (π * ε ^ 2) := by ring
  refine ⟨fun z ↦ ?_, ?_⟩
  · rw [show (fun w ↦ ballKer ε (fp z) (fp w) * frameSum φ e f z w) =
        (fun w ↦ ballKer ε (fp z) (fp w) * Fmask z w) from funext (hFmask_eq z)]
    exact Integrable.of_bound ((hbp.mul hFmask_meas).comp
      (measurable_const.prodMk measurable_id)).aestronglyMeasurable
      (2 / (π * ε ^ 2)) (Filter.Eventually.of_forall fun w ↦ by
        rw [Real.norm_eq_abs]; exact hFmask_bd z w)
  · rw [show (fun z ↦ ∫ w, ballKer ε (fp z) (fp w) * frameSum φ e f z w ∂ρ) =
        (fun z ↦ ∫ w, ballKer ε (fp z) (fp w) * Fmask z w ∂ρ) from
        funext fun z ↦ congrArg (fun g : SM → ℝ ↦ ∫ w, g w ∂ρ) (funext (hFmask_eq z))]
    exact Integrable.of_bound
      ((hbp.mul hFmask_meas).stronglyMeasurable.integral_prod_right').aestronglyMeasurable
      ((2 / (π * ε ^ 2)) * ρ.real univ) (Filter.Eventually.of_forall fun z ↦ by
        rw [Real.norm_eq_abs]
        exact abs_integral_le_integral_abs.trans
          ((integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ ↦ abs_nonneg _)
            (integrable_const _) (Filter.Eventually.of_forall (hFmask_bd z))).trans
            (by rw [integral_const, smul_eq_mul, mul_comm])))

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)]
  [BorelSpace (UnitTangent 𝓘(ℝ, B) M)] in
/-- Pointwise weighted error bound `|ball ε * sine - ball ε * F| ≤ C * ε * ball ε`. -/
private theorem pointwise_ball_F_diff_le {n : ℕ} {U : Fin n → Set M} {φ : Fin n → M → ℝ}
    {e f : Fin n → M → SM} {C r ε : ℝ} (hC : 0 < C) (hε_r : ε < r)
    (hp : FramePart U φ e f r) (T : M → SM → SM)
    (hpt : ∀ (i : Fin n) (z w : SM), fp z ∈ tsupport (φ i) → dist (fp z) (fp w) < r →
      abs (|pairDot z (e i (fp z)) * pairDot w (f i (fp w)) -
        pairDot z (f i (fp z)) * pairDot w (e i (fp w))| -
        √(1 - pairDot z (T (fp z) w) ^ 2)) ≤ C * dist (fp z) (fp w))
    (z w : SM) :
    |ballKer ε (fp z) (fp w) * √(1 - pairDot z (T (fp z) w) ^ 2) -
      ballKer ε (fp z) (fp w) * frameSum φ e f z w| ≤ C * ε * ballKer ε (fp z) (fp w) := by
  have hnn : 0 ≤ ballKer ε (fp z) (fp w) := by dsimp only [ballKer]; split_ifs <;> positivity
  by_cases hlt : dist (fp z) (fp w) < ε
  · rw [← mul_sub, abs_mul, abs_of_nonneg hnn, mul_comm (C * ε)]
    refine mul_le_mul_of_nonneg_left ?_ hnn
    set s0 : ℝ := √(1 - pairDot z (T (fp z) w) ^ 2)
    have h1 : s0 - frameSum φ e f z w = ∑ i : Fin n, φ i (fp z) *
        (s0 - |pairDot z (e i (fp z)) * pairDot w (f i (fp w)) -
          pairDot z (f i (fp z)) * pairDot w (e i (fp w))|) := by
      calc s0 - frameSum φ e f z w
          = (∑ i : Fin n, φ i (fp z)) * s0 - frameSum φ e f z w := by rw [hp.sum_one, one_mul]
        _ = ∑ i : Fin n, (φ i (fp z) * s0 - φ i (fp z) *
              |pairDot z (e i (fp z)) * pairDot w (f i (fp w)) -
                pairDot z (f i (fp z)) * pairDot w (e i (fp w))|) := by
              rw [Finset.sum_mul, ← Finset.sum_sub_distrib]
        _ = _ := Finset.sum_congr rfl fun i _ ↦ by ring
    rw [h1]
    calc |∑ i : Fin n, φ i (fp z) * _|
        ≤ ∑ i : Fin n, |φ i (fp z) * _| := Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ i : Fin n, φ i (fp z) * (C * ε) := by
          refine Finset.sum_le_sum fun i _ ↦ ?_
          rw [abs_mul, abs_of_nonneg (hp.nonneg_φ i _)]
          by_cases hφ : φ i (fp z) = 0
          · simp [hφ]
          · refine mul_le_mul_of_nonneg_left ?_ (hp.nonneg_φ i _)
            rw [abs_sub_comm]
            exact (hpt i z w (subset_tsupport _ (Function.mem_support.mpr hφ))
              (hlt.trans hε_r)).trans (mul_le_mul_of_nonneg_left hlt.le hC.le)
      _ = C * ε := by rw [← Finset.sum_mul, hp.sum_one, one_mul]
  · simp [ballKer, hlt]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Step 5c: Integrated error bound for a fixed `ε` with `∫ y, ballKer ε x y ∂A₀ ≤ 2`. -/
private theorem integrated_error_of_ball_le_two [SecondCountableTopology SM]
    {n : ℕ} {U : Fin n → Set M} {φ : Fin n → M → ℝ} {e f : Fin n → M → SM}
    {C r ε : ℝ} (hC : 0 < C) (hε_pos : 0 < ε) (hε_r : ε < r) (hp : FramePart U φ e f r)
    (hball_two : ∀ x : M, ∫ y, ballKer ε x y ∂(riemannianVolume IB M) ≤ 2)
    (T : M → SM → SM) (hT_meas : Measurable (Function.uncurry T))
    (hpt : ∀ (i : Fin n) (z w : SM), fp z ∈ tsupport (φ i) → dist (fp z) (fp w) < r →
      abs (|pairDot z (e i (fp z)) * pairDot w (f i (fp w)) -
        pairDot z (f i (fp z)) * pairDot w (e i (fp w))| -
        √(1 - pairDot z (T (fp z) w) ^ 2)) ≤ C * dist (fp z) (fp w))
    (ρ : Measure SM) [IsFiniteMeasure ρ] (hmap : ρ.map fp = riemannianVolume IB M) :
    |(∫ z, ∫ w, ballKer ε (fp z) (fp w) * √(1 - pairDot z (T (fp z) w) ^ 2) ∂ρ ∂ρ) -
      (∫ z, ∫ w, ballKer ε (fp z) (fp w) * frameSum φ e f z w ∂ρ ∂ρ)| ≤
      2 * C * (riemannianVolume IB M).real univ * ε := by
  set A₀ : Measure M := riemannianVolume IB M
  have hbm : Measurable (fun q : M × M ↦ ballKer ε q.1 q.2) :=
    measurable_const.ite (isOpen_lt continuous_dist continuous_const).measurableSet measurable_const
  have hnn : ∀ x y : M, 0 ≤ ballKer ε x y := fun x y ↦ by
    dsimp only [ballKer]; split_ifs <;> positivity
  have hle : ∀ x y : M, ballKer ε x y ≤ 1 / (π * ε ^ 2) := fun x y ↦ by
    dsimp only [ballKer]; split_ifs
    · exact le_rfl
    · positivity
  obtain ⟨hker_int, houter_ker⟩ := integrable_ball_kernel hε_pos T hT_meas ρ
  obtain ⟨hF_int, houter_F⟩ := integrable_ball_F hε_pos hε_r hp ρ
  have hinner_bound : ∀ z : SM,
      |(∫ w, ballKer ε (fp z) (fp w) * √(1 - pairDot z (T (fp z) w) ^ 2) ∂ρ) -
        (∫ w, ballKer ε (fp z) (fp w) * frameSum φ e f z w ∂ρ)| ≤
      C * ε * ∫ y, ballKer ε (fp z) y ∂A₀ := fun z ↦ by
    rw [← integral_sub (hker_int z) (hF_int z)]
    have hby : Measurable (fun y : M ↦ ballKer ε (fp z) y) :=
      hbm.comp (measurable_const.prodMk measurable_id)
    have hmap_w : ∫ w, ballKer ε (fp z) (fp w) ∂ρ = ∫ y, ballKer ε (fp z) y ∂A₀ := by
      rw [← hmap, integral_map (fp).continuous.measurable.aemeasurable hby.aestronglyMeasurable]
    have hball_int : Integrable (fun w ↦ C * ε * ballKer ε (fp z) (fp w)) ρ :=
      Integrable.of_bound (measurable_const.mul
        (hby.comp (fp).continuous.measurable)).aestronglyMeasurable (C * ε * (1 / (π * ε ^ 2)))
        (Filter.Eventually.of_forall fun w ↦ by
          rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity) (hnn _ _))]
          exact mul_le_mul_of_nonneg_left (hle _ _) (by positivity))
    calc |∫ w, _ ∂ρ| ≤ ∫ w, |_ - _| ∂ρ := abs_integral_le_integral_abs
      _ ≤ ∫ w, C * ε * ballKer ε (fp z) (fp w) ∂ρ :=
          integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ ↦ abs_nonneg _) hball_int
            (Filter.Eventually.of_forall (pointwise_ball_F_diff_le hC hε_r hp T hpt z))
      _ = C * ε * ∫ y, ballKer ε (fp z) y ∂A₀ := by rw [integral_const_mul, hmap_w]
  have hfinal_int : Integrable (fun z : SM ↦ C * ε * ∫ y, ballKer ε (fp z) y ∂A₀) ρ :=
    Integrable.of_bound (measurable_const.mul
      ((hbm.stronglyMeasurable.integral_prod_right').measurable.comp
        (fp).continuous.measurable)).aestronglyMeasurable (2 * C * ε)
      (Filter.Eventually.of_forall fun z ↦ by
        rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (by positivity)
          (integral_nonneg fun y ↦ hnn _ y))]
        have hCe : 0 ≤ C * ε := by positivity
        nlinarith [hball_two (fp z)])
  rw [← integral_sub houter_ker houter_F]
  calc |∫ z, _ ∂ρ| ≤ ∫ z, |_ - _| ∂ρ := abs_integral_le_integral_abs
    _ ≤ ∫ z, C * ε * ∫ y, ballKer ε (fp z) y ∂A₀ ∂ρ :=
        integral_mono_of_nonneg (Filter.Eventually.of_forall fun _ ↦ abs_nonneg _)
          hfinal_int (Filter.Eventually.of_forall hinner_bound)
    _ ≤ ∫ _ : SM, (2 * C * ε) ∂ρ :=
        integral_mono_of_nonneg (Filter.Eventually.of_forall fun z ↦ mul_nonneg (by positivity)
          (integral_nonneg fun y ↦ hnn _ y)) (integrable_const _) (Filter.Eventually.of_forall
            fun z ↦ by
              have hCe : 0 ≤ C * ε := by positivity
              nlinarith [hball_two (fp z)])
    _ = 2 * C * A₀.real univ * ε := by
        rw [integral_const, smul_eq_mul]
        have hρ_univ : ρ.real univ = A₀.real univ := by
          rw [← hmap, Measure.real, Measure.real,
            Measure.map_apply (fp).continuous.measurable MeasurableSet.univ, Set.preimage_univ]
        rw [hρ_univ]; ring

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [ConnectedSpace M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsRiemannianManifold 𝓘(ℝ, B) M] in
/-- Step 5d: Uniform integrated error over all finite `ρ` with `ρ.map p = riemannianVolume`. -/
private theorem uniform_integrated_error [SecondCountableTopology SM]
    {n : ℕ} {U : Fin n → Set M} {φ : Fin n → M → ℝ} {e f : Fin n → M → SM}
    {C C₀ r ε₀ : ℝ} (hC : 0 < C) (hC₀ : 0 < C₀) (hr : 0 < r) (hε₀ : 0 < ε₀)
    (hp : FramePart U φ e f r)
    (hball_area : ∀ ε ∈ Ioo (0 : ℝ) ε₀, ∀ x : M,
      |(∫ y, ballKer ε x y ∂(riemannianVolume IB M)) - 1| ≤ C₀ * ε ^ 2)
    (T : M → SM → SM) (hT_meas : Measurable (Function.uncurry T))
    (hpt : ∀ (i : Fin n) (z w : SM), fp z ∈ tsupport (φ i) → dist (fp z) (fp w) < r →
      abs (|pairDot z (e i (fp z)) * pairDot w (f i (fp w)) -
        pairDot z (f i (fp z)) * pairDot w (e i (fp w))| -
        √(1 - pairDot z (T (fp z) w) ^ 2)) ≤ C * dist (fp z) (fp w)) :
    ∀ δ : ℝ, 0 < δ → ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ ρ : Measure SM, IsFiniteMeasure ρ →
      ρ.map fp = riemannianVolume IB M →
        |(∫ z, ∫ w, ballKer ε (fp z) (fp w) * √(1 - pairDot z (T (fp z) w) ^ 2) ∂ρ ∂ρ) -
          (∫ z, ∫ w, ballKer ε (fp z) (fp w) * frameSum φ e f z w ∂ρ ∂ρ)| < δ := by
  intro δ hδ
  set A₀ : Measure M := riemannianVolume IB M
  let ε₁ : ℝ := min (min r ε₀) (min (1 / √(2 * C₀ + 1)) (δ / (2 * C * A₀.real univ + 1)))
  have hε₁_pos : 0 < ε₁ := lt_min (lt_min hr hε₀)
    (lt_min (div_pos one_pos (Real.sqrt_pos.mpr (by positivity))) (div_pos hδ (by positivity)))
  refine Filter.eventually_of_mem (Ioo_mem_nhdsGT hε₁_pos) fun ε hε ρ hρ hmap ↦ ?_
  have hε_r : ε < r := lt_of_lt_of_le hε.2 (le_trans (min_le_left _ _) (min_le_left _ _))
  have hε_ε₀ : ε < ε₀ := lt_of_lt_of_le hε.2 (le_trans (min_le_left _ _) (min_le_right _ _))
  have hε_C₀ : C₀ * ε ^ 2 ≤ 1 := by
    have hle : ε ≤ 1 / √(2 * C₀ + 1) :=
      le_trans hε.2.le (le_trans (min_le_right _ _) (min_le_left _ _))
    have hsq : ε ^ 2 ≤ 1 / (2 * C₀ + 1) := by
      calc ε ^ 2 ≤ (1 / √(2 * C₀ + 1)) ^ 2 := by nlinarith [hε.1]
        _ = 1 / (2 * C₀ + 1) := by rw [div_pow, one_pow, Real.sq_sqrt (by positivity)]
    have hmul : C₀ * ε ^ 2 ≤ C₀ / (2 * C₀ + 1) := by
      rw [one_div] at hsq; rw [div_eq_mul_inv]; exact mul_le_mul_of_nonneg_left hsq hC₀.le
    have : C₀ / (2 * C₀ + 1) ≤ 1 := (div_le_one (by positivity)).mpr (by linarith)
    linarith
  have hε_δ : 2 * C * A₀.real univ * ε < δ := by
    have hlt : ε < δ / (2 * C * A₀.real univ + 1) :=
      lt_of_lt_of_le hε.2 (le_trans (min_le_right _ _) (min_le_right _ _))
    nlinarith [(lt_div_iff₀ (by positivity)).mp hlt, hε.1]
  have hball_two : ∀ x : M, ∫ y, ballKer ε x y ∂A₀ ≤ 2 := fun x ↦ by
    have h1 := (abs_le.mp (hball_area ε ⟨hε.1, hε_ε₀⟩ x)).2
    linarith
  exact (integrated_error_of_ball_le_two hC hε.1 hε_r hp hball_two T hT_meas hpt ρ
    hmap).trans_lt hε_δ

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)] in
/-- Pointwise angle error combining the `p w = p z` and `p w ≠ p z` branches of `Transport`. -/
private theorem pointwise_angle_error_of_transport
    {U K : Set M} {u : Fin 2 → Π x : M, TangentSpace IB x}
    (hU : IsOpen U) (hKU : K ⊆ U) (hframe : IsLocalFrameOn IB B ∞ u U)
    (horth : ∀ x ∈ U, Orthonormal ℝ (fun k : Fin 2 ↦ u k x))
    {e f : M → SM} (he : ∀ x ∈ U, (e x).val = TotalSpace.mk' B x (u 0 x))
    (hf : ∀ x ∈ U, (f x).val = TotalSpace.mk' B x (u 1 x))
    {C_u C r_cov r_T : ℝ} (hC : 0 < C) (hMC : C_u ≤ C)
    (hspin : ∀ x ∈ K, |Surface.spin (I := IB) u 0 x| + |Surface.spin (I := IB) u 1 x| ≤ C_u)
    (T : M → SM → SM)
    (hT_prop : ∀ w : SM, ∀ x : M, dist (fp w) x < r_T →
      (fp w = x → T x w = w) ∧ (fp w ≠ x → ∃ (z₀ : SM) (v : ℝ → SM),
        fp z₀ = fp w ∧ fp (fl (dist (fp w) x) z₀) = x ∧ v 0 = w ∧ v (dist (fp w) x) = T x w ∧
        Continuous v ∧ ∀ t : ℝ, fp (v t) = fp (fl t z₀) ∧ pairDot (v t) (fl t z₀) = pairDot w z₀))
    {z w : SM} (hzU : fp z ∈ U) (hballK : ∀ y : M, dist (fp z) y < r_cov → y ∈ K)
    (hlt : dist (fp z) (fp w) < min r_cov r_T) :
    abs (|pairDot z (e (fp z)) * pairDot w (f (fp w)) -
      pairDot z (f (fp z)) * pairDot w (e (fp w))| -
      √(1 - pairDot z (T (fp z) w) ^ 2)) ≤ C * dist (fp z) (fp w) := by
  have hL_cov : dist (fp z) (fp w) < r_cov := lt_of_lt_of_le hlt (min_le_left _ _)
  have hL_T : dist (fp z) (fp w) < r_T := lt_of_lt_of_le hlt (min_le_right _ _)
  have hwU : fp w ∈ U := hKU (hballK _ hL_cov)
  have hde (q : SM) (hqU : fp q ∈ U) : pairDot q (e (fp q)) = inner ℝ q.val.snd (u 0 q.val.proj) :=
    pairDot_eq_inner_of_vals rfl (he (fp q) hqU)
  have hdf (q : SM) (hqU : fp q ∈ U) : pairDot q (f (fp q)) = inner ℝ q.val.snd (u 1 q.val.proj) :=
    pairDot_eq_inner_of_vals rfl (hf (fp q) hqU)
  rw [hde z hzU, hdf z hzU, hde w hwU, hdf w hwU]
  by_cases hxy : fp w = fp z
  · rw [(hT_prop w (fp z) (by rw [dist_comm]; exact hL_T)).1 hxy,
      (frame_coords_same_base hframe horth hxy.symm hzU).2.2.2, sub_self, abs_zero]
    exact mul_nonneg hC.le dist_nonneg
  · obtain ⟨z₀, v, _, hΦL, hv0, hvL, hv_cont, hv_prop⟩ :=
      (hT_prop w (fp z) (by rw [dist_comm]; exact hL_T)).2 hxy
    rw [dist_comm] at hΦL hvL
    exact (pointwise_angle_error_ne hU hKU hframe horth hspin hballK hL_cov hΦL hv0 hvL
      hv_cont hv_prop).trans (mul_le_mul_of_nonneg_right hMC dist_nonneg)

omit [ConnectedSpace M] in
/-- Core assembly of `angularFrameError` in the ambient `Helpers` context. -/
private theorem angularFrameError_core [SecondCountableTopology SM] (T : M → SM → SM) :
    let sine (z w : SM) := √(1 - pairDot z w ^ 2)
    let d (x y : M) := sInf {t : ℝ | 0 ≤ t ∧ ∃ z : SM, fp z = x ∧ fp (fl t z) = y}
    let Transport (T : M → SM → SM) :=
      Measurable (Function.uncurry T) ∧ ∃ r : ℝ, r > (0 : ℝ) ∧ ∀ w : SM, ∀ x : M, d (fp w) x < r →
        (fp w = x → T x w = w) ∧ (fp w ≠ x → ∃ (z : SM) (v : ℝ → SM),
          fp z = fp w ∧ fp (fl (d (fp w) x) z) = x ∧ v 0 = w ∧ v (d (fp w) x) = T x w ∧
          Continuous v ∧ ∀ t : ℝ, fp (v t) = fp (fl t z) ∧ pairDot (v t) (fl t z) = pairDot w z)
    let ball (ε : ℝ) (x y : M) := if d x y < ε then 1 / (π * ε ^ 2) else 0
    let kernel (T : M → SM → SM) (ε : ℝ) (z w : SM) := ball ε (fp z) (fp w) * sine z (T (fp z) w)
    let total (ν : Measure SM) (T : M → SM → SM) (ε : ℝ) := ∫ z, ∫ w, kernel T ε z w ∂ν ∂ν
    Transport T →
    (∃ C : ℝ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M,
      |(∫ y, ball ε x y ∂(riemannianVolume IB M)) - 1| ≤ C * ε ^ 2) ∧
    ∃ (n : ℕ) (U : Fin n → Set M) (φ : Fin n → M → ℝ) (e f : Fin n → M → SM)
      (C r : ℝ), 0 < C ∧ 0 < r ∧ (∀ x : M, ∑ i : Fin n, φ i x = 1) ∧
      (∀ i : Fin n, IsOpen (U i) ∧ ContMDiff IB 𝓘(ℝ) ∞ (φ i) ∧
        (∀ x : M, 0 ≤ φ i x) ∧ IsCompact (tsupport (φ i)) ∧ tsupport (φ i) ⊆ U i ∧
        ContMDiffOn IB (IB).tangent ∞ (fun x ↦ (e i x).val) (U i) ∧
        ContMDiffOn IB (IB).tangent ∞ (fun x ↦ (f i x).val) (U i) ∧
        (∀ x : M, x ∈ U i → fp (e i x) = x ∧ fp (f i x) = x ∧ pairDot (e i x) (f i x) = 0) ∧
        ∀ x y : M, x ∈ tsupport (φ i) → d x y < r → y ∈ U i) ∧
      let angular := fun (i : Fin n) (z w : SM) ↦
        |pairDot z (e i (fp z)) * pairDot w (f i (fp w)) -
         pairDot z (f i (fp z)) * pairDot w (e i (fp w))|
      let F := fun z w : SM ↦ ∑ i : Fin n, φ i (fp z) * angular i z w
      (∀ (i : Fin n) (z w : SM), fp z ∈ tsupport (φ i) → d (fp z) (fp w) < r →
        abs (angular i z w - sine z (T (fp z) w)) ≤ C * d (fp z) (fp w)) ∧
      ∀ δ : ℝ, 0 < δ → ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ ρ : Measure SM, IsFiniteMeasure ρ →
        ρ.map fp = riemannianVolume IB M →
          |total ρ T ε - (∫ z, ∫ w, ball ε (fp z) (fp w) * F z w ∂ρ ∂ρ)| < δ := by
  intro sine d Transport ball kernel total hT
  have hd : ∀ x y : M, d x y = dist x y := dist_eq_geodesic_sInf (B := B) (M := M)
  obtain ⟨C₀, hC₀_pos, ε₀, hε₀_pos, hball_area⟩ := uniform_ball_area (B := B) (M := M)
  refine ⟨⟨C₀, Filter.eventually_of_mem (Ioo_mem_nhdsGT hε₀_pos) fun ε hε x ↦
    by simpa only [ball, hd] using hball_area ε hε x⟩, ?_⟩
  obtain ⟨hT_meas, r_T, hr_T_pos, hT_prop⟩ := hT
  obtain ⟨n, U, K, φ, u, e, f, C, r_cov, hC_pos, hr_cov_pos, hsum, hsec⟩ :=
    exists_frame_sections_with_spin_bound (B := B) (M := M)
  let r : ℝ := min r_cov r_T
  have hr_pos : 0 < r := lt_min hr_cov_pos hr_T_pos
  have hframe_props : ∀ i : Fin n, IsOpen (U i) ∧ ContMDiff IB 𝓘(ℝ) ∞ (φ i) ∧
      (∀ x : M, 0 ≤ φ i x) ∧ IsCompact (tsupport (φ i)) ∧ tsupport (φ i) ⊆ U i ∧
      ContMDiffOn IB (IB).tangent ∞ (fun x ↦ (e i x).val) (U i) ∧
      ContMDiffOn IB (IB).tangent ∞ (fun x ↦ (f i x).val) (U i) ∧
      (∀ x : M, x ∈ U i → fp (e i x) = x ∧ fp (f i x) = x ∧ pairDot (e i x) (f i x) = 0) ∧
      ∀ x y : M, x ∈ tsupport (φ i) → d x y < r → y ∈ U i := fun i ↦
    ⟨(hsec i).1, (hsec i).2.2.2.1, (hsec i).2.2.2.2.1, (hsec i).2.2.2.2.2.1,
      (hsec i).2.2.2.2.2.2.1, (hsec i).2.2.2.2.2.2.2.2.2.2.2.1,
      (hsec i).2.2.2.2.2.2.2.2.2.2.2.2.1, (hsec i).2.2.2.2.2.2.2.2.2.2.2.2.2.1,
      fun x y hx hxy ↦ (hsec i).2.2.1
        ((hsec i).2.2.2.2.2.2.2.2.2.2.2.2.2.2 x y hx
          (lt_of_lt_of_le (by rwa [← hd]) (min_le_left _ _)))⟩
  have hpt_err : ∀ (i : Fin n) (z w : SM), fp z ∈ tsupport (φ i) → d (fp z) (fp w) < r →
      abs (|pairDot z (e i (fp z)) * pairDot w (f i (fp w)) -
        pairDot z (f i (fp z)) * pairDot w (e i (fp w))| - sine z (T (fp z) w)) ≤
        C * d (fp z) (fp w) := fun i z w hz hlt ↦ by
    rw [hd] at hlt ⊢
    exact pointwise_angle_error_of_transport (hsec i).1 (hsec i).2.2.1
      (hsec i).2.2.2.2.2.2.2.1 (hsec i).2.2.2.2.2.2.2.2.1
      (fun x hx ↦ ((hsec i).2.2.2.2.2.2.2.2.2.1 x hx).1)
      (fun x hx ↦ ((hsec i).2.2.2.2.2.2.2.2.2.1 x hx).2)
      hC_pos le_rfl (hsec i).2.2.2.2.2.2.2.2.2.2.1 T
      (fun w' x' h' ↦ by simpa only [hd] using hT_prop w' x' (by rwa [hd]))
      ((hsec i).2.2.2.2.2.2.1 hz)
      (fun y hy ↦ (hsec i).2.2.2.2.2.2.2.2.2.2.2.2.2.2 (fp z) y hz hy) hlt
  refine ⟨n, U, φ, e, f, C, r, hC_pos, hr_pos, hsum, hframe_props, hpt_err, fun δ hδ ↦ ?_⟩
  have hfp : FramePart U φ e f r :=
    ⟨hsum, fun i ↦ (hframe_props i).1, fun i ↦ (hframe_props i).2.1.continuous,
      fun i ↦ (hframe_props i).2.2.1, fun i ↦ (hframe_props i).2.2.2.2.1,
      fun i ↦ (hframe_props i).2.2.2.2.2.1.continuousOn,
      fun i ↦ (hframe_props i).2.2.2.2.2.2.1.continuousOn,
      fun i x hx ↦ ((hframe_props i).2.2.2.2.2.2.2.1 x hx).1,
      fun i x hx ↦ ((hframe_props i).2.2.2.2.2.2.2.1 x hx).2.1,
      fun i x y hx hxy ↦ (hframe_props i).2.2.2.2.2.2.2.2 x y hx (by rwa [hd])⟩
  have hint := uniform_integrated_error hC_pos hC₀_pos hr_pos hε₀_pos hfp hball_area T hT_meas
    (fun i z w hz hlt ↦ by simpa only [hd] using hpt_err i z w hz (by rwa [hd])) δ hδ
  exact hint.mono fun ε hε ρ hρ hmap ↦ by simpa only [total, kernel, ball, hd] using hε ρ hρ hmap

end MeasurableHelpers

end Helpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "p" => baseProjection g
local notation "Φ" => geodesicFlow g
local notation "A₀" => (area g : Measure M)

/-- Uniform ball normalization and a finite smooth frame partition with vanishing angular error. -/
theorem angularFrameError (_χ : surfaceEuler B M < 0) (_hg : NoConjugatePoints g)
    (T : M → S → S) :
    let dot (z w : S) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let sine (z w : S) := √(1 - dot z w ^ 2)
    let d (x y : M) := sInf {t : ℝ | 0 ≤ t ∧ ∃ z : S, p z = x ∧ p (Φ t z) = y}
    let Transport (T : M → S → S) :=
      Measurable (Function.uncurry T) ∧ ∃ r : ℝ, r > (0 : ℝ) ∧ ∀ w : S, ∀ x : M, d (p w) x < r →
        (p w = x → T x w = w) ∧ (p w ≠ x →
          ∃ (z : S) (v : ℝ → S), p z = p w ∧ p (Φ (d (p w) x) z) = x ∧
            v 0 = w ∧ v (d (p w) x) = T x w ∧ Continuous v ∧
            ∀ t : ℝ, p (v t) = p (Φ t z) ∧ dot (v t) (Φ t z) = dot w z)

    let ball (ε : ℝ) (x y : M) := if d x y < ε then 1/(π*ε^2) else 0
    let kernel (T : M → S → S) (ε : ℝ) (z w : S) :=
      ball ε (p z) (p w) * sine z (T (p z) w)
    let total (ν : Measure S) (T : M → S → S) (ε : ℝ) :=
      ∫ z, ∫ w, kernel T ε z w ∂ν ∂ν
    Transport T →
    (∃ C : ℝ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M, |(∫ y, ball ε x y ∂A₀) - 1| ≤ C*ε^2) ∧
    ∃ (n : ℕ) (U : Fin n → Set M) (φ : Fin n → M → ℝ) (e f : Fin n → M → S)
      (C r : ℝ), 0 < C ∧ 0 < r ∧
      (∀ x : M, ∑ i : Fin n, φ i x = 1) ∧
      (∀ i : Fin n, IsOpen (U i) ∧ ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ (φ i) ∧
        (∀ x : M, 0 ≤ φ i x) ∧ IsCompact (tsupport (φ i)) ∧ tsupport (φ i) ⊆ U i ∧
        ContMDiffOn 𝓘(ℝ,B) (𝓘(ℝ,B)).tangent ∞ (fun x ↦ (e i x).val) (U i) ∧
        ContMDiffOn 𝓘(ℝ,B) (𝓘(ℝ,B)).tangent ∞ (fun x ↦ (f i x).val) (U i) ∧
        (∀ x : M, x ∈ U i → p (e i x) = x ∧ p (f i x) = x ∧ dot (e i x) (f i x) = 0) ∧
        ∀ x y : M, x ∈ tsupport (φ i) → d x y < r → y ∈ U i) ∧
      let angular := fun (i : Fin n) (z w : S) ↦
        |dot z (e i (p z)) * dot w (f i (p w)) - dot z (f i (p z)) * dot w (e i (p w))|
      let F := fun z w : S ↦ ∑ i : Fin n, φ i (p z) * angular i z w
      (∀ (i : Fin n) (z w : S), p z ∈ tsupport (φ i) → d (p z) (p w) < r →
        |angular i z w - sine z (T (p z) w)| ≤ C * d (p z) (p w)) ∧
      ∀ δ : ℝ, 0 < δ → ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ ρ : Measure S, IsFiniteMeasure ρ →
        ρ.map p = A₀ →
          |total ρ T ε - (∫ z, ∫ w, ball ε (p z) (p w)*F z w ∂ρ ∂ρ)| < δ := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let : IsContinuousRiemannianBundle B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := g.continuous_metric
  let : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric 𝓘(ℝ, B) M
  exact angularFrameError_core (B := B) (M := M) T

end GrassmannianYangyang.Provider
