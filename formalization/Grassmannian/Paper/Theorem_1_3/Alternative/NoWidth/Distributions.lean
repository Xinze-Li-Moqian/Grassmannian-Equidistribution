module

public import Grassmannian.Paper.Theorem_1_3.Alternative.DistributionRigidity
public import Grassmannian.Paper.Theorem_1_3.Alternative.NoWidth.LocalIntegral
public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericCriterion
public import Grassmannian.MeasureTheory.InvariantMeasures.SupportedLimits
import Grassmannian.Geometry.OrientationCover.CoverTransport
import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Grassmannian.Analysis.Fourier.WeakInvariance
import all Grassmannian.Dynamics.PoincareMap.SelectJetsFlowBox
import Mathlib.Topology.Baire.BaireMeasurable

/-!
# Generic determination by low modes

Apply local rigidity to the smooth representative of a one-sided
distribution, or to a branch from the orientation cover. The residual
metric is always selected downstairs. For every base probability the
reversible invariant lift is unique when it exists. In particular
projection embeds this compact convex space, and normalized area gives
the original measure statement.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty Grassmannian.SmoothMetric

namespace Grassmannian

open Surfaces Surfaces.Alternative Surface NoWidth Surfaces.Dynamics
open scoped Grassmannian.OrientationLift
open Grassmannian.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ,B)
local notation "Mc" => TauCeti.Manifold.OrientationCover IB M

variable (g : SmoothMetric B M)
local notation "K" => Set.ofPred (fun z : UnitSphere g ↦ g.conjugateDirection z)
local notation "k" => OrientationLift.metric g

theorem NoWidth.oneSided_of_pair_stability
    (hg : ¬ g.noConjugatePoints) (ha : PeriodicApproximation g) (hb : PairStable g)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) : OneSidedRigidity g o := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  apply oneSided_of_germ g o
  intro f hf hi
  obtain ⟨p,hp⟩ : ∃ p, g.conjugateDirection p := by
    by_contra! hn
    exact hg (g.noConjugatePoints_iff.mpr hn)
  have hK : IsOpen K := ((indexCriterion (B := B) (M := M)).2.2.1 g).1
  refine ⟨p,hp,locally_constant_of_pair_stability g ha hb K hK (fun _ hz ↦ hz)
    f ?_ (fun z hz t _ ↦ hi _ hz t) p hp⟩
  exact fun σ x hx _ hn hs ↦ SmoothAtDirection.comp_param (σ := σ) hn (hf _ hx) hs

/-- A nonsymmetric distribution upstairs need not descend. Its smooth
representative still has a single branch with the required endpoint property. -/
theorem NoWidth.cover_oneSided_of_pair_stability
    (hg : ¬ g.noConjugatePoints) (ha : PeriodicApproximation g) (hb : PairStable g)
    (ho : ¬ TauCeti.Orientable IB M)
    (o : TauCeti.Manifold.Orientation IB Mc (Fin 2)) :
    letI : ConnectedSpace Mc := OrientationLift.connected ho
    OneSidedRigidity (k) o := by
  let _ : ConnectedSpace Mc := OrientationLift.connected ho
  let _ : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨(k).toRiemannianMetric⟩
  have hK : IsOpen K := ((indexCriterion (B := B) (M := M)).2.2.1 g).1
  have hne : (K).Nonempty := by
    by_contra h
    exact hg (g.noConjugatePoints_iff.mpr (fun z hz ↦ h ⟨z,hz⟩))
  apply oneSided_of_germ (k) o
  intro f hf hi
  have hconj (w : (k).Sphere) (hw : sphereProjection g w ∈ K) :
      (k).conjugateDirection w := (conjugateDirection_lift_iff g ho w).mpr hw
  obtain ⟨w,hw,hbranch⟩ := (sphereTwoSheeted g).invariant_branch hK hne
    (k).flow g.flow (sphereProjection_flow g) f
    (fun w hw ↦ (hf w (hconj w hw)).continuousAt) (fun w hw ↦ hi w (hconj w hw))
  obtain ⟨σ,hσ,ht,hr,hl,_⟩ := localLift g w
  obtain ⟨V,hV,hVK,hinv⟩ := hbranch σ ht hr
  obtain ⟨Q,hQ,hinvQ⟩ := Surfaces.Dynamics.smooth_ambient_inverse g w
  have he : ∀ᶠ y in 𝓝 (sphereProjection g w), (σ y).val = Q y.val := by
    filter_upwards [ht.eventually hinvQ,hr] with y hy hr'
    change Q (sphereProjection g (σ y)).val = (σ y).val at hy
    rwa [hr',eq_comm] at hy
  obtain ⟨W,hW,openW,hwW⟩ := mem_nhds_iff.mp
    (inter_mem hV (hr.and (he.and ((continuous_subtypeVal.tendsto _).eventually hQ))))
  have hd : SmoothOnDisks g W (f ∘ σ) := by
    intro a x hx n hn h
    apply SmoothAtDirection.comp_param (σ := σ ∘ a) hn
    · apply hf
      apply hconj
      rw [Function.comp_apply,(hW hx).2.1]
      exact hVK (hW hx).1
    have ht' : ContinuousAt a x :=
      (Topology.IsInducing.induced (Subtype.val : g.Sphere → _)).continuousAt_iff.mpr h.continuousAt
    apply (((hW hx).2.2.2.of_le hn).comp x h).congr_of_eventuallyEq
    filter_upwards [ht'.eventually (openW.eventually_mem hx)] with y hy
    exact (hW hy).2.2.1
  have hc := locally_constant_of_pair_stability g ha hb W openW
    (fun _ hy ↦ hVK (hW hy).1) (f ∘ σ) hd
    (fun z hz t ht' ↦ hinv z (hW hz).1 t (hW ht').1) _ hwW
  refine ⟨w,hconj w hw,?_⟩
  filter_upwards [hl, ((sphereProjection g).continuous.tendsto w).eventually hc]
    with z hz he'
  simpa only [Function.comp_apply,hz,hσ] using he'

/-- In the nonorientable case the assertion is about every one-sided
distribution on the connected cover of the chosen metric. -/
theorem NoWidth.genericDistributionRigidity :
    ∀ᶠ g : {g : SmoothMetric B M // ¬g.noConjugatePoints} in
      residual {g : SmoothMetric B M // ¬g.noConjugatePoints},
      (∀ o, OneSidedRigidity g.val o ∧ LowModeInjectivity g.val o) ∧
      (∀ ho : ¬ TauCeti.Orientable IB M,
        letI : ConnectedSpace Mc := OrientationLift.connected ho
        ∀ o, OneSidedRigidity (OrientationLift.metric g.val) o ∧
        LowModeInjectivity (OrientationLift.metric g.val) o) := by
  have hopen : IsOpen {g : SmoothMetric B M | ¬ g.noConjugatePoints} :=
    (closedNoConjugate (B := B) (M := M)).isOpen_compl
  have ht := tendsto_residual_of_isOpenMap continuous_subtypeVal hopen.isOpenMap_subtypeVal
  filter_upwards [ht.eventually genericPeriodicApproximation,ht.eventually genericPairStable]
    with g ha hb
  constructor
  · intro o
    have h := oneSided_of_pair_stability g.val g.property ha hb o
    exact ⟨h,lowModes_of_oneSided _ _ h⟩
  · intro ho
    let _ : ConnectedSpace Mc := OrientationLift.connected ho
    intro o
    have h := cover_oneSided_of_pair_stability g.val g.property ha hb ho o
    exact ⟨h,lowModes_of_oneSided _ _ h⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
/-- Lift an arbitrary common marginal with equal sheet weights. No density
with respect to area or fixed-point assumption on a deck action is needed. -/
theorem NoWidth.projection_injective_downstairs (ho : ¬ TauCeti.Orientable IB M)
    (hh : letI : ConnectedSpace Mc := OrientationLift.connected ho
      ∀ ρ : ProbabilityMeasure Mc,
        (admissibleProbabilities (k).flow (k).reverse (k).base ρ).Subsingleton)
    (ρ : ProbabilityMeasure M) :
    (admissibleProbabilities g.flow g.reverse g.base ρ).Subsingleton := by
  let _ : ConnectedSpace Mc := OrientationLift.connected ho
  have lift (μ : ProbabilityMeasure g.Sphere) (h : IsAdmissible g.flow g.reverse g.base ρ μ) :
      IsAdmissible (k).flow (k).reverse (k).base ((twoSheeted B M).lift ρ)
        ((sphereTwoSheeted g).lift μ) := by
    refine ⟨fun t ↦ ?_, ?_, ?_⟩
    · rw [(sphereTwoSheeted g).lift_natural (sphereTwoSheeted g) μ
        ((k).flow t) (g.flow t) ((k).flow.continuous_toFun t) (g.flow.continuous_toFun t)
        (sphereProjection_flow g t) (fun z ↦ (sphereDeck_flow g t z).symm), h.flowInvariant]
    · rw [(sphereTwoSheeted g).lift_natural (sphereTwoSheeted g) μ
        (k).reverse g.reverse (k).reverse.continuous g.reverse.continuous
        (sphereProjection_reverse g) (fun z ↦ (sphereDeck_reverse g z).symm), h.reversalInvariant]
    · rw [(sphereTwoSheeted g).lift_natural (twoSheeted B M) μ
        (k).base g.base (k).base.continuous g.base.continuous
        (fun _ ↦ rfl) (fun _ ↦ rfl), h.areaProjection]
  intro μ hμ ν hν
  have he := hh _ (lift μ hμ) (lift ν hν)
  rw [← (sphereTwoSheeted g).map_lift μ, he, (sphereTwoSheeted g).map_lift]

/-- The same residual set works simultaneously for all base probabilities. -/
theorem NoWidth.genericProjectionRigidity :
    ∀ᶠ g : {g : SmoothMetric B M // ¬g.noConjugatePoints} in
      residual {g : SmoothMetric B M // ¬g.noConjugatePoints},
      ∀ ρ : ProbabilityMeasure M,
        (admissibleProbabilities g.val.flow g.val.reverse g.val.base ρ).Subsingleton := by
  filter_upwards [NoWidth.genericDistributionRigidity (B := B) (M := M)] with g hd
  by_cases ho : TauCeti.Orientable IB M
  · have hor : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
      rw [← Fact.out (p := finrank ℝ B = 2)]
      exact ho.nonempty_orientation
    exact probabilities_of_projection g.val _ (hd.1 hor.some).2
  let _ : ConnectedSpace Mc := OrientationLift.connected ho
  exact projection_injective_downstairs g.val ho
    (probabilities_of_projection _ _ (hd.2 ho (canonical B M)).2)

/-- On the compact space of reversible invariant probabilities, projection
is a homeomorphism onto its closed image in the weak topology. -/
theorem NoWidth.genericProjectionEmbedding :
    ∀ᶠ g : {g : SmoothMetric B M // ¬g.noConjugatePoints} in
      residual {g : SmoothMetric B M // ¬g.noConjugatePoints},
      Topology.IsClosedEmbedding (fun μ : ↥(invariantSupported g.val.flow g.val.reverse univ) ↦
        μ.val.map g.val.base) := by
  filter_upwards [NoWidth.genericProjectionRigidity (B := B) (M := M)] with g hd
  let _ : CompactSpace ↥(invariantSupported g.val.flow g.val.reverse univ) :=
    isCompact_iff_compactSpace.mp (isCompact_invariantSupported _ _ isClosed_univ)
  apply ((ProbabilityMeasure.continuous_map g.val.base.continuous).comp
    continuous_subtypeVal).isClosedEmbedding
  intro μ ν he
  exact Subtype.ext (hd (ν.val.map g.val.base) ⟨μ.property.1,μ.property.2.1,he⟩
    ⟨ν.property.1,ν.property.2.1,rfl⟩)

/-- Specialize to Riemannian area and use uniqueness to upgrade convergence. -/
theorem theorem13_via_distributions : Target13 B M := by
  unfold Target13
  filter_upwards [NoWidth.genericProjectionRigidity (B := B) (M := M)] with g hd
  have h : g.val.admissible = {g.val.liouville} := by
    ext μ
    rw [Set.mem_singleton_iff]
    constructor
    · exact fun hμ ↦ hd _ hμ (liouvilleMemAdmissible g.val)
    · rintro rfl
      exact liouvilleMemAdmissible g.val
  refine ⟨h, fun γ hc ↦ ?_⟩
  exact cumulative_tendsto_of_unique_admissible h g.val.reverse_involutive g.val.flow_reverse γ
    ((projectedEquidistributed_iff γ g.val.reverse g.val.base g.val.base_reverse _).mp hc)

end Grassmannian
