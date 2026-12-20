module
public import Optimization.Universal
public import Optimization.Cutoff
import Grassmannian.Geometry.GeodesicFlow.SquarePerturbation
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Null
import TauCeti.Geometry.Manifold.Sard.Basic
public import Optimization.Frozen
public import Optimization.Count
import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.Geometry.Liouville.RadialFlow
import Grassmannian.Geometry.Liouville.Area
import Grassmannian.MeasureTheory.Probability.Borel
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single ambient set for all parameter families
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module TauCeti Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Common
open Surfaces Surfaces.Alternative Greedy Away

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  (r : SmoothMetric B M)
local notation "G" => SmoothMetric B M

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)

/-- Finiteness concerns geometric traces, not initial vectors. -/
def Few (g : G) : Prop :=
  ∀ T : ℝ, {A : Set M | ∃ γ : g.flow.PeriodicTrajectory, γ.period ≤ T ∧
    g.base '' g.flow.orbit γ.point = A}.Finite

def Sparse (g : G) : Prop :=
  ∀ T : ℝ, ∃ A : Set M, IsClosed A ∧ g.areaProbability.toMeasure A = 0 ∧
    ∀ γ : g.flow.PeriodicTrajectory, γ.period ≤ T → g.base '' g.flow.orbit γ.point ⊆ A

theorem Few.sparse {g : SmoothMetric B M} (h : Few g) : Sparse g := by
  intro T
  let X := {A : Set M | ∃ γ : g.flow.PeriodicTrajectory, γ.period ≤ T ∧
    g.base '' g.flow.orbit γ.point = A}
  have hf : X.Finite := h T
  refine ⟨⋃ A ∈ X, A, hf.isClosed_biUnion ?_, (measure_biUnion_null_iff hf.countable).mpr ?_,?_⟩
  · rintro _ ⟨γ,_,rfl⟩
    rw [←γ.range_circleMap]
    exact ((isCompact_range γ.continuous_circleMap).image g.base.continuous).isClosed
  · rintro _ ⟨γ,_,rfl⟩
    let z := γ.point
    let _ : MeasurableSpace B := borel B
    let _ : BorelSpace B := ⟨rfl⟩
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    let _ := g.continuous_metric
    have hd := ((g.smooth_base_orbit z).mdifferentiable (by simp)).isNullSet_range_of_finrank_lt_finrank
      (by rw [finrank_self, Fact.out (p := finrank ℝ B = 2)]; decide)
    have hz : g.area.toMeasure (range (fun t ↦ g.base (g.flow t z))) = 0 := hd.riemannianVolume_eq_zero
    have hs : g.base '' g.flow.orbit γ.point ⊆ range (fun t ↦ g.base (g.flow t z)) := by
      rintro _ ⟨_,⟨t,rfl⟩,rfl⟩
      exact ⟨t,rfl⟩
    rw [SmoothMetric.areaProbability,FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero,
      smul_apply,measure_mono_null hs hz,smul_zero]
  · intro γ hγ x hx
    exact mem_iUnion₂.mpr ⟨_,⟨γ,hγ,rfl⟩,hx⟩

/-- An arbitrarily small-area continuous majorant on bounded return windows. -/
def Small (n : ℕ) : Set G :=
  {g | ∃ F : C(M,ℝ), (∀ x, 0 ≤ F x) ∧ evalLaw g.areaProbability F < 1/(n+1:ℝ) ∧
    ∀ z : r.Sphere, ∀ t ∈ Icc (1/(n+1:ℝ)) (n:ℝ), r.radialFlow g t z = z → 1 < F (r.base z)}

omit [SecondCountableTopology M] [Fact (finrank ℝ B = 2)] in
theorem open_small (n : ℕ) : IsOpen (Small r n) := by
  refine isOpen_iff_mem_nhds.mpr ?_
  rintro g ⟨F,hF,ha,hz⟩
  let T := ↥(Icc (1/(n+1:ℝ)) (n:ℝ))
  let E : Set (G × r.Sphere × T) :=
    {p | r.radialFlow p.1 p.2.2.val p.2.1 = p.2.1 ∧ F (r.base p.2.1) ≤ 1}
  have hp : Continuous (fun p : G × r.Sphere × T ↦ p.2.1) :=
    continuous_fst.comp continuous_snd
  have he : IsClosed E := IsClosed.inter (isClosed_eq
    ((r.continuous_radialFlow ⊤ le_top).comp (continuous_fst.prodMk
      ((continuous_subtypeVal.comp (continuous_snd.comp continuous_snd)).prodMk hp))) hp)
    (isClosed_le (F.continuous.comp (r.base.continuous.comp hp)) continuous_const)
  have hmem : g ∈ (Prod.fst '' E)ᶜ := by
    rintro ⟨⟨g,z,t⟩,⟨he,hl⟩,rfl⟩
    exact (hz z t.val t.property he).not_ge hl
  have hc : Continuous (fun g : G ↦ evalLaw g.areaProbability F) :=
    (ProbabilityMeasure.continuous_integral_continuousMap F).comp
      (SmoothMetric.continuous_areaProbability B M)
  filter_upwards [(isClosedMap_fst_of_compactSpace _ he).isOpen_compl.mem_nhds hmem,
    (hc.tendsto g).eventually (gt_mem_nhds ha)] with g' hg' ha'
  refine ⟨F,hF,ha',fun z t ht hh ↦ lt_of_not_ge fun h ↦ hg' ?_⟩
  exact ⟨(g',z,⟨t,ht⟩),⟨hh,h⟩,rfl⟩

omit [SecondCountableTopology M] [Fact (finrank ℝ B = 2)] in
theorem Sparse.small {g : SmoothMetric B M} (h : Sparse g) (n : ℕ) : g ∈ Small r n := by
  obtain ⟨A,hc,ha,hA⟩ := h n
  obtain ⟨f,hf,hb,ht⟩ := lower_approx (B := B) hc g.areaProbability ha (1 : C(M,ℝ))
    contMDiff_const (fun _ ↦ zero_le_one)
  change Tendsto (fun i ↦ evalLaw g.areaProbability (f i)) atTop (𝓝 (evalLaw g.areaProbability 1)) at ht
  obtain ⟨i,hi⟩ := (((tendsto_const_nhds (x := (2:ℝ))).mul
    ((tendsto_const_nhds (x := evalLaw g.areaProbability 1)).sub ht)).eventually
    (gt_mem_nhds (show (2:ℝ) * (evalLaw g.areaProbability 1 - evalLaw g.areaProbability 1) <
      1/(n+1:ℝ) by rw [sub_self,mul_zero]; positivity))).exists
  refine ⟨(2:ℝ) • (1 - f i),fun x ↦ mul_nonneg (by norm_num) (sub_nonneg.mpr (hb i x)),?_,?_⟩
  · rw [map_smul,map_sub]
    exact hi
  intro z t ht he
  have hr : g.flow t (r.radial g z) = r.radial g z := by
    apply (g.radial r).injective
    rw [←r.radialFlow_apply,he]
    exact (r.radialMap_inverse g z).symm
  let γ : g.flow.PeriodicTrajectory :=
    ⟨r.radial g z,t,lt_of_lt_of_le (by positivity) ht.1,hr,g.exists_flow_ne _⟩
  have hz : r.base z ∈ A := hA γ ht.2 ⟨γ.point,⟨0,g.flow.map_zero_apply γ.point⟩,rfl⟩
  have hzero := (hf i).2.1.self_of_nhdsSet _ hz
  change (1:ℝ) < 2 * (1 - f i (r.base z))
  rw [hzero]
  norm_num

end Grassmannian.Optimization.Common
