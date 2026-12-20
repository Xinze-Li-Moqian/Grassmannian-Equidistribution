module
public import Optimization.AwayVariational
public import Optimization.OrientedPrefix
import Grassmannian.Paper.Theorem_1_1.ResidualSets
import Grassmannian.Paper.Theorem_1_1.WeightedAverages
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible

/-!
# The two branches with perturbations off a closed set
This route never invokes the external Bonahon or Li--Staffa declarations.
The width, endpoint and angular inputs are hypotheses of the theorem.
-/
@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Optimization.Away
open Surfaces Surfaces.Alternative
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  {S : Set (SmoothMetric B M)} {r : SmoothMetric B M} {I L Z : Type*} [MeasurableSpace Z]
  {K : Set M}

local notation "G" => SmoothMetric B M

/-- Both prefix limits use the same marked sequence. -/
def Both (g : G) : Prop :=
  ∃ γ : ℕ → g.flow.PeriodicTrajectory,
    Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ orbitProbability (γ j)))
      atTop (𝓝 g.liouville) ∧
    Tendsto (cumulative (fun j ↦ (γ j).period_pos)
      (fun j ↦ symmetrizedOrbit g.reverse (γ j))) atTop (𝓝 g.liouville)

theorem both_of_oriented (g : G) (γ : ℕ → g.flow.PeriodicTrajectory)
    (hc : Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ orbitProbability (γ j)))
      atTop (𝓝 g.liouville)) : Both g := by
  refine ⟨γ,hc,(lengthEquidistributed_iff _ _).mp ⟨fun j ↦ (γ j).period_pos,?_⟩⟩
  intro H
  let R := H.comp g.reverse
  let F : C(g.Sphere,ℝ) := ⟨fun x ↦ (H x + R x) / 2,
    (H.continuous.add R.continuous).div_const 2⟩
  have hmid (ν : ProbabilityMeasure g.Sphere) :
      (∫ x, H x ∂(midpointProbability ν (ν.map g.reverse)).toMeasure) =
      ∫ x, F x ∂ν.toMeasure := by
    rw [integral_midpointProbability,integral_map_probability]
    change ((∫ x, H x ∂ν.toMeasure) + ∫ x, R x ∂ν.toMeasure) / 2 =
      ∫ x, (H x + R x) / 2 ∂ν.toMeasure
    rw [integral_div,integral_add
      (H.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))
      (R.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _))]
  have h : g.liouville ∈ g.admissible := liouvilleMemAdmissible g
  have hm := hmid g.liouville
  rw [h.reversalInvariant,midpointProbability_self] at hm
  simp only [symmetrizedOrbit,hmid,hm]
  exact ((lengthEquidistributed_iff _ _).mpr hc).2 F

/-- Any admissible family, in its own topology. Only the relative
no-conjugate interior needs endpoint data. -/
theorem both (h : AdmissibleFamily S K)
    {W : ℕ → G → ℝ} (hmm : IsSurfaceMinmax W) (hreal : RealizedLengths W)
    (hweyl : ∃ c : ℝ, 0 < c ∧ ∀ g : G, Tendsto (fun n : ℕ ↦ W n g / √((n : ℝ) + 1))
      atTop (𝓝 (c * √(g.area.mass : ℝ))))
    (D : EndpointData (RelativeInterior S {g | g.noConjugatePoints}) r I L Z) :
    ∀ᶠ q : S in residual S, Both q.val := by
  have hn : IsClosed {q : S | q.val.noConjugatePoints} :=
    (closedNoConjugate (B := B) (M := M)).preimage continuous_subtypeVal
  apply residual_of_compl_and_interior hn
  · filter_upwards [residual_on_open hn.isOpen_compl
      (relative_selected_off h hmm hreal hweyl)] with q hq
    obtain ⟨γ,hγ⟩ := directional_of_selected q.val.val q.property hq.1 hq.2
    obtain ⟨δ,hδ⟩ := orient_cumulative q.val.val _ γ hγ
    exact both_of_oriented q.val.val δ hδ
  · apply Eventually.of_forall
    intro q
    let v : RelativeInterior S {g | g.noConjugatePoints} :=
      ⟨q.val.val,q.val,q.property,rfl⟩
    obtain ⟨γ,_,_,hγ⟩ := fixed h D v
    apply both_of_oriented v.val γ
    refine (lengthEquidistributed_iff _ _).mp ⟨fun j ↦ (γ j).period_pos, fun F ↦ ?_⟩
    exact tendsto_weighted_averages (fun j ↦ (γ j).period_pos)
      (tendsto_sum_period v.val.exists_flow_ne γ)
      (((ProbabilityMeasure.continuous_integral_continuousMap F).tendsto _).comp hγ)

end Grassmannian.Optimization.Away

