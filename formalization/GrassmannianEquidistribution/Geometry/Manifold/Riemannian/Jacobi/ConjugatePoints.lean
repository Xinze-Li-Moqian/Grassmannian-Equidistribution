module

public import TauCeti.Geometry.Manifold.Riemannian.Jacobi.Conjugate.Basic

/-!
# Conjugate points along a complete geodesic

The parameter set is the whole real line, including for a one-sided closed geodesic.
The unit-speed condition belongs to the choice of geodesic.
-/

@[expose] public section

open Bundle
open scoped ContDiff Manifold

namespace GrassmannianEquidistribution

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [T2Space M]
  [IsManifold I ∞ M] [RiemannianBundle (fun x : M ↦ TangentSpace I x)]
  [IsContMDiffRiemannianBundle I ∞ E (fun x : M ↦ TangentSpace I x)]

/-- In §2.2 neither conjugate time is fixed at zero. Tau Ceti's predicate
includes distinctness and a Jacobi field nonzero somewhere on the parameter set. -/
def HasConjugatePoints (γ : ℝ → M) : Prop :=
  ∃ a b : ℝ, TauCeti.Manifold.IsConjugateOn I γ Set.univ a b

end GrassmannianEquidistribution
