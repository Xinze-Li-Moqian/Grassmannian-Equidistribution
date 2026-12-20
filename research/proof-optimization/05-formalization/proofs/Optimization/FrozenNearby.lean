module
public import Optimization.Frozen
import Grassmannian.Paper.Theorem_1_1.Proof
import Grassmannian.Paper.Theorem_1_2.Proof
import Grassmannian.Paper.Theorem_1_3.Alternative.OpenReturns
public import Optimization.Slice
import Grassmannian.Paper.Preliminaries.ClosedGeodesics
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Nearby marked vectors while fixing all metric jets on a thin closed set
-/

@[expose] public noncomputable section
open Bundle TauCeti TauCeti.Manifold Filter Set MeasureTheory Module TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Away
open ContMDiffRiemannianMetric Surfaces Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯


variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (r : SmoothMetric B M) {K : Set M} (hk : IsClosed K) (ha : ArcNull (B := B) K)
    {W : ℕ → SmoothMetric B M → ℝ} (hmm : IsSurfaceMinmax W) (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : SmoothMetric B M, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ))))
    {I L Z : Type*} [MeasurableSpace Z]
    (D : EndpointData (RelativeInterior (Frozen r K) {g | g.noConjugatePoints}) r I L Z)
include hk ha hmm hreal hweyl D

theorem frozen_dense :
    ∀ᶠ q : Frozen r K in residual _, Dense (NondegenerateVectors q.val) := by
  have h := frozen_family r hk (fun g _ ↦ arc_null_hits ha g)
  filter_upwards [frozen11 r hk ha hmm hreal hweyl D,
    relativePeriodicApproximation_off h] with q hq hq'
  obtain ⟨γ,_,hγ⟩ := hq
  have := q.val.liouville_open_pos
  have hs := support_le_periodicClosure q.val.flow_reverse γ hγ.mapClusterPt
  rw [Measure.support_eq_univ] at hs
  exact fun y ↦ closure_minimal (fun z hz ↦ hq' z hz) isClosed_closure (hs (mem_univ y))

theorem frozen_nearby12 (q : Frozen r K) (z : q.val.Sphere) :
    ∃ (k : ℕ → Frozen r K) (v : ℕ → q.val.Sphere), Tendsto k atTop (𝓝 q) ∧
      Tendsto v atTop (𝓝 z) ∧
      ∀ n, q.val.radial (k n).val (v n) ∈ NondegenerateVectors (k n).val := by
  let _ := smoothMetric_completelyMetrizable B M
  let _ := (closed_frozen r K).isCompletelyMetrizableSpace
  let _ := q.val.sphereSecondCountable
  let Q := {w : Frozen r K | Dense (NondegenerateVectors w.val)}
  have hd : Dense Q := dense_of_mem_residual (frozen_dense r hk ha hmm hreal hweyl D)
  let P := {p : Frozen r K × q.val.Sphere |
    q.val.radial p.1.val p.2 ∈ NondegenerateVectors p.1.val}
  have hc : (q,z) ∈ closure P := by
    rw [mem_closure_iff]
    intro U hU hp
    obtain ⟨V,hV,X,hX,hsub⟩ := mem_nhds_prod_iff.mp (hU.mem_nhds hp)
    obtain ⟨p,hpV,hpQ⟩ := (mem_closure_iff_nhds.mp (hd q)) V hV
    have hd' : Dense ((q.val.radial p.val) ⁻¹' NondegenerateVectors p.val) :=
      Dense.preimage hpQ (q.val.radial p.val).isOpenMap
    obtain ⟨v,hv,hdv⟩ := mem_closure_iff_nhds.mp (hd' z) X hX
    exact ⟨(p,v), hsub ⟨hpV,hv⟩, hdv⟩
  obtain ⟨s,hs,ht⟩ := mem_closure_iff_seq_limit.mp hc
  exact ⟨fun n ↦ (s n).1,fun n ↦ (s n).2,ht.fst_nhds,ht.snd_nhds,hs⟩

end Grassmannian.Optimization.Away

