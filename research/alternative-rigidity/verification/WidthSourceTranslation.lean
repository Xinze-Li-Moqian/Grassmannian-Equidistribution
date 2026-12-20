import Grassmannian.Paper.Preliminaries.ClosedGeodesics
import Grassmannian.Paper.Theorem_1_3.Alternative.CriticalTestDensity

/-! Relate positive finite sums of closed geodesic lengths, parametrized
by arclength, to the exact marked realization interface. No geometry of
sweepouts or Weyl asymptotics is asserted in this file. -/

noncomputable section
open Filter MeasureTheory Set
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative.SourceAudit

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "G" => SmoothMetric B M

/-- The surface realization theorem in arclength coordinates. The list can
contain repeats. There is no need to assume primitiveness or embeddedness. -/
def ClosedLengths (W : ℕ → G → ℝ) : Prop :=
  ∀ n (g : G), ∃ (k : ℕ) (m : Fin k → ℕ) (c : Fin k → ℝ → M) (T : Fin k → ℝ),
    0 < k ∧ (∀ i, 0 < m i) ∧ (∀ i, g.IsClosedGeodesic (c i) (T i)) ∧
      (∑ i, (m i : ℝ) * T i) = W n g

theorem closedLengths_iff {W : ℕ → G → ℝ} : ClosedLengths W ↔ RealizedLengths W := by
  constructor
  · intro h n g
    obtain ⟨k,m,c,T,hk,hm,hc,he⟩ := h n g
    choose γ hp _ using fun i ↦ g.exists_trajectory_of_closed (hc i)
    refine ⟨k,m,γ,hk,hm,?_⟩
    simpa only [hp] using he
  · intro h n g
    obtain ⟨k,m,γ,hk,hm,he⟩ := h n g
    exact ⟨k,m,fun i t ↦ g.base (g.flow t (γ i).point),fun i ↦ (γ i).period,
      hk,hm,fun i ↦ g.trajectory_isClosedGeodesic (γ i),he⟩

variable [Fact (Module.finrank ℝ B = 2)] [SecondCountableTopology M] [ConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M]

/-- The three external inputs are stated for the same sequence of positive
widths indexed by n + 1. The only normalization in the limit is √(n + 1). -/
theorem target_of_closed_widths {W : ℕ → G → ℝ}
    (hm : IsSurfaceMinmax W) (hr : ClosedLengths W)
    (hw : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ)))) : Target13 B M :=
  theorem13_of_surface_widths hm (closedLengths_iff.mp hr) hw

/-- Continuity may instead be given directly on smooth one-parameter rays. -/
theorem target_of_continuous_widths {W : ℕ → G → ℝ}
    (hc : ∀ n (g : G) (f : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯),
      Continuous (fun t : ℝ ↦ W n (g.conformal (t • f))))
    (hr : ClosedLengths W)
    (hw : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ)))) : Target13 B M := by
  obtain ⟨c,hc',hw'⟩ := hw
  exact theorem13_of_continuous_spectrum (scale := fun n : ℕ ↦ √((n : ℝ) + 1)) hc'
    (fun _ ↦ by positivity) (closedLengths_iff.mp hr) hc hw'

#print axioms closedLengths_iff
#print axioms target_of_closed_widths
#print axioms target_of_continuous_widths

end Grassmannian.Surfaces.Alternative.SourceAudit
