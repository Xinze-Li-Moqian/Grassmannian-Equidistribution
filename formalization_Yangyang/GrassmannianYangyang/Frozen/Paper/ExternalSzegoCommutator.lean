module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [Nonempty M]

open GrassmannianEquidistribution.Surface Bundle TauCeti
open scoped ComplexConjugate
variable (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ,B) x)

local notation "m₀" => (liouville g : Measure (UnitSphere g))



/-- GE-X-blpSzego. Equations (2.8) and (4.1) including the attenuation. -/
theorem externalSzegoCommutator
    : letI : R := ⟨g.toRiemannianMetric⟩
      let P := fun k : ℤ ↦ dualMode o (-k)
      let cut := fun (f : S → ℂ) (z : S) ↦ ∑' k : ℕ, P k f z
      let ladder := fun (s : ℤ) (f : S → ℂ) (z : S) ↦
        (flowDerivative f z - s * Complex.I * horizontalDerivative o f z) / 2
      let attenuated := fun (a : M → ℂ) (u : D) (f : S → ℂ) ↦
        -u (flowDerivative f) + u (fun z ↦ a (baseProjection g z) * f z)
      (∀ f : S → ℂ, SmoothTest o f → cut (flowDerivative f) - flowDerivative (cut f) =
        ladder 1 (P (-1) f) - ladder (-1) (P 0 f)) ∧
      ∀ (a : M → ℂ) (u : D) (b : ℤ → S → ℂ) (h : S → ℂ),
        ContMDiff 𝓘(ℝ,B) 𝓘(ℝ,ℂ) ∞ a → IsDistribution o u →
        (∀ k : ℤ, SmoothTest o (b k) ∧ HasMode o u k (functionPairing m₀ (b k))) →
        SmoothTest o h → (∀ f : S → ℂ, SmoothTest o f → attenuated a u f = functionPairing m₀ h f) →
        ∃ v w : D, IsSzego o u v ∧ IsSzego o (attenuated a u) w ∧
          ∀ f : S → ℂ, SmoothTest o f → attenuated a v f = w f +
            functionPairing m₀ (ladder (-1) (b 0) - ladder 1 (b (-1))) f := by sorry

end GrassmannianYangyang
