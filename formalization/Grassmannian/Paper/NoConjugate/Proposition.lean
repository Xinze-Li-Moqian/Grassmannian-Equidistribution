module

public import Grassmannian.Paper.NoConjugate.Currents.ConformalProjection
public import Grassmannian.Paper.NoConjugate.Currents.Lift
public import Grassmannian.Paper.NoConjugate.Currents.Model
import Grassmannian.Paper.NoConjugate.Crossings.Proof
import Grassmannian.Geometry.GeodesicCurrents.KleinCoverSection
import all Grassmannian.MeasureTheory.InvariantMeasures.Separation
import all Grassmannian.Paper.Preliminaries.ExtendTests
import Mathlib.Analysis.LocallyConvex.Separation
import Mathlib.Analysis.LocallyConvex.WeakDual
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric

import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real

public noncomputable section

open Filter MeasureTheory Module Set
open scoped CompactlySupported ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  {k : SmoothMetric B M} {o : M}

private theorem midpoint_closed_convex {E : Type*} [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [ContinuousAdd E] [ContinuousSMul ℝ E]
    {S : Set E} (hs : IsClosed S)
    (hm : ∀ x ∈ S, ∀ y ∈ S, (1 / 2 : ℝ) • x + (1 / 2 : ℝ) • y ∈ S) :
    Convex ℝ S := by
  intro x hx y hy a b ha hb hab
  let f (t : ℝ) := (1 - t) • x + t • y
  let T : Set ℝ := f ⁻¹' S
  have hc : IsClosed T := hs.preimage (by fun_prop)
  have h0 : 0 ∈ T := by simpa [T, f] using hx
  have h1 : 1 ∈ T := by simpa [T, f] using hy
  have hb₁ : b ≤ 1 := by linarith
  have hmem : b ∈ T := by
    by_contra h
    obtain ⟨l, hl, hlmax⟩ := (isCompact_Icc.inter_right hc).exists_isGreatest
      (show (Icc 0 b ∩ T).Nonempty from ⟨0, ⟨le_rfl, hb⟩, h0⟩)
    obtain ⟨r, hr, hrmin⟩ := (isCompact_Icc.inter_right hc).exists_isLeast
      (show (Icc b 1 ∩ T).Nonempty from ⟨1, ⟨hb₁, le_rfl⟩, h1⟩)
    have hlt : l < b := lt_of_le_of_ne hl.1.2 (fun he ↦ h (he ▸ hl.2))
    have hrt : b < r := lt_of_le_of_ne hr.1.1 (fun he ↦ h (he.symm ▸ hr.2))
    let s := (l + r) / 2
    have hsm : s ∈ T := by
      change f s ∈ S
      have hv := hm (f l) hl.2 (f r) hr.2
      convert hv using 1
      simp only [f, s, smul_add, smul_smul]
      module
    by_cases he : s ≤ b
    · have hle := hlmax (show s ∈ Icc 0 b ∩ T from
        ⟨⟨by dsimp [s]; linarith [hl.1.1], he⟩, hsm⟩)
      dsimp only [s] at hle
      linarith
    · have hle := hrmin (show s ∈ Icc b 1 ∩ T from
        ⟨⟨le_of_not_ge he, by dsimp [s]; linarith [hr.1.2]⟩, hsm⟩)
      dsimp only [s] at hle
      linarith
  change f b ∈ S at hmem
  rwa [show a = 1 - b by linarith]

omit [Fact (finrank ℝ B = 2)] in
private theorem base_projection_of_smooth_support (g : SmoothMetric B M)
    (S : Set (ProbabilityMeasure (UnitSphere g))) (hS : IsCompact S)
    (hmid : ∀ p ∈ S, ∀ q ∈ S, midpointProbability p q ∈ S)
    (hsmooth : ∀ φ : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯, ∃ p ∈ S,
      (∫ x, φ x ∂(g.areaProbability : Measure M)) ≤
        ∫ x, φ x ∂((p.map g.base : ProbabilityMeasure M) : Measure M)) :
    ∃ p ∈ S, p.map g.base = g.areaProbability := by
  let L (p : ProbabilityMeasure (UnitSphere g)) := Grassmannian.lawFunctional (p.map g.base)
  let P := L '' S
  have hc : IsCompact P := hS.image
    (Grassmannian.continuous_lawFunctional.comp (ProbabilityMeasure.continuous_map g.base.continuous))
  have hcv : Convex ℝ P := midpoint_closed_convex hc.isClosed (by
    rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩
    refine ⟨midpointProbability p q, hmid p hp q hq, ?_⟩
    apply ContinuousLinearMap.ext
    intro H
    change (∫ x, H x ∂((midpointProbability p q).map g.base : ProbabilityMeasure M).toMeasure) =
      (1 / 2) * (∫ x, H x ∂(p.map g.base).toMeasure) +
        (1 / 2) * (∫ x, H x ∂(q.map g.base).toMeasure)
    rw [map_midpointProbability _ _ g.base.continuous.measurable, integral_midpointProbability]
    ring)
  have hm : Grassmannian.lawFunctional g.areaProbability ∈ P := by
    by_contra hn
    have : LocallyConvexSpace ℝ (WeakDual ℝ C(M, ℝ)) :=
      WeakBilin.locallyConvexSpace (B := topDualPairing ℝ C(M, ℝ))
    obtain ⟨l, c, hl, hsep⟩ := geometric_hahn_banach_closed_point hcv hc.isClosed hn
    obtain ⟨H, hH⟩ := LinearMap.dualEmbedding_surjective (topDualPairing ℝ C(M, ℝ)) l
    have htest (m : ProbabilityMeasure M) :
        l (Grassmannian.lawFunctional m) = ∫ x, H x ∂(m : Measure M) :=
      (congrArg (fun T ↦ T (Grassmannian.lawFunctional m)) hH).symm
    rw [htest] at hsep
    let ε := ((∫ x, H x ∂(g.areaProbability : Measure M)) - c) / 3
    have he : 0 < ε := div_pos (sub_pos.mpr hsep) (by norm_num)
    obtain ⟨u, hu, _⟩ := H.continuous.exists_contMDiff_approx 𝓘(ℝ, B) ⊤
      continuous_const (fun _ ↦ he)
    let φ : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯ := ⟨u, u.contMDiff.of_le (by simp)⟩
    let F : C(M, ℝ) := ⟨φ, φ.contMDiff.continuous⟩
    obtain ⟨p, hp, hφ⟩ := hsmooth φ
    have hdist (x : M) : dist (H x) (F x) ≤ ε := by
      rw [dist_comm]
      exact (hu x).le
    have ha := probIntegral_dist_le g.areaProbability H F hdist
    have hb := probIntegral_dist_le (p.map g.base) H F hdist
    rw [Real.dist_eq, abs_le] at ha hb
    have hp' := hl _ (mem_image_of_mem L hp)
    change l (Grassmannian.lawFunctional (p.map g.base)) < c at hp'
    rw [htest] at hp'
    change (∫ x, F x ∂(g.areaProbability : Measure M)) ≤
      ∫ x, F x ∂((p.map g.base : ProbabilityMeasure M) : Measure M) at hφ
    have heq : ε = ((∫ x, H x ∂(g.areaProbability : Measure M)) - c) / 3 := rfl
    linarith only [ha.2, hb.1, hφ, hp', hsep, heq]
  obtain ⟨p, hp, hpm⟩ := hm
  refine ⟨p, hp, ProbabilityMeasure.toMeasure_injective ?_⟩
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro F
  exact congrArg (fun l : WeakDual ℝ C(M, ℝ) ↦ l F.toContinuousMap) hpm

private theorem compact_current_fiber (Q : CurrentDiskModel k o) (g : SmoothMetric B M)
    (hg : NoConjugatePoints g) (α : (geodesicCurrents Q.action).1) :
    IsCompact {p ∈ g.orbitHull | (endpointCurrent g Q.p Q.hp).2.2 p.toFiniteMeasure α.val} := by
  apply IsClosed.isCompact
  apply IsSeqClosed.isClosed
  intro m p hm hlim
  have hp : p ∈ g.orbitHull := isClosed_closure.mem_of_tendsto hlim (Eventually.of_forall fun n ↦ (hm n).1)
  have hpinv := g.orbitHull_invariant hp
  obtain ⟨β, hβ⟩ := Q.exists_endpointCurrent g hg p.toFiniteMeasure
    (congrArg ProbabilityMeasure.toFiniteMeasure hpinv.1)
    (fun t ↦ congrArg ProbabilityMeasure.toFiniteMeasure (hpinv.2 t))
  have hseq := Q.tendsto_endpointCurrent g hg m p hlim (fun _ ↦ α.val) β.val
    (fun n ↦ (hm n).2) hβ
  have he : β.val = α.val := by
    let _ := KleinCover.ends_locallyCompact
    have _ := α.property.1
    have _ := β.property.1
    apply Measure.ext_of_integral_eq_on_compactlySupported
    intro F
    exact tendsto_nhds_unique (Q.tendsto_test hseq F) tendsto_const_nhds
  exact ⟨hp, he ▸ hβ⟩

/-- Proposition 5.1. Liouville probability lies in the closed orbital hull
at every relative interior point of the no-conjugate-points locus. -/
theorem liouville_mem_orbitHull_of_conformalInterior
    (g : SmoothMetric B M)
    (hg : (⟨g, g.mem_conformalClass_self⟩ : g.conformalClass) ∈
      interior {h : g.conformalClass | NoConjugatePoints h.val}) :
    g.liouville ∈ g.orbitHull := by
  have hχ := euler_neg_of_conformalInterior g hg
  have hnc : NoConjugatePoints g := interior_subset hg
  let o : M := Classical.choice (inferInstance : Nonempty M)
  obtain ⟨k, Q, ⟨D⟩⟩ := exists_currentDiskModel o hχ
  obtain ⟨α, C, hα, hC, hscale⟩ := Q.exists_liouvilleProbabilityCurrent g hnc
  let S := {p ∈ g.orbitHull | (endpointCurrent g Q.p Q.hp).2.2 p.toFiniteMeasure α.val}
  obtain ⟨p, ⟨hp, hrep⟩, hbase⟩ := base_projection_of_smooth_support g S
    (compact_current_fiber Q g hnc α)
    (fun p hp q hq ↦ ⟨g.orbitHull_midpoint hp.1 hq.1,
      Q.endpointCurrent_midpoint_same g hnc p q α hp.2 hq.2⟩)
    (fun φ ↦ by
      obtain ⟨p, hp, hrep, htest⟩ := Q.conformal_current_test g D hg α C hα hC
        (fun β hβ ↦ Q.liftCurrent g hnc D β C hβ hC) φ
      exact ⟨p, ⟨hp, hrep⟩, htest⟩)
  let ν := g.area.mass • p.toFiniteMeasure
  have hrepC : (endpointCurrent g Q.p Q.hp).2.2 ν C.val :=
    hscale.symm ▸ endpointCurrent_smul Q g p.toFiniteMeasure α.val g.area.mass hrep
  have harea : (ν : Measure (UnitSphere g)).map g.base = (g.area : Measure M) := by
    rw [FiniteMeasure.toMeasure_smul, Measure.map_smul _ g.base.continuous.measurable.aemeasurable]
    change (g.area.mass : ℝ≥0∞) • (p : Measure (UnitSphere g)).map g.base = _
    rw [← ProbabilityMeasure.toMeasure_map, hbase]
    exact congrArg (fun m : FiniteMeasure M ↦ (m : Measure M))
      g.area.self_eq_mass_smul_normalize.symm
  have he := (angularRigidity g k hχ hnc o Q.e Q.p Q.hp Q.proj_eq Q.distance_eq
    Q.deck Q.boundary Q.action Q.deck_disk Q.deck_boundary Q.action_eq D ν
    hrepC.2.1 hrepC.2.2.1 harea C hrepC).2 hC
  have hmass : g.area.mass ≠ 0 := g.area.mass_ne_zero_iff.mpr g.area_ne_zero
  have hpm : p.toFiniteMeasure = g.liouville.toFiniteMeasure := by
    have h := congrArg (fun m : FiniteMeasure (UnitSphere g) ↦ g.area.mass⁻¹ • m) he
    simpa only [ν, unnormalizedLiouville, ← mul_smul, inv_mul_cancel₀ hmass, one_smul] using h
  have hprob := ProbabilityMeasure.toMeasure_injective
    (congrArg (fun m : FiniteMeasure (UnitSphere g) ↦ (m : Measure (UnitSphere g))) hpm)
  exact hprob ▸ hp

end Grassmannian.Surfaces
