module
public import Optimization.Greedy
public import Optimization.Relative
public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericApproximation
public import Grassmannian.Paper.Theorem_1_3.Alternative.OrientationCover
public import Grassmannian.Paper.Preliminaries.EquidistributionUpgrade
public import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Grassmannian.Geometry.Surface.ImmersedZero
import Grassmannian.Topology.ResidualHits
import Grassmannian.Paper.Preliminaries.ClosedGeodesics
import Grassmannian.MeasureTheory.Probability.Borel
import Grassmannian.Paper.Theorem_1_3.Alternative.MarkedApproximation
import Grassmannian.Geometry.Liouville.SegmentAverage
import Grassmannian.Geometry.Liouville.Area
import Grassmannian.Geometry.Liouville.ConformalAreaRay
import all Grassmannian.Paper.Preliminaries.ExtendTests
import all Grassmannian.Paper.Theorem_1_3.Alternative.SingleTestDensity
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import Mathlib.Topology.Baire.BaireMeasurable

@[expose] public noncomputable section
open Bundle TauCeti TauCeti.Manifold Filter Set Module MeasureTheory TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Optimization

open CriticalSelection Surfaces Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

/-!
# From the scalar test to directional cumulative equidistribution

The selected base sequence and the universal upgrade in Theorem 1.3 use
the same relative generic set. The direction of any individual trajectory
has no bearing on these symmetrized cumulative statements.
-/

omit [Fact (finrank ℝ B = 2)] in
/-- A fixed metric and one orbit per smooth test suffice to construct a single
sequence, even without a priori bounds on the chosen periods. -/
theorem projected_of_single_test (g : G) (h : SingleTestUpper g) :
    ∃ γ : ℕ → g.flow.PeriodicTrajectory, ProjectedEquidistributed γ g.base g.areaProbability := by
  let ν := fun γ : g.flow.PeriodicTrajectory ↦ (symmetrizedOrbit g.reverse γ).map g.base
  have ho : Greedy.Oracle g.areaProbability ν := by
    intro H ε hε
    have hδ : 0 < ε / 4 := by positivity
    obtain ⟨f, hdist, -⟩ := H.continuous.exists_contMDiff_approx IB ⊤
      continuous_const (fun _ ↦ hδ)
    obtain ⟨γ, hγ⟩ := h f (f.contMDiff.of_le (by simp)) _ hδ
    let F : C(M, ℝ) := ⟨f, f.contMDiff.continuous⟩
    refine ⟨γ, ?_⟩
    have hb : ∀ x, dist (F x) (H x) ≤ ε / 4 := fun x ↦ (hdist x).le
    have h₁ := probIntegral_dist_le g.areaProbability F H hb
    have h₂ := probIntegral_dist_le (ν γ) F H hb
    change (∫ x, F x ∂g.areaProbability.toMeasure) ≤
      (∫ t in (0 : ℝ)..γ.period, F (g.base (g.flow t γ.point))) / γ.period + ε / 4 at hγ
    rw [projected_integral g γ F] at hγ
    rw [Real.dist_eq, abs_le] at h₁ h₂
    change (∫ x, H x ∂g.areaProbability.toMeasure) < (∫ x, H x ∂(ν γ).toMeasure) + ε
    linarith only [h₁.1, h₂.2, hγ, hε]
  obtain ⟨γ,hγ⟩ := Greedy.cumulative_of_single_test g.areaProbability ν
    (fun u ↦ u.period) (fun u ↦ u.period_pos) (tendsto_sum_period g.exists_flow_ne) ho
  exact ⟨γ,(projectedEquidistributed_iff γ g.reverse g.base g.base_reverse _).mpr
    ((lengthEquidistributed_iff _ _).mpr hγ)⟩

theorem directional_of_selected (g : G) (hg : ¬ g.noConjugatePoints)
    (hs : SingleTestUpper g) (ha : PeriodicApproximation g) :
    ∃ γ : ℕ → g.flow.PeriodicTrajectory, Tendsto
      (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ symmetrizedOrbit g.reverse (γ j)))
      atTop (𝓝 g.liouville) := by
  obtain ⟨γ,hγ⟩ := projected_of_single_test g hs
  exact ⟨γ,cumulative_tendsto_of_unique_admissible (rigid_selected g hg hs ha)
    g.reverse_involutive g.flow_reverse γ
    ((projectedEquidistributed_iff γ g.reverse g.base g.base_reverse _).mp hγ)⟩

/-- On the relatively open conjugate locus. This is the first branch of
relative 1.1. Relative 1.3 is given by relative_rigidity in Relative.lean. -/
theorem relative_conjugate {S : Set G} (hS : Saturated S)
    {W : ℕ → G → ℝ} (hmm : IsSurfaceMinmax W) (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ)))) :
    ∀ᶠ q : ↥{q : S | ¬q.val.noConjugatePoints} in residual _,
      ∃ γ : ℕ → q.val.val.flow.PeriodicTrajectory, Tendsto
        (cumulative (fun j ↦ (γ j).period_pos)
          (fun j ↦ symmetrizedOrbit q.val.val.reverse (γ j))) atTop (𝓝 q.val.val.liouville) := by
  have ho : IsOpen {q : S | ¬q.val.noConjugatePoints} :=
    (closedNoConjugate (B := B) (M := M)).isOpen_compl.preimage continuous_subtypeVal
  have ht := tendsto_residual_of_isOpenMap continuous_subtypeVal ho.isOpenMap_subtypeVal
  filter_upwards [ht.eventually (relative_selected hS hmm hreal hweyl)] with q hq
  exact directional_of_selected q.val.val q.property hq.1 hq.2

end Grassmannian.Optimization

