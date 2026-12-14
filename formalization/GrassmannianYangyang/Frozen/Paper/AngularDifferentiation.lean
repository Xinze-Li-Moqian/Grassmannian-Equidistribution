module

public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import Mathlib.Probability.Kernel.Basic
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.Reversal
import GrassmannianYangyang.Provider.Paper.AngularDifferentiation

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Real Classical
open scoped ENNReal
variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "p" => baseProjection g
local notation "Φ" => geodesicFlow g
local notation "A₀" => (area g : Measure M)
open ProbabilityTheory

/-- Differentiation of the angular kernel for arbitrary conditional probability laws. -/
theorem angularDifferentiation (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g)
    (ν : Measure S) (κ : Kernel M S) (T : M → S → S) :
    let dot (z w : S) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let sine (z w : S) := √(1 - dot z w ^ 2)
    let d (x y : M) := sInf {t : ℝ | 0 ≤ t ∧ ∃ z : S, p z = x ∧ p (Φ t z) = y}
    let Transport (T : M → S → S) :=
      Measurable (Function.uncurry T) ∧ ∃ r : ℝ, r > (0 : ℝ) ∧ ∀ w : S, ∀ x : M, d (p w) x < r →
        (p w = x → T x w = w) ∧ (p w ≠ x →
          ∃ (z : S) (v : ℝ → S), p z = p w ∧ p (Φ (d (p w) x) z) = x ∧
            v 0 = w ∧ v (d (p w) x) = T x w ∧ Continuous v ∧
            ∀ t : ℝ, p (v t) = p (Φ t z) ∧ dot (v t) (Φ t z) = dot w z)

    let ball (ε : ℝ) (x y : M) := if d x y < ε then 1/(π*ε^2) else 0
    let kernel (T : M → S → S) (ε : ℝ) (z w : S) :=
      ball ε (p z) (p w) * sine z (T (p z) w)
    let total (ν : Measure S) (T : M → S → S) (ε : ℝ) :=
      ∫ z, ∫ w, kernel T ε z w ∂ν ∂ν
    let energy (κ : Kernel M S) := ∫ x, ∫ z, ∫ w, sine z w ∂κ x ∂κ x ∂A₀
    let Disintegration (ν : Measure S) (κ : Kernel M S) :=
      IsMarkovKernel κ ∧ (A₀).bind κ = ν ∧ (∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, p z = x)
    Transport T → IsFiniteMeasure ν → ν.map (reversal g) = ν →
      (∀ t : ℝ, ν.map (Φ t) = ν) → ν.map p = A₀ → Disintegration ν κ →
      Tendsto (total ν T) (𝓝[>] 0) (𝓝 (energy κ)) :=
  Provider.angularDifferentiation g χ hg ν κ T

end GrassmannianYangyang
