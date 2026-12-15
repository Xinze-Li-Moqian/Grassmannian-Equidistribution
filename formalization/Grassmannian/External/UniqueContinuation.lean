module

public import Grassmannian.Analysis.Microlocal.AnalyticWaveFront
public import Mathlib.Geometry.Manifold.MFDeriv.Defs

@[expose] public noncomputable section

open Set Filter Module TopologicalSpace
open scoped ContDiff RealInnerProductSpace Distributions Topology Manifold
namespace Grassmannian.Surfaces

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

variable {N : Type*} [TopologicalSpace N] [ChartedSpace E N] [IsManifold 𝓘(ℝ,E) ω N]
  [T2Space N] [SecondCountableTopology N]
local notation "Law" => (N → ℂ) →ₗ[ℂ] ℂ

/-- Unique continuation for densities across a hypersurface and on connected manifolds. -/
theorem externalUniqueContinuation :
    let zeroOn := fun (u : Law) (V : Set N) ↦
      ∀ f : N → ℂ, ContMDiff 𝓘(ℝ,E) 𝓘(ℝ,ℂ) ∞ f → HasCompactSupport f →
        tsupport f ⊆ V → u f = 0
    let chartLaw := fun (u : Law) ↦ ∀ x : N,
      let e := chartAt E x
      let U : Opens E := ⟨e.target, e.open_target⟩
      ∃ v : 𝓓'(U, ℂ), (∀ f : 𝓓(U, ℂ), v.complexPairing f =
        u (e.source.indicator (fun y ↦ f (e y)))) ∧
        ∀ p ξ : E, (p, ξ) ∈ analyticWaveFront v → (p, -ξ) ∉ analyticWaveFront v
    (∀ (Z : Set N) (x : N), x ∈ Z → ∀ ρ : N → ℝ, ContMDiffAt 𝓘(ℝ,E) 𝓘(ℝ) ∞ ρ x →
      mfderiv 𝓘(ℝ,E) 𝓘(ℝ) ρ x ≠ 0 → (∀ᶠ y in 𝓝 x, y ∈ Z ↔ ρ y = 0) →
      ∃ U : Set N, IsOpen U ∧ x ∈ U ∧ (∀ y : N, y ∈ U → (y ∈ Z ↔ ρ y = 0)) ∧
        IsConnected (U ∩ {y | ρ y < 0}) ∧ IsConnected (U ∩ {y | 0 < ρ y}) ∧
        ∀ u : Law, chartLaw u → zeroOn u (U ∩ {y | ρ y < 0}) →
          ∃ V : Set N, IsOpen V ∧ Z ∩ U ⊆ V ∧ V ⊆ U ∧ zeroOn u V) ∧
    (ConnectedSpace N → ∀ u : Law, chartLaw u → ∀ U : Set N, IsOpen U → U.Nonempty →
      zeroOn u U → zeroOn u univ) := by sorry

end Grassmannian.Surfaces
