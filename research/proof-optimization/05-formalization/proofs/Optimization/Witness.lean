module
public import Optimization.Powers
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
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Common
open Surfaces Surfaces.Alternative Greedy Away

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  (r : SmoothMetric B M)
local notation "G" => SmoothMetric B M

def sampled (F : C(r.Sphere, ℝ)) (p : G × r.Sphere × ℝ) : ℝ :=
  ∫ s in (0 : ℝ)..1, F (r.radialFlow p.1 (s*p.2.2) p.2.1)

omit [Fact (finrank ℝ B = 2)] in
theorem continuous_sampled (F : C(r.Sphere,ℝ)) : Continuous (sampled r F) := by
  unfold sampled
  refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    (f := fun (p : G × r.Sphere × ℝ) (s : ℝ) ↦ F (r.radialFlow p.1 (s*p.2.2) p.2.1)) ?_ _ _
  let k := fun p : (G × r.Sphere × ℝ) × ℝ ↦ (p.1.1, p.2 * p.1.2.2, p.1.2.1)
  have hk : Continuous k := by unfold k; fun_prop
  exact F.continuous.comp ((r.continuous_radialFlow ⊤ le_top).comp hk)

omit [Fact (finrank ℝ B = 2)] in
theorem sampled_eq (F : C(r.Sphere,ℝ)) (g : G) (γ : g.flow.PeriodicTrajectory) :
    sampled r F (g,g.radial r γ.point,γ.period) =
      evalLaw ((orbitProbability γ).map (g.radial r)) F := by
  let f := F.comp (g.radial r).toContinuousMap
  have he : evalLaw ((orbitProbability γ).map (g.radial r)) F = evalLaw (orbitProbability γ) f :=
    integral_map_probability (orbitProbability γ) (g.radial r).toContinuousMap F
  rw [he]
  change _ = ∫ x, f x ∂(orbitProbability γ).toMeasure
  rw [integral_orbitProbability]
  unfold sampled
  have hv : r.radial g (g.radial r γ.point) = γ.point := g.radialMap_inverse r _
  simp only [r.radialFlow_apply,hv]
  change (∫ s in (0:ℝ)..1, f (g.flow (s*γ.period) γ.point)) = _
  simpa only [zero_mul,one_mul,smul_eq_mul,inv_mul_eq_div] using
    intervalIntegral.integral_comp_mul_right (a := (0:ℝ)) (b := 1)
      (fun t ↦ f (g.flow t γ.point)) γ.period_pos.ne'

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

def Witness (F : C(r.Sphere,ℝ)) (ε : ℝ) : Set G :=
  {g | ∃ γ : g.flow.PeriodicTrajectory, evalLaw ((orbitProbability γ).map (g.radial r)) F <
        evalLaw (g.liouville.map (g.radial r)) F + ε}

/-- The same ambient open set is dense along each admissible family;
the local perturbation is taken inside the particular family. -/
theorem dense_open_witness {S : Set G} {K : Set M} (hS : AdmissibleFamily S K)
    (hd : Dense {q : S | Both q.val}) (F : C(r.Sphere,ℝ)) {ε : ℝ} (hε : 0 < ε) :
    Dense {q : S | q.val ∈ interior (Witness r F ε)} := by
  intro q
  rw [mem_closure_iff]
  intro U hU hq
  obtain ⟨p,hp,hpU⟩ := hd.exists_mem_open hU ⟨q,hq⟩
  obtain ⟨γ,hγ,_⟩ := hp
  let g := p.val
  let H := F.comp (g.radial r).toContinuousMap
  obtain ⟨i,hi⟩ := scalar_from_cumulative _ _ hγ (-H) ε hε
  rw [map_neg,map_neg] at hi
  let W := {a : G × r.Sphere × ℝ | sampled r F a <
    evalLaw (a.1.liouville.map (a.1.radial r)) F + ε}
  have ho : IsOpen W := isOpen_lt (continuous_sampled r F)
    (((ProbabilityMeasure.continuous_integral_continuousMap F).comp
      (r.continuous_liouville_reference.comp continuous_fst)).add continuous_const)
  let d := (g.radial r (γ i).point,(γ i).period)
  have hw : (g,d) ∈ W := by
    have he (m : ProbabilityMeasure g.Sphere) : evalLaw (m.map (g.radial r)) F = evalLaw m H :=
      integral_map_probability m (g.radial r).toContinuousMap F
    change sampled r F (g,g.radial r (γ i).point,(γ i).period) <
      evalLaw (g.liouville.map (g.radial r)) F + ε
    rw [sampled_eq r F g (γ i),he,he]
    change -evalLaw g.liouville H < -evalLaw (orbitProbability (γ i)) H + ε at hi
    linarith
  obtain ⟨V,hV,rfl⟩ := isOpen_induced_iff.mp hU
  have hn := (ho.preimage (continuous_id.prodMk (continuous_const (y := d)))).mem_nhds hw
  obtain ⟨h,⟨hh,hhW⟩,hs,w,hw',hret,hnd⟩ :=
    perturb_relative_off hS g p.property (γ i).point (γ i).period_pos
      (γ i).apply_period (inter_mem (hV.mem_nhds hpU) hn)
  have hr : h.radial r w = g.radial r (γ i).point :=
    Subtype.ext (congrArg r.normalizeVector hw')
  refine ⟨⟨h,hs⟩,hh,mem_interior_iff_mem_nhds.mpr ?_⟩
  have hhit := (isOpen_nondegenerateMarked_total r ho).mem_nhds
    (x := h) ⟨w,(γ i).period,(γ i).period_pos,hret,hnd,by rw [hr]; exact hhW⟩
  filter_upwards [hhit] with k hk
  obtain ⟨v,T,ht,hf,_,hv⟩ := hk
  let ξ : k.flow.PeriodicTrajectory := ⟨v,T,ht,hf,k.exists_flow_ne v⟩
  refine ⟨ξ,?_⟩
  rw [← sampled_eq r F k ξ]
  exact hv

end Grassmannian.Optimization.Common

