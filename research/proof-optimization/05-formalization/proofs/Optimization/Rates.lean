module
public import Optimization.Window
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith

/-!
# Rigidity of actual crossing rates

Only a fixed metric is considered. In addition to the one-mode equations
for a common projection, one needs a Crofton computation at Liouville.
The counting specialization takes the short-window counting identity
as a separate hypothesis on the individual closed curves.
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Windows
open Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  (g : SmoothMetric B M)

local notation "S" => g.Sphere
local notation "P" => ProbabilityMeasure S

/-- Take the modes of the signed measure m minus Liouville.
Its ordered quadratic pairing is rate(m) minus rate(Liouville)
when the mixed crossing rate is the Liouville rate. -/
def SingleModes (s : ℝ) (Z : Type*) [MeasurableSpace Z] : Prop :=
  ∀ m ∈ g.admissible, ∃ μ : Measure Z,
    Nonempty (Angular.Modes m g.liouville g.area.toMeasure μ
      (rate g s m - rate g s g.liouville))

variable {Z : Type*} [MeasurableSpace Z] {s : ℝ} (H : SingleModes g s Z)
include H

theorem strict_max (m : P) (h : m ∈ g.admissible) :
    rate g s m ≤ rate g s g.liouville ∧
      (rate g s m = rate g s g.liouville ↔ m = g.liouville) := by
  let _ := g.sphereSecondCountable
  obtain ⟨_,⟨d⟩⟩ := H m h
  have hn := HasSum.nonneg (fun n ↦ mul_nonneg (Angular.coeff_pos n).le
    (integral_nonneg (fun x ↦ sq_nonneg (d.amplitude n x)))) d.energy_identity
  exact ⟨sub_nonpos.mp (neg_nonneg.mp hn),fun eq ↦ d.unique (sub_eq_zero.mpr eq),
    fun he ↦ congrArg (rate g s) he⟩

/-- Individual or averaged, as long as the same even law is used in
both slots of the crossing probability, including all mixed terms. -/
theorem rate_iff (u : ℕ → P)
    (hf : ∀ t j, (u j).map (g.flow t) = u j)
    (hr : ∀ j, (u j).map g.reverse = u j)
    (hp : Tendsto (fun j ↦ (u j).map g.base) atTop (𝓝 g.areaProbability)) :
    Tendsto (fun j ↦ rate g s (u j)) atTop (𝓝 (rate g s g.liouville)) ↔
      Tendsto u atTop (𝓝 g.liouville) := by
  let _ := g.sphereSecondCountable
  refine ⟨fun he ↦ ?_, fun ht ↦ rate_limit g s u _ ht (liouvilleMemAdmissible g)⟩
  apply tendsto_nhds_of_unique_mapClusterPt
  intro m hm
  have h : m ∈ g.admissible := admissible_of_mapClusterPt hm hf hr hp
  obtain ⟨i,hi,ht⟩ := hm.tendsto_subseq
  exact (strict_max g H m h).2.mp
    (tendsto_nhds_unique (rate_limit g s (u ∘ i) m ht h) (he.comp hi.tendsto_atTop))

theorem self_intersections_iff (γ : ℕ → g.flow.PeriodicTrajectory)
    (hp : Tendsto (fun n ↦ (orbitProbability (γ n)).map g.base) atTop (𝓝 g.areaProbability))
    (D : ℕ → ℕ)
    (hD : ∀ n, (D n : ℝ)/(γ n).period^2 = rate g s (symmetrizedOrbit g.reverse (γ n)))
    (hc : rate g s g.liouville = 2 / (Real.pi * (g.area.mass : ℝ))) :
    Tendsto (fun n ↦ (D n : ℝ)/(γ n).period^2) atTop (𝓝 (2 / (Real.pi * (g.area.mass : ℝ)))) ↔
      Tendsto (fun n ↦ symmetrizedOrbit g.reverse (γ n)) atTop (𝓝 g.liouville) := by
  simp_rw [hD,← hc]
  apply rate_iff g H _
    (fun t n ↦ symmetrizedOrbit_flow _ _ g.flow_reverse t)
    (fun n ↦ symmetrizedOrbit_reversal _ _ g.reverse_involutive)
  simpa only [symmetrizedOrbit_map g.reverse _ g.base g.base_reverse] using hp

end Grassmannian.Optimization.Windows

