module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.AngularChart
import GrassmannianYangyang.Provider.Paper.Cone

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real
open GrassmannianEquidistribution.Surface GrassmannianEquidistribution.Microlocal
open scoped Distributions RealInnerProductSpace
variable [IsManifold 𝓘(ℝ,B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2)) (ha : g.IsAnalytic)
local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ,B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)
local notation "D" => (S → ℂ) → ℂ

/-- GE-S3-cone. Localized order-two estimates in each closed negative cone. -/
theorem cone (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    let Expansion := fun (u : D) (bound : Option ℝ) ↦
      (verticalModes g o u).1 ∧ WeakFirstIntegral o u ∧
      ∀ c : AngularFrame o ω, ∃ a : ℕ → M → ℂ, (∀ n : ℕ, Measurable (a n)) ∧
        (∀ K : Set M, K ⊆ c.U → IsCompact K → ∃ C : ℝ, (∀ b : ℝ, bound = some b → C ≤ b) ∧
          ∀ᵐ x ∂(area g).toMeasure, x ∈ K → ∀ n : ℕ, ‖a n x‖ ≤ C) ∧
        ∀ f : S → ℂ, SmoothTest o f → tsupport f ⊆ c.source →
          Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n, ∫ z : S,
            a k (baseProjection g z) * Complex.exp (Complex.I * ((k+1:ℝ) * angleCoord L (c.chart L z))) *
              f z ∂(liouville g).toMeasure) atTop (𝓝 (u f))
    let Ω := fun c : AngularFrame o ω ↦ (⟨c.target L, c.open_target L⟩ : Opens E)
    let lawOn := fun (c : AngularFrame o ω) (u : D) (v : 𝓓'(Ω c, ℂ)) ↦
      ∀ φ : 𝓓(Ω c, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))
    Expansion u none →
    ∀ (c : AngularFrame o ω) (v : 𝓓'(Ω c, ℂ)), lawOn c u v →
      ∀ p : E, p ∈ Ω c →
      (∀ ξ : E, ⟪ξ,L (0,1)⟫ < 0 → (p, ξ) ∉ analyticWaveFront v) ∧
      ∀ δ : ℝ, 0 < δ →
      ∃ (K W : Set E) (χ : ℕ → 𝓓(Ω c, ℂ)) (C : ℝ), 0 < C ∧ IsCompact K ∧ K ⊆ Ω c ∧
        W ∈ 𝓝 p ∧ ∀ n : ℕ, 1 ≤ n → tsupport (χ n) ⊆ K ∧ EqOn (χ n) (fun _ ↦ 1) W ∧
        (∀ f : 𝓓(Ω c, ℂ), ∀ b : ℝ, 0 ≤ b →
          (∀ j : ℕ, j ≤ 2 → ∀ x : E, x ∈ K → ‖iteratedFDeriv ℝ j f x‖ ≤ b) →
          ∃ ψ : 𝓓(Ω c, ℂ), (∀ x : E, ψ x = χ n x * f x) ∧ ‖v.complexPairing ψ‖ ≤ C*b) ∧
        ∀ ξ : E, ⟪ξ,L (0,1)⟫ ≤ -δ*‖ξ‖ →
          ‖cutoffFourier v (χ n) ξ‖ ≤ C*(C*n)^n / (1+‖ξ‖)^n :=
  Provider.cone g o ha u

end GrassmannianYangyang
