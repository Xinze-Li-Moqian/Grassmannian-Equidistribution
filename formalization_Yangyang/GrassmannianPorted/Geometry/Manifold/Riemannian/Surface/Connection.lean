-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Connection.lean (last changed 7f9e95840, sha256 5460fc544c230f8b41d2061f9cf028634bd2be54dd4185dc3565d07b9c8a50c2).
-- Declarations keep their original names; see campaign/migration.md.
module

public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Metric.RankTwo
import TauCeti.Geometry.Manifold.DifferentialForm.VectorField
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Polarization

/-!
# The two structure equations in a moving orthonormal frame

We use the Levi-Civita connection of the given metric. The indices of
the connection form are input first, so the rotation rate of the frame
is the entry with indices 0, 1. Gaussian curvature is half the scalar
curvature. This gives a single curvature function on chart overlaps.
-/

@[expose] public section

noncomputable section

open Bundle CovariantDerivative VectorField Set Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ B H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x)]
  {s : Fin 2 → Π x : M, TangentSpace I x} {U : Set M} {x : M}
  (hs : IsLocalFrameOn I B ∞ s U) (hU : IsOpen U)
  (ho : ∀ y ∈ U, Orthonormal ℝ (fun i ↦ s i y))

local notation "D" => leviCivitaConnection I M

/-- The two scalar coefficients of the connection one-form in the moving frame. -/
def spin (s : Fin 2 → Π x : M, TangentSpace I x) (i : Fin 2) (x : M) : ℝ :=
  inner ℝ (s 1 x) (D (s 0) x (s i x))

include hs hU in
theorem contMDiffOn_spin (i : Fin 2) : ContMDiffOn I 𝓘(ℝ) ∞ (spin s i) U := by
  exact ContMDiffOn.inner_bundle (E := fun x : M ↦ TangentSpace I x) (b := id)
    (v := s 1) (w := fun y ↦ D (s 0) y (s i y)) (hs.contMDiffOn 1)
    (contMDiffOn_leviCivitaConnection_apply (n := ∞) (m := ∞) (k := ∞) hU
      le_rfl le_rfl (hs.contMDiffOn i) (hs.contMDiffOn 0))

include hs hU ho

/-- Both columns of the connection matrix, evaluated on an arbitrary vector. -/
theorem covariant_frame (hx : x ∈ U) (v : TangentSpace I x) :
    D (s 0) x v = inner ℝ (s 1 x) (D (s 0) x v) • s 1 x ∧
    D (s 1) x v = -inner ℝ (s 1 x) (D (s 0) x v) • s 0 x := by
  have hcov := isMetricCompatible_leviCivitaConnection (M := M) I
  have hd := hs.coeff_covariantDerivative_self_eq_zero (by simp) hU ho hcov x
  have ha := hs.coeff_covariantDerivative_swap (by simp) hU ho hcov x 0 1 v
  have h (i : Fin 2) := hs.sum_inner_smul_eq hx (ho x hx) (D (s i) x v)
  constructor
  · simpa only [Fin.sum_univ_two, ← hs.coeff_eq_inner hx (ho x hx), hd, zero_smul,
      zero_add] using (h 0).symm
  · simpa only [Fin.sum_univ_two, ← hs.coeff_eq_inner hx (ho x hx), hd, ha, zero_smul,
      add_zero] using (h 1).symm

/-- Vanishing torsion in the moving frame. -/
theorem bracket (hx : x ∈ U) :
    mlieBracket I (s 0) (s 1) x =
      (-spin s 0 x) • s 0 x + (-spin s 1 x) • s 1 x := by
  have ht := (torsion_eq_zero_iff D).mp (torsion_leviCivitaConnection_eq_zero I)
    ((hs.contMDiffAt hU hx 0).mdifferentiableAt (by simp))
    ((hs.contMDiffAt hU hx 1).mdifferentiableAt (by simp))
  rw [← ht, (covariant_frame hs hU ho hx (s 0 x)).2,
    (covariant_frame hs hU ho hx (s 1 x)).1, sub_eq_add_neg, ← neg_smul]
  rfl

variable [T2Space M]

/-- The scalar curl of the connection in a noncommuting frame. -/
theorem curvature (hx : x ∈ U) :
    mvfderiv I (spin s 1) x (s 0 x) - mvfderiv I (spin s 0) x (s 1 x) +
      spin s 0 x ^ 2 + spin s 1 x ^ 2 = -((D).scalarCurvature x / 2) := by
  have hcov := isMetricCompatible_leviCivitaConnection (M := M) I
  have : ContMDiffCovariantDerivative D 1 :=
    ⟨contMDiffCovariantDerivativeOn_leviCivitaConnection (m := ∞) (k := ∞) isOpen_univ
      (by simp) (by simp)⟩
  have : ContMDiffCovariantDerivativeOn B 1 (D).toFun U :=
    contMDiffCovariantDerivativeOn_leviCivitaConnection (m := ∞) (k := ∞) hU
      (by simp) (by simp)
  have he := hs.mextDeriv_connectionForm_eq_neg_sectionalCurvature hU ho hcov hx
  have hdim : Module.finrank ℝ (TangentSpace I x) = 2 := by
    simpa using Module.finrank_eq_card_basis (hs.toBasisAt hx)
  have hi : LinearIndependent ℝ ![s 0 x, s 1 x] := by
    convert hs.linearIndependent hx using 1
    exact FinVec.etaExpand_eq fun i ↦ s i x
  rw [((D).hasSectionalCurvatureAt_scalarCurvature_div_two hcov hdim).sectionalCurvature_eq _ _ hi,
    TauCeti.mextDeriv_apply_one
      ((hs.contMDiffAt_connectionForm D (by simp) hU hx 0 1).mdifferentiableAt one_ne_zero)
      ((hs.contMDiffAt hU hx 0).mdifferentiableAt (by simp))
      ((hs.contMDiffAt hU hx 1).mdifferentiableAt (by simp)),
    bracket hs hU ho hx] at he
  have eqn (i : Fin 2) :
      (fun y ↦ hs.connectionForm D 0 1 y ![s i y]) =ᶠ[𝓝 x] spin s i := by
    filter_upwards [hU.mem_nhds hx] with y hy
    simp only [IsLocalFrameOn.connectionForm_apply, Matrix.cons_val_zero,
      hs.coeff_eq_inner hy (ho y hy), spin]
  rw [(eqn 1).mvfderiv_eq, (eqn 0).mvfderiv_eq] at he
  simp only [IsLocalFrameOn.connectionForm_apply, Matrix.cons_val_zero,
    map_add, map_smul, hs.coeff_eq_inner hx (ho x hx), inner_add_right,
    real_inner_smul_right] at he
  unfold spin at he ⊢
  linear_combination he

end GrassmannianEquidistribution.Surface
