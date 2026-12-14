-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Vertical.lean (last changed 7f9e95840, sha256 acb85965195ecc28a269752b2c028a2f11dff19f8b403725dc671715fdfd456e).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.AngularChart

/-!
# Positive rotation on the unit tangent bundle
-/

@[expose] public noncomputable section

open Bundle Real Set Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "IE" => 𝓘(ℝ, E)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

theorem norm_rotation (t : ℝ) (z : SM) :
    ‖cos t • z.val.snd + sin t • quarterTurn o z.val.proj z.val.snd‖ = 1 := by
  let v := z.val.snd
  let J := quarterTurn o z.val.proj
  have hv : ‖v‖ = 1 := z.property
  have hi : inner ℝ (J v) v = 0 := by
    let := o.fact_finrank_tangentSpace z.val.proj
    exact (o.orientationAt z.val.proj).inner_rightAngleRotation_self _
  have hj : inner ℝ v (J v) = 0 := (real_inner_comm ..).trans hi
  have h : ‖cos t • v + sin t • J v‖ ^ 2 = 1 := by
    rw [← real_inner_self_eq_norm_sq]
    simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right,
      hi, hj]
    simp only [real_inner_self_eq_norm_sq, J.norm_map, hv]
    nlinarith [sin_sq_add_cos_sq t]
  change ‖cos t • v + sin t • J v‖ = 1
  nlinarith [norm_nonneg (cos t • v + sin t • J v)]

/-- Rotation by the positive angle t at a fixed base point. -/
def rotate (t : ℝ) (z : SM) : SM :=
  ⟨TotalSpace.mk' B z.val.proj
    (cos t • z.val.snd + sin t • quarterTurn o z.val.proj z.val.snd), norm_rotation o t z⟩

@[simp] theorem rotate_zero (z : SM) : rotate o 0 z = z := by
  apply Subtype.ext
  simp only [rotate, cos_zero, sin_zero, one_smul, zero_smul, add_zero]

namespace AngularFrame

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {n : ℕ∞ω} (c : AngularFrame o n) (e : (B × ℝ) ≃L[ℝ] E)

theorem decode_rotate {w : E} (hw : w ∈ c.target e) (t : ℝ) :
    c.decode e (w + t • e (0, 1)) =
      (rotate o t ⟨c.decode e w, c.decode_unit e hw⟩).val := by
  unfold decode
  rw [map_add, map_smul, baseCoord_apply, smul_zero, add_zero, map_add,
    map_smul, angleCoord_apply, smul_eq_mul, mul_one]
  dsimp only
  rw [direction_add, normal_eq_quarterTurn o (c.ortho _ hw.2.1) (c.pos _ hw.2.1)]
  rfl

variable [IsManifold 𝓘(ℝ, B) n M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

/-- The intrinsic positive rotation is addition of the same angle in
each positive chart, provided the result stays in the branch. -/
theorem chart_rotate {z : SM} (hz : z ∈ c.source) {t : ℝ}
    (ht : c.chart e z + t • e (0, 1) ∈ c.target e) :
    rotate o t z ∈ c.source ∧ c.chart e (rotate o t z) = c.chart e z + t • e (0, 1) := by
  have hz' : (⟨c.decode e (c.chart e z), c.decode_unit e (c.read_mem e hz)⟩ : SM) = z :=
    Subtype.ext (c.decode_read e hz)
  have hr : (c.chart e).symm (c.chart e z + t • e (0, 1)) = rotate o t z := by
    apply Subtype.ext
    rw [c.chart_symm_val e ht, c.decode_rotate e (w := c.chart e z) (c.read_mem e hz), hz']
  rw [← hr]
  exact ⟨(c.chart e).map_target ht, (c.chart e).right_inv ht⟩

theorem eventually_rotate {z : SM} (hz : z ∈ c.source) :
    ∀ᶠ t : ℝ in 𝓝 0, rotate o t z ∈ c.source ∧
      c.chart e (rotate o t z) = c.chart e z + t • e (0, 1) := by
  have h : Continuous (fun t : ℝ ↦ c.chart e z + t • e (0, 1)) := by fun_prop
  have h₀ : c.chart e z + (0 : ℝ) • e (0, 1) ∈ c.target e := by
    rw [zero_smul, add_zero]
    exact c.read_mem e hz
  exact (h.continuousAt.eventually ((c.open_target e).eventually_mem h₀)).mono
    fun _ ht ↦ c.chart_rotate e hz ht

theorem hasDerivAt_rotate {z : SM} (hz : z ∈ c.source) :
    HasDerivAt (fun t ↦ c.chart e (rotate o t z)) (e (0, 1)) 0 := by
  have h : HasDerivAt (fun t : ℝ ↦ c.chart e z + t • e (0, 1)) (e (0, 1)) 0 := by
    simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const (e (0, 1))).const_add (c.chart e z)
  exact h.congr_of_eventuallyEq ((c.eventually_rotate e hz).mono fun _ ht ↦ ht.2)

end AngularFrame
end GrassmannianEquidistribution.Surface
