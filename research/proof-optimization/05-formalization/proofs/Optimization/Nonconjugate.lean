module
public import Optimization.Rel14.Nearby
public import Optimization.Rel14.Representatives
public import Optimization.Rel14.Euler
public import Grassmannian.Paper.Theorem_1_4.Genericity
import Grassmannian.Paper.Theorem_1_4.Lemma_6_1.Proof
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric

/-!
# Individual symmetrized approximation in relative interiors
All residual sets are taken in the actual relative topology. Nearby
metrics in the selection step lie on a single conformal leaf. A tail then
lies in the prescribed relative open piece, even if S contains many leaves.
-/

@[expose] public noncomputable section
open MeasureTheory Filter TopologicalSpace Bundle Set TauCeti Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization

open SmoothMetric Surfaces
variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  {S : Set (SmoothMetric B M)} (hS : Saturated S)

local notation "Met" => SmoothMetric B M
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)
local notation "O" => interior (Set.ofPred (fun q : S ↦ q.val.noConjugatePoints))

include hS

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] in
theorem persistence (r : Met) (g : O) (a : g.val.val.flow.PeriodicTrajectory)
    (U : Set (ProbabilityMeasure r.Sphere)) (hU : U ∈ 𝓝 (r.referenceOrbit g.val.val a)) :
    ∀ᶠ h in 𝓝 g, ∃ b : h.val.val.flow.PeriodicTrajectory, r.referenceOrbit h.val.val b ∈ U := by
  have hg : g.val.val ∈ Core N := relative_core hS g.val g.property
  obtain ⟨d,hd,ha⟩ := nontrivial_class (core_subset hg) a
  choose b hb using fun h : O ↦ h.val.val.exists_representative hd
  have hk : Tendsto (fun h : O ↦ h.val.val) (𝓝 g) (𝓝 g.val.val) :=
    (continuous_subtypeVal.comp continuous_subtypeVal).tendsto g
  have hn : ∀ᶠ h : O in 𝓝 g, h.val.val.noConjugatePoints :=
    Eventually.of_forall fun h ↦ interior_subset h.property
  have ht := (tendsto_representatives_leaf r hd hg hk hn ha hb).2
  exact (ht.eventually hU).mono fun h hh ↦ ⟨b h,hh⟩

theorem select_individual (r : Met) (g : O) :
    ∃ (h : ℕ → O) (a : ∀ n, (h n).val.val.flow.PeriodicTrajectory),
      Tendsto h atTop (𝓝 g) ∧ Tendsto (fun n ↦ r.referenceOrbit (h n).val.val (a n))
        atTop (𝓝 (g.val.val.liouville.map (g.val.val.radial r))) := by
  have hg : g.val.val ∈ Core N := relative_core hS g.val g.property
  have he : surfaceEuler B M < 0 := by
    by_contra! hn
    have hempty := emptyInteriorOfNonnegativeEuler_leaf hn
    simp [hempty] at hg
  obtain ⟨h,a,hh,hs,hlim⟩ := nearbyOrbitApproximation_leaf he r ⟨g.val.val,hg⟩
  let p := fun n ↦ (⟨(h n).val, slice_of_mem hS g.val.property (hs n)⟩ : S)
  have hhv : Tendsto (fun n ↦ (h n).val) atTop (𝓝 g.val.val) := tendsto_subtype_rng.mp hh
  have hp : Tendsto p atTop (𝓝 g.val) := tendsto_subtype_rng.mpr hhv
  obtain ⟨k,hk⟩ := eventually_atTop.mp (hp.eventually (isOpen_interior.eventually_mem g.property))
  let t := fun n ↦ (⟨p (n+k),hk (n+k) (Nat.le_add_left _ _)⟩ : O)
  exact ⟨t,fun n ↦ a (n+k),tendsto_subtype_rng.mpr (hp.comp (tendsto_add_atTop_nat k)),
    hlim.comp (tendsto_add_atTop_nat k)⟩

/-- Geometrically distinct traces, individual symmetrized probabilities. -/
theorem relative_individual :
    ∀ᶠ g : O in residual O, ∃ γ : ℕ → g.val.val.flow.PeriodicTrajectory,
      Function.Injective (fun j ↦ g.val.val.base '' g.val.val.flow.orbit (γ j).point) ∧
      Tendsto (fun j ↦ symmetrizedOrbit g.val.val.reverse (γ j))
        atTop (𝓝 g.val.val.liouville) := by
  by_cases hr : Nonempty Met
  case neg => exact Eventually.of_forall fun g ↦ (hr ⟨g.val.val⟩).elim
  obtain ⟨r⟩ := hr
  have he := residual_individual_of_selection
    (G := ↥O) (K := ProbabilityMeasure r.Sphere)
    (A := fun g ↦ g.val.val.flow.PeriodicTrajectory)
    (m := fun g ↦ g.val.val.liouville.map (g.val.val.radial r))
    (μ := fun g ↦ r.referenceOrbit g.val.val)
    (r.continuous_liouville_reference.comp (continuous_subtypeVal.comp continuous_subtypeVal))
      (persistence hS r) (select_individual hS r)
  filter_upwards [he] with g hg
  obtain ⟨γ,hγ⟩ := hg
  apply g.val.val.distinct_subsequence γ
  have ht := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hγ
    (r.radial g.val.val).continuous
  simpa only [SmoothMetric.referenceOrbit,radial_probability_inverse] using ht

end Grassmannian.Optimization

