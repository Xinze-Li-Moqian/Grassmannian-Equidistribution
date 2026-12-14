module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.Admissible
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.AngularChart
import GrassmannianYangyang.Provider.Paper.Continuation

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

/-- GE-S3-continue. Positive cone excludes opposite directions. -/
theorem continuation (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    (u : D) (a : ℂ) (V : Set S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    let Part := fun (μ : ProbabilityMeasure S) (u : D) ↦
      (verticalModes g o u).1 ∧ ∀ f : S → ℂ, SmoothTest o f →
        Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n,
          ∫ z, dualMode o ((k:ℤ)+1) f z ∂μ.toMeasure) atTop (𝓝 (u f))
    let RegularOn := fun (u : D) (V : Set S) (f : S → ℂ) ↦
      RepresentsOn o (liouville g) u f V ∧ ∀ c : AngularFrame o ω, ∀ z : S, z ∈ V ∩ c.source →
        AnalyticAt ℝ (f ∘ (c.chart L).symm) (c.chart L z)
    let Ω := fun c : AngularFrame o ω ↦ (⟨c.target L, c.open_target L⟩ : Opens E)
    let lawOn := fun (c : AngularFrame o ω) (u : D) (v : 𝓓'(Ω c, ℂ)) ↦
      ∀ φ : 𝓓(Ω c, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))
    Part μ u →
    (∀ (c : AngularFrame o ω) (v : 𝓓'(Ω c, ℂ)), lawOn c u v →
      ∀ (z : S) (ξ : E), z ∈ c.source → (c.chart L z, ξ) ∈ analyticWaveFront v →
        0 < ⟪ξ,L (0,1)⟫) →
    IsOpen V → V.Nonempty → RegularOn u V (fun _ ↦ a) →
    a = 0 ∧ μ = liouville g ∧ ∀ f : S → ℂ, SmoothTest o f → u f = 0 :=
  Provider.continuation g o ha μ h u a V

end GrassmannianYangyang
