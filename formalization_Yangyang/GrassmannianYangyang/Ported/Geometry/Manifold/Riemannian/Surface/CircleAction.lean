-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/CircleAction.lean (last changed 7f9e95840c, sha256 6b3fed0d346b920a473e08604a5c3bbd957c570998d75dbab3841c1fd3081552).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Vertical
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.UnitTangent.AngularCoordinates
public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.Boundary

/-!
# Positive circle action and normalized angular measure

The identity between rotation and a parametrized orthonormal frame
identifies the Haar average with the conditional law of Liouville measure.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent Microlocal

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

/-- The orthonormal map sending 1 to v and i to the positive normal. -/
def basedFrame (z : SM) : ℂ ≃ₗᵢ[ℝ] TangentSpace IB z.val.proj := by
  let v := z.val.snd
  let J := quarterTurn o z.val.proj
  let L : ℂ →ₗ[ℝ] TangentSpace IB z.val.proj :=
    Complex.reLm.smulRight v + Complex.imLm.smulRight (J v)
  let := o.fact_finrank_tangentSpace z.val.proj
  have hL (w : ℂ) : ‖L w‖ = ‖w‖ := by
    have hv : ‖v‖ = 1 := z.property
    have hi : inner ℝ (J v) v = 0 := (o.orientationAt z.val.proj).inner_rightAngleRotation_self _
    have hj : inner ℝ v (J v) = 0 := (real_inner_comm ..).trans hi
    rw [← sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _), ← real_inner_self_eq_norm_sq,
      ← Complex.normSq_eq_norm_sq, Complex.normSq_apply]
    change inner ℝ (w.re • v + w.im • J v) (w.re • v + w.im • J v) = _
    simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
      hi, hj]
    simp only [real_inner_self_eq_norm_sq, J.norm_map, hv]
    ring
  exact (⟨L, hL⟩ : ℂ →ₗᵢ[ℝ] _).toLinearIsometryEquiv
    (Complex.finrank_real_complex.trans (o.fact_finrank_tangentSpace z.val.proj).out.symm)

/-- Rotation parametrized in radians modulo a full turn. -/
def turn (θ : Θ) (z : SM) : SM :=
  framedDirection (I := IB) (M := M) ⟨z.val.proj, basedFrame o z⟩ θ

theorem turn_coe (t : ℝ) (z : SM) : turn o t z = rotate o t z := by
  apply Subtype.ext
  apply TotalSpace.mk_inj.mpr
  change (angularVector t).re • z.val.snd +
    (angularVector t).im • quarterTurn o z.val.proj z.val.snd = _
  rw [angularVector_coe, Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im]

@[simp] theorem turn_zero (z : SM) : turn o 0 z = z := by
  simpa using turn_coe o 0 z

theorem turn_pi (z : SM) : turn o (π : Θ) z = reversal IB M z := by
  rw [turn_coe]
  apply Subtype.ext
  simp [rotate, reversal]

theorem turn_add (t s : Θ) (z : SM) : turn o (t + s) z = turn o t (turn o s z) := by
  apply Subtype.ext
  apply TotalSpace.mk_inj.mpr
  let v := z.val.snd
  let J := quarterTurn o z.val.proj
  change (angularVector (t + s)).re • v + (angularVector (t + s)).im • J v =
    (angularVector t).re • ((angularVector s).re • v + (angularVector s).im • J v) +
    (angularVector t).im • J ((angularVector s).re • v + (angularVector s).im • J v)
  have hj : J (J v) = -v := quarterTurn_quarterTurn o _ v
  rw [angularVector_add, Complex.mul_re, Complex.mul_im, map_add, map_smul, map_smul, hj]
  module

theorem map_turn_haar [Fact (Module.finrank ℝ B = 2)]
    [MeasurableSpace (UnitTangent 𝓘(ℝ, B) M)] [BorelSpace (UnitTangent 𝓘(ℝ, B) M)]
    (z : SM) : (𝕙).map (fun θ ↦ turn o θ z) =
      (angularLaw (I := IB) (M := M) z.val.proj : Measure SM) := by
  let p : OrthonormalFrameBundle ℝ B (fun x : M ↦ TangentSpace IB x) ℂ :=
    ⟨z.val.proj, basedFrame o z⟩
  change (𝕙).map (framedDirection p) = (angularLaw (I := IB) (M := M) p.proj : Measure SM)
  rw [angularLaw_eq p]
  rfl

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

namespace AngularFrame

variable {o} (c : AngularFrame o ∞) {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (e : (B × ℝ) ≃L[ℝ] E)

/-- The branch, rather than the frame, may be moved with the rotation. -/
def shift (s : ℝ) : AngularFrame o ∞ := { c with δ := c.δ + s }

omit [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
theorem shift_mem (s : ℝ) {w : E} (hw : w ∈ c.target e) :
    w + s • e (0, 1) ∈ (c.shift s).target e := by
  simp only [target, shift, mem_ofPred_eq, map_add, map_smul, baseCoord_apply,
    smul_zero, add_zero, angleCoord_apply, smul_eq_mul, mul_one, add_sub_add_right_eq_sub]
  exact hw

theorem turn_in_branch {z : SM} (hz : z ∈ c.source) {r s : ℝ}
    (hr : c.chart e z + r • e (0, 1) ∈ (c.shift s).target e) :
    rotate o r z = ((c.shift s).chart e).symm (c.chart e z + r • e (0, 1)) := by
  have hz' : (⟨c.decode e (c.chart e z), c.decode_unit e (c.read_mem e hz)⟩ : SM) = z :=
    Subtype.ext (c.decode_read e hz)
  apply Subtype.ext
  rw [(c.shift s).chart_symm_val e hr]
  change _ = c.decode e (c.chart e z + r • e (0, 1))
  rw [c.decode_rotate e (w := c.chart e z) (c.read_mem e hz), hz']

end AngularFrame

theorem continuous_rotate : Continuous (Function.uncurry (rotate o)) := by
  rw [continuous_iff_continuousAt]
  rintro ⟨s,z⟩
  obtain ⟨c,hz,_⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  let f := fun p : ℝ × SM ↦ c.chart e p.2 + p.1 • e (0, 1)
  have h : ContinuousAt f (s,z) :=
    (((c.chart e).continuousAt hz).comp continuousAt_snd).add
      (continuousAt_fst.smul continuousAt_const)
  have hf : f (s,z) ∈ (c.shift s).target e := c.shift_mem e s (c.read_mem e hz)
  apply ((((c.shift s).chart e).symm.continuousAt hf).comp h).congr_of_eventuallyEq
  filter_upwards [continuousAt_snd.eventually (c.open_source.eventually_mem hz),
    h.eventually (((c.shift s).open_target e).eventually_mem hf)] with p hp hq
  exact c.turn_in_branch e hp hq

theorem continuous_turn : Continuous (Function.uncurry (turn o)) := by
  let q : ℝ → Θ := fun t ↦ t
  have ho : IsOpenMap q := QuotientAddGroup.isOpenMap_coe
  have hc : Continuous q := AddCircle.continuous_mk' (2 * π)
  have hs : Function.Surjective q := QuotientAddGroup.mk_surjective
  have hf : Topology.IsQuotientMap (Prod.map q (id : SM → SM)) :=
    (ho.prodMap (Homeomorph.refl SM).isOpenMap).isQuotientMap (hc.prodMap continuous_id)
      (hs.prodMap Function.surjective_id)
  rw [hf.continuous_iff]
  convert continuous_rotate o using 1
  ext ⟨t,z⟩ : 1
  exact turn_coe o t z

end GrassmannianEquidistribution.Surface
