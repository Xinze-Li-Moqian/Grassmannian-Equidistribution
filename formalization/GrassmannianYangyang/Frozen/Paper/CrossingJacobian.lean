module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianYangyang.Provider.Paper.CrossingJacobian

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

/-- The normalized ball integrals dominate the interior crossing indicator in the limit. -/
theorem crossingJacobian (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g)
    (s : ℝ) (T : M → S → S) (z w : S) :
    let dot (z w : S) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let sine (z w : S) := √(1 - dot z w ^ 2)
    let Short (s : ℝ) := 0 < s ∧ ∃ r : ℝ, r > 3*s ∧ ∀ z w : S, p z = p w →
      ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r → p (Φ a z) = p (Φ b w) → z = w ∧ a = b
    let hits (s : ℝ) (z w : S) := {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
      p (Φ t.1 z) = p (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)}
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
    Short s → Transport T →
      (if (hits s z w).Nonempty then 1 else 0 : ℝ≥0∞) ≤
        liminf (fun ε ↦ ∫⁻ a in Ioo 0 s, ∫⁻ b in Ioo 0 s,
          ENNReal.ofReal (kernel T ε (Φ a z) (Φ b w))) (𝓝[>] 0) :=
  Provider.crossingJacobian g χ hg s T z w

end GrassmannianYangyang
