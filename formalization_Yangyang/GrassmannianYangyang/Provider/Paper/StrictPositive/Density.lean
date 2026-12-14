module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Jacobian
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Analytic
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Motion
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart

/-!
# Intrinsic frame density, divergence-free geodesic vector field, and time-map Jacobian

For any oriented analytic angular frame `c : AngularFrame o ω` on a closed oriented real-analytic
surface, the base orthonormal frame pullback `(v₀, v₁)` defines a strictly positive real-analytic
density `frameDensity o c w = |det [v₀, v₁]|⁻¹` on `c.target L`.

We prove unconditionally (without any external Liouville axiom):
1. `frameDensity` is strictly positive and real-analytic on `c.target L`.
2. Chart overlaps transform `frameDensity` by `|(fderiv ℝ τ w).det|`.
3. `div_E (frameDensity • c.X L) = 0` on `c.target L` via `SurfaceFrameAt.torsion`.
4. Any local geodesic `SmoothMotion` preserves `frameDensity (m.e s x) * |(fderiv ℝ (m.e s) x).det|`
   via the 3D Liouville determinant ODE formula `d/ds det(De_s) = (div X) det(De_s)`.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TopologicalSpace Module VectorField
open scoped ContDiff Manifold Topology RealInnerProductSpace

namespace GrassmannianYangyang.Provider.StrictPositive

open GrassmannianEquidistribution.Surface GrassmannianEquidistribution.Microlocal

section OrthogonalFrameChange

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

omit [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
/-- Two orthonormal surface frames at the same point `p ∈ c.U ∩ d.U` are related by a `2 × 2`
orthogonal matrix `R` (`Rᵀ R = 1`). Kept in a section without `[InnerProductSpace ℝ B]` so the
unique inner product on `TangentSpace 𝓘(ℝ, B) p` is the Riemannian metric. -/
private theorem exists_orthogonal_frame_change
    {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
    (c d : AngularFrame o ω) {p : M} (hpc : p ∈ c.U) (hpd : p ∈ d.U) :
    ∃ R : Matrix (Fin 2) (Fin 2) ℝ, R.transpose * R = 1 ∧
      ∀ j : Fin 2, d.s j p = R 0 j • c.s 0 p + R 1 j • c.s 1 p := by
  let R : Matrix (Fin 2) (Fin 2) ℝ :=
    !![inner ℝ (c.s 0 p) (d.s 0 p), inner ℝ (c.s 0 p) (d.s 1 p);
       inner ℝ (c.s 1 p) (d.s 0 p), inner ℝ (c.s 1 p) (d.s 1 p)]
  have hexp (u : TangentSpace 𝓘(ℝ, B) p) :
      u = inner ℝ (c.s 0 p) u • c.s 0 p + inner ℝ (c.s 1 p) u • c.s 1 p := by
    have hsum := c.smooth_frame.sum_inner_smul_eq hpc (c.ortho _ hpc) u
    rw [Fin.sum_univ_two] at hsum
    exact hsum.symm
  refine ⟨R, ?_, fun j ↦ ?_⟩
  · have hinner (i j : Fin 2) : inner ℝ (d.s i p) (d.s j p) =
        inner ℝ (c.s 0 p) (d.s i p) * inner ℝ (c.s 0 p) (d.s j p) +
        inner ℝ (c.s 1 p) (d.s i p) * inner ℝ (c.s 1 p) (d.s j p) := by
      conv_lhs => rw [hexp (d.s i p), hexp (d.s j p)]
      simp only [inner_add_left, inner_add_right, inner_smul_left, inner_smul_right, conj_trivial]
      have ho0 := (c.ortho _ hpc).1 0
      have ho1 := (c.ortho _ hpc).1 1
      have h01 := (c.ortho _ hpc).2 (show (0 : Fin 2) ≠ 1 by decide)
      have h10 := (c.ortho _ hpc).2 (show (1 : Fin 2) ≠ 0 by decide)
      rw [real_inner_self_eq_norm_sq, ho0, one_pow]
      rw [real_inner_self_eq_norm_sq, ho1, one_pow]
      rw [h01, h10]
      ring
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.mul_apply, Matrix.transpose_apply, Fin.sum_univ_two, R, Matrix.of_apply,
        Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.one_apply_eq,
        Matrix.one_apply_ne, ne_eq, Fin.isValue, Fin.zero_eta, Fin.mk_one, zero_ne_one,
        one_ne_zero, not_false_eq_true]
    · rw [← hinner 0 0, real_inner_self_eq_norm_sq, (d.ortho _ hpd).1 0, one_pow]
    · rw [← hinner 0 1, (d.ortho _ hpd).2 (show (0 : Fin 2) ≠ 1 by decide)]
    · rw [← hinner 1 0, (d.ortho _ hpd).2 (show (1 : Fin 2) ≠ 0 by decide)]
    · rw [← hinner 1 1, real_inner_self_eq_norm_sq, (d.ortho _ hpd).1 1, one_pow]
  · fin_cases j <;> exact hexp _

end OrthogonalFrameChange

section LinearAlgebra2D3D

/-- 2D basis divergence-determinant identity:
for `Δ = a₀ b₁ - a₁ b₀` and `[a, b] = (-p) a + (-q) b`,
`Δ * div a - DΔ(a) = q * Δ` and `Δ * div b - DΔ(b) = -p * Δ`. -/
private theorem div_det_identities_2d {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] (bB : OrthonormalBasis (Fin 2) ℝ B)
    {x : B} {K : ℝ} {a b : B → B} {p q : B → ℝ}
    (h : SurfaceFrameAt x K a b p q) :
    let Δ : B → ℝ := fun y ↦
      ⟪bB 0, a y⟫ * ⟪bB 1, b y⟫ - ⟪bB 1, a y⟫ * ⟪bB 0, b y⟫
    Δ x * (∑ i : Fin 2, ⟪bB i, fderiv ℝ a x (bB i)⟫) - fderiv ℝ Δ x (a x) = q x * Δ x ∧
    Δ x * (∑ i : Fin 2, ⟪bB i, fderiv ℝ b x (bB i)⟫) - fderiv ℝ Δ x (b x) = -p x * Δ x := by
  intro Δ
  let r0 : B →L[ℝ] ℝ := innerSL ℝ (bB 0)
  let r1 : B →L[ℝ] ℝ := innerSL ℝ (bB 1)
  have hΔ_eq : Δ = fun y ↦ r0 (a y) * r1 (b y) - r1 (a y) * r0 (b y) := rfl
  have hda0 : HasFDerivAt (fun y ↦ r0 (a y)) (r0.comp (fderiv ℝ a x)) x :=
    r0.hasFDerivAt.comp x h.da.hasFDerivAt
  have hda1 : HasFDerivAt (fun y ↦ r1 (a y)) (r1.comp (fderiv ℝ a x)) x :=
    r1.hasFDerivAt.comp x h.da.hasFDerivAt
  have hdb0 : HasFDerivAt (fun y ↦ r0 (b y)) (r0.comp (fderiv ℝ b x)) x :=
    r0.hasFDerivAt.comp x h.db.hasFDerivAt
  have hdb1 : HasFDerivAt (fun y ↦ r1 (b y)) (r1.comp (fderiv ℝ b x)) x :=
    r1.hasFDerivAt.comp x h.db.hasFDerivAt
  have hDΔ : HasFDerivAt Δ
      ((r0 (a x) • (r1.comp (fderiv ℝ b x)) + r1 (b x) • (r0.comp (fderiv ℝ a x))) -
       (r1 (a x) • (r0.comp (fderiv ℝ b x)) + r0 (b x) • (r1.comp (fderiv ℝ a x)))) x := by
    rw [hΔ_eq]
    exact (hda0.mul hdb1).sub (hda1.mul hdb0)
  have hfΔ (v : B) : fderiv ℝ Δ x v =
      r0 (a x) * r1 (fderiv ℝ b x v) + r1 (b x) * r0 (fderiv ℝ a x v) -
      (r1 (a x) * r0 (fderiv ℝ b x v) + r0 (b x) * r1 (fderiv ℝ a x v)) := by
    rw [hDΔ.fderiv]
    rfl
  have hdecomp (w : B) : w = r0 w • bB 0 + r1 w • bB 1 := by
    have hsum := (bB.sum_repr' w).symm
    rw [Fin.sum_univ_two] at hsum
    exact hsum
  have hlin (L : B →L[ℝ] B) (w : B) : L w = r0 w • L (bB 0) + r1 w • L (bB 1) := by
    conv_lhs => rw [hdecomp w]
    simp only [map_add, map_smul]
  have htors0 : r0 (fderiv ℝ b x (a x)) - r0 (fderiv ℝ a x (b x)) =
      (-p x) * r0 (a x) + (-q x) * r0 (b x) := by
    have ht := congrArg r0 h.torsion
    simp only [lieBracket, map_sub, map_add, map_smul, smul_eq_mul] at ht
    exact ht
  have htors1 : r1 (fderiv ℝ b x (a x)) - r1 (fderiv ℝ a x (b x)) =
      (-p x) * r1 (a x) + (-q x) * r1 (b x) := by
    have ht := congrArg r1 h.torsion
    simp only [lieBracket, map_sub, map_add, map_smul, smul_eq_mul] at ht
    exact ht
  have hba0 : r0 (fderiv ℝ b x (a x)) =
      r0 (a x) * r0 (fderiv ℝ b x (bB 0)) + r1 (a x) * r0 (fderiv ℝ b x (bB 1)) := by
    rw [hlin (fderiv ℝ b x) (a x)]; simp only [map_add, map_smul, smul_eq_mul]
  have hba1 : r1 (fderiv ℝ b x (a x)) =
      r0 (a x) * r1 (fderiv ℝ b x (bB 0)) + r1 (a x) * r1 (fderiv ℝ b x (bB 1)) := by
    rw [hlin (fderiv ℝ b x) (a x)]; simp only [map_add, map_smul, smul_eq_mul]
  have hab0 : r0 (fderiv ℝ a x (b x)) =
      r0 (b x) * r0 (fderiv ℝ a x (bB 0)) + r1 (b x) * r0 (fderiv ℝ a x (bB 1)) := by
    rw [hlin (fderiv ℝ a x) (b x)]; simp only [map_add, map_smul, smul_eq_mul]
  have hab1 : r1 (fderiv ℝ a x (b x)) =
      r0 (b x) * r1 (fderiv ℝ a x (bB 0)) + r1 (b x) * r1 (fderiv ℝ a x (bB 1)) := by
    rw [hlin (fderiv ℝ a x) (b x)]; simp only [map_add, map_smul, smul_eq_mul]
  have haa0 : r0 (fderiv ℝ a x (a x)) =
      r0 (a x) * r0 (fderiv ℝ a x (bB 0)) + r1 (a x) * r0 (fderiv ℝ a x (bB 1)) := by
    rw [hlin (fderiv ℝ a x) (a x)]; simp only [map_add, map_smul, smul_eq_mul]
  have haa1 : r1 (fderiv ℝ a x (a x)) =
      r0 (a x) * r1 (fderiv ℝ a x (bB 0)) + r1 (a x) * r1 (fderiv ℝ a x (bB 1)) := by
    rw [hlin (fderiv ℝ a x) (a x)]; simp only [map_add, map_smul, smul_eq_mul]
  have hbb0 : r0 (fderiv ℝ b x (b x)) =
      r0 (b x) * r0 (fderiv ℝ b x (bB 0)) + r1 (b x) * r0 (fderiv ℝ b x (bB 1)) := by
    rw [hlin (fderiv ℝ b x) (b x)]; simp only [map_add, map_smul, smul_eq_mul]
  have hbb1 : r1 (fderiv ℝ b x (b x)) =
      r0 (b x) * r1 (fderiv ℝ b x (bB 0)) + r1 (b x) * r1 (fderiv ℝ b x (bB 1)) := by
    rw [hlin (fderiv ℝ b x) (b x)]; simp only [map_add, map_smul, smul_eq_mul]
  constructor
  · rw [Fin.sum_univ_two, hfΔ (a x)]
    change (r0 (a x) * r1 (b x) - r1 (a x) * r0 (b x)) *
      (r0 (fderiv ℝ a x (bB 0)) + r1 (fderiv ℝ a x (bB 1))) -
      (r0 (a x) * r1 (fderiv ℝ b x (a x)) + r1 (b x) * r0 (fderiv ℝ a x (a x)) -
        (r1 (a x) * r0 (fderiv ℝ b x (a x)) + r0 (b x) * r1 (fderiv ℝ a x (a x)))) =
      q x * (r0 (a x) * r1 (b x) - r1 (a x) * r0 (b x))
    linear_combination -r0 (a x) * htors1 + r1 (a x) * htors0
      - r0 (a x) * hab1 + r1 (a x) * hab0 - r1 (b x) * haa0 + r0 (b x) * haa1
  · rw [Fin.sum_univ_two, hfΔ (b x)]
    change (r0 (a x) * r1 (b x) - r1 (a x) * r0 (b x)) *
      (r0 (fderiv ℝ b x (bB 0)) + r1 (fderiv ℝ b x (bB 1))) -
      (r0 (a x) * r1 (fderiv ℝ b x (b x)) + r1 (b x) * r0 (fderiv ℝ a x (b x)) -
        (r1 (a x) * r0 (fderiv ℝ b x (b x)) + r0 (b x) * r1 (fderiv ℝ a x (b x)))) =
      -p x * (r0 (a x) * r1 (b x) - r1 (a x) * r0 (b x))
    linear_combination -r0 (b x) * htors1 + r1 (b x) * htors0
      + r0 (b x) * hba1 - r1 (b x) * hba0 - r0 (a x) * hbb1 + r1 (a x) * hbb0

/-- 3×3 Liouville determinant derivative formula:
if `A'(t) = B * A(t)` for 3×3 real matrices, then `(det A)'(t) = tr(B) * det A(t)`. -/
private theorem hasDerivAt_det_fin_three {A : ℝ → Matrix (Fin 3) (Fin 3) ℝ}
    {B : Matrix (Fin 3) (Fin 3) ℝ} {t : ℝ}
    (hA : ∀ i j, HasDerivAt (fun s ↦ A s i j) ((B * A t) i j) t) :
    HasDerivAt (fun s ↦ (A s).det) ((B 0 0 + B 1 1 + B 2 2) * (A t).det) t := by
  have hdet (s : ℝ) : (A s).det =
      A s 0 0 * (A s 1 1 * A s 2 2 - A s 1 2 * A s 2 1) -
      A s 0 1 * (A s 1 0 * A s 2 2 - A s 1 2 * A s 2 0) +
      A s 0 2 * (A s 1 0 * A s 2 1 - A s 1 1 * A s 2 0) := by
    rw [Matrix.det_fin_three]; ring
  simp_rw [hdet]
  have h1 := ((hA 0 0).mul (((hA 1 1).mul (hA 2 2)).sub ((hA 1 2).mul (hA 2 1))))
  have h2 := ((hA 0 1).mul (((hA 1 0).mul (hA 2 2)).sub ((hA 1 2).mul (hA 2 0))))
  have h3 := ((hA 0 2).mul (((hA 1 0).mul (hA 2 1)).sub ((hA 1 1).mul (hA 2 0))))
  have hsum : HasDerivAt
      (fun s ↦ A s 0 0 * (A s 1 1 * A s 2 2 - A s 1 2 * A s 2 1) -
        A s 0 1 * (A s 1 0 * A s 2 2 - A s 1 2 * A s 2 0) +
        A s 0 2 * (A s 1 0 * A s 2 1 - A s 1 1 * A s 2 0))
      (((B * A t) 0 0 * (A t 1 1 * A t 2 2 - A t 1 2 * A t 2 1) +
        A t 0 0 * ((B * A t) 1 1 * A t 2 2 + A t 1 1 * (B * A t) 2 2 -
          ((B * A t) 1 2 * A t 2 1 + A t 1 2 * (B * A t) 2 1))) -
       ((B * A t) 0 1 * (A t 1 0 * A t 2 2 - A t 1 2 * A t 2 0) +
        A t 0 1 * ((B * A t) 1 0 * A t 2 2 + A t 1 0 * (B * A t) 2 2 -
          ((B * A t) 1 2 * A t 2 0 + A t 1 2 * (B * A t) 2 0))) +
       ((B * A t) 0 2 * (A t 1 0 * A t 2 1 - A t 1 1 * A t 2 0) +
        A t 0 2 * ((B * A t) 1 0 * A t 2 1 + A t 1 0 * (B * A t) 2 1 -
          ((B * A t) 1 1 * A t 2 0 + A t 1 1 * (B * A t) 2 0)))) t :=
    (h1.sub h2).add h3
  convert hsum using 1
  simp only [Matrix.mul_apply, Fin.sum_univ_three]
  ring

end LinearAlgebra2D3D

section BasisDefs

/-- Fixed orthonormal basis of the 2-dimensional model space `B`. -/
def baseBasis (B : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] : OrthonormalBasis (Fin 2) ℝ B :=
  (stdOrthonormalBasis ℝ B).reindex (finCongr Fact.out)

/-- Fixed orthonormal basis of the 3-dimensional angular-chart model space `WithLp 2 (B × ℝ)`. -/
def chartBasis (B : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] :
    OrthonormalBasis (Fin 3) ℝ (WithLp 2 (B × ℝ)) :=
  OrthonormalBasis.mkOfOrthogonalEqBot
    (v := ![WithLp.toLp 2 (baseBasis B 0, (0 : ℝ)),
            WithLp.toLp 2 (baseBasis B 1, (0 : ℝ)),
            WithLp.toLp 2 ((0 : B), (1 : ℝ))])
    (by
      rw [orthonormal_iff_ite]
      intro i j
      fin_cases i <;> fin_cases j <;>
        simp [WithLp.prod_inner_apply, (baseBasis B).orthonormal.1,
          (baseBasis B).orthonormal.2 (show (0 : Fin 2) ≠ 1 by decide),
          (baseBasis B).orthonormal.2 (show (1 : Fin 2) ≠ 0 by decide)])
    (by
      rw [Submodule.eq_bot_iff]
      intro w hw
      rw [Submodule.mem_orthogonal] at hw
      have h0 := hw _ (Submodule.subset_span ⟨0, rfl⟩)
      have h1 := hw _ (Submodule.subset_span ⟨1, rfl⟩)
      have h2 := hw _ (Submodule.subset_span ⟨2, rfl⟩)
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two] at h0 h1 h2
      have hb : w.fst = 0 := by
        apply (baseBasis B).repr.injective
        ext i
        fin_cases i
        · simpa [WithLp.prod_inner_apply, OrthonormalBasis.repr_apply_apply] using h0
        · simpa [WithLp.prod_inner_apply, OrthonormalBasis.repr_apply_apply] using h1
      have ha : w.snd = 0 := by
        simpa [WithLp.prod_inner_apply] using h2
      apply (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).injective
      exact Prod.ext hb ha)

/-- First base basis vector of `chartBasis B`. -/
@[simp] theorem chartBasis_zero (B : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] :
    chartBasis B 0 =
      (ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ))
        (baseBasis B 0, (0 : ℝ)) := by
  simp [chartBasis]
/-- Second base basis vector of `chartBasis B`. -/
@[simp] theorem chartBasis_one (B : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] :
    chartBasis B 1 =
      (ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ))
        (baseBasis B 1, (0 : ℝ)) := by
  simp [chartBasis]
/-- Angular basis vector `L (0, 1)` of `chartBasis B`. -/
@[simp] theorem chartBasis_two (B : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] :
    chartBasis B 2 =
      (ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ))
        ((0 : B), (1 : ℝ)) := by
  simp [chartBasis]

end BasisDefs

section FrameDensity

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ω M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

variable [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

/-- Signed determinant of the coordinate pullback of the orthonormal frame of `c`. -/
def frameDet (c : AngularFrame o ω) (x : B) : ℝ :=
  let f := (chartAt B c.center).symm
  let v0 : B := mpullback IB IB f (c.s 0) x
  let v1 : B := mpullback IB IB f (c.s 1) x
  ⟪baseBasis B 0, v0⟫ * ⟪baseBasis B 1, v1⟫ - ⟪baseBasis B 1, v0⟫ * ⟪baseBasis B 0, v1⟫

/-- Strictly positive real-analytic Liouville area density in the angular chart `c`:
`ρ_c(w) = |det [v₀(x), v₁(x)]|⁻¹`. -/
def frameDensity (c : AngularFrame o ω) (w : E) : ℝ :=
  |frameDet o c (baseCoord L w)|⁻¹

/-- The frame determinant `frameDet o c` is nonvanishing on `c.target L`. -/
theorem frameDet_ne_zero (c : AngularFrame o ω) {w : E} (hw : w ∈ c.target L) :
    frameDet o c (baseCoord L w) ≠ 0 := by
  let f := (chartAt B c.center).symm
  let x := baseCoord L w
  let v0 : B := mpullback IB IB f (c.s 0) x
  let v1 : B := mpullback IB IB f (c.s 1) x
  have hspan : ∀ u : B, ∃ r s : ℝ, u = r • v0 + s • v1 :=
    (c.frame_equations L hw).span
  let Mmat : Matrix (Fin 2) (Fin 2) ℝ :=
    !![⟪baseBasis B 0, v0⟫, ⟪baseBasis B 0, v1⟫;
       ⟪baseBasis B 1, v0⟫, ⟪baseBasis B 1, v1⟫]
  have hdet : frameDet o c x = Mmat.det := by
    simp only [frameDet, Mmat, Matrix.det_fin_two, Matrix.of_apply, Matrix.cons_val',
      Matrix.cons_val_zero, Matrix.cons_val_one, f, x, v0, v1]
    ring
  rw [hdet]
  intro h0
  obtain ⟨r0, s0, hr0⟩ := hspan (baseBasis B 0)
  obtain ⟨r1, s1, hr1⟩ := hspan (baseBasis B 1)
  let Nmat : Matrix (Fin 2) (Fin 2) ℝ := !![r0, r1; s0, s1]
  have hMN : Mmat * Nmat = 1 := by
    ext i j
    have heq (u : B) (r s : ℝ) (hu : u = r • v0 + s • v1) (k : Fin 2) :
        ⟪baseBasis B k, v0⟫ * r + ⟪baseBasis B k, v1⟫ * s = ⟪baseBasis B k, u⟫ := by
      rw [hu, inner_add_right, inner_smul_right, inner_smul_right]; ring
    fin_cases i <;> fin_cases j <;>
      simp only [Mmat, Nmat, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply,
        Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.one_apply_eq,
        Matrix.one_apply_ne, ne_eq, Fin.isValue, Fin.zero_eta, Fin.mk_one, zero_ne_one,
        one_ne_zero, not_false_eq_true]
    · rw [heq _ r0 s0 hr0 0, real_inner_self_eq_norm_sq, (baseBasis B).orthonormal.1 0, one_pow]
    · rw [heq _ r1 s1 hr1 0, (baseBasis B).orthonormal.2 (show (0 : Fin 2) ≠ 1 by decide)]
    · rw [heq _ r0 s0 hr0 1, (baseBasis B).orthonormal.2 (show (1 : Fin 2) ≠ 0 by decide)]
    · rw [heq _ r1 s1 hr1 1, real_inner_self_eq_norm_sq, (baseBasis B).orthonormal.1 1, one_pow]
  have h1 := congrArg Matrix.det hMN
  rw [Matrix.det_mul, Matrix.det_one, h0, zero_mul] at h1
  exact zero_ne_one h1

/-- The frame density `frameDensity o c` is strictly positive on `c.target L`. -/
theorem frameDensity_pos (c : AngularFrame o ω) {w : E} (hw : w ∈ c.target L) :
    0 < frameDensity o c w :=
  inv_pos.mpr (abs_pos.mpr (frameDet_ne_zero o c hw))

omit [T2Space M] [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
/-- `frameDet o c` is real-analytic at the base coordinate of any chart point. -/
theorem analyticAt_frameDet (c : AngularFrame o ω) {w : E} (hw : w ∈ c.target L) :
    AnalyticAt ℝ (frameDet o c) (baseCoord L w) := by
  let f := (chartAt B c.center).symm
  have hv (i : Fin 2) : AnalyticAt ℝ (mpullback IB IB f (c.s i)) (baseCoord L w) :=
    (contMDiffAt_vectorSpace_iff_contDiffAt.mp
      ((c.frame.contMDiffAt c.isOpen hw.2.1 i).mpullback_vectorField_preimage
        (c.analytic_base L hw) (c.invertible_base L hw) le_rfl)).analyticAt
  let r0 : B →L[ℝ] ℝ := innerSL ℝ (baseBasis B 0)
  let r1 : B →L[ℝ] ℝ := innerSL ℝ (baseBasis B 1)
  have ha0 : AnalyticAt ℝ (fun x ↦ r0 (mpullback IB IB f (c.s 0) x)) (baseCoord L w) :=
    (r0.analyticAt _).comp (hv 0)
  have ha1 : AnalyticAt ℝ (fun x ↦ r1 (mpullback IB IB f (c.s 0) x)) (baseCoord L w) :=
    (r1.analyticAt _).comp (hv 0)
  have hb0 : AnalyticAt ℝ (fun x ↦ r0 (mpullback IB IB f (c.s 1) x)) (baseCoord L w) :=
    (r0.analyticAt _).comp (hv 1)
  have hb1 : AnalyticAt ℝ (fun x ↦ r1 (mpullback IB IB f (c.s 1) x)) (baseCoord L w) :=
    (r1.analyticAt _).comp (hv 1)
  exact (ha0.mul hb1).sub (ha1.mul hb0)

/-- The frame density `frameDensity o c` is real-analytic on `c.target L`. -/
theorem analyticOnNhd_frameDensity (c : AngularFrame o ω) :
    AnalyticOnNhd ℝ (frameDensity o c) (c.target L) := by
  intro w hw
  have hdet : AnalyticAt ℝ (fun y : E ↦ frameDet o c (baseCoord L y)) w :=
    (analyticAt_frameDet o c hw).comp ((baseCoord L).analyticAt w)
  have hne : frameDet o c (baseCoord L w) ≠ 0 := frameDet_ne_zero o c hw
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hev : frameDensity o c =ᶠ[𝓝 w] fun y ↦ (-(frameDet o c (baseCoord L y)))⁻¹ := by
      filter_upwards [hdet.continuousAt.eventually (Iio_mem_nhds hlt)] with y hy
      simp [frameDensity, abs_of_neg hy]
    exact (hdet.neg.inv (neg_ne_zero.mpr hne)).congr hev.symm
  · have hev : frameDensity o c =ᶠ[𝓝 w] fun y ↦ (frameDet o c (baseCoord L y))⁻¹ := by
      filter_upwards [hdet.continuousAt.eventually (Ioi_mem_nhds hgt)] with y hy
      simp [frameDensity, abs_of_pos hy]
    exact (hdet.inv hne).congr hev.symm

/-- The reciprocal frame density `(frameDensity o c)⁻¹` is real-analytic on `c.target L`. -/
theorem analyticOnNhd_inv_frameDensity (c : AngularFrame o ω) :
    AnalyticOnNhd ℝ (fun w ↦ (frameDensity o c w)⁻¹) (c.target L) :=
  fun w hw ↦ (analyticOnNhd_frameDensity o c w hw).inv (frameDensity_pos o c hw).ne'

omit [Fact (finrank ℝ B = 2)] [T2Space M] in
/-- Pullback of frame `d` along a chart overlap expressed as `Dβ` times an orthogonal combination
of the pullback of frame `c`. -/
private theorem frame_pullback_overlap (c d : AngularFrame o ω) {w : E}
    (hw : w ∈ ((c.chart L).symm.trans (d.chart L)).source) :
    let β := (chartAt B c.center).symm.trans (chartAt B d.center)
    let fc := (chartAt B c.center).symm
    let fd := (chartAt B d.center).symm
    let x := baseCoord L w
    ∃ R : Matrix (Fin 2) (Fin 2) ℝ, R.transpose * R = 1 ∧ ∀ j : Fin 2,
      (mpullback IB IB fd (d.s j) (β x) : B) =
        R 0 j • fderiv ℝ β x (mpullback IB IB fc (c.s 0) x) +
        R 1 j • fderiv ℝ β x (mpullback IB IB fc (c.s 1) x) := by
  let τ := (c.chart L).symm.trans (d.chart L)
  let β := (chartAt B c.center).symm.trans (chartAt B d.center)
  let fc := (chartAt B c.center).symm
  let fd := (chartAt B d.center).symm
  let x := baseCoord L w
  have hxy : baseCoord L (τ w) = β x := c.base_change L d hw
  have hx_ov : x ∈ c.baseOverlap d := c.base_overlap L d hw
  have hxc : fc x ∈ c.U := hx_ov.2.1
  have hxd : fc x ∈ d.U := hx_ov.2.2
  have hfdy : fd (β x) = fc x := (chartAt B d.center).left_inv (d.sub hxd)
  have hcomp : ∀ u : B, (mfderiv IB IB fd (β x) (fderiv ℝ β x u) : B) = mfderiv IB IB fc x u := by
    have hβ_mem : x ∈ β.source := c.baseOverlap_subset d hx_ov
    have hfd_at : MDifferentiableAt IB IB fd (β x) :=
      ((contMDiffOn_chart_symm (I := IB) (n := ω)).contMDiffAt
        ((chartAt B d.center).open_target.mem_nhds
          ((chartAt B d.center).map_source (d.sub hxd)))).mdifferentiableAt (by simp)
    have hβ_at : DifferentiableAt ℝ β x :=
      (TauCeti.contDiffAt_symm_trans_of_mem_maximalAtlas
        (IsManifold.chart_mem_maximalAtlas (I := IB) (n := ω) _)
        (IsManifold.chart_mem_maximalAtlas _) hβ_mem).differentiableAt (by simp)
    have hev : fd ∘ β =ᶠ[𝓝 x] fc := by
      filter_upwards [β.open_source.eventually_mem hβ_mem] with u hu
      exact (chartAt B d.center).left_inv hu.2
    have hchain := mfderiv_comp x hfd_at hβ_at.mdifferentiableAt
    have h1 : mfderiv IB IB (fd ∘ β) x = mfderiv IB IB fc x := hev.mfderiv_eq
    intro u
    have hu := congrArg (fun T : TangentSpace IB x →L[ℝ] TangentSpace IB (fd (β x)) ↦ (T u : B))
      hchain.symm
    have hβu : mfderiv IB IB β x u = fderiv ℝ β x u := by rw [mfderiv_eq_fderiv]; rfl
    change (mfderiv IB IB fd (β x) (mfderiv IB IB β x u) : B) =
      (mfderiv IB IB (fd ∘ β) x u : B) at hu
    rw [hβu] at hu
    rw [hu]
    exact congrArg (fun T : TangentSpace IB x →L[ℝ] TangentSpace IB (fc x) ↦ (T u : B)) h1
  obtain ⟨R, hR_orth, hR_eq⟩ := exists_orthogonal_frame_change c d hxc hxd
  refine ⟨R, hR_orth, fun j ↦ ?_⟩
  have hinv_d : (mfderiv IB IB fd (β x)).IsInvertible := by
    rw [← hxy]; exact d.invertible_base L (τ.map_source hw).1
  have hinv_c : (mfderiv IB IB fc x).IsInvertible := c.invertible_base L hw.1
  apply hinv_d.injective
  have hmp : mfderiv IB IB fd (β x) (mpullback IB IB fd (d.s j) (β x)) = d.s j (fd (β x)) := by
    rw [mpullback_apply, hinv_d.self_apply_inverse]
  rw [hmp]
  let u0 : TangentSpace IB (β x) := fderiv ℝ β x (mpullback IB IB fc (c.s 0) x)
  let u1 : TangentSpace IB (β x) := fderiv ℝ β x (mpullback IB IB fc (c.s 1) x)
  have hadd : mfderiv IB IB fd (β x) (R 0 j • u0 + R 1 j • u1) =
      R 0 j • mfderiv IB IB fd (β x) u0 + R 1 j • mfderiv IB IB fd (β x) u1 := by
    rw [map_add, map_smul, map_smul]
  change (d.s j (fd (β x)) : B) = (mfderiv IB IB fd (β x) (R 0 j • u0 + R 1 j • u1) : B)
  rw [hadd]
  have hstep (i : Fin 2) :
      (mfderiv IB IB fd (β x) (fderiv ℝ β x (mpullback IB IB fc (c.s i) x)) : B) =
      (c.s i (fc x) : B) :=
    (hcomp (mpullback IB IB fc (c.s i) x)).trans (by
      change (mfderiv IB IB fc x (mpullback IB IB fc (c.s i) x) : B) = _
      rw [mpullback_apply, hinv_c.self_apply_inverse])
  change (d.s j (fd (β x)) : B) =
    R 0 j • (mfderiv IB IB fd (β x) (fderiv ℝ β x (mpullback IB IB fc (c.s 0) x)) : B) +
    R 1 j • (mfderiv IB IB fd (β x) (fderiv ℝ β x (mpullback IB IB fc (c.s 1) x)) : B)
  rw [hstep 0, hstep 1]
  have hdj : (d.s j (fd (β x)) : B) = (d.s j (fc x) : B) := by
    change (fun p : M ↦ (d.s j p : B)) (fd (β x)) = (fun p : M ↦ (d.s j p : B)) (fc x)
    rw [hfdy]
  rw [hdj]
  exact hR_eq j

/-- Chart-overlap transformation law for `frameDensity`:
`frameDensity o c w = frameDensity o d (τ w) * |(fderiv ℝ τ w).det|`. -/
theorem frameDensity_change (c d : AngularFrame o ω) {w : E}
    (hw : w ∈ ((c.chart L).symm.trans (d.chart L)).source) :
    frameDensity o c w =
      frameDensity o d (((c.chart L).symm.trans (d.chart L)) w) *
        |(fderiv ℝ ((c.chart L).symm.trans (d.chart L)) w).det| := by
  let τ := (c.chart L).symm.trans (d.chart L)
  let β := (chartAt B c.center).symm.trans (chartAt B d.center)
  let fc := (chartAt B c.center).symm
  let fd := (chartAt B d.center).symm
  let x := baseCoord L w
  have hxy : baseCoord L (τ w) = β x := c.base_change L d hw
  have hdet_τ : (fderiv ℝ τ w).det = (fderiv ℝ β x).det := c.det_change L d hw
  obtain ⟨R, hR_orth, hpush⟩ := frame_pullback_overlap o c d hw
  let Mc : Matrix (Fin 2) (Fin 2) ℝ :=
    !![⟪baseBasis B 0, (mpullback IB IB fc (c.s 0) x : B)⟫,
       ⟪baseBasis B 0, (mpullback IB IB fc (c.s 1) x : B)⟫;
       ⟪baseBasis B 1, (mpullback IB IB fc (c.s 0) x : B)⟫,
       ⟪baseBasis B 1, (mpullback IB IB fc (c.s 1) x : B)⟫]
  let Md : Matrix (Fin 2) (Fin 2) ℝ :=
    !![⟪baseBasis B 0, (mpullback IB IB fd (d.s 0) (β x) : B)⟫,
       ⟪baseBasis B 0, (mpullback IB IB fd (d.s 1) (β x) : B)⟫;
       ⟪baseBasis B 1, (mpullback IB IB fd (d.s 0) (β x) : B)⟫,
       ⟪baseBasis B 1, (mpullback IB IB fd (d.s 1) (β x) : B)⟫]
  let Dβ : Matrix (Fin 2) (Fin 2) ℝ :=
    LinearMap.toMatrix (baseBasis B).toBasis (baseBasis B).toBasis (fderiv ℝ β x).toLinearMap
  have hMd_eq : Md = Dβ * Mc * R := by
    have hcol (u : B) (k : Fin 2) :
        ⟪baseBasis B k, fderiv ℝ β x u⟫ =
          Dβ k 0 * ⟪baseBasis B 0, u⟫ + Dβ k 1 * ⟪baseBasis B 1, u⟫ := by
      have h1 := LinearMap.toMatrix_mulVec_repr (baseBasis B).toBasis (baseBasis B).toBasis
        (fderiv ℝ β x).toLinearMap u
      have h2 := congrFun h1 k
      simpa [Dβ, Matrix.mulVec, dotProduct, Fin.sum_univ_two,
        OrthonormalBasis.repr_apply_apply] using h2.symm
    ext i j
    fin_cases j
    · have hp := congrArg (fun u : B ↦ ⟪baseBasis B i, u⟫) (hpush 0)
      rw [inner_add_right, inner_smul_right, inner_smul_right,
        hcol (mpullback IB IB fc (c.s 0) x : B) i,
        hcol (mpullback IB IB fc (c.s 1) x : B) i] at hp
      fin_cases i <;>
        simp only [Md, Mc, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply,
          Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Fin.isValue,
          Fin.zero_eta, Fin.mk_one] at hp ⊢ <;>
        linarith
    · have hp := congrArg (fun u : B ↦ ⟪baseBasis B i, u⟫) (hpush 1)
      rw [inner_add_right, inner_smul_right, inner_smul_right,
        hcol (mpullback IB IB fc (c.s 0) x : B) i,
        hcol (mpullback IB IB fc (c.s 1) x : B) i] at hp
      fin_cases i <;>
        simp only [Md, Mc, Matrix.mul_apply, Fin.sum_univ_two, Matrix.of_apply,
          Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one, Fin.isValue,
          Fin.zero_eta, Fin.mk_one] at hp ⊢ <;>
        linarith
  have hdetR_abs : |R.det| = 1 := by
    have hsq : R.det ^ 2 = 1 := by
      have h1 := congrArg Matrix.det hR_orth
      rw [Matrix.det_mul, Matrix.det_transpose, Matrix.det_one] at h1
      nlinarith
    nlinarith [sq_abs R.det, abs_nonneg R.det]
  have hdet_rel : |frameDet o d (β x)| = |(fderiv ℝ τ w).det| * |frameDet o c x| := by
    have hMc_det : Mc.det = frameDet o c x := by
      simp only [Mc, frameDet, Matrix.det_fin_two, Matrix.of_apply, Matrix.cons_val',
        Matrix.cons_val_zero, Matrix.cons_val_one, fc, x]
      ring
    have hMd_det : Md.det = frameDet o d (β x) := by
      simp only [Md, frameDet, Matrix.det_fin_two, Matrix.of_apply, Matrix.cons_val',
        Matrix.cons_val_zero, Matrix.cons_val_one, fd]
      ring
    have hDβ_det : Dβ.det = (fderiv ℝ β x).det :=
      LinearMap.det_toMatrix (baseBasis B).toBasis (fderiv ℝ β x).toLinearMap
    rw [← hMd_det, hMd_eq, Matrix.det_mul, Matrix.det_mul, abs_mul, abs_mul,
      hdetR_abs, mul_one, hDβ_det, hMc_det, hdet_τ]
  have hne_d : |frameDet o d (β x)| ≠ 0 := by
    rw [← hxy]
    exact abs_ne_zero.mpr (frameDet_ne_zero o d (τ.map_source hw).1)
  change |frameDet o c x|⁻¹ = |frameDet o d (baseCoord L (τ w))|⁻¹ * |(fderiv ℝ τ w).det|
  rw [hxy, hdet_rel, mul_inv, mul_comm (|(fderiv ℝ τ w).det|⁻¹), mul_assoc,
    inv_mul_cancel₀ (by
      intro h0
      rw [h0, zero_mul] at hdet_rel
      exact hne_d hdet_rel), mul_one]

/-- Derivative of `frameDensity o c` in terms of `frameDet o c`. -/
private theorem fderiv_frameDensity (c : AngularFrame o ω) {w : E} (hw : w ∈ c.target L) (v : E) :
    fderiv ℝ (frameDensity o c) w v =
      -(frameDensity o c w / frameDet o c (baseCoord L w)) *
        fderiv ℝ (frameDet o c) (baseCoord L w) (baseCoord L v) := by
  let x := baseCoord L w
  have hdet_ne : frameDet o c x ≠ 0 := frameDet_ne_zero o c hw
  have hdet_da : DifferentiableAt ℝ (frameDet o c) x :=
    (analyticAt_frameDet o c hw).differentiableAt
  have hcomp : HasFDerivAt (fun y : E ↦ frameDet o c (baseCoord L y))
      ((fderiv ℝ (frameDet o c) x).comp (baseCoord L)) w := by
    change HasFDerivAt (frameDet o c ∘ baseCoord L) _ w
    exact hdet_da.hasFDerivAt.comp w (baseCoord L).hasFDerivAt
  rcases lt_or_gt_of_ne hdet_ne with hlt | hgt
  · have hev : frameDensity o c =ᶠ[𝓝 w] fun y ↦ (-(frameDet o c (baseCoord L y)))⁻¹ := by
      filter_upwards [hcomp.continuousAt.eventually (Iio_mem_nhds hlt)] with y hy
      simp [frameDensity, abs_of_neg hy]
    have hfd := ((hasDerivAt_inv (neg_ne_zero.mpr hdet_ne)).comp_hasFDerivAt w
      hcomp.neg).congr_of_eventuallyEq hev
    rw [hfd.fderiv]
    change (-((-frameDet o c x) ^ 2)⁻¹) * -(fderiv ℝ (frameDet o c) x (baseCoord L v)) =
      -(frameDensity o c w / frameDet o c x) * fderiv ℝ (frameDet o c) x (baseCoord L v)
    have hρ_val : frameDensity o c w = (-frameDet o c x)⁻¹ := by
      simp [frameDensity, x, abs_of_neg hlt]
    rw [hρ_val]
    field_simp [hdet_ne]
  · have hev : frameDensity o c =ᶠ[𝓝 w] fun y ↦ (frameDet o c (baseCoord L y))⁻¹ := by
      filter_upwards [hcomp.continuousAt.eventually (Ioi_mem_nhds hgt)] with y hy
      simp [frameDensity, abs_of_pos hy]
    have hfd := ((hasDerivAt_inv hdet_ne).comp_hasFDerivAt w hcomp).congr_of_eventuallyEq hev
    rw [hfd.fderiv]
    change (-(frameDet o c x ^ 2)⁻¹) * fderiv ℝ (frameDet o c) x (baseCoord L v) =
      -(frameDensity o c w / frameDet o c x) * fderiv ℝ (frameDet o c) x (baseCoord L v)
    have hρ_val : frameDensity o c w = (frameDet o c x)⁻¹ := by
      simp [frameDensity, x, abs_of_pos hgt]
    rw [hρ_val]
    field_simp [hdet_ne]

/-- Divergence of `frameDensity • c.X L` in `E` vanishes identically on `c.target L`. -/
theorem div_frameDensity_mul_X (c : AngularFrame o ω) {w : E} (hw : w ∈ c.target L) :
    ∑ i : Fin 3, fderiv ℝ (fun y ↦ frameDensity o c y * ⟪chartBasis B i, c.X L y⟫) w
      (chartBasis B i) = 0 := by
  let f := (chartAt B c.center).symm
  let a : B → B := mpullback IB IB f (c.s 0)
  let b : B → B := mpullback IB IB f (c.s 1)
  let p := spin c.s 0 ∘ f
  let q := spin c.s 1 ∘ f
  let x := baseCoord L w
  let θ := angleCoord L w
  have hsf : SurfaceFrameAt x (gaussianCurvature IB (c.decode L w).proj) a b p q :=
    c.frame_equations L hw
  have h2d := div_det_identities_2d (baseBasis B) hsf
  have hdet_ne : frameDet o c x ≠ 0 := frameDet_ne_zero o c hw
  have hρ_da : DifferentiableAt ℝ (frameDensity o c) w :=
    (analyticOnNhd_frameDensity o c w hw).differentiableAt
  have hX_da : DifferentiableAt ℝ (c.X L) w := (c.analytic_XH L hw).1.differentiableAt
  have hterm (i : Fin 3) :
      fderiv ℝ (fun y ↦ frameDensity o c y * ⟪chartBasis B i, c.X L y⟫) w (chartBasis B i) =
        fderiv ℝ (frameDensity o c) w (chartBasis B i) * ⟪chartBasis B i, c.X L w⟫ +
        frameDensity o c w * ⟪chartBasis B i, fderiv ℝ (c.X L) w (chartBasis B i)⟫ := by
    have hXi : HasFDerivAt (fun y ↦ ⟪chartBasis B i, c.X L y⟫)
        ((innerSL ℝ (chartBasis B i)).comp (fderiv ℝ (c.X L) w)) w :=
      (innerSL ℝ (chartBasis B i)).hasFDerivAt.comp w hX_da.hasFDerivAt
    have hp := hρ_da.hasFDerivAt.mul hXi
    change fderiv ℝ (frameDensity o c * fun y ↦ ⟪chartBasis B i, c.X L y⟫) w (chartBasis B i) = _
    rw [hp.fderiv]
    change frameDensity o c w * ⟪chartBasis B i, fderiv ℝ (c.X L) w (chartBasis B i)⟫ +
        ⟪chartBasis B i, c.X L w⟫ * fderiv ℝ (frameDensity o c) w (chartBasis B i) = _
    ring
  simp_rw [hterm, Finset.sum_add_distrib, ← Finset.mul_sum]
  have hsum1 : ∑ i : Fin 3, fderiv ℝ (frameDensity o c) w (chartBasis B i) *
      ⟪chartBasis B i, c.X L w⟫ = fderiv ℝ (frameDensity o c) w (c.X L w) := by
    conv_rhs => rw [← (chartBasis B).sum_repr' (c.X L w)]
    rw [map_sum]
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    rw [map_smul, smul_eq_mul, mul_comm]
  rw [hsum1, fderiv_frameDensity o c hw (c.X L w)]
  have hX_val : c.X L w =
      Real.cos θ • L (a x, -p x) + Real.sin θ • L (b x, -q x) := rfl
  have hbase_X : baseCoord L (c.X L w) = Real.cos θ • a x + Real.sin θ • b x := by
    rw [hX_val, map_add, map_smul, map_smul, baseCoord_apply, baseCoord_apply]
  have hdiv_X : ∑ i : Fin 3, ⟪chartBasis B i, fderiv ℝ (c.X L) w (chartBasis B i)⟫ =
      Real.cos θ * (∑ j : Fin 2, ⟪baseBasis B j, fderiv ℝ a x (baseBasis B j)⟫) +
      Real.sin θ * (∑ j : Fin 2, ⟪baseBasis B j, fderiv ℝ b x (baseBasis B j)⟫) +
      (Real.sin θ * p x - Real.cos θ * q x) := by
    have hX_fderiv (v : E) : fderiv ℝ (c.X L) w v =
        Real.cos θ • L (fderiv ℝ a x (baseCoord L v), -fderiv ℝ p x (baseCoord L v)) +
        Real.sin θ • L (fderiv ℝ b x (baseCoord L v), -fderiv ℝ q x (baseCoord L v)) +
        angleCoord L v • (-(Real.sin θ • L (a x, -p x)) + Real.cos θ • L (b x, -q x)) := by
      have ha_l := (hasFDerivAt_liftField L hsf.da hsf.dp).differentiableAt
      have hb_l := (hasFDerivAt_liftField L hsf.db hsf.dq).differentiableAt
      change fderiv ℝ (rotateFrame (angleCoord L) (liftField L a p) (liftField L b q)) w v = _
      rw [fderiv_rotateFrame (angleCoord L) ha_l hb_l,
        fderiv_liftField L hsf.da hsf.dp, fderiv_liftField L hsf.db hsf.dq,
        rotateNormal, neg_smul]
      rfl
    have hL_inner (u₁ u₂ : B) (t₁ t₂ : ℝ) :
        ⟪L (u₁, t₁), L (u₂, t₂)⟫ = ⟪u₁, u₂⟫ + t₁ * t₂ := by
      rw [WithLp.prod_inner_apply]
      change ⟪u₁, u₂⟫ + t₂ * t₁ = ⟪u₁, u₂⟫ + t₁ * t₂
      ring
    rw [Fin.sum_univ_three, Fin.sum_univ_two, Fin.sum_univ_two]
    simp only [chartBasis_zero, chartBasis_one, chartBasis_two, hX_fderiv,
      baseCoord_apply, angleCoord_apply, zero_smul, add_zero, map_zero, neg_zero,
      one_smul, inner_add_right, inner_neg_right, inner_smul_right, hL_inner,
      inner_zero_left, inner_zero_right, mul_zero, zero_mul, zero_add, one_mul]
    ring
  rw [hbase_X, map_add, map_smul, map_smul, hdiv_X]
  have h1 := h2d.1
  have h2 := h2d.2
  have hdet_eq : frameDet o c = fun y ↦
      ⟪baseBasis B 0, a y⟫ * ⟪baseBasis B 1, b y⟫ -
        ⟪baseBasis B 1, a y⟫ * ⟪baseBasis B 0, b y⟫ := rfl
  change -(frameDensity o c w / frameDet o c x) *
      (Real.cos θ * fderiv ℝ (frameDet o c) x (a x) +
       Real.sin θ * fderiv ℝ (frameDet o c) x (b x)) +
      frameDensity o c w * _ = 0
  rw [hdet_eq] at hdet_ne ⊢
  field_simp [hdet_ne]
  linear_combination frameDensity o c w * Real.cos θ * h1 + frameDensity o c w * Real.sin θ * h2

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] in
/-- Symmetry of mixed partials for a `SmoothMotion` gives the variational ODE
`d/ds (fderiv (m.e s) x v) = fderiv X (m.e t x) (fderiv (m.e t) x v)`. -/
private theorem hasDerivAt_fderiv_smoothMotion {I : Opens ℝ} {U Ω : Opens E} {X : E → E}
    (m : SmoothMotion I U Ω X) {t : ℝ} {x : E} (ht : t ∈ I) (hx : x ∈ U) (v : E) :
    HasDerivAt (fun s ↦ fderiv ℝ (m.e s) x v)
      (fderiv ℝ X (m.e t x) (fderiv ℝ (m.e t) x v)) t := by
  let F : ℝ × E → E := fun p ↦ m.e p.1 p.2
  have hF : ContDiffAt ℝ ∞ F (t, x) :=
    m.joint.contDiffAt ((I.isOpen.prod U.isOpen).mem_nhds
      (show (t, x) ∈ (I : Set ℝ) ×ˢ (U : Set E) from ⟨ht, hx⟩))
  have hsymm : fderiv ℝ (fun p ↦ fderiv ℝ F p (0, v)) (t, x) (1, 0) =
      fderiv ℝ (fun p ↦ fderiv ℝ F p (1, 0)) (t, x) (0, v) := by
    have h2 : ContDiffAt ℝ 2 F (t, x) := hF.of_le (by simp)
    have hs := h2.isSymmSndFDerivAt (by simp)
    have hdiff : DifferentiableAt ℝ (fderiv ℝ F) (t, x) :=
      (hF.fderiv_right (m := 1) (by simp)).differentiableAt (by simp)
    have hL (u w : ℝ × E) : fderiv ℝ (fun p ↦ fderiv ℝ F p u) (t, x) w =
        fderiv ℝ (fderiv ℝ F) (t, x) w u := by
      have h1 := (ContinuousLinearMap.apply ℝ E u).hasFDerivAt.comp (t, x) hdiff.hasFDerivAt
      exact congrArg (fun T : ℝ × E →L[ℝ] E ↦ T w) h1.fderiv
    rw [hL (0, v) (1, 0), hL (1, 0) (0, v)]
    exact hs (1, 0) (0, v)
  have hF_v (s : ℝ) (hs : s ∈ I) (y : E) (hy : y ∈ U) :
      fderiv ℝ F (s, y) (0, v) = fderiv ℝ (m.e s) y v := by
    have h1 := (m.joint.contDiffAt ((I.isOpen.prod U.isOpen).mem_nhds
      (show (s, y) ∈ (I : Set ℝ) ×ˢ (U : Set E) from ⟨hs, hy⟩))).differentiableAt (by simp)
    have h2 := h1.hasFDerivAt.comp y ((hasFDerivAt_const s y).prodMk (hasFDerivAt_id y))
    have hcomp_eq : F ∘ (fun z : E ↦ (s, z)) = fun z ↦ m.e s z := rfl
    rw [hcomp_eq] at h2
    have := congrArg (fun T : E →L[ℝ] E ↦ T v) h2.fderiv
    simpa [F] using this.symm
  have hF_t (s : ℝ) (hs : s ∈ I) (y : E) (hy : y ∈ U) :
      fderiv ℝ F (s, y) (1, 0) = X (m.e s y) := by
    have h1 := (m.joint.contDiffAt ((I.isOpen.prod U.isOpen).mem_nhds
      (show (s, y) ∈ (I : Set ℝ) ×ˢ (U : Set E) from ⟨hs, hy⟩))).differentiableAt (by simp)
    have h2 := h1.hasFDerivAt.comp s ((hasFDerivAt_id s).prodMk (hasFDerivAt_const y s))
    have h3 : HasDerivAt (fun r ↦ m.e r y) (fderiv ℝ F (s, y) (1, 0)) s := by
      have hcomp_eq : F ∘ (fun r : ℝ ↦ (r, y)) = fun r ↦ m.e r y := rfl
      have h2' := h2.hasDerivAt
      rw [show (fun x : ℝ ↦ (id x, y)) = fun r : ℝ ↦ (r, y) from rfl, hcomp_eq] at h2'
      simpa using h2'
    exact h3.unique (m.ode s hs y hy)
  have hLHS : HasDerivAt (fun s ↦ fderiv ℝ (m.e s) x v)
      (fderiv ℝ (fun p ↦ fderiv ℝ F p (0, v)) (t, x) (1, 0)) t := by
    have hdiff : DifferentiableAt ℝ (fun p ↦ fderiv ℝ F p (0, v)) (t, x) := by
      change DifferentiableAt ℝ (⇑(ContinuousLinearMap.apply ℝ E (0, v)) ∘ fderiv ℝ F) (t, x)
      exact ((ContinuousLinearMap.apply ℝ E (0, v)).contDiff.contDiffAt.comp (t, x)
        (hF.fderiv_right (m := 1) (by simp))).differentiableAt (by simp)
    have hd := (hdiff.hasFDerivAt.comp t
      ((hasFDerivAt_id t).prodMk (hasFDerivAt_const x t))).hasDerivAt
    refine hd.congr_of_eventuallyEq ?_
    filter_upwards [I.isOpen.mem_nhds ht] with s hs
    exact (hF_v s hs x hx).symm
  have hRHS : fderiv ℝ (fun p ↦ fderiv ℝ F p (1, 0)) (t, x) (0, v) =
      fderiv ℝ X (m.e t x) (fderiv ℝ (m.e t) x v) := by
    have hdiff : DifferentiableAt ℝ (fun p ↦ fderiv ℝ F p (1, 0)) (t, x) := by
      change DifferentiableAt ℝ (⇑(ContinuousLinearMap.apply ℝ E (1, 0)) ∘ fderiv ℝ F) (t, x)
      exact ((ContinuousLinearMap.apply ℝ E (1, 0)).contDiff.contDiffAt.comp (t, x)
        (hF.fderiv_right (m := 1) (by simp))).differentiableAt (by simp)
    have hd := hdiff.hasFDerivAt.comp x ((hasFDerivAt_const t x).prodMk (hasFDerivAt_id x))
    have hev : (fun y ↦ fderiv ℝ F (t, y) (1, 0)) =ᶠ[𝓝 x] (fun y ↦ X (m.e t y)) := by
      filter_upwards [U.isOpen.mem_nhds hx] with y hy
      exact hF_t t ht y hy
    have hX_diff : DifferentiableAt ℝ X (m.e t x) := by
      have hm_inv : DifferentiableAt ℝ (m.e t).symm (m.e t x) :=
        ((m.inverse t (m.e t x) ((m.e t).map_source (m.source t hx))).differentiableWithinAt
          (by simp)).differentiableAt
          ((m.e t).open_target.mem_nhds ((m.e t).map_source (m.source t hx)))
      have hdx : DifferentiableAt ℝ (fun y ↦ X (m.e t y)) ((m.e t).symm (m.e t x)) := by
        rw [(m.e t).left_inv (m.source t hx)]
        exact (hd.congr_of_eventuallyEq hev.symm).differentiableAt
      have hcomp := hdx.comp (m.e t x) hm_inv
      refine hcomp.congr_of_eventuallyEq ?_
      filter_upwards [(m.e t).open_target.mem_nhds ((m.e t).map_source (m.source t hx))] with y hy
      simp [(m.e t).right_inv hy]
    have hme_diff : DifferentiableAt ℝ (m.e t) x :=
      ((m.smooth t x (m.source t hx)).differentiableWithinAt (by simp)).differentiableAt
        ((m.e t).open_source.mem_nhds (m.source t hx))
    have hchain := hX_diff.hasFDerivAt.comp x hme_diff.hasFDerivAt
    have heq := (hd.congr_of_eventuallyEq hev.symm).unique hchain
    have := congrArg (fun T : E →L[ℝ] E ↦ T v) heq
    simpa using this
  rwa [hsymm, hRHS] at hLHS

/-- Along any geodesic `SmoothMotion` into an analytic angular frame `d`,
`s ↦ frameDensity o d (m.e s x) * |(fderiv ℝ (m.e s) x).det|` is constant on `I`. -/
theorem frameDensity_smoothMotion_const (d : AngularFrame o ω)
    {I : Opens ℝ} {U : Opens E} (hI : IsPreconnected (I : Set ℝ))
    (m : SmoothMotion I U (d.domain L) (d.X L)) {x : E} (hx : x ∈ U)
    {s₁ s₂ : ℝ} (hs₁ : s₁ ∈ I) (hs₂ : s₂ ∈ I) :
    frameDensity o d (m.e s₁ x) * |(fderiv ℝ (m.e s₁) x).det| =
      frameDensity o d (m.e s₂ x) * |(fderiv ℝ (m.e s₂) x).det| := by
  let g_fn : ℝ → ℝ := fun s ↦ frameDensity o d (m.e s x) * (fderiv ℝ (m.e s) x).det
  suffices hconst : g_fn s₁ = g_fn s₂ by
    have hpos1 : 0 < frameDensity o d (m.e s₁ x) := frameDensity_pos o d (m.maps s₁ hx)
    have hpos2 : 0 < frameDensity o d (m.e s₂ x) := frameDensity_pos o d (m.maps s₂ hx)
    have habs := congrArg abs hconst
    simpa only [g_fn, abs_mul, abs_of_pos hpos1, abs_of_pos hpos2] using habs
  have hderiv : ∀ s ∈ I, HasDerivAt g_fn 0 s := by
    intro s hs
    have hms : m.e s x ∈ d.target L := m.maps s hx
    let Amat (r : ℝ) : Matrix (Fin 3) (Fin 3) ℝ :=
      LinearMap.toMatrix (chartBasis B).toBasis (chartBasis B).toBasis
        (fderiv ℝ (m.e r) x).toLinearMap
    let Bmat : Matrix (Fin 3) (Fin 3) ℝ :=
      LinearMap.toMatrix (chartBasis B).toBasis (chartBasis B).toBasis
        (fderiv ℝ (d.X L) (m.e s x)).toLinearMap
    have hA_mat (r : ℝ) : (fderiv ℝ (m.e r) x).det = (Amat r).det :=
      (LinearMap.det_toMatrix (chartBasis B).toBasis (fderiv ℝ (m.e r) x).toLinearMap).symm
    have hA_entry (i j : Fin 3) :
        HasDerivAt (fun r ↦ Amat r i j) ((Bmat * Amat s) i j) s := by
      have h1 := (innerSL ℝ (chartBasis B i)).hasFDerivAt.comp_hasDerivAt s
        (hasDerivAt_fderiv_smoothMotion m hs hx (chartBasis B j))
      have h2 : (fun r ↦ Amat r i j) =
          (fun w ↦ innerSL ℝ (chartBasis B i) w) ∘
            (fun r ↦ fderiv ℝ (m.e r) x (chartBasis B j)) := by
        ext r
        simp [Amat, LinearMap.toMatrix_apply, OrthonormalBasis.repr_apply_apply]
      have h3 : (Bmat * Amat s) i j =
          innerSL ℝ (chartBasis B i)
            (fderiv ℝ (d.X L) (m.e s x) (fderiv ℝ (m.e s) x (chartBasis B j))) := by
        have hmul := LinearMap.toMatrix_comp (chartBasis B).toBasis (chartBasis B).toBasis
          (chartBasis B).toBasis (fderiv ℝ (d.X L) (m.e s x)).toLinearMap
          (fderiv ℝ (m.e s) x).toLinearMap
        rw [← hmul]
        simp [LinearMap.toMatrix_apply, OrthonormalBasis.repr_apply_apply]
      rw [h2, h3]
      exact h1
    have hdet_deriv : HasDerivAt (fun r ↦ (fderiv ℝ (m.e r) x).det)
        ((Bmat 0 0 + Bmat 1 1 + Bmat 2 2) * (fderiv ℝ (m.e s) x).det) s := by
      simp_rw [hA_mat]
      exact hasDerivAt_det_fin_three hA_entry
    have hρ_deriv : HasDerivAt (fun r ↦ frameDensity o d (m.e r x))
        (fderiv ℝ (frameDensity o d) (m.e s x) (d.X L (m.e s x))) s := by
      have hρ_fd := (analyticOnNhd_frameDensity o d _ hms).differentiableAt.hasFDerivAt
      exact hρ_fd.comp_hasDerivAt s (m.ode s hs x hx)
    have hprod := hρ_deriv.mul hdet_deriv
    have hdiv := div_frameDensity_mul_X o d hms
    have hX_da : DifferentiableAt ℝ (d.X L) (m.e s x) := (d.analytic_XH L hms).1.differentiableAt
    have hρ_da : DifferentiableAt ℝ (frameDensity o d) (m.e s x) :=
      (analyticOnNhd_frameDensity o d _ hms).differentiableAt
    have hdiv_exp : fderiv ℝ (frameDensity o d) (m.e s x) (d.X L (m.e s x)) +
        frameDensity o d (m.e s x) * (Bmat 0 0 + Bmat 1 1 + Bmat 2 2) = 0 := by
      have hterm (i : Fin 3) :
          fderiv ℝ (fun y ↦ frameDensity o d y * ⟪chartBasis B i, d.X L y⟫) (m.e s x)
            (chartBasis B i) =
          fderiv ℝ (frameDensity o d) (m.e s x) (chartBasis B i) *
            ⟪chartBasis B i, d.X L (m.e s x)⟫ +
          frameDensity o d (m.e s x) * Bmat i i := by
        have hXi : HasFDerivAt (fun y ↦ ⟪chartBasis B i, d.X L y⟫)
            ((innerSL ℝ (chartBasis B i)).comp (fderiv ℝ (d.X L) (m.e s x))) (m.e s x) :=
          (innerSL ℝ (chartBasis B i)).hasFDerivAt.comp (m.e s x) hX_da.hasFDerivAt
        change fderiv ℝ (frameDensity o d * fun y ↦ ⟪chartBasis B i, d.X L y⟫) (m.e s x)
          (chartBasis B i) = _
        rw [(hρ_da.hasFDerivAt.mul hXi).fderiv]
        change frameDensity o d (m.e s x) *
            ⟪chartBasis B i, fderiv ℝ (d.X L) (m.e s x) (chartBasis B i)⟫ +
          ⟪chartBasis B i, d.X L (m.e s x)⟫ *
            fderiv ℝ (frameDensity o d) (m.e s x) (chartBasis B i) = _
        have hBi : Bmat i i = ⟪chartBasis B i, fderiv ℝ (d.X L) (m.e s x) (chartBasis B i)⟫ := by
          simp [Bmat, LinearMap.toMatrix_apply, OrthonormalBasis.repr_apply_apply]
        rw [hBi]; ring
      simp_rw [hterm, Finset.sum_add_distrib, ← Finset.mul_sum] at hdiv
      have hsum1 : ∑ i : Fin 3, fderiv ℝ (frameDensity o d) (m.e s x) (chartBasis B i) *
          ⟪chartBasis B i, d.X L (m.e s x)⟫ =
          fderiv ℝ (frameDensity o d) (m.e s x) (d.X L (m.e s x)) := by
        conv_rhs => rw [← (chartBasis B).sum_repr' (d.X L (m.e s x))]
        rw [map_sum]
        refine Finset.sum_congr rfl fun i _ ↦ ?_
        rw [map_smul, smul_eq_mul, mul_comm]
      rw [hsum1, Fin.sum_univ_three] at hdiv
      exact hdiv
    convert hprod using 1
    linear_combination -(fderiv ℝ (m.e s) x).det * hdiv_exp
  have hconv : Convex ℝ (I : Set ℝ) := hI.convex
  exact hconv.is_const_of_fderivWithin_eq_zero
    (fun s hs ↦ (hderiv s hs).differentiableAt.differentiableWithinAt)
    (fun s hs ↦ by
      rw [fderivWithin_of_isOpen I.isOpen hs, (hderiv s hs).hasFDerivAt.fderiv]
      ext; simp)
    hs₁ hs₂

end FrameDensity

end GrassmannianYangyang.Provider.StrictPositive
