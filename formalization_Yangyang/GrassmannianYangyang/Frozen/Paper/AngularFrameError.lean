module

public import GrassmannianYangyang.Frozen.Geometry.AngularLaw
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianYangyang.Provider.Paper.AngularFrameError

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

/-- Uniform ball normalization and a finite smooth frame partition with vanishing angular error. -/
theorem angularFrameError (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g)
    (T : M → S → S) :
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
    Transport T →
    (∃ C : ℝ, ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ x : M, |(∫ y, ball ε x y ∂A₀) - 1| ≤ C*ε^2) ∧
    ∃ (n : ℕ) (U : Fin n → Set M) (φ : Fin n → M → ℝ) (e f : Fin n → M → S)
      (C r : ℝ), 0 < C ∧ 0 < r ∧
      (∀ x : M, ∑ i : Fin n, φ i x = 1) ∧
      (∀ i : Fin n, IsOpen (U i) ∧ ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ (φ i) ∧
        (∀ x : M, 0 ≤ φ i x) ∧ IsCompact (tsupport (φ i)) ∧ tsupport (φ i) ⊆ U i ∧
        ContMDiffOn 𝓘(ℝ,B) (𝓘(ℝ,B)).tangent ∞ (fun x ↦ (e i x).val) (U i) ∧
        ContMDiffOn 𝓘(ℝ,B) (𝓘(ℝ,B)).tangent ∞ (fun x ↦ (f i x).val) (U i) ∧
        (∀ x : M, x ∈ U i → p (e i x) = x ∧ p (f i x) = x ∧ dot (e i x) (f i x) = 0) ∧
        ∀ x y : M, x ∈ tsupport (φ i) → d x y < r → y ∈ U i) ∧
      let angular := fun (i : Fin n) (z w : S) ↦
        |dot z (e i (p z)) * dot w (f i (p w)) - dot z (f i (p z)) * dot w (e i (p w))|
      let F := fun z w : S ↦ ∑ i : Fin n, φ i (p z) * angular i z w
      (∀ (i : Fin n) (z w : S), p z ∈ tsupport (φ i) → d (p z) (p w) < r →
        |angular i z w - sine z (T (p z) w)| ≤ C * d (p z) (p w)) ∧
      ∀ δ : ℝ, 0 < δ → ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ ρ : Measure S, IsFiniteMeasure ρ →
        ρ.map p = A₀ →
          |total ρ T ε - (∫ z, ∫ w, ball ε (p z) (p w)*F z w ∂ρ ∂ρ)| < δ :=
  Provider.angularFrameError g χ hg T

end GrassmannianYangyang
