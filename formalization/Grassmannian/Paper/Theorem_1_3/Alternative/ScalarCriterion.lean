module

public import Grassmannian.Paper.Theorem_1_3.Alternative.SingleTest
public import Grassmannian.Paper.Theorem_1_3.Alternative.SingleTestDensity
import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.Geometry.Liouville.Area

/-! # Scalar approximation on dense sets of metrics

Only a single test at a time has to be realized, at some metric in
each nonempty open set. The orbit can first be made nondegenerate
at the same marked period, so the strict estimate persists.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian

open Surfaces Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]


local notation "G" => SmoothMetric B M

namespace Surfaces.Alternative

/-- The strict estimates lie in the closure of their interiors.
Degeneracy of the initial orbit is allowed. -/
theorem TestAbove.mem_closure_interior {g : G} {f : M → ℝ} (hf : Continuous f) {ε : ℝ}
    (he : TestAbove g f ε) : g ∈ closure (interior {h : G | TestAbove h f ε}) := by
  let F : C(M, ℝ) := ⟨f,hf⟩
  let W := {p : G × g.Sphere × ℝ |
    (∫ x, F x ∂(p.1.areaProbability : Measure M)) < g.segmentAverage F p + ε}
  have ho : IsOpen W := isOpen_lt
    ((ProbabilityMeasure.continuous_integral_continuousMap F).comp
      ((SmoothMetric.continuous_areaProbability B M).comp continuous_fst))
    ((g.continuous_segmentAverage F).add continuous_const)
  obtain ⟨γ,hγ⟩ := he
  let p := (g.radial g γ.point, γ.period)
  have hw : (g,p) ∈ W := by
    change _ < g.segmentAverage F (g, g.radial g γ.point, γ.period) + ε
    rw [g.segmentAverage_eq F g γ.point γ.period_pos]
    exact hγ
  have hh : {h : G | (h,p) ∈ W} ∈ 𝓝 g :=
    (ho.preimage (continuous_id.prodMk (continuous_const (y := p)))).mem_nhds hw
  rw [mem_closure_iff]
  intro U hu hg
  obtain ⟨h,⟨hhU,hhW⟩,w,hw',hret,hnd⟩ :=
    perturb_period g γ.point γ.period_pos γ.apply_period (inter_mem (hu.mem_nhds hg) hh)
  have hr : h.radial g w = g.radial g γ.point :=
    Subtype.ext (congrArg g.normalizeVector hw')
  refine ⟨h,hhU,mem_interior_iff_mem_nhds.mpr ?_⟩
  have hhit := (isOpen_nondegenerateMarked_total g ho).mem_nhds
    (x := h) ⟨w,γ.period,γ.period_pos,hret,hnd,by rw [hr]; exact hhW⟩
  filter_upwards [hhit] with k hk
  obtain ⟨v,T,ht,hf',_,hv⟩ := hk
  refine ⟨⟨v,T,ht,hf',k.exists_flow_ne v⟩,?_⟩
  change _ < g.segmentAverage F (k,k.radial g v,T) + ε at hv
  rw [g.segmentAverage_eq F k v ht] at hv
  exact hv

/-- Every test and tolerance may have its own dense set. -/
theorem openDense_of_dense_tests
    (h : ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f → ∀ ε : ℝ, 0 < ε →
      Dense {g : G | TestAbove g f ε}) : SingleTestOpenDense B M := by
  intro f hf ε hε g
  exact closure_minimal (fun _ he ↦ TestAbove.mem_closure_interior hf.continuous he)
    isClosed_closure (h f hf ε hε g)

end Surfaces.Alternative

/-- The quantifiers are test, tolerance, metric neighbourhood, then one orbit. -/
theorem theorem13_of_dense_tests
    (h : ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f → ∀ ε : ℝ, 0 < ε →
      Dense {g : G | TestAbove g f ε}) : Target13 B M :=
  theorem13_of_single_test (generic_singleTestUpper (openDense_of_dense_tests h))

/-- Density of metrics admitting a sequence on the base already suffices.
The set supplied here need not meet a prescribed residual set. -/
theorem theorem13_of_dense_projected
    (h : Dense {g : G | ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      ProjectedEquidistributed γ g.base g.areaProbability}) : Target13 B M := by
  apply theorem13_of_dense_tests
  intro f hf ε hε
  apply h.mono
  rintro g ⟨γ,hγ⟩
  have hs : SingleTestUpper g :=
    singleTestUpper_of_sequence g ⟨γ, fun F hF ↦ hγ ⟨F,hF.continuous⟩⟩
  obtain ⟨a,ha⟩ := hs f hf (ε / 2) (half_pos hε)
  exact ⟨a, ha.trans_lt (by gcongr; exact half_lt_self hε)⟩

/-- A scalar sufficient condition expressed in terms of normalized spectral
quantities. No realization or Weyl law is assumed elsewhere in the branch. -/
theorem theorem13_of_scalar_path
    (h : ∀ f : M → ℝ, ContMDiff 𝓘(ℝ,B) 𝓘(ℝ) ∞ f → ScalarTestPath B f) :
    Target13 B M :=
  theorem13_of_dense_tests fun f hf _ hε ↦ dense_testAbove_of_spectral (h f hf) hε

end Grassmannian
