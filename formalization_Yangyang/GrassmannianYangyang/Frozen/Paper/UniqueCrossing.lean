module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Topology.Covering.Basic
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
import GrassmannianYangyang.Provider.Paper.UniqueCrossing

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

/-- Each short segment is embedded. An interior transverse crossing is unique and
determines a pair of intersecting lifts up to one common deck transformation. -/
theorem uniqueCrossing (χ : surfaceEuler B M < 0) (hg : NoConjugatePoints g)
    (s : ℝ) (z w : S) :
    let dot (z w : S) : ℝ :=
      if h : z.val.proj = w.val.proj then
        g.inner _ z.val.snd (h.symm ▸ w.val.snd) else 0
    let sine (z w : S) := √(1 - dot z w ^ 2)
    let Short (s : ℝ) := 0 < s ∧ ∃ r : ℝ, r > 3*s ∧ ∀ z w : S, p z = p w →
      ∀ a : ℝ, a ∈ Ioo 0 r → ∀ b : ℝ, b ∈ Ioo 0 r → p (Φ a z) = p (Φ b w) → z = w ∧ a = b
    let hits (s : ℝ) (z w : S) := {t : ℝ × ℝ | t ∈ Ioo 0 s ×ˢ Ioo 0 s ∧
      p (Φ t.1 z) = p (Φ t.2 w) ∧ 0 < sine (Φ t.1 z) (Φ t.2 w)}
    let segment := fun (v : S) (t : Icc (0 : ℝ) s) ↦ p (Φ t.val v)
    Short s → Topology.IsEmbedding (segment z) ∧ Topology.IsEmbedding (segment w) ∧
      (hits s z w).Subsingleton ∧
      ∀ (a b : Icc (0 : ℝ) s), (a.val, b.val) ∈ hits s z w →
        ∀ (X : Type*) [TopologicalSpace X] [SimplyConnectedSpace X] (q : X → M),
          IsCoveringMap q → Function.Surjective q →
          let lifts := fun (c d : Icc (0 : ℝ) s → X) ↦
            Continuous c ∧ Continuous d ∧ q ∘ c = segment z ∧ q ∘ d = segment w ∧ c a = d b
          ∃ c d : Icc (0 : ℝ) s → X, lifts c d ∧
            ∀ c' d' : Icc (0 : ℝ) s → X, lifts c' d' →
              ∃! e : X ≃ₜ X, q ∘ e = q ∧ e ∘ c = c' ∧ e ∘ d = d' :=
  Provider.uniqueCrossing g χ hg s z w

end GrassmannianYangyang
