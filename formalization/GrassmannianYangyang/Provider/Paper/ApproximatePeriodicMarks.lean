module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Radial
import GrassmannianYangyang.Frozen.Paper.SmoothBaire
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Geometry.Manifold.Metrizable
import Mathlib.Topology.Metrizable.Uniformity
import TauCeti.Topology.FiberBundle.Countable
import TauCeti.Topology.FiberBundle.LocallyCompact

@[expose] public noncomputable section

open Filter Module Set TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M

/-- Choose nearby periodic directions after transporting the reference mark radially. -/
theorem approximatePeriodicMarks (g : SmoothMetric B M)
    (hd : Dense {h : SmoothMetric B M |
      Dense ({z : UnitSphere h | ∃ t : ℝ, 0 < t ∧ geodesicFlow h t z = z})})
    (z : UnitSphere g) :
    ∃ (h : ℕ → SmoothMetric B M) (w : ∀ n : ℕ, UnitSphere (h n)) (T : ℕ → ℝ),
      Tendsto h atTop (𝓝 g) ∧ Tendsto (fun n ↦ (w n).val) atTop (𝓝 z.val) ∧
      ∀ n : ℕ, 0 < T n ∧ geodesicFlow (h n) (T n) (w n) = w n := by
  let : IsCompletelyMetrizableSpace (SmoothMetric B M) :=
    (smoothBaire univ isOpen_univ ⟨g, mem_univ g⟩ (fun _ ↦ univ) (fun _ ↦ univ_mem)).1
  obtain ⟨h, hdense, hh⟩ := mem_closure_iff_seq_limit.mp (hd g)
  let r (n : ℕ) : UnitSphere (h n) := radial g (h n) z
  have hnormalize := g.continuousAt_normalizeVector ⊤ z.val (g.unit_ne_zero z)
  have hr : Tendsto (fun n ↦ (r n).val) atTop (𝓝 z.val) := by
    have hlim := hnormalize.tendsto.comp (hh.prodMk_nhds tendsto_const_nhds)
    change Tendsto (fun n ↦ (r n).val) atTop (𝓝 (g.normalizeVector z.val)) at hlim
    rwa [show g.normalizeVector z.val = z.val from congrArg Subtype.val (g.radial_self z)] at hlim
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace B M
  let : MetrizableSpace TM := Manifold.metrizableSpace ((IB).prod IB) TM
  let : MetricSpace TM := TopologicalSpace.metrizableSpaceMetric TM
  let radius (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)
  have hselect (n : ℕ) : ∃ w : UnitSphere (h n), ∃ T : ℝ,
      (0 < T ∧ geodesicFlow (h n) T w = w) ∧ dist w.val (r n).val < radius n := by
    let V : Set (UnitSphere (h n)) := Subtype.val ⁻¹' Metric.ball (r n).val (radius n)
    have hpos : 0 < radius n := by dsimp [radius]; positivity
    have hv : IsOpen V := Metric.isOpen_ball.preimage continuous_subtypeVal
    have hm : r n ∈ V := Metric.mem_ball_self hpos
    have hdense' := (hdense n : Dense {w : UnitSphere (h n) |
      ∃ T : ℝ, 0 < T ∧ geodesicFlow (h n) T w = w})
    obtain ⟨w, hw, T, hT⟩ := hdense'.inter_open_nonempty V hv ⟨r n, hm⟩
    exact ⟨w, T, hT, hw⟩
  choose w T hw using hselect
  refine ⟨h, w, T, hh, ?_, fun n ↦ (hw n).1⟩
  have hrad : Tendsto radius atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  have hsum : Tendsto (fun n ↦ radius n + dist (r n).val z.val) atTop (𝓝 (0 + 0)) :=
    hrad.add (tendsto_iff_dist_tendsto_zero.mp hr)
  apply tendsto_iff_dist_tendsto_zero.mpr
  apply squeeze_zero (fun _ ↦ dist_nonneg) _ (by simpa using hsum)
  intro n
  exact (dist_triangle _ (r n).val _).trans (add_le_add (hw n).2.le le_rfl)

end GrassmannianYangyang.Provider
