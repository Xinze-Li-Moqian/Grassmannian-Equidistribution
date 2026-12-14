-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Polar.lean (last changed 7f9e95840, sha256 c52260dfb267920e19eb0331c709bca59619548146d5032d6e210cf41d77624b).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Intrinsic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.ArctanDeriv

/-!
# Angular coordinates on the unit circle of a tangent plane

The branch centred at δ measures angles in (δ − π/2, δ + π/2). Changing
a positive frame is a translation modulo 2π, never a reflection.
-/

@[expose] public noncomputable section

open Bundle Real Set
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution.Surface

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]
  (s : Fin 2 → Π x : M, TangentSpace I x) (x : M)

theorem direction_add (δ t : ℝ) :
    direction s x (δ + t) = cos t • direction s x δ + sin t • normal s x δ := by
  rw [direction, direction, normal, cos_add, sin_add]
  module

variable [RiemannianBundle (fun x : M ↦ TangentSpace I x)]

def polarAngle (δ : ℝ) (v : TangentSpace I x) : ℝ :=
  δ + arctan (inner ℝ (normal s x δ) v / inner ℝ (direction s x δ) v)

theorem polarAngle_mem (δ : ℝ) (v : TangentSpace I x) :
    polarAngle s x δ v - δ ∈ Ioo (-(π / 2)) (π / 2) := by
  rw [polarAngle, add_sub_cancel_left]
  exact arctan_mem_Ioo _

variable {s x} {δ θ : ℝ} {v : TangentSpace I x}

theorem inner_direction (ho : Orthonormal ℝ (fun i ↦ s i x)) (δ θ : ℝ) :
    inner ℝ (direction s x δ) (direction s x θ) = cos (θ - δ) ∧
    inner ℝ (normal s x δ) (direction s x θ) = sin (θ - δ) := by
  simp only [direction, normal, inner_add_left, inner_add_right, real_inner_smul_left,
    real_inner_smul_right, orthonormal_iff_ite.mp ho, sin_sub, cos_sub]
  norm_num
  ring

theorem polarAngle_direction (ho : Orthonormal ℝ (fun i ↦ s i x))
    (h : θ - δ ∈ Ioo (-(π / 2)) (π / 2)) :
    polarAngle s x δ (direction s x θ) = θ := by
  rw [polarAngle, (inner_direction ho δ θ).1, (inner_direction ho δ θ).2,
    ← tan_eq_sin_div_cos, arctan_tan h.1 h.2, add_sub_cancel]

theorem exists_direction [IsManifold I 1 M] {U : Set M} {n : ℕ∞ω} (hs : IsLocalFrameOn I B n s U)
    (hx : x ∈ U) (ho : Orthonormal ℝ (fun i ↦ s i x)) (hv : ‖v‖ = 1) :
    ∃ θ, direction s x θ = v := by
  let z : ℂ := ⟨inner ℝ (s 0 x) v, inner ℝ (s 1 x) v⟩
  have he : z.re • s 0 x + z.im • s 1 x = v := by
    simpa only [Fin.sum_univ_two] using hs.sum_inner_smul_eq hx ho v
  have hn : ‖z‖ = 1 := by
    have h : ‖z‖ ^ 2 = 1 := by
      rw [Complex.sq_norm, Complex.normSq_apply]
      have h' := congrArg (inner ℝ · v) he
      rw [inner_add_left, real_inner_smul_left, real_inner_smul_left, real_inner_self_eq_norm_sq,
        hv, one_pow] at h'
      exact h'
    nlinarith [norm_nonneg z]
  refine ⟨z.arg, ?_⟩
  have hc := Complex.norm_mul_cos_arg z
  have ht := Complex.norm_mul_sin_arg z
  rw [hn, one_mul] at hc ht
  rwa [direction, hc, ht]

private theorem trig_branch {t : ℝ} (ht : 0 < cos t) :
    cos (arctan (tan t)) = cos t ∧ sin (arctan (tan t)) = sin t := by
  have he : cos (arctan (tan t)) = cos t := by
    have hsq : cos (arctan (tan t)) ^ 2 = cos t ^ 2 := by
      rw [cos_sq_arctan, one_div, inv_one_add_tan_sq ht.ne']
    nlinarith [cos_arctan_pos (tan t)]
  have ht' := tan_arctan (tan t)
  rw [tan_eq_sin_div_cos, he] at ht'
  conv_rhs at ht' => rw [tan_eq_sin_div_cos]
  exact ⟨he, (div_left_inj₀ ht.ne').mp ht'⟩

theorem direction_polarAngle [IsManifold I 1 M] {U : Set M} {n : ℕ∞ω} (hs : IsLocalFrameOn I B n s U)
    (hx : x ∈ U) (ho : Orthonormal ℝ (fun i ↦ s i x)) (hv : ‖v‖ = 1)
    (h : 0 < inner ℝ (direction s x δ) v) :
    direction s x (polarAngle s x δ v) = v := by
  obtain ⟨θ, rfl⟩ := exists_direction hs hx ho hv
  obtain ⟨hc, ht⟩ := inner_direction ho δ θ
  rw [hc] at h
  obtain ⟨hc', ht'⟩ := trig_branch h
  rw [polarAngle, hc, ht, ← tan_eq_sin_div_cos, direction_add, hc', ht',
    ← direction_add, add_sub_cancel]

/-- Common angular increments act identically in any two positive frames. -/
theorem direction_add_congr [FiniteDimensional ℝ B] [IsManifold I 1 M]
    (o : TauCeti.Manifold.Orientation I M (Fin 2))
    {s' : Fin 2 → Π x : M, TangentSpace I x}
    (ho : Orthonormal ℝ (fun i ↦ s i x))
    (hp : TauCeti.riemannianVolumeForm o x (fun i ↦ s i x) = 1)
    (ho' : Orthonormal ℝ (fun i ↦ s' i x))
    (hp' : TauCeti.riemannianVolumeForm o x (fun i ↦ s' i x) = 1)
    (he : direction s x θ = direction s' x δ) (t : ℝ) :
    direction s x (θ + t) = direction s' x (δ + t) := by
  rw [direction_add, direction_add, normal_eq_quarterTurn o ho hp,
    normal_eq_quarterTurn o ho' hp', he]

end GrassmannianEquidistribution.Surface
