module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.WaveFrontSet.Analytic

/-! # Unique continuation with no opposite analytic covectors

Strohmaier and Witten, arXiv:2302.02709v2, Proposition D.2, p. 36,
connected-manifold conclusion. The covector test in Proposition B.2,
p. 33, is the one in `Microlocal.IsAnalyticDirection`. A complex
distribution here acts on real test densities by restriction of scalars,
with the complex-linear extension used for the Fourier transform.
-/

@[expose] public section

open Bundle Set TauCeti
open scoped Manifold ContDiff

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ω N]
  [MeasurableSpace E] [BorelSpace E]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

variable (E N) in
/-- The global assertion, with vanishing on an open set expressed on
all compactly supported test densities in that set. -/
def External.StrohmaierWitten : Prop :=
  ∀ [ConnectedSpace N] [SecondCountableTopology N],
  ∀ u : ScalarDistribution E N, (∀ q ∈ u.analyticWaveFrontSet,
      (⟨q.proj,-q.snd⟩ : CotangentBundle IE N) ∉ u.analyticWaveFrontSet) →
    ∀ U : Set N, IsOpen U → U.Nonempty →
      (∀ ρ : Dens, closure {x | ρ x ≠ 0} ⊆ U → u ρ = 0) → u = 0

end GrassmannianEquidistribution

