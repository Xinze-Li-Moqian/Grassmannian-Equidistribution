module
public import Optimization.Nonconjugate
public import Optimization.Conjugate
public import Optimization.Slice
public import Grassmannian.Paper.Theorem_1_1.Proof
public import Grassmannian.Paper.Theorem_1_2.Proof
public import Grassmannian.Paper.Theorem_1_3.Alternative.Proof
public import Grassmannian.Paper.Theorem_1_4.Proof
import Grassmannian.Paper.Theorem_1_1.ResidualSets
import Grassmannian.Paper.Preliminaries.GenericBase
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Relative equidistribution and nearby-ray closing
The relative theorem uses width hypotheses and the Bonahon input inherited
through the symmetrized no-conjugate branch. Exact vector closing below is
stated only for the entire space of metrics.
-/

@[expose] public noncomputable section
open MeasureTheory Filter TopologicalSpace Bundle Set Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization

open Surfaces Surfaces.Alternative
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M

/-- The existing smooth branch immediately lowers the number of external inputs. -/
theorem ambient11 : Target11 B M :=
  assemble closedNoConjugate genericBase theorem13_alternative theorem14

theorem ambient12 : Target12 B M :=
  close_of_tangent (ambient11 (B := B) (M := M))

variable {W : ℕ → SmoothMetric B M → ℝ} (hmm : IsSurfaceMinmax W)
  (hreal : RealizedLengths W)
  (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : SmoothMetric B M,
    Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ))))
include hmm hreal hweyl

/-- The two relative residual sets are combined only in S. -/
theorem relative11 {S : Set G} (hS : Saturated S) :
    ∀ᶠ q : S in residual S, ∃ γ : ℕ → q.val.flow.PeriodicTrajectory,
      Tendsto (cumulative (fun j ↦ (γ j).period_pos)
        (fun j ↦ symmetrizedOrbit q.val.reverse (γ j))) atTop (𝓝 q.val.liouville) := by
  have hn : IsClosed {q : S | q.val.noConjugatePoints} :=
    (closedNoConjugate (B := B) (M := M)).preimage continuous_subtypeVal
  apply residual_of_compl_and_interior hn
  · exact relative_conjugate hS hmm hreal hweyl
  · filter_upwards [relative_individual hS] with q hq
    obtain ⟨γ,_,hγ⟩ := hq
    exact ⟨γ,individual_to_cumulative q.val.val γ hγ⟩

theorem conformal11 (g₀ : G) :
    ∀ᶠ q : Slice g₀ in residual (Slice g₀), ∃ γ : ℕ → q.val.flow.PeriodicTrajectory,
      Tendsto (cumulative (fun j ↦ (γ j).period_pos)
        (fun j ↦ symmetrizedOrbit q.val.reverse (γ j))) atTop (𝓝 q.val.liouville) :=
  relative11 hmm hreal hweyl (saturated_slice g₀)

/-- A generic metric in the prescribed conformal class has dense vectors
admitting some nondegenerate positive return. -/
theorem conformal_dense (g₀ : G) :
    ∀ᶠ q : Slice g₀ in residual (Slice g₀), Dense (NondegenerateVectors q.val) := by
  filter_upwards [conformal11 hmm hreal hweyl g₀,
    relativePeriodicApproximation (saturated_slice g₀)] with q hq ha
  obtain ⟨γ,hγ⟩ := hq
  have := q.val.liouville_open_pos
  have hs := support_le_periodicClosure q.val.flow_reverse γ hγ.mapClusterPt
  rw [Measure.support_eq_univ] at hs
  exact fun y ↦ closure_minimal (fun z hz ↦ ha z hz) isClosed_closure (hs (mem_univ y))

/-- Every initial ray is approached by rays with a nondegenerate mark on
nearby conformal metrics. The sequence of rays need not be constant. -/
theorem conformal_nearby12 (g : G) (z : g.Sphere) :
    ∃ (k : ℕ → Slice g) (v : ℕ → g.Sphere), Tendsto (fun n ↦ (k n).val) atTop (𝓝 g) ∧
      Tendsto v atTop (𝓝 z) ∧
      ∀ n, g.radial (k n).val (v n) ∈ NondegenerateVectors (k n).val := by
  let _ := complete_slice g
  let _ := baire_slice g
  let _ := g.sphereSecondCountable
  let Q := {q : Slice g | Dense (NondegenerateVectors q.val)}
  have hd : Dense Q := dense_of_mem_residual (conformal_dense hmm hreal hweyl g)
  let D := {p : Slice g × g.Sphere | g.radial p.1.val p.2 ∈ NondegenerateVectors p.1.val}
  let q : Slice g := ⟨g,mem_slice g⟩
  have hc : (q,z) ∈ closure D := by
    rw [mem_closure_iff]
    intro W hW hp
    obtain ⟨V,hV,U,hU,hsub⟩ := mem_nhds_prod_iff.mp (hW.mem_nhds hp)
    obtain ⟨p,hpV,hpQ⟩ := (mem_closure_iff_nhds.mp (hd q)) V hV
    have hd' : Dense ((g.radial p.val) ⁻¹' NondegenerateVectors p.val) :=
      Dense.preimage hpQ (g.radial p.val).isOpenMap
    obtain ⟨v,hv,hdv⟩ := mem_closure_iff_nhds.mp (hd' z) U hU
    exact ⟨(p,v), hsub ⟨hpV,hv⟩, hdv⟩
  obtain ⟨s,hs,ht⟩ := mem_closure_iff_seq_limit.mp hc
  exact ⟨fun n ↦ (s n).1,fun n ↦ (s n).2,
    (continuous_subtypeVal.tendsto q).comp ht.fst_nhds,ht.snd_nhds,hs⟩

end Grassmannian.Optimization

