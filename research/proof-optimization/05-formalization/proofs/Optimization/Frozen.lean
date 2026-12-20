module
public import Optimization.AwayAssembly
public import Optimization.Slice
import Grassmannian.Paper.Preliminaries.ClosedGeodesics
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology
import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Fixing all metric jets on a prescribed closed subset
We impose equality of the actual metric coefficients and every chart
derivative, in every chart in the chosen atlas. The topology is the
relative smooth topology, with no new topology on the conformal factors.
-/

@[expose] public noncomputable section
open Bundle TauCeti TauCeti.Manifold Filter Set MeasureTheory Module TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Away
open ContMDiffRiemannianMetric Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ,B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

def Frozen (r : G) (K : Set M) : Set G :=
  Slice r ∩ {g | ∀ p : M, ∀ y : (extChartAt IB p).target, (extChartAt IB p).symm y ∈ K →
    ∀ n : ℕ, g.chartMetricDerivative p n y = r.chartMetricDerivative p n y}

omit [CompactSpace M] [T2Space M] [Fact (finrank ℝ B = 2)] [FiniteDimensional ℝ B] in
theorem self_frozen (r : G) (K : Set M) : r ∈ Frozen r K :=
  ⟨mem_slice r,fun _ _ _ _ ↦ rfl⟩

omit [CompactSpace M] in
theorem closed_frozen (r : G) (K : Set M) : IsClosed (Frozen r K) := by
  let _ : NormedAddCommGroup (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  apply (closed_slice r).inter
  simp only [Set.ofPred_forall]
  refine isClosed_iInter fun p ↦ isClosed_iInter fun y ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun n ↦ isClosed_eq ?_ continuous_const
  exact (continuous_eval_const y).comp
    (continuous_chartMetricDerivative (I := IB) (M := M) ⊤ p (m := n) le_top)

theorem baire_frozen (r : G) (K : Set M) : BaireSpace (Frozen r K) := by
  let _ := smoothMetric_completelyMetrizable B M
  let _ := (closed_frozen r K).isCompletelyMetrizableSpace
  infer_instance

omit [CompactSpace M] [T2Space M] [Fact (finrank ℝ B = 2)] [FiniteDimensional ℝ B] in
theorem perturb_frozen (r : G) {K : Set M} (g : G) (hg : g ∈ Frozen r K)
    (u : Tests) (hu : ∀ᶠ x in 𝓝ˢ K, u x = 0) : g.conformal u ∈ Frozen r K := by
  refine ⟨saturated_slice r g hg.1 u,?_⟩
  intro p y hy n
  have hu' : ∀ᶠ x in 𝓝 ((extChartAt IB p).symm y), u x = 0 :=
    hu.filter_mono (nhds_le_nhdsSet hy)
  have he : (g.conformal u).toNondegenerateMetric.chartMetric p =ᶠ[𝓝 y.val]
      g.toNondegenerateMetric.chartMetric p := by
    filter_upwards [(isOpen_extChartAt_target p).mem_nhds y.property,
      (continuousAt_extChartAt_symm'' y.property).tendsto.eventually hu'] with z hz hu0
    ext v w
    simp only [ContMDiffNondegenerateMetric.chartMetric_apply _ hz,
      toNondegenerateMetric_apply,SmoothMetric.conformal_inner,hu0,mul_zero,
      Real.exp_zero,one_mul]
  refine Eq.trans ?_ (hg.2 p y hy n)
  exact (chartMetricDerivative_apply (g.conformal u) p n y).trans <|
    ((he.iteratedFDeriv ℝ n).eq_of_nhds).trans (chartMetricDerivative_apply g p n y).symm

omit [Fact (finrank ℝ B = 2)] in
theorem frozen_family (r : G) {K : Set M} (hk : IsClosed K)
    (hn : ∀ g ∈ Frozen r K, NullHits g K) : AdmissibleFamily (Frozen r K) K :=
  ⟨hk,hn,perturb_frozen r⟩


/-- Parameter nullity on smooth immersed arcs. Lebesgue measure on the
unit parameter interval suffices, regardless of the speed. -/
def ArcNull (K : Set M) : Prop :=
  ∀ γ : ℝ → M, ContMDiff 𝓘(ℝ) IB ∞ γ →
    (∀ t : ℝ, mfderiv 𝓘(ℝ) IB γ t (1 : ℝ) ≠ 0) →
    (volume.restrict (Icc (0:ℝ) 1)) (γ ⁻¹' K) = 0

omit [Fact (finrank ℝ B = 2)] in
theorem arc_null_hits {K : Set M} (ha : ArcNull (B := B) K) (g : G) : NullHits g K := by
  intro z
  apply ha _ (g.smooth_base_orbit z)
  intro t
  rw [← curveVelocity_apply]
  have h := g.unit_ne_zero (g.flow t z)
  rw [g.flow_is_velocity] at h
  exact h

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

theorem frozen11 (r : G) {K : Set M} (hk : IsClosed K) (ha : ArcNull (B := B) K)
    {W : ℕ → G → ℝ} (hmm : IsSurfaceMinmax W) (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ))))
    {I L Z : Type*} [MeasurableSpace Z]
    (D : EndpointData (RelativeInterior (Frozen r K) {g | g.noConjugatePoints}) r I L Z) :
    ∀ᶠ q : Frozen r K in residual _, Both q.val :=
  both (frozen_family r hk (fun g _ ↦ arc_null_hits ha g)) hmm hreal hweyl D

end Grassmannian.Optimization.Away

