module

public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.Riemannian.SmoothMetric
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.AnalyticModel
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.AnalyticApproximation
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.GenericMetrics.SelectGenericJets
import Grassmannian.Paper.Preliminaries.GenericBase
import Grassmannian.Paper.Theorem_1_3.Corollary_3_2.Proof
import Grassmannian.Geometry.Riemannian.Topology
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.NearbyHyperbolic
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.GenericMetrics.GenericKupkaSmale
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.OrientationCover.OrientedMark
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.Persistence.OpenMarked
import Grassmannian.Paper.Theorem_1_3.Proposition_4_4.OrientationCover.DescendUniqueness
import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Grassmannian.Paper.Preliminaries.ConjugatePoints
import Grassmannian.Geometry.Jacobi.Index
import Grassmannian.MeasureTheory.Probability.ChangeAtlas
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Pullback

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v

open Bundle TauCeti ContMDiffRiemannianMetric
open Grassmannian
open scoped Grassmannian.OrientationLift

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => SmoothMetric B M
local notation "Conjugate" => (Set.ofPred (fun g : G ↦ NoConjugatePoints g))ᶜ

private def markedLocus : Set G :=
  {h : G | ∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧
      ((Orientable IB M ∧ ∃ a : MarkedOrbit h, h.HyperbolicReturn a.point a.period ∧
        Grassmannian.SmoothMetric.normalIndex h a.point b < 0 ∧ h.HasTransverseHomoclinic a.point) ∨
      (¬ Orientable IB M ∧ ∃ a : MarkedOrbit ((orientationCover h).2.2.1),
        ((orientationCover h).2.2.1).HyperbolicReturn a.point a.period ∧
        Grassmannian.SmoothMetric.normalIndex ((orientationCover h).2.2.1) a.point b < 0 ∧
        ((orientationCover h).2.2.1).HasTransverseHomoclinic a.point))}

private theorem densityOnModel [IsManifold IB ω M] (n : ℕ)
    (ι : M → EuclideanSpace ℝ (Fin n)) (hι : Topology.IsEmbedding ι ∧
      ContMDiff IB 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ω ι ∧
      ∀ x : M, Function.Injective (mfderiv IB 𝓘(ℝ, EuclideanSpace ℝ (Fin n)) ι x)) :
    Dense {g : ↥Conjugate | admissible g.val = {liouville g.val}} := by
  apply dense_iff_inter_open.mpr
  intro U hU hne
  have hconj : IsOpen (Conjugate : Set G) :=
    (_root_.Grassmannian.Surfaces.closedNoConjugate (B := B) (M := M)).isOpen_compl
  let W := Subtype.val '' U
  have hW := hconj.isOpenMap_subtypeVal U hU
  -- Choose the generic metric first. Smooth support gives a conjugate
  -- orbit for this very metric, with no transfer of support between metrics.
  have := Grassmannian.smoothMetric_baire B M
  have hgDense := dense_of_mem_residual (inter_mem (genericBase (B := B) (M := M))
    (selectGenericJets (B := B) (M := M)))
  obtain ⟨g, hg, ⟨γ, hγ⟩, hj, ht⟩ := hgDense.inter_open_nonempty W hW (hne.image _)
  have hgC : ¬ NoConjugatePoints g := by
    obtain ⟨w, _, rfl⟩ := hg
    exact w.property
  obtain ⟨i, hi⟩ := conjugateMember g γ hgC hγ
  let a := γ i
  obtain ⟨b, hb, hsupport, hneg⟩ := (indexCriterion (B := B) (M := M)).1 g a.point |>.mp hi
  obtain ⟨c, _, hhyper, htest⟩ :=
    _root_.Grassmannian.Surfaces.nearbyHyperbolic g hj a b hb hsupport hneg univ univ_mem
  have hKS := (_root_.Grassmannian.Surfaces.genericKupkaSmale g hj ht).1
  have hm := _root_.Grassmannian.Surfaces.orientedMark g hKS c hhyper b hb hsupport htest
  have hgMarked : g ∈ markedLocus := by
    refine ⟨b, hb, hsupport, ?_⟩
    rcases hm with ⟨ho, hh⟩ | ⟨ho, d, _, hd⟩
    · exact .inl ⟨ho, c, hh⟩
    · exact .inr ⟨ho, d, hd⟩
  have hMarked : IsOpen (markedLocus : Set G) := _root_.Grassmannian.Surfaces.openMarked
  -- Analyticity is needed only for rigidity of the marked configuration.
  have hd := analyticMetricDensity n ι hι
  obtain ⟨k, hk, hak⟩ :=
    hd.inter_open_nonempty (W ∩ markedLocus) (hW.inter hMarked) ⟨g,hg,hgMarked⟩
  obtain ⟨w', hw', he⟩ := hk.1
  obtain ⟨b', hb', hsupport', hmark'⟩ := hk.2
  have hrigid := _root_.Grassmannian.Surfaces.descendUniqueness k hak b' hb' hsupport' hmark'
  refine ⟨w', hw', ?_⟩
  change admissible w'.val = {liouville w'.val}
  rwa [he]

private theorem atlasNormalIndex
    {N : Type v} [TopologicalSpace N] [ChartedSpace B N] [IsManifold IB ∞ N]
    [CompactSpace N] [T2Space N] (Φ : M ≃ₘ^∞⟮IB, IB⟯ N) (h : SmoothMetric B N)
    (z : UnitSphere (Φ.pullbackMetricHomeomorph ⊤ h)) (b : ℝ → ℝ) :
    Grassmannian.SmoothMetric.normalIndex (Φ.pullbackMetricHomeomorph ⊤ h) z b =
      h.normalIndex (ChangeAtlas.directions Φ h z) b := by
  have hs : ContMDiff IB IB (∞ + 1) Φ := Φ.contMDiff.of_le (by simp)
  have hi (x : M) := Φ.isInvertible_mfderiv (x := x) (by simp)
  have hsc (x : M) : (Φ.pullbackMetricHomeomorph ⊤ h).scalarCurvature x =
      h.scalarCurvature (Φ x) := by
    rw [Diffeomorph.pullbackMetricHomeomorph_apply ⊤ Φ h hs (fun y ↦ (hi y).injective)]
    exact h.scalarCurvature_pullback_of_isInvertible hs hi x
  unfold Grassmannian.SmoothMetric.normalIndex
  apply integral_congr_ae
  filter_upwards with t
  rw [← ChangeAtlas.flow, hsc]
  rfl

private theorem noNegativeIndex (g : G) :
    NoConjugatePoints g ↔ ∀ z : UnitSphere g, ¬ g.negativeIndex z := by
  change g.noConjugatePoints ↔ _
  rw [g.noConjugatePoints_iff]
  have hindex := _root_.Grassmannian.Surfaces.indexCriterion (B := B) (M := M)
  have htest (z : UnitSphere g) : g.conjugateDirection z ↔ g.negativeIndex z := hindex.1 g z
  simp_rw [htest]

private theorem atlasNoConjugate
    {N : Type v} [TopologicalSpace N] [ChartedSpace B N] [IsManifold IB ∞ N]
    [CompactSpace N] [T2Space N] [SecondCountableTopology N] [ConnectedSpace N]
    [MeasurableSpace N] [BorelSpace N] (Φ : M ≃ₘ^∞⟮IB, IB⟯ N) (h : SmoothMetric B N) :
    NoConjugatePoints (Φ.pullbackMetricHomeomorph ⊤ h) ↔ NoConjugatePoints h := by
  rw [noNegativeIndex, noNegativeIndex, (ChangeAtlas.bijective Φ h).surjective.forall]
  simp only [Grassmannian.SmoothMetric.negativeIndex, atlasNormalIndex]

private theorem transportDensity
    {N : Type v} [TopologicalSpace N] [ChartedSpace B N] [IsManifold IB ∞ N]
    [CompactSpace N] [T2Space N] [SecondCountableTopology N] [ConnectedSpace N]
    [MeasurableSpace N] [BorelSpace N] (Φ : M ≃ₘ^∞⟮IB, IB⟯ N)
    (hd : Dense {g : ↥{h : SmoothMetric B N | NoConjugatePoints h}ᶜ |
      admissible g.val = {liouville g.val}}) :
    Dense {g : ↥Conjugate | admissible g.val = {liouville g.val}} := by
  apply dense_iff_inter_open.mpr
  rintro U hU ⟨k, hk⟩
  let transport := Φ.pullbackMetricHomeomorph ⊤
  let C := {h : SmoothMetric B N | NoConjugatePoints h}ᶜ
  let W := (fun h : ↥C ↦ transport h.val) ⁻¹' (Subtype.val '' U)
  have hopen : IsOpen (Conjugate : Set G) :=
    (_root_.Grassmannian.Surfaces.closedNoConjugate (B := B) (M := M)).isOpen_compl
  have hW : IsOpen W := (hopen.isOpenMap_subtypeVal U hU).preimage
    (transport.continuous.comp continuous_subtypeVal)
  have hpreimage : transport.symm k.val ∈ C := by
    intro h
    apply k.property
    have hc := (atlasNoConjugate Φ (transport.symm k.val)).mpr h
    change NoConjugatePoints (transport (transport.symm k.val)) at hc
    rwa [transport.apply_symm_apply] at hc
  have hw : W.Nonempty :=
    ⟨⟨transport.symm k.val, hpreimage⟩, k, hk, (transport.apply_symm_apply _).symm⟩
  obtain ⟨h, ⟨w, hwu, hwk⟩, hrigid⟩ := dense_iff_inter_open.mp hd W hW hw
  refine ⟨w, hwu, ?_⟩
  change admissible w.val = {liouville w.val}
  rw [hwk]
  exact ChangeAtlas.rigidity Φ h.val hrigid

/-- Proposition 4.4, the dense singleton admissible locus inside the conjugate locus. -/
theorem denseRigidity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] :
    Dense {g : ↥{g : SmoothMetric B M | NoConjugatePoints g}ᶜ |
      admissible g.val = {liouville g.val}} := by
  obtain ⟨N, _, _, _, Φ, n, ι, hι⟩ := _root_.Grassmannian.Surfaces.analyticModel (B := B) (M := M)
  have : CompactSpace N := Φ.toHomeomorph.compactSpace
  have : T2Space N := Φ.toHomeomorph.t2Space
  have : SecondCountableTopology N := Φ.toHomeomorph.symm.secondCountableTopology
  have : ConnectedSpace N := Φ.surjective.connectedSpace Φ.continuous
  let : MeasurableSpace N := borel N
  have : BorelSpace N := ⟨rfl⟩
  exact transportDensity Φ (densityOnModel n ι hι)

end Grassmannian.Surfaces
