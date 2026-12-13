module

public import GrassmannianEquidistribution.Paper.Definitions.Dynamics.Twist
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier

@[expose] public noncomputable section

open Bundle Filter
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang

universe u v

/-- Generic return 3-jet conditions of Contreras Theorem C(i) on a surface
(`thm:generic-dynamics`): simple multipliers for every marked periodic orbit
and all positive iterates, and at every elliptic return both order-four
nonresonance (`z ^ k ≠ 1` for `1 ≤ k ≤ 4`) and a nonzero cubic Birkhoff twist
coefficient in a smooth symplectic transverse disk chart whose slice is `C^∞`
and pulls back the canonical contact area form `dλ` to `± dx ∧ dy` on a
neighborhood of zero. Refines `GrassmannianEquidistribution.SmoothMetric.GenericJets`
with explicit smoothness and contact-area pullback on the disk witness while
remaining transparently compatible with `SymplecticDiskReturn` and `TwistJet`. -/
def GenericJets
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) : Prop :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨g.toRiemannianMetric⟩
  g.SimpleReturns ∧
  ∀ (γ : g.flow.PeriodicTrajectory),
    (∀ (z : ℂ), HasMultiplier g γ.point γ.period z → z.im ≠ 0 ∧ ‖z‖ = 1) →
    (∀ (z : ℂ), HasMultiplier g γ.point γ.period z →
      ∀ (k : ℕ), 1 ≤ k → k ≤ 4 → z ^ k ≠ 1) ∧
    ∃ (e : GrassmannianEquidistribution.FlowCoordinates g.flow γ.point (ℝ × ℝ))
      (F : ℂ → ℂ) (δ : ℂ → ℝ) (a : ℝ) (β : Matrix (Fin 1) (Fin 1) ℝ),
      g.SymplecticDiskReturn γ e F δ ∧
      (∀ᶠ (y : ℝ × ℝ) in 𝓝 (0 : ℝ × ℝ),
        ContMDiffAt 𝓘(ℝ, ℝ × ℝ) (𝓘(ℝ, B)).tangent ∞
          (fun w : ℝ × ℝ ↦ (e.slice w).val) y) ∧
      (let sA : ℝ × ℝ → ℝ := fun u ↦
          inner ℝ (e.slice u).val.snd
            (mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, B)
              (fun w : ℝ × ℝ ↦ (e.slice w).val.proj) u (1, 0))
        let sB : ℝ × ℝ → ℝ := fun u ↦
          inner ℝ (e.slice u).val.snd
            (mfderiv 𝓘(ℝ, ℝ × ℝ) 𝓘(ℝ, B)
              (fun w : ℝ × ℝ ↦ (e.slice w).val.proj) u (0, 1))
        ∀ᶠ (u : ℝ × ℝ) in 𝓝 (0 : ℝ × ℝ),
          |deriv (fun x : ℝ ↦ sB (x, u.2)) u.1 -
            deriv (fun y : ℝ ↦ sA (u.1, y)) u.2| = 1) ∧
      β.det ≠ 0 ∧
      GrassmannianEquidistribution.FlatJetThree
        (F - fun z : ℂ ↦ Complex.exp
          ((2 * Real.pi * (a + β 0 0 * ‖z‖ ^ 2) : ℝ) * Complex.I) * z)

end GrassmannianYangyang
