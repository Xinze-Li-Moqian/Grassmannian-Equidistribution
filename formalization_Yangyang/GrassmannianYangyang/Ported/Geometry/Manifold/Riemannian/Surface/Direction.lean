-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Direction.lean (last changed 7f9e95840c, sha256 027648e7c09f467235b0ccf0e28e17edfefc8021ef234ca371d18bff9a65e6df).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Connection

/-!
# Unit directions in a moving frame

The angular derivative at fixed base point is the positive quarter turn.
Along a moving base point, the angular velocity measured by the connection
is the ordinary angular velocity plus the rotation rate of the frame.
-/

@[expose] public section

noncomputable section

open Bundle CovariantDerivative Set Filter Real TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  (s : Fin 2 → Π x : M, TangentSpace I x)

/-- The vector represented by angle θ. -/
def direction (x : M) (θ : ℝ) : TangentSpace I x :=
  cos θ • s 0 x + sin θ • s 1 x

/-- The positive quarter turn in a positively oriented frame. -/
def normal (x : M) (θ : ℝ) : TangentSpace I x :=
  -sin θ • s 0 x + cos θ • s 1 x

variable [RiemannianBundle (fun x : M ↦ TangentSpace I x)]

/-- The vertical unit angular generator in the tangent fiber. -/
theorem direction_derivative (x : M) (θ : ℝ) :
    HasDerivAt (direction s x) (normal s x θ) θ :=
  ((hasDerivAt_cos θ).smul_const (s 0 x)).add ((hasDerivAt_sin θ).smul_const (s 1 x))

variable {s} {x : M}

/-- Rotation preserves both lengths and the inner product. -/
theorem direction_inner (ho : Orthonormal ℝ (fun i ↦ s i x)) (θ : ℝ) :
    ‖direction s x θ‖ = 1 ∧ ‖normal s x θ‖ = 1 ∧
      inner ℝ (direction s x θ) (normal s x θ) = 0 := by
  have h := orthonormal_iff_ite.mp ho
  have hsq (a b : ℝ) : ‖a • s 0 x + b • s 1 x‖ ^ 2 = a ^ 2 + b ^ 2 := by
    rw [← real_inner_self_eq_norm_sq]
    simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right, h]
    norm_num
    ring
  refine ⟨?_, ?_, ?_⟩
  · unfold direction
    nlinarith [hsq (cos θ) (sin θ), norm_nonneg (cos θ • s 0 x + sin θ • s 1 x),
      sin_sq_add_cos_sq θ]
  · unfold normal
    nlinarith [hsq (-sin θ) (cos θ), norm_nonneg (-sin θ • s 0 x + cos θ • s 1 x),
      sin_sq_add_cos_sq θ]
  · simp only [direction, normal, inner_add_left, inner_add_right, real_inner_smul_left,
      real_inner_smul_right, h]
    norm_num
    ring

variable [FiniteDimensional ℝ B] [IsManifold I ∞ M]
  [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]
  {U : Set M} {γ : ℝ → M} {θ : ℝ → ℝ} {t : ℝ}
  (hs : IsLocalFrameOn I B ∞ s U) (hU : IsOpen U)
  (ho : ∀ y ∈ U, Orthonormal ℝ (fun i ↦ s i y))

local notation "D" => leviCivitaConnection I M

include hs hU ho

/-- The covariant derivative of a time-dependent angle over a moving base point. -/
theorem along_direction (ht : γ t ∈ U) (hγ : MDifferentiableAt 𝓘(ℝ) I γ t)
    (hθ : DifferentiableAt ℝ θ t) :
    (D).alongCurve γ (fun r ↦ direction s (γ r) (θ r)) t =
      (deriv θ t + inner ℝ (s 1 (γ t)) (D (s 0) (γ t) (curveVelocity I γ t))) •
        normal s (γ t) (θ t) := by
  have hv (i : Fin 2) := (hs.contMDiffAt hU ht i).mdifferentiableAt (by simp)
  have hc (i : Fin 2) : DifferentiableAt ℝ
      (sectionCoord ℝ (F := B) γ (fun r ↦ s i (γ r)) (γ t)) t :=
    differentiableAt_sectionCoord γ _ ((hv i).comp t hγ)
      (FiberBundle.mem_baseSet_trivializationAt B (TangentSpace I) (γ t))
  have hd (i : Fin 2) (f : ℝ → ℝ) (hf : DifferentiableAt ℝ f t) :
      DifferentiableAt ℝ (sectionCoord ℝ (F := B) γ
        (fun r ↦ f r • s i (γ r)) (γ t)) t := by
    rw [sectionCoord_fun_smul]
    exact hf.smul (hc i)
  have dc : HasDerivAt (fun r ↦ cos (θ r)) (-sin (θ t) * deriv θ t) t :=
    (hasDerivAt_cos (θ t)).comp t hθ.hasDerivAt
  have ds : HasDerivAt (fun r ↦ sin (θ r)) (cos (θ t) * deriv θ t) t :=
    (hasDerivAt_sin (θ t)).comp t hθ.hasDerivAt
  have hrot := covariant_frame hs hU ho ht (curveVelocity I γ t)
  unfold direction normal
  rw [alongCurve_add _ γ _ _ (hd 0 _ dc.differentiableAt) (hd 1 _ ds.differentiableAt),
    alongCurve_smul _ γ _ _ dc.differentiableAt (hc 0),
    alongCurve_smul _ γ _ _ ds.differentiableAt (hc 1),
    alongCurve_pullback _ γ (s 0) (hasMFDerivAt_curveVelocity hγ) (hv 0),
    alongCurve_pullback _ γ (s 1) (hasMFDerivAt_curveVelocity hγ) (hv 1),
    dc.deriv, ds.deriv, hrot.2]
  rw [hrot.1] -- also rewrites the scalar rate, so reduce the unit inner product
  simp only [real_inner_smul_right,
    (orthonormal_iff_ite.mp (ho _ ht)) 1 1, ite_true, mul_one]
  module

end GrassmannianEquidistribution.Surface
