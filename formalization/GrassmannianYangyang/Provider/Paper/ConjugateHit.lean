module

public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianEquidistribution.MeasureTheory.Measure.WeightedProbability
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.HasConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Reversal
import GrassmannianYangyang.Frozen.Paper.IndexCriterion
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.MeasureTheory.Group.Integral
import Mathlib.MeasureTheory.Measure.Support
import Mathlib.Topology.UrysohnsLemma

/-!
# An orbit meeting the conjugate set

A continuous test supported in the open conjugate set detects a traversal in a
weighted orbital average. A reflected negative test handles reversed traversals.
-/

@[expose] public noncomputable section

open MeasureTheory Filter Set Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Reflect the scalar test when reversing the parameter of a geodesic. -/
private theorem reflected_normal_index (g : SmoothMetric B M) (z : UnitSphere g) (b : ℝ → ℝ) :
    normalIndex g (reversal g z) (fun t ↦ b (-t)) = normalIndex g z b := by
  simp only [normalIndex, reversal, geodesicFlow, baseProjection, deriv_comp_neg, neg_sq,
    g.flow_reverse, g.base_reverse]
  exact integral_neg_eq_self
    (fun t ↦ (deriv b t) ^ 2 - g.scalarCurvature (g.base (g.flow t z)) / 2 * b t ^ 2) volume

/-- A conjugate direction in the support of a weak cluster forces a conjugate marked orbit. -/
theorem conjugateHit (g : SmoothMetric B M) (μ : ProbabilityMeasure (UnitSphere g))
    (γ : ℕ → MarkedOrbit g) :
    let avg := (fun n : ℕ ↦
      GrassmannianEquidistribution.weightedProbability (Finset.range (n + 1))
        (fun i ↦ (γ i).period) (fun i _ ↦ (γ i).period_pos.le)
        (Finset.sum_pos (fun i _ ↦ (γ i).period_pos)
          (Finset.nonempty_range_iff.mpr (Nat.succ_ne_zero n)))
        (fun i ↦ symmetrizedOrbit (reversal g) (γ i)))
    let cluster := fun ν : ProbabilityMeasure (UnitSphere g) ↦
      ∃ k : ℕ → ℕ, StrictMono k ∧ Tendsto (fun n ↦ avg (k n)) atTop (𝓝 ν)
    cluster μ → (∃ z : UnitSphere g, z ∈ (μ : Measure (UnitSphere g)).support ∧
      HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t z))) →
      ∃ n : ℕ, HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t (γ n).point)) := by
  intro avg cluster hμ ⟨z, hz, hzconj⟩
  obtain ⟨k, hk, hlim⟩ := hμ
  have hcluster : MapClusterPt μ atTop avg := hlim.mapClusterPt.of_comp hk.tendsto_atTop
  let U := {w : UnitSphere g | HasConjugatePoints g (fun t ↦ baseProjection g (geodesicFlow g t w))}
  have hc := GrassmannianYangyang.indexCriterion (B := B) (M := M)
  obtain ⟨hU, hflow⟩ := hc.2.2.1 g
  change IsOpen U at hU
  have hzU : z ∈ U := hzconj
  obtain ⟨f, hzero, hone, hunit⟩ := exists_continuous_zero_one_of_isClosed hU.isClosed_compl
    (isClosed_singleton (x := z)) (by simpa using hzU)
  have hpos : 0 < ∫ w, f w ∂(μ : Measure (UnitSphere g)) := by
    apply (integral_pos_iff_support_of_nonneg (fun w ↦ (hunit w).1)
      (f.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))).mpr
    apply (Measure.mem_support_iff_forall _).mp hz
    exact f.continuous.continuousAt.eventually_ne ((hone (mem_singleton z)).trans_ne one_ne_zero)
  have htest : Continuous (fun ν : ProbabilityMeasure (UnitSphere g) ↦
      ∫ w, f w ∂(ν : Measure (UnitSphere g))) :=
    ProbabilityMeasure.continuous_iff_forall_continuous_integral.mp continuous_id
      (BoundedContinuousFunction.mkOfCompact f)
  obtain ⟨n, hn⟩ := (hcluster.frequently (htest.continuousAt.eventually (lt_mem_nhds hpos))).exists
  have htraversal : ∃ j : ℕ, ∃ t : ℝ,
      geodesicFlow g t (γ j).point ∈ U ∨ reversal g (geodesicFlow g t (γ j).point) ∈ U := by
    by_contra! hav
    have hforward (j : ℕ) (t : ℝ) : f (geodesicFlow g t (γ j).point) = 0 := hzero (hav j t).1
    have hreverse (j : ℕ) (t : ℝ) : f (reversal g (geodesicFlow g t (γ j).point)) = 0 :=
      hzero (hav j t).2
    have hterm (j : ℕ) :
        (∫ w, f w ∂(symmetrizedOrbit (reversal g) (γ j) : Measure (UnitSphere g))) = 0 := by
      rw [symmetrizedOrbit, GrassmannianEquidistribution.integral_symmetrizedOrbit]
      simp only [geodesicFlow] at hforward hreverse
      simp only [hforward, hreverse, intervalIntegral.integral_zero, add_zero, zero_div]
    simp only [avg, GrassmannianEquidistribution.integral_weightedProbability, hterm, mul_zero,
      Finset.sum_const_zero, zero_div, lt_irrefl] at hn
  obtain ⟨j, t, hforward | hreverse⟩ := htraversal
  · exact ⟨j, (hflow (γ j).point t).mp hforward⟩
  · let w := geodesicFlow g t (γ j).point
    obtain ⟨b, hb, hbs, hneg⟩ := (hc.1 g (reversal g w)).mp hreverse
    have hidx : normalIndex g w (fun s ↦ b (-s)) < 0 := by
      simpa only [reversal, g.reverse_involutive w] using
        (reflected_normal_index g (reversal g w) b).trans_lt hneg
    have hw := (hc.1 g w).mpr
      ⟨fun s ↦ b (-s), hb.comp contDiff_id.neg, hbs.comp_homeomorph (Homeomorph.neg ℝ), hidx⟩
    exact ⟨j, (hflow (γ j).point t).mp hw⟩

end GrassmannianYangyang.Provider
