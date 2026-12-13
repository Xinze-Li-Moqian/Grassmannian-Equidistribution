module

public import GrassmannianEquidistribution.Analysis.Distribution.AnalyticTransport
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.HardySeries
public import GrassmannianEquidistribution.Dynamics.Flow.SmoothMotion
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Frame

/-!
# Flat geodesic flow in unwrapped angle coordinates

The explicit flow is (x,θ) ↦ (x + t(cos θ,sin θ),θ) in the constant
frame a,b. The entire real line serves as a time interval.
-/

@[expose] public section

noncomputable section

open Set Real TopologicalSpace MeasureTheory
open scoped ContDiff Distributions

namespace GrassmannianEquidistribution.Microlocal.FlatModel

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  (e : (B × ℝ) ≃L[ℝ] E) (a b : B)

def X (z : E) := cos (angleCoord e z) • e (a, 0) + sin (angleCoord e z) • e (b, 0)

theorem X_eq : X e a b = geodesicField e (fun _ ↦ a) (fun _ ↦ b) 0 0 := by
  funext z
  simp [X, geodesicField, rotateFrame, liftField]

theorem smooth_X : ContDiff ℝ ∞ (X e a b) :=
  ((contDiff_cos.comp (angleCoord e).contDiff).smul contDiff_const).add
    ((contDiff_sin.comp (angleCoord e).contDiff).smul contDiff_const)

theorem X_line (z : E) (s : ℝ) : X e a b (z + s • X e a b z) = X e a b z := by
  simp [X]

def translation (s : ℝ) : E ≃ₜ E where
  toFun z := z + s • X e a b z
  invFun z := z + (-s) • X e a b z
  left_inv z := by simp [X_line]
  right_inv z := by
    dsimp only
    rw [X_line]
    simp
  continuous_toFun := continuous_id.add ((smooth_X e a b).continuous.const_smul _)
  continuous_invFun := continuous_id.add ((smooth_X e a b).continuous.const_smul _)

/-- A jointly smooth motion of the entire Euclidean chart. -/
def motion : SmoothMotion ⊤ (⊤ : Opens E) ⊤ (X e a b) where
  e s := (translation e a b s).toOpenPartialHomeomorph
  smooth s := (contDiff_id.add (contDiff_const.smul (smooth_X e a b))).contDiffOn
  inverse s := (contDiff_id.add (contDiff_const.smul (smooth_X e a b))).contDiffOn
  source _ := Set.Subset.rfl
  maps _ _ _ := trivial
  joint := (contDiff_snd.add (contDiff_fst.smul ((smooth_X e a b).comp contDiff_snd))).contDiffOn
  tube := univ
  isOpen := isOpen_univ
  image _ _ _ _ := trivial
  target _ _ := trivial
  invJoint := (contDiff_snd.add
    (contDiff_fst.neg.smul ((smooth_X e a b).comp contDiff_snd))).contDiffOn
  ode s _ z _ := by
    change HasDerivAt (fun t ↦ z + t • X e a b z) (X e a b (z + s • X e a b z)) s
    rw [X_line]
    simpa using ((hasDerivAt_id' s).smul_const (X e a b z)).const_add z

theorem motion_zero : (motion e a b).e 0 = OpenPartialHomeomorph.refl E := by
  apply OpenPartialHomeomorph.ext
  · intro z
    change z + (0 : ℝ) • X e a b z = z
    simp
  · intro z
    change z + (-(0 : ℝ)) • X e a b z = z
    simp
  · rfl

theorem surface_frame (span : ∀ w, ∃ r s : ℝ, w = r • a + s • b) (x : B) :
    SurfaceFrameAt x 0 (fun _ ↦ a) (fun _ ↦ b) 0 0 := by
  refine ⟨differentiableAt_const _, differentiableAt_const _, differentiableAt_const _,
    differentiableAt_const _, span, ?_, ?_⟩ <;> simp [VectorField.lieBracket]

variable [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]

theorem solves (he : MeasurePreserving e volume volume) :
    SolvesAnalyticTransport (hardySeries ⊤ e) (X e a b) := by
  let v := ![e (a, 0), e (b, 0)]
  let f : Fin 2 → E → ℝ := ![fun z ↦ cos (angleCoord e z), fun z ↦ sin (angleCoord e z)]
  have hf (i : Fin 2) : AnalyticOnNhd ℝ (f i) (⊤ : Opens E) := by
    intro z _
    fin_cases i
    · exact Real.analyticAt_cos.comp ((angleCoord e).analyticAt z)
    · exact Real.analyticAt_sin.comp ((angleCoord e).analyticAt z)
  refine ⟨2, v, f, hf, fun z _ ↦ ?_, ?_⟩
  · rw [Fin.sum_univ_two]
    rfl
  · apply Finset.sum_eq_zero
    intro i _
    have hv : angleCoord e (v i) = 0 := by fin_cases i <;> simp [v]
    rw [hardySeries_horizontal _ he hv, map_zero]

end GrassmannianEquidistribution.Microlocal.FlatModel
