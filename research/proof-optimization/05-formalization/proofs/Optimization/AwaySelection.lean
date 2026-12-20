module
public import Optimization.NullHits
public import Optimization.Selection
import Grassmannian.Geometry.Liouville.WeakContinuity
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Selection with perturbations supported off K
Assume only stability by adding a smooth logarithmic length change
vanishing on some neighborhood of K. There is no common neighborhood.
-/

@[expose] public noncomputable section
open Filter Set MeasureTheory TopologicalSpace Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric
namespace Grassmannian.Optimization.Away
open Comparison

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  {S : Set (SmoothMetric B M)} {r : SmoothMetric B M} {I L Z : Type*} [MeasurableSpace Z]

local notation "G" => SmoothMetric B M
local notation "Tests" => C^∞⟮𝓘(ℝ,B), M; 𝓘(ℝ), ℝ⟯

structure AdmissibleFamily (S : Set G) (K : Set M) : Prop where
  closed : IsClosed K
  null : ∀ g ∈ S, NullHits g K
  perturb : ∀ g ∈ S, ∀ u : Tests, (∀ᶠ x in 𝓝ˢ K, u x = 0) → g.conformal u ∈ S

variable {K : Set M}

omit [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [SecondCountableTopology M] [Fact (finrank ℝ B = 2)] in
theorem ray_in_relative {N : Set G} (h : AdmissibleFamily S K)
    (g : RelativeInterior S N) (F : Tests) (hF : ∀ᶠ x in 𝓝ˢ K, F x = 0) :
    ∃ (y : ℕ → RelativeInterior S N) (t : ℕ → ℝ), Tendsto y atTop (𝓝 g) ∧
      (∀ n, 0 < t n) ∧ Tendsto t atTop (𝓝 0) ∧ ∀ n, (y n).val = g.val.conformal (t n • F) := by
  let a := fun n : ℕ ↦ 1 / (n + 1 : ℝ)
  have ha : Tendsto a atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  let u := (fun t : ℝ ↦ g.val.conformal (t • F)) ∘ a
  have hu : Tendsto u atTop (𝓝 g.val) := by
    simpa only [zero_smul,SmoothMetric.conformal_zero] using
      ((g.val.continuous_conformal_ray F).tendsto 0).comp ha
  obtain ⟨x,hx,he⟩ := g.property
  obtain ⟨U,hU,h'⟩ := isOpen_induced_iff.mp (isOpen_interior (s := {x : S | x.val ∈ N}))
  rw [← h'] at hx
  have hg : g.val ∈ S := he ▸ x.property
  have hv : ∀ᶠ n in atTop, u n ∈ RelativeInterior S N := by
    filter_upwards [hu.eventually (hU.mem_nhds (show g.val ∈ U from he ▸ hx))] with n hn
    have hS : u n ∈ S := by
      apply h.perturb g.val hg
      filter_upwards [hF] with z hz
      simp [hz]
    exact ⟨⟨u n,hS⟩,h' ▸ (show (⟨u n,hS⟩ : S) ∈ Subtype.val ⁻¹' U from hn),rfl⟩
  obtain ⟨d,hd⟩ := eventually_atTop.mp hv
  exact ⟨fun n ↦ ⟨u (n+d),hd _ (Nat.le_add_left _ _)⟩, fun n ↦ a (n+d),
    tendsto_subtype_rng.mpr (hu.comp (tendsto_add_atTop_nat d)),
    fun _ ↦ by unfold a; positivity, ha.comp (tendsto_add_atTop_nat d),fun _ ↦ rfl⟩

variable {N : Set (SmoothMetric B M)} (h : AdmissibleFamily S K)
  (D : EndpointData (RelativeInterior S N) r I L Z)
include h D

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] in
theorem select (g : RelativeInterior S N) (m : ProbabilityMeasure g.val.Sphere)
    (hm : Invariant g.val m) (he : Even g.val m) (hf : CanFollow r g m) :
    PrimitiveApprox g.val m := by
  let _ := g.val.sphereSecondCountable
  have hg : g.val ∈ S := by
    obtain ⟨x,_,heq⟩ := g.property
    exact heq ▸ x.property
  have h0 := projection_null _ h.closed.measurableSet (h.null _ hg) m hm
  have hl := D.lifts g
  let Q := fiber (oriented g.val) (D.J g) (D.J g m)
  let proj := fun p : ProbabilityMeasure g.val.Sphere ↦ p.map g.val.base
  have hc : Continuous proj := ProbabilityMeasure.continuous_map g.val.base.continuous
  have hq : IsCompact Q :=
    (hl.continuous.preimage_isClosed_of_isClosed isClosed_closure isClosed_singleton).isCompact
  apply distinct_even g.val m he
  apply in_oriented_of_matching (Z := Z) g.val hl D.crossing m
  · intro p _ hp hv hb
    exact D.modes g m p hm hp he hv hb
  suffices ∃ p ∈ Q, proj p = m.map g.val.base by
    obtain ⟨p,⟨hp,hj⟩,hb⟩ := this
    exact ⟨p,hp,hj,hb⟩
  refine recover (B := B) h.closed (m.map g.val.base) h0 proj hc hq
    (convex_projected g.val (D.J g) (hl.convex g.val) _) ?_
  intro F hF ε hε
  let f : Tests := ⟨F,hF.1⟩
  obtain ⟨y,t,hy,ht,ht0,hc'⟩ := ray_in_relative h g f hF.2.1
  obtain ⟨ν,hν,hr,hb⟩ := hf y hy
  choose p hp b hpos heq hu hd using fun n ↦
    D.bilateral g (y n) f (t n) (hc' n) (ν n) (hν n)
  obtain ⟨q,k,hk,hk'⟩ := CompactSpace.tendsto_subseq p
  have ho : q ∈ oriented g.val := isClosed_closure.mem_of_tendsto hk'
    (Eventually.of_forall fun n ↦ hp (k n))
  have htJ := (hl.continuous q ho).tendsto.comp (tendsto_nhdsWithin_iff.mpr
    ⟨hk',Eventually.of_forall fun n ↦ hp (k n)⟩)
  have hs := (scales F ht ht0 hpos hu hd).comp hk.tendsto_atTop
  have hJ : D.J g q = D.J g m := by
    funext i
    have he' := (D.change g m hm y hy ν hν hr i).congr'
      (Eventually.of_forall fun n ↦ (congrFun (heq n) i).symm)
    simpa only [one_mul] using tendsto_nhds_unique (hs.mul (tendsto_pi_nhds.mp htJ i))
      (he'.comp hk.tendsto_atTop)
  refine ⟨q,⟨ho,hJ⟩,lt_of_le_of_lt ?_ (lt_add_of_pos_right _ hε)⟩
  exact compare_limit F (t := t ∘ k) (m := fun i ↦ (ν (k i)).map (y (k i)).val.base)
    (b := b ∘ k) (p := proj ∘ (p ∘ k)) (fun i ↦ ht (k i)) (ht0.comp hk.tendsto_atTop)
    (fun i ↦ hpos (k i)) (fun i ↦ hu (k i)) (fun i ↦ hd (k i))
    (hb.comp hk.tendsto_atTop) ((hc.tendsto q).comp hk')
/-- Pointwise in the relative conformal core, without a residual qualifier. -/
theorem fixed (g : RelativeInterior S N) :
    PrimitiveApprox g.val g.val.liouville := by
  have hl : g.val.liouville ∈ g.val.admissible := Surfaces.liouvilleMemAdmissible g.val
  apply select h D g g.val.liouville hl.flowInvariant hl.reversalInvariant
  intro y hy
  have hu := (continuous_subtypeVal.tendsto g).comp hy
  refine ⟨fun n ↦ (y n).val.liouville,?_,
    (r.continuous_liouville_reference.tendsto g.val).comp hu,?_⟩
  · intro n
    have hp : (y n).val.liouville ∈ (y n).val.admissible :=
      Surfaces.liouvilleMemAdmissible (y n).val
    exact hp.flowInvariant
  · simp only [SmoothMetric.liouville_base]
    exact ((SmoothMetric.continuous_areaProbability B M).tendsto g.val).comp hu

/-- One residual set, chosen before all targets, for the topology of S. -/
theorem all_even :
    ∀ᶠ g : RelativeInterior S N in residual _, ∀ m : ProbabilityMeasure g.val.Sphere,
      Invariant g.val m → Even g.val m → PrimitiveApprox g.val m := by
  filter_upwards [generic_follow_surface r (fun g : RelativeInterior S N ↦ g.val) continuous_subtypeVal]
    with g hg m hm he
  exact select h D g m hm he (hg m hm)

end Grassmannian.Optimization.Away

