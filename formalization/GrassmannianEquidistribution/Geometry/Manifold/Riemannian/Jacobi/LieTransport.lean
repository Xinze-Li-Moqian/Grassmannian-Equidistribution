module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Jacobi.Cotangent
public import Mathlib.Analysis.Calculus.VectorField
public import Mathlib.Analysis.InnerProductSpace.Adjoint
import Mathlib.Analysis.InnerProductSpace.Calculus

/-!
# The Lie bracket in cotangent transport

In a fixed target chart near time t, y is the position and A is the
inverse differential, taking vectors at y back to the starting chart.
The equation for A is the inverse variational equation.
-/

public section

open Filter VectorField
open scoped InnerProduct RealInnerProductSpace Topology

namespace GrassmannianEquidistribution.Microlocal

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- Differentiate a transported pairing, keeping track of the sign
in the bracket [X,W] = DW X − DX W. -/
theorem hasDerivAt_cotangent_pairing {t : ℝ} {y : ℝ → E} {A : ℝ → E →L[ℝ] E}
    {X W : E → E} (hy : HasDerivAt y (X (y t)) t)
    (hA : HasDerivAt A (-(A t).comp (fderiv ℝ X (y t))) t)
    (hW : DifferentiableAt ℝ W (y t)) (ξ : E) :
    HasDerivAt (fun s ↦ ⟪W (y s), ((A s)†) ξ⟫)
      ⟪lieBracket ℝ X W (y t), ((A t)†) ξ⟫ t := by
  have hd := hA.clm_apply (hW.hasFDerivAt.comp_hasDerivAt t hy)
  have h := hd.inner ℝ (hasDerivAt_const t ξ)
  simp only [Function.comp_apply, inner_zero_right, zero_add] at h
  simp only [ContinuousLinearMap.adjoint_inner_right, lieBracket, sub_eq_neg_add, map_add, map_neg]
  exact h

/-- The two scalar transport equations follow from the bracket
relations and the variational equation in any fixed chart near each time.
Only paired values need agree on overlaps. -/
theorem jacobiTransport_of_local_charts {K : ℝ → ℝ} {X H V η : ℝ → E} (ξ : E)
    (hframe : ∀ t, Submodule.span ℝ ({X t, H t, V t} : Set E) = ⊤)
    (h : ∀ t, ∃ (y : ℝ → E) (A : ℝ → E →L[ℝ] E) (Y G W : E → E),
      HasDerivAt y (Y (y t)) t ∧ HasDerivAt A (-(A t).comp (fderiv ℝ Y (y t))) t ∧
      DifferentiableAt ℝ W (y t) ∧ DifferentiableAt ℝ G (y t) ∧
      lieBracket ℝ Y W (y t) = -G (y t) ∧ lieBracket ℝ Y G (y t) = K t • W (y t) ∧
      ∀ᶠ s in 𝓝 t, ⟪V s, η s⟫ = ⟪W (y s), ((A s)†) ξ⟫ ∧
        ⟪H s, η s⟫ = ⟪G (y s), ((A s)†) ξ⟫) :
    JacobiTransport K X H V η := by
  refine ⟨hframe, fun t ↦ ?_, fun t ↦ ?_⟩
  · obtain ⟨y, A, Y, G, W, hy, hA, hW, _, hb, _, he⟩ := h t
    have hd := hasDerivAt_cotangent_pairing hy hA hW ξ
    rw [hb, inner_neg_left, ← he.self_of_nhds.2] at hd
    exact hd.congr_of_eventuallyEq (he.mono fun _ hh ↦ hh.1)
  · obtain ⟨y, A, Y, G, W, hy, hA, _, hG, _, hb, he⟩ := h t
    have hd := hasDerivAt_cotangent_pairing hy hA hG ξ
    rw [hb, real_inner_smul_left, ← he.self_of_nhds.1] at hd
    exact hd.congr_of_eventuallyEq (he.mono fun _ hh ↦ hh.2)

end GrassmannianEquidistribution.Microlocal
