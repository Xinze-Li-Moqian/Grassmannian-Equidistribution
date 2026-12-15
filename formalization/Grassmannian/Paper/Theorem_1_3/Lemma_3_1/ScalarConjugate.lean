module

public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Geometry.Jacobi.Fundamental
import Grassmannian.Geometry.Jacobi.MorseIndex
import Grassmannian.Paper.Preliminaries.NegativeIndex

@[expose] public noncomputable section

open Bundle Set TauCeti.Manifold TopologicalSpace MeasureTheory
open scoped ContDiff Manifold Distributions

namespace Grassmannian.Surfaces

universe u v

/-- One negative test forces a zero of a normalized scalar solution.
The three observation times may be chosen independently of the test. -/
theorem scalar_of_negative {K b : ℝ → ℝ} (hK : Continuous K)
    (hb : ContDiff ℝ ∞ b) (hs : HasCompactSupport b)
    (hn : (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) < 0) :
    ∃ s, ScalarConjugate K s := by
  obtain ⟨a, ha⟩ := (show IsCompact (tsupport b) from hs).bddBelow
  obtain ⟨r, hr⟩ := (show IsCompact (tsupport b) from hs).bddAbove
  let f : 𝓓((⟨Ioo (a-1) (r+1), isOpen_Ioo⟩ : Opens ℝ), ℝ) :=
    ⟨b, hb, hs, fun _ ht ↦ ⟨(sub_one_lt _).trans_le (ha ht), (hr ht).trans_lt (lt_add_one _)⟩⟩
  have H := fundamental_of_continuous hK (a-1)
  refine ⟨_, H.conjugate_iff.mpr ?_⟩
  by_contra hzero
  exact hn.not_ge (scalar_index_nonneg_of_ne_zero_Ioo hK
    (fun r hr h0 ↦ hzero ⟨r, hr.1, h0⟩)
    (fun r _ ↦ (H.right r).1.hasDerivAt) (fun r _ ↦ (H.right r).2) f)

/-- Geometric conjugacy supplies the negative test used by both obstructions. -/
theorem scalar_of_conjugate
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (Module.finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [ConnectedSpace M]
    (g : SmoothMetric B M) (z : UnitSphere g)
    (hz : HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))) :
    ∃ s, ScalarConjugate
      (fun t ↦ g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2) s := by
  obtain ⟨b, hb, hs, hn⟩ := (conjugateDirection_iff_negativeIndex g z).mp hz
  exact scalar_of_negative ((g.continuous_scalarCurvature.div_const 2).comp
    ((baseProjection g).continuous.comp ((geodesicFlow g).continuous continuous_id continuous_const)))
    hb hs hn

end Grassmannian.Surfaces
