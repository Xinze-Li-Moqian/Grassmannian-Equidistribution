import Grassmannian.Paper.Preliminaries.StatementEquivalence
import Grassmannian.Geometry.UnitTangentBundle.Surface
import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws

/-
Regression checks for the four propositions of the original manuscript formalization.
The statement bodies were extracted from the historical files below. The names
of the line projection and the projected probability are expanded to their fields.
The proof terms of the main theorems are not imported.

Theorem11  51ee7f134646ab70aee99a979526f995b7d77b3ed6e9b9530f036c44352b15b0
Corollary12  ac384524bd7f668a0f729b21d2699735df6bddd39033c0f038991f1011793af4
Theorem13  25ec82a0d8ebca27d0b14d7d9bf3d9f8169e080849c61992b4c515aa70a90772
Theorem14  72726d09bd823cf998786b9dac8d3473f737770de16b305e8fb34a281f82e287
-/

open MeasureTheory Filter TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
open Grassmannian
namespace Grassmannian.Surfaces
universe u v

def replay11
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] : Prop :=
    ∀ᶠ g : SmoothMetric B M in residual (SmoothMetric B M),
      ∃ γ : ℕ → MarkedOrbit g,
        ProjectedEquidistributed γ (g.line) (g.grassmannianProbability) ∧
        Dense (⋃ j : ℕ, g.line '' (geodesicFlow g).orbit (γ j).point)
def replay12
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] : Prop := ∀ (g : SmoothMetric B M) (z : UnitSphere g),
    ∃ (k : ℕ → SmoothMetric B M) (T : ℕ → ℝ), Tendsto k atTop (𝓝 g) ∧
      ∀ j : ℕ, 0 < T j ∧ (k j).inner z.val.proj z.val.snd z.val.snd = 1 ∧
        ∃ u : UnitSphere (k j), u.val = z.val ∧ geodesicFlow (k j) (T j) u = u
def replay13
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] : Prop :=
    ∀ᶠ g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ in
      residual (↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ),
      admissible g.val = {liouville g.val} ∧
        ∀ γ : ℕ → MarkedOrbit g.val,
          ProjectedEquidistributed γ (baseProjection g.val) (areaProbability g.val) →
          ProjectedEquidistributed γ (g.val.line) (g.val.grassmannianProbability)
def replay14
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] : Prop :=
    ∀ᶠ g : interior {g : SmoothMetric B M | NoConjugatePoints g} in
      residual (interior {g : SmoothMetric B M | NoConjugatePoints g}),
      ∃ γ : ℕ → MarkedOrbit g.val,
        Function.Injective
          (fun j : ℕ ↦ baseProjection g.val '' (geodesicFlow g.val).orbit (γ j).point) ∧
        Tendsto (fun j : ℕ ↦ symmetrizedOrbit (reversal g.val) (γ j)) atTop
          (𝓝 (liouville g.val))
variable
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
theorem replayEq11 : Target11 B M ↔ replay11 (B:=B) (M:=M) := target11_iff_lines_dense
#print axioms replayEq11
theorem replayEq12 : Target12 B M ↔ replay12 (B:=B) (M:=M) := Iff.rfl
#print axioms replayEq12
theorem replayEq13 : Target13 B M ↔ replay13 (B:=B) (M:=M) := target13_iff_lines
#print axioms replayEq13
theorem replayEq14 : Target14 B M ↔ replay14 (B:=B) (M:=M) := Iff.rfl
#print axioms replayEq14
end Grassmannian.Surfaces
