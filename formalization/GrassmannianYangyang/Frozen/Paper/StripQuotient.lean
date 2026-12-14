module

public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
import GrassmannianYangyang.Provider.Paper.StripQuotient

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti TauCeti.Manifold Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
open scoped TauCeti
local notation "𝔻" => (Metric.ball (0 : ℂ) 1)
variable (p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val))
  (hs : SurjOn p 𝔻 univ)
include hp hs in

/-- GE-S6-quotient. The time-preserving GR relation and local product up to orbit. -/
theorem stripQuotient
    (hχ : surfaceEuler B M < 0) (ho : Orientable IB M)
    (hf : (∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
  (∀ t : ℝ, deriv (deriv j) t + g.scalarCurvature (baseProjection g (Φ t z))/2 * j t = 0) →
    ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : S) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)
    let related := fun v w : S ↦ ∃ c b : ℝ → ℂ, lifts v c ∧ lifts w b ∧
      (∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C) ∧
      Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)
    ∃ (X : Type) (_ : MetricSpace X) (_ : CompactSpace X) (ψ : Flow ℝ X) (q : C(S,X)),
      Function.Surjective q ∧ (∀ (t : ℝ) (z : S), q (Φ t z) = ψ t (q z)) ∧
      (∀ v w : S, q v = q w ↔ related v w) ∧
      (∃ ε > (0:ℝ), ∀ x y : X, ∀ ρ : ℝ → ℝ, Continuous ρ → Function.Surjective ρ →
        ρ 0 = 0 → (∀ t : ℝ, dist (ψ t x) (ψ (ρ t) y) ≤ ε) → ∃ s : ℝ, |s| < ε ∧ ψ s x = y) ∧
      (∀ᶠ ε in 𝓝[>] (0 : ℝ), ∃ δ > (0:ℝ), ∀ x y : X, dist x y ≤ δ →
        let W := {z : X | (∀ t : ℝ, 0 ≤ t → dist (ψ t z) (ψ t x) ≤ ε) ∧
          (∀ t : ℝ, t ≤ 0 → dist (ψ t z) (ψ t y) ≤ ε)}
        ∃ z : X, z ∈ W ∧ W ⊆ ψ.orbit z) ∧
      (∀ U V : Set X, IsOpen U → IsOpen V → U.Nonempty → V.Nonempty →
        ∀ᶠ t in atTop, (ψ t '' U ∩ V).Nonempty) ∧
      (∀ y : X, (q ⁻¹' {y}).Subsingleton ∨ Nonempty ((↥(q ⁻¹' {y})) ≃ₜ (↥(Icc (0:ℝ) 1)))) ∧
      ∀ y : X, (q ⁻¹' {y}).Subsingleton ∨
        ∃ L > (0:ℝ), ∃ (v : ℝ → S) (c : ℝ → ℝ → ℂ),
          (∀ s ∈ Icc 0 L, lifts (v s) (c s)) ∧ v '' Icc 0 L = q ⁻¹' {y} ∧
          ∀ s ∈ Icc 0 L, ∀ r ∈ Icc 0 L, ∀ t u : ℝ,
            d (c s t) (c r u) = Real.sqrt ((s-r)^2+(t-u)^2) :=
  Provider.stripQuotient g p hp hs hχ ho hf

end GrassmannianYangyang
