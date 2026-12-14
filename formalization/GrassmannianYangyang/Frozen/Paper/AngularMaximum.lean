module

public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Paper.UnnormalizedLiouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import Mathlib.Probability.Kernel.Basic
import GrassmannianYangyang.Provider.Paper.AngularMaximum

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Real Classical ProbabilityTheory
variable (g : SmoothMetric B M)
local notation "S" => UnitSphere g
local notation "p" => baseProjection g
local notation "A₀" => (area g : Measure M)

/-- The even Fourier deficit and the equality case for the angular energy. -/
theorem angularMaximum (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g)
    (ν : Measure S) (κ : Kernel M S) (hν : IsFiniteMeasure ν)
    (hr : ν.map (reversal g) = ν) (hi : ∀ t : ℝ, ν.map (geodesicFlow g t) = ν)
    (hm : ν.map p = A₀) (hk : IsMarkovKernel κ) (hd : (A₀).bind κ = ν)
    (hf : ∀ᵐ x ∂A₀, ∀ᵐ z ∂κ x, p z = x) :
    let dot (z w : S) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let energy := fun x : M ↦ ∫ z, ∫ w, √(1 - dot z w ^ 2) ∂κ x ∂κ x
    let J := ∫ x, energy x ∂A₀
    let bound := 2 / π * (A₀).real univ
    (∀ᵐ x ∂A₀, ∀ e f : S, p e = x → p f = x → dot e f = 0 →
      let coeff := fun n : ℕ ↦ ∫ z, ((dot z e : ℂ) - Complex.I * dot z f) ^ n ∂κ x
      HasSum (fun n : ℕ ↦ (4 / π) * ‖coeff (2 * (n + 1))‖ ^ 2 / (4 * (n + 1 : ℝ) ^ 2 - 1))
        (2 / π - energy x)) ∧
    J ≤ bound ∧
    (J = bound ↔ ∀ᵐ x ∂A₀, κ x = (angularLaw g x : Measure S)) ∧
    (J = bound ↔ ν = (unnormalizedLiouville g : Measure S)) :=
  Provider.angularMaximum g χ hg ν κ hν hr hi hm hk hd hf

end GrassmannianYangyang
