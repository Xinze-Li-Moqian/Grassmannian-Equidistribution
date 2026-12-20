module

public import Grassmannian.Geometry.GeodesicFlow.Conformal
public import Grassmannian.Geometry.Riemannian.Conformal
public import Grassmannian.Geometry.UnitTangentBundle.Radial
public import Grassmannian.Geometry.GeodesicFlow.Geodesic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Conformal.Basic
import TauCeti.Geometry.Manifold.Riemannian.Laplacian

/-!
# A conformal deformation which fixes a parametrized geodesic

If f vanishes along the curve, the first jet of s f² vanishes there as
well. This keeps the velocity lift fixed, while the Gaussian curvature
along the curve changes by −2s times the squared norm of the gradient.
There is no preservation claim for the linearized return.
-/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology RealInnerProductSpace

namespace Grassmannian.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)

omit [FiniteDimensional ℝ B] [IsManifold 𝓘(ℝ, B) ∞ M] in
private theorem density_square_deriv (f : Tests) (s : ℝ) (x : M) (hx : f x = 0) :
    HasMFDerivAt IB 𝓘(ℝ) (fun y ↦ Real.exp (2 * (s * (f y * f y)))) x 0 := by
  have ha := hasDerivAt_id' (f x)
  have hb : HasDerivAt (fun r : ℝ ↦ Real.exp (2 * (s * (r * r)))) 0 (f x) := by
    convert (((ha.mul ha).const_mul s).const_mul 2).exp using 1
    simp [hx]
  have hc : HasFDerivAt (fun r : ℝ ↦ Real.exp (2 * (s * (r * r)))) (0 : ℝ →L[ℝ] ℝ) (f x) := by
    simpa only [ContinuousLinearMap.toSpanSingleton_zero] using hb.hasFDerivAt
  exact (hc.hasMFDerivAt.comp x ((f.contMDiff.mdifferentiable (by simp)) x).hasMFDerivAt).congr_mfderiv
    (by ext; rfl)

variable [T2Space M]

/-- The coefficient of the curvature variation is nonnegative on the zero
set of f, and is positive at every regular zero. -/
theorem square_weight [Fact (finrank ℝ B = 2)] (f : Tests) :
    ∃ a : M → ℝ, Continuous a ∧
      ∀ x, f x = 0 → 0 ≤ a x ∧ (mfderiv IB 𝓘(ℝ) f x ≠ 0 → 0 < a x) ∧
        ∀ s : ℝ, (g.conformal (s • (f * f))).scalarCurvature x / 2 =
          g.scalarCurvature x / 2 - s * a x := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let u : Tests := f * f
  have hf : ContMDiff IB 𝓘(ℝ) 2 f := f.contMDiff.of_le (by simp)
  have hu : ContMDiff IB 𝓘(ℝ) 2 u := u.contMDiff.of_le (by simp)
  refine ⟨laplaceBeltrami IB u, ?_, ?_⟩
  · exact (contMDiff_laplaceBeltrami (n := 0) (m := ∞) (k := ∞) (by simp) (by simp)
      (u.contMDiff.of_le (by simp))).continuous
  intro x hx
  have hw : laplaceBeltrami IB u x = 2 * ⟪mgradient IB f x, mgradient IB f x⟫ := by
    rw [show ⇑u = (⇑f * ⇑f) from rfl, laplaceBeltrami_mul IB hf hf, hx, zero_mul, zero_add, add_zero]
  refine ⟨hw.symm ▸ mul_nonneg (by norm_num) real_inner_self_nonneg, ?_, ?_⟩
  · intro hne
    rw [hw]
    apply mul_pos two_pos
    apply real_inner_self_pos.mpr
    intro he
    have hz := mgradient_eq_zero_iff.mp he
    apply hne
    ext v
    exact DFunLike.congr_fun hz v
  · intro s
    have hz : (s • u : Tests) x = 0 := by simp [u,hx]
    unfold conformal
    rw [g.scalarCurvature_rescale_of_finrank_eq_two (Fact.out (p := finrank ℝ B = 2))
      _ _ (φ := (s • u : Tests)) (fun _ ↦ rfl)]
    change (Real.exp (2 * (s • u : Tests) x))⁻¹ *
      (g.scalarCurvature x - 2 * laplaceBeltrami IB (s • ⇑u) x) / 2 = _
    rw [hz, mul_zero, Real.exp_zero, inv_one, one_mul, laplaceBeltrami_smul IB s hu]
    ring

variable [CompactSpace M]

theorem smooth_base_orbit (z : g.Sphere) :
    ContMDiff 𝓘(ℝ) IB ∞ (fun t : ℝ ↦ g.base (g.flow t z)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  have hp : ContMDiff 𝓘(ℝ) (𝓘(ℝ).prod (IB).tangent) ∞
      (fun t : ℝ ↦ (t,z.val)) := contMDiff_id.prodMk contMDiff_const
  have ht := (UnitTangent.smooth_sprayFlow (I := IB) (M := M)).comp hp
  have hπ : ContMDiff (IB).tangent IB ∞
      (fun v : TangentBundle IB M ↦ v.proj) := Bundle.contMDiff_proj _
  exact hπ.comp ht

/-- The point and its full trajectory agree in the fixed tangent bundle. -/
theorem square_same_orbit (z : g.Sphere) (f : Tests)
    (hf : ∀ t, f (g.base (g.flow t z)) = 0) (s : ℝ) :
    let h := g.conformal (s • (f * f))
    ∃ w : h.Sphere, w.val = z.val ∧ ∀ t, (h.flow t w).val = (g.flow t z).val := by
  let h := g.conformal (s • (f * f))
  have hz : f z.val.proj = 0 := by simpa using! hf 0
  let w : h.Sphere := ⟨z.val, (h.unit_iff _).mpr (by
    simp [h, conformal_inner, hz, g.unit_inner])⟩
  refine ⟨w,rfl,fun t ↦ ?_⟩
  apply metricSprayFlow_eq (g := g) (h := h) (z := z.val)
  intro r
  apply metricSpray_rescale
  · change Real.exp (2 * (s * (f (g.base (g.flow r z)) * f (g.base (g.flow r z))))) = 1
    simp [hf]
  · exact density_square_deriv f s _ (hf r)

end Grassmannian.SmoothMetric
