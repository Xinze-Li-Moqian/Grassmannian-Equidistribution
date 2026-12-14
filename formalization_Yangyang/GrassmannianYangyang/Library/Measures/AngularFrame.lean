module

-- Adapted from the local proof in formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/AngularFrame.lean.

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Liouville
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Radial
import GrassmannianEquidistribution.Paper.Definitions.Measures.Transport

/-!
# Angular integration after radial identification in `lem:closed-graph`

The unit circle for the variable metric is parametrized using either
component of the orthogonal frame space.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Measures

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)

open MeasureTheory Module Real

local notation "Θ" => AddCircle (2 * π)
variable [Fact (finrank ℝ B = 2)] (r : SmoothMetric B M)

theorem angular_frame_on_reference (g : SmoothMetric B M) (x : M)
    (u v : TangentSpace IB x)
    (hu : g.inner x u u = 1) (hv : g.inner x v v = 1) (h : g.inner x u v = 0) :
    ∃ f : Θ → r.Sphere,
      (g.angular x).map (g.radial r) =
        (@AddCircle.haarAddCircle (2 * π) _).toProbabilityMeasure.map f ∧
      ∀ θ, let w := (angularVector θ).re • u + (angularVector θ).im • v
           w ≠ 0 ∧ (f θ).val = r.normalizeVector (TotalSpace.mk' B x w) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : MeasurableSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereMeasurable
  have : BorelSpace (UnitTangent 𝓘(ℝ, B) M) := g.sphereBorel
  let b : Fin 2 → TangentSpace IB x := ![u, v]
  have ho : Orthonormal ℝ b := by
    rw [orthonormal_iff_ite]
    intro i j
    change g.inner x (b i) (b j) = _
    fin_cases i <;> fin_cases j <;> simp [b, hu, hv, h, g.symm x v u]
  have he : Fintype.card (Fin 2) = finrank ℝ (TangentSpace IB x) :=
    (Fintype.card_fin _).trans (Fact.out : finrank ℝ B = 2).symm
  let e := OrthonormalBasis.mk ho (ho.linearIndependent.span_eq_top_of_card_eq_finrank he).ge
  let p : OrthonormalFrameBundle ℝ B (fun y : M ↦ TangentSpace IB y) ℂ :=
    ⟨x, Complex.isometryOfOrthonormal e⟩
  have hf : g.angular x = UnitTangent.framedLaw p := UnitTangent.angularLaw_eq p
  refine ⟨(g.radial r) ∘ UnitTangent.framedDirection p, ?_, ?_⟩
  · rw [hf]
    exact map_probability_comp _ (UnitTangent.continuous_framedDirection_at p).measurable
      (g.radial r).continuous.measurable
  · intro θ
    have heq : (UnitTangent.framedDirection p θ).val =
        TotalSpace.mk' B x ((angularVector θ).re • u + (angularVector θ).im • v) := by
      apply TotalSpace.mk_inj.mpr
      change Complex.isometryOfOrthonormal e (angularVector θ) = _
      simp [Complex.isometryOfOrthonormal_apply, e, b]
    constructor
    · have hn := g.unit_ne_zero (UnitTangent.framedDirection p θ)
      rw [heq] at hn
      exact hn
    · exact congrArg r.normalizeVector heq

end GrassmannianYangyang.Library.Measures
