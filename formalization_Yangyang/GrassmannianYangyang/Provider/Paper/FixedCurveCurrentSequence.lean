module

public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.CurrentLength
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology

import GrassmannianYangyang.Frozen.Paper.ClassMinimizer
import GrassmannianYangyang.Frozen.Paper.EndpointCurrentRadon
import GrassmannianYangyang.Frozen.Paper.ExternalBonahon
import GrassmannianYangyang.Frozen.Paper.IntersectionFundamentalDomain
import GrassmannianYangyang.Frozen.Paper.OrbitalCurrent
import GrassmannianYangyang.Frozen.Paper.OrientationCover
import GrassmannianYangyang.Frozen.Paper.OrientationCoverCurveDensity
import GrassmannianYangyang.Frozen.Paper.OrientationCoverIntersection
import GrassmannianYangyang.Library.Measures.LinkedDeckFreeness
import GrassmannianYangyang.Library.Measures.KleinCover
import GrassmannianYangyang.Library.Measures.KleinCoverDisk
import GrassmannianYangyang.Library.Measures.KleinCoverSection
import GrassmannianYangyang.Library.Measures.KleinStabilizer
import GrassmannianYangyang.Library.Measures.KleinVagueExtract
import TauCeti.Topology.Homotopy.Monodromy.Basic
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped CompactlySupported ComplexConjugate ContDiff ENNReal Manifold NNReal Topology
open scoped TauCeti.MetricCInfty
open scoped GrassmannianEquidistribution.SmoothMetric

/-!
# Approximation by weighted closed-curve currents

The connected-cover and orientable constructions give the same endpoint approximation
and continuous intersection pairing. The common argument then takes the limit for every
comparison metric using those currents and their original weights.
-/

namespace GrassmannianYangyang.Provider

private abbrev Endpoints : Type :=
  {q : ℂ × ℂ // ∃ a b : ℂ, ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

private abbrev Current {Γ : Type*} [Group Γ] (action : Γ →* (Endpoints ≃ₜ Endpoints)) :=
  (geodesicCurrents action).1

private abbrev IntersectionDomain {Γ : Type*} [Group Γ] (action : Γ →* (Endpoints ≃ₜ Endpoints)) :=
  {S : Set (Endpoints × Endpoints) //
    MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
    ∀ q : Endpoints × Endpoints, q ∈ (currentIntersection action).1 →
      ∃! z : Endpoints × Endpoints, z ∈ S ∧ ∃ δ : Γ, z = (action δ q.1, action δ q.2)}

private def weightedCurrent {Γ : Type*} [Group Γ]
    {action : Γ →* (Endpoints ≃ₜ Endpoints)} (w : ℝ) (c : Current action) : Current action := by
  refine ⟨ENNReal.ofReal w • c.val, ?_⟩
  have : c.val.Regular := c.property.1
  refine ⟨Measure.Regular.smul ENNReal.ofReal_ne_top, fun δ ↦ ?_⟩
  rw [Measure.map_smul, c.property.2 δ]
  exact (action δ).continuous.measurable.aemeasurable

private theorem weighted_intersection_limit {Γ : Type*} [Group Γ]
    (action : Γ →* (Endpoints ≃ₜ Endpoints)) :
    letI : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
    ∀ (D : IntersectionDomain action) (Cg Ch : Current action)
      (w : ℕ → ℝ) (c : ℕ → Current action),
      (∀ n : ℕ, 0 ≤ w n) →
      Tendsto (fun n ↦ ENNReal.ofReal (w n) • (c n).val) atTop (𝓝 Cg.val) →
      Continuous (fun q : Current action × Current action ↦
        ((currentIntersection action).2 D q.1 q.2).toReal) →
      Tendsto (fun n ↦ w n * ((currentIntersection action).2 D (c n) Ch).toReal)
        atTop (𝓝 ((currentIntersection action).2 D Cg Ch).toReal) := by
  intro D Cg Ch w c hw hc hcontinuous
  let : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
  have : LocallyCompactSpace Endpoints :=
    GrassmannianYangyang.Library.KleinCover.ends_locallyCompact
  have : Ch.val.Regular := Ch.property.1
  have : IsLocallyFiniteMeasure Ch.val := inferInstance
  have : SigmaFinite Ch.val := inferInstance
  have hweighted : Tendsto (fun n ↦ weightedCurrent (w n) (c n)) atTop (𝓝 Cg) :=
    tendsto_subtype_rng.mpr hc
  have hlim := (hcontinuous.tendsto (Cg, Ch)).comp (hweighted.prodMk_nhds tendsto_const_nhds)
  refine hlim.congr' (Eventually.of_forall fun n ↦ ?_)
  change (((ENNReal.ofReal (w n) • (c n).val).prod Ch.val) D.val).toReal =
    w n * (((c n).val.prod Ch.val) D.val).toReal
  rw [Measure.prod_smul_left, smul_apply, smul_eq_mul, ENNReal.toReal_mul,
    ENNReal.toReal_ofReal (hw n)]


private theorem class_ne_one
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M)
    (boundary : FundamentalGroup M o →*
      ((Metric.sphere (0 : ℂ) 1) ≃ₜ (Metric.sphere (0 : ℂ) 1)))
    {δ : FundamentalGroup M o} {μ : Measure Endpoints}
    (h : (closedCurveCurrent g o boundary).1 δ μ) : δ ≠ 1 := by
  intro hδ
  obtain ⟨a, m, _, _, _, hprimitive, hm, hpow, _⟩ := h
  have hm_one : a ^ m = 1 := by
    rcases hpow with hpow | hpow <;> simpa [hδ] using hpow
  have hs := hprimitive.2 a (m + 1) (by rw [pow_succ, hm_one, one_mul])
  omega


private abbrev Disk : Type := Metric.ball (0 : ℂ) 1
private abbrev ClosedDisk : Type := Metric.closedBall (0 : ℂ) 1
private abbrev Circle : Type := Metric.sphere (0 : ℂ) 1

private theorem class_current_mem
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g hAux : SmoothMetric B M) (o : M) (hg : NoConjugatePoints g) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(hAux.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)) (_hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
        (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
        (action : FundamentalGroup M o →* (Endpoints ≃ₜ Endpoints)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : Circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : Circle) (q : Endpoints),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        ∀ (δ : FundamentalGroup M o) (μ : Measure Endpoints),
          (closedCurveCurrent g o boundary).1 δ μ → μ ∈ (geodesicCurrents action).1 := by
  intro e p hp hproj hdist deck boundary action hdeck hboundary haction δ μ hμ
  obtain ⟨orbit, horbit, _⟩ :=
    _root_.GrassmannianYangyang.classMinimizer g δ (class_ne_one g o boundary hμ)
  have hgraph := _root_.GrassmannianYangyang.orbitalCurrent g hAux hg o e p hp hproj hdist
    deck boundary hdeck hboundary orbit μ ⟨δ, Or.inl horbit, hμ⟩
  exact ((_root_.GrassmannianYangyang.endpointCurrentRadon g hAux hg o e p hp hproj hdist
    deck boundary action hdeck hboundary haction).2 _ hgraph.2.1 hgraph.2.2.1).2 μ hgraph


private theorem finish_curve_approximation
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) (p : C(Disk, M)) (hp : IsCoveringMap p)
    (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
    (action : FundamentalGroup M o →* (Endpoints ≃ₜ Endpoints)) :
    letI : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
    ∀ (D : IntersectionDomain action) (Cg : Current action)
      (w : ℕ → ℝ) (δ : ℕ → FundamentalGroup M o) (d : ℕ → Measure Endpoints),
      (∀ n : ℕ, 0 < w n) →
      (∀ n : ℕ, (closedCurveCurrent g o boundary).1 (δ n) (d n)) →
      (∀ n : ℕ, d n ∈ (geodesicCurrents action).1) →
      Tendsto (fun n ↦ ENNReal.ofReal (w n) • d n) atTop (𝓝 Cg.val) →
      Continuous (fun q : Current action × Current action ↦
        ((currentIntersection action).2 D q.1 q.2).toReal) →
      ∃ c : ℕ → Current action,
        (∀ n : ℕ, δ n ≠ 1 ∧ (closedCurveCurrent g o boundary).1 (δ n) (c n).val) ∧
        Tendsto (fun n ↦ ENNReal.ofReal (w n) • (c n).val) atTop (𝓝 Cg.val) ∧
        ∀ (h : SmoothMetric B M), NoConjugatePoints h →
          ∀ (Ch : Current action) (hCh : liouvilleCurrent h p hp Ch.val),
            Tendsto (fun n ↦ w n * currentLength h p hp action D (c n) Ch hCh) atTop
              (𝓝 (currentLength h p hp action D Cg Ch hCh)) := by
  intro D Cg w δ d hw hd hmem hlim hcontinuous
  let : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
  let c : ℕ → Current action := fun n ↦ ⟨d n, hmem n⟩
  refine ⟨c, fun n ↦ ⟨class_ne_one g o boundary (hd n), hd n⟩, hlim, ?_⟩
  intro h _ Ch hCh
  have hpair := weighted_intersection_limit action D Cg Ch w c
    (fun n ↦ (hw n).le) hlim hcontinuous
  have hscaled := tendsto_const_nhds.mul
    (g := fun n ↦ w n * ((currentIntersection action).2 D (c n) Ch).toReal)
    (a := Real.pi / 2) hpair
  change Tendsto (fun n ↦ w n * ((Real.pi / 2) *
    ((currentIntersection action).2 D (c n) Ch).toReal)) atTop
    (𝓝 ((Real.pi / 2) * ((currentIntersection action).2 D Cg Ch).toReal))
  exact hscaled.congr' (Eventually.of_forall fun n ↦ by ring)


/-! ## Connected orientation cover -/

private theorem orientation_cover_index
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [ConnectedSpace M] [ConnectedSpace (Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (h : SmoothMetric B M) (x : Manifold.OrientationCover 𝓘(ℝ, B) M) :
    (FundamentalGroup.map (orientationCover h).1 x).range.index = 2 := by
  let projection := (orientationCover h).1
  have hp : IsCoveringMap projection := Manifold.OrientationCover.isCoveringMap_proj 𝓘(ℝ, B) M
  have : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have : LocallyPathConnectedSpace (Manifold.OrientationCover 𝓘(ℝ, B) M) :=
    hp.isLocalHomeomorph.locallyPathConnectedSpace
  have : PathConnectedSpace (Manifold.OrientationCover 𝓘(ℝ, B) M) :=
    PathConnectedSpace.of_locallyPathConnectedSpace
  have hcard : Nat.card (projection ⁻¹' {projection x}) = 2 := by
    rw [Nat.card_coe_set_eq]
    exact VectorBundleOrientationCover.ncard_fiber
      (F := B) (E := fun z : M ↦ TangentSpace 𝓘(ℝ, B) z) (Fintype.card_fin _) (projection x)
  have hc := hp.card_fiber_eq_index ⟨x, (mem_preimage.mpr (mem_singleton _))⟩
  rw [hcard] at hc
  change 2 =
    (FundamentalGroup.mapOfEq projection (rfl : projection x = projection x)).range.index at hc
  simpa only [FundamentalGroup.mapOfEq_rfl] using hc.symm

private theorem exists_index_two_coset {G H : Type*} [Group G] [Group H] (j : H →* G)
    (hindex : j.range.index = 2) :
    ∃ b : G, b ∉ range j ∧ ∀ a : G, a ∈ range j ∨ ∃ γ : H, a = b * j γ := by
  obtain ⟨b, hb, hcases⟩ := Subgroup.index_eq_two_iff_exists_notMem_and'.mp hindex
  refine ⟨b⁻¹, fun hmem ↦ hb (j.range.inv_mem_iff.mp hmem), fun a ↦ ?_⟩
  rcases hcases a with ⟨γ, hγ⟩ | ha
  · exact Or.inr ⟨γ, by rw [hγ, inv_mul_cancel_left]⟩
  · exact Or.inl ha


private theorem index_two_transversal
    {G X : Type*} [Group G] [TopologicalSpace X] [MeasurableSpace X] [BorelSpace X]
    (act : G →* (X ≃ₜ X)) (H : Subgroup G) (hindex : H.index = 2)
    {b : G} (hb : b ∉ H) {L D : Set X} (hDm : MeasurableSet D) (hDL : D ⊆ L)
    (hstable : ∀ a : G, ∀ x ∈ L, act a x ∈ L)
    (hfree : ∀ x ∈ L, Function.Injective (fun a : G ↦ act a x))
    (hfund : ∀ x ∈ L, ∃! y : X, y ∈ D ∧ ∃ a : G, y = act a x) :
    MeasurableSet (D ∪ act b '' D) ∧ D ∪ act b '' D ⊆ L ∧
      ∀ x ∈ L, ∃! y : X, y ∈ D ∪ act b '' D ∧ ∃ a : H, y = act a.val x := by
  refine ⟨hDm.union ((act b).measurableEmbedding.measurableSet_image.mpr hDm), ?_, ?_⟩
  · rintro y (hy | ⟨z, hz, rfl⟩)
    · exact hDL hy
    · exact hstable b z (hDL hz)
  intro x hx
  obtain ⟨y, ⟨hyD, a, hya⟩, _⟩ := hfund x hx
  have hex : ∃ y' : X, y' ∈ D ∪ act b '' D ∧ ∃ k : H, y' = act k.val x := by
    by_cases ha : a ∈ H
    · exact ⟨y, Or.inl hyD, ⟨a, ha⟩, hya⟩
    · have hba : b * a ∈ H :=
        (H.mul_mem_iff_of_index_two hindex).mpr ⟨fun hm ↦ (hb hm).elim, fun hm ↦ (ha hm).elim⟩
      exact ⟨act b y, Or.inr ⟨y, hyD, rfl⟩, ⟨b * a, hba⟩, by
        rw [hya, map_mul, Homeomorph.mul_apply]⟩
  obtain ⟨y₀, hy₀⟩ := hex
  refine ⟨y₀, hy₀, ?_⟩
  rintro y' ⟨hy', k', hk'⟩
  obtain ⟨hy₀, k₀, hk₀⟩ := hy₀
  have hbase {z : X} {k : H} (hz : act b z = act k.val x) :
      z = act (b⁻¹ * k.val) x := by
    apply (act b).injective
    simpa only [← Homeomorph.mul_apply, ← map_mul, mul_inv_cancel_left] using hz
  have hcross {z w : X} {k l : H} (hzD : z ∈ D) (hwD : w ∈ D)
      (hz : z = act k.val x) (hw : act b w = act l.val x) : False := by
    have hw' := hbase hw
    have hzw := (hfund x hx).unique ⟨hzD, _, hz⟩ ⟨hwD, _, hw'⟩
    have hkl := hfree x hx (hz.symm.trans (hzw.trans hw'))
    have heq : b = l.val * k.val⁻¹ := by rw [hkl, mul_inv_rev, inv_inv, mul_inv_cancel_left]
    exact hb (heq ▸ H.mul_mem l.property (H.inv_mem k.property))
  rcases hy' with hz' | ⟨w', hw', rfl⟩ <;> rcases hy₀ with hz₀ | ⟨w₀, hw₀, rfl⟩
  · exact (hfund x hx).unique ⟨hz', _, hk'⟩ ⟨hz₀, _, hk₀⟩
  · exact (hcross hz' hw₀ hk' hk₀).elim
  · exact (hcross hz₀ hw' hk₀ hk').elim
  · exact congrArg (act b)
      ((hfund x hx).unique ⟨hw', _, hbase hk'⟩ ⟨hw₀, _, hbase hk₀⟩)

private def diagonal_action {G X : Type*} [Group G] [TopologicalSpace X]
    (action : G →* (X ≃ₜ X)) : G →* ((X × X) ≃ₜ (X × X)) where
  toFun a := (action a).prodCongr (action a)
  map_one' := by ext x <;> simp
  map_mul' a b := by ext x <;> simp


private theorem connected_cover_approximation
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [ConnectedSpace (Manifold.OrientationCover 𝓘(ℝ, B) M)]
    (g hAux : SmoothMetric B M) (x : Manifold.OrientationCover 𝓘(ℝ, B) M) :
    let o := (orientationCover hAux).1 x
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun z : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) z) :=
      ⟨(hAux.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ Disk),
      (∀ z y : UniversalCover o,
        let p : ℂ := (e z).val
        let q : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) z y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖p - q‖ / Real.sqrt ((1 - ‖p‖ ^ 2) * (1 - ‖q‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
        (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
        (action : FundamentalGroup M o →* (Endpoints ≃ₜ Endpoints)),
        (∀ (δ : FundamentalGroup M o) (z : UniversalCover o),
          (deck δ ⟨(e z).val, Metric.ball_subset_closedBall (e z).property⟩).val =
            (e (δ • z)).val) →
        (∀ (δ : FundamentalGroup M o) (z : Circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (a b : Circle) (q : Endpoints),
          q.val = (a.val + b.val, a.val * b.val) →
            (action δ q).val =
              ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val)) →
        (∀ (δ : FundamentalGroup M o) (q : Endpoints × Endpoints),
          q ∈ (currentIntersection action).1 →
            (action δ q.1, action δ q.2) ∈ (currentIntersection action).1) →
        letI : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
        ∀ (D : IntersectionDomain action) (Cg : Current action),
          (∃ (w : ℕ → ℝ) (δ : ℕ → FundamentalGroup M o) (d : ℕ → Measure Endpoints),
            (∀ n : ℕ, 0 < w n) ∧ (∀ n : ℕ, (closedCurveCurrent g o boundary).1 (δ n) (d n)) ∧
            Tendsto (fun n ↦ ENNReal.ofReal (w n) • d n) atTop (𝓝 Cg.val)) ∧
          Continuous (fun q : Current action × Current action ↦
            ((currentIntersection action).2 D q.1 q.2).toReal) := by
  dsimp only
  intro e hdist deck boundary action hdeck hboundary haction hstable D Cg
  let : LocallyPathConnectedSpace M :=
    𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let Cover := Manifold.OrientationCover 𝓘(ℝ, B) M
  let projection := (orientationCover hAux).1
  let o := projection x
  let j := FundamentalGroup.map projection x
  let : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
  have hindex : j.range.index = 2 := orientation_cover_index hAux x
  obtain ⟨b, hb, hcoset⟩ := exists_index_two_coset j hindex
  have : SecondCountableTopology Cover := ChartedSpace.secondCountable_of_sigmaCompact B Cover
  have hfree (q : Endpoints × Endpoints) (hq : q ∈ (currentIntersection action).1) :
      Function.Injective (fun a : FundamentalGroup M o ↦ diagonal_action action a q) := by
    intro a c heq
    have hs (r : Endpoints) (hr : action a r = action c r) :
        action (c⁻¹ * a) r = r := by
      rw [map_mul, Homeomorph.mul_apply, hr, ← Homeomorph.mul_apply, ← map_mul, inv_mul_cancel,
        map_one, Homeomorph.one_apply]
    have h1 := hs q.1 (congrArg Prod.fst heq)
    have h2 := hs q.2 (congrArg Prod.snd heq)
    exact (eq_of_inv_mul_eq_one
      (GrassmannianYangyang.Library.LinkedDeck.action_free_on_linked
        hAux o e hdist deck boundary action hdeck hboundary haction hq h1 h2)).symm
  obtain ⟨hDm, hDL, hDtr⟩ := index_two_transversal (diagonal_action action) j.range hindex
    hb D.property.1 D.property.2.1 hstable hfree D.property.2.2
  let Dhat : IntersectionDomain (action.comp j) :=
    ⟨D.val ∪ diagonal_action action b '' D.val, hDm, hDL, fun q hq ↦ by
      obtain ⟨y, ⟨hyU, k, hky⟩, huniq⟩ := hDtr q hq
      obtain ⟨γ, hγ⟩ := k.property
      refine ⟨y, ⟨hyU, γ, ?_⟩, ?_⟩
      · change y = (action (j γ) q.1, action (j γ) q.2)
        rw [hγ]
        exact hky
      · rintro z ⟨hzU, η, hz⟩
        apply huniq z
        exact ⟨hzU, ⟨j η, ⟨η, rfl⟩⟩, hz⟩⟩
  obtain ⟨w, γ, _up, down, hw, _hup, _hlup, hdown, _havedown, hlim⟩ :=
    _root_.GrassmannianYangyang.orientationCoverCurveDensity hAux x
      e hdist deck boundary action hdeck hboundary haction b hb hcoset Cg
  refine ⟨⟨fun n ↦ w n / 2, fun n ↦ j (γ n), down, fun n ↦ div_pos (hw n) (by norm_num),
      fun n ↦ ?_, hlim⟩, ?_⟩
  · exact hdown n
  · obtain ⟨hfinite, hcontinuous, _⟩ :=
      _root_.GrassmannianYangyang.orientationCoverIntersection hAux x
        e hdist deck boundary action hdeck hboundary haction b hb hcoset D Dhat
    refine continuous_iff_continuousAt.mpr fun q ↦ ?_
    exact (ENNReal.continuousAt_toReal (hfinite q.1 q.2).2.1).tendsto.comp
      (hcontinuous.tendsto q)


/-! ## Transport to Klein coordinates -/

open GrassmannianYangyang.Library.KleinCover
  (MeetsChord coshSq diskRatio diskRatio_eq_of_dist_eq ideal_chord_transport
  linked_iff_chords_cross toKlein toKleinEquiv)

private def conjugate_action {G X Y : Type*} [Group G] [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (act : G →* (X ≃ₜ X)) : G →* (Y ≃ₜ Y) where
  toFun a := e.symm.trans ((act a).trans e)
  map_one' := by ext x; simp
  map_mul' a b := by ext x; simp

private def disk_deck_action
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] (o : M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ Disk) : FundamentalGroup M o →* (Disk ≃ₜ Disk) := by
  let : LocallyPathConnectedSpace M :=
    𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  exact conjugate_action e
    { toFun a :=
        { toFun := fun z ↦ a • z
          invFun := fun z ↦ a⁻¹ • z
          left_inv := fun z ↦ inv_smul_smul a z
          right_inv := fun z ↦ smul_inv_smul a z
          continuous_toFun := continuous_const_smul a
          continuous_invFun := continuous_const_smul a⁻¹ }
      map_one' := by
        apply Homeomorph.ext
        intro z
        exact one_smul (FundamentalGroup M o) z
      map_mul' a b := by
        apply Homeomorph.ext
        intro z
        exact mul_smul a b z }

private theorem preserves_chord
    {Γ : Type*} [Group Γ] (act : Γ →* (Disk ≃ₜ Disk))
    (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk)) (boundary : Γ →* (Circle ≃ₜ Circle))
    (action : Γ →* (Endpoints ≃ₜ Endpoints))
    (hdeck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val)
    (hboundary : ∀ (δ : Γ) (z : Circle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (haction : ∀ (δ : Γ) (a b : Circle) (q : Endpoints),
      q.val = (a.val + b.val, a.val * b.val) →
        (action δ q).val =
          ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val))
    (hratio : ∀ (δ : Γ) (z w : Disk),
      diskRatio (act δ z).val (act δ w).val = diskRatio z.val w.val)
    (δ : Γ) (q : Endpoints) (z : Disk)
    (hz : MeetsChord (toKleinEquiv z).val q) :
    MeetsChord (toKleinEquiv (act δ z)).val (action δ q) := by
  obtain ⟨a₀, b₀, ha₀, hb₀, _, hq⟩ := q.property
  let a : Circle := ⟨a₀, by simpa [Circle] using ha₀⟩
  let b : Circle := ⟨b₀, by simpa [Circle] using hb₀⟩
  have hp := Prod.mk.inj hq
  have hq' := Prod.mk.inj (haction δ a b q hq.symm)
  have hcoord (w : Disk) : (toKleinEquiv w).val = toKlein w.val := rfl
  have hz' : toKlein z.val + conj (toKlein z.val) * (a.val * b.val) = a.val + b.val := by
    simpa only [MeetsChord, hcoord, a, b, ← hp.1, ← hp.2] using hz
  have h := ideal_chord_transport (deck δ) (act δ) (boundary δ)
    (hdeck δ) (hboundary δ) (hratio δ) z a b hz'
  simpa only [MeetsChord, hcoord, hq'.1, hq'.2] using h

private theorem preserves_linked {Γ : Type*} [Group Γ] (act : Γ →* (Disk ≃ₜ Disk))
    (action : Γ →* (Endpoints ≃ₜ Endpoints))
    (hchord : ∀ (δ : Γ) (q : Endpoints) (z : Disk),
      MeetsChord (toKleinEquiv z).val q → MeetsChord (toKleinEquiv (act δ z)).val (action δ q))
    (δ : Γ) (q : Endpoints × Endpoints)
    (hq : q ∈ (currentIntersection action).1) :
    (action δ q.1, action δ q.2) ∈ (currentIntersection action).1 := by
  obtain ⟨hne, w, h₁, h₂⟩ := (linked_iff_chords_cross action q).mp hq
  let z : Disk := toKleinEquiv.symm w
  have hz : toKleinEquiv z = w := toKleinEquiv.apply_symm_apply w
  exact (linked_iff_chords_cross action _).mpr
    ⟨(action δ).injective.ne hne, toKleinEquiv (act δ z),
      hchord δ q.1 z (hz.symm ▸ h₁), hchord δ q.2 z (hz.symm ▸ h₂)⟩


open GrassmannianYangyang.Library.KleinCover
  (Line lineEquiv onLine onLine_lineEquiv_iff meetsChord_unique)

private abbrev vagueTopology {X : Type*} [TopologicalSpace X] [MeasurableSpace X] :
    TopologicalSpace (Measure X) :=
  TopologicalSpace.induced (fun μ : Measure X ↦ fun f : X →C_c ℝ ↦ ∫ z, f z ∂μ) inferInstance

private theorem continuous_vague_map {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [MeasurableSpace X] [BorelSpace X] [MeasurableSpace Y] [BorelSpace Y] (e : X ≃ₜ Y) :
    @Continuous (Measure X) (Measure Y) vagueTopology vagueTopology (fun μ ↦ μ.map e) := by
  let : TopologicalSpace (Measure X) := vagueTopology
  let : TopologicalSpace (Measure Y) := vagueTopology
  change Continuous (fun μ : Measure X ↦ μ.map e)
  refine continuous_induced_rng.mpr ?_
  refine continuous_pi fun f ↦ ?_
  let g : X →C_c ℝ :=
    { toFun := f ∘ e
      continuous_toFun := f.continuous.comp e.continuous
      hasCompactSupport' := f.hasCompactSupport.comp_homeomorph e }
  have heq (μ : Measure X) : ∫ y, f y ∂(μ.map e) = ∫ x, g x ∂μ :=
    integral_map e.measurable.aemeasurable f.continuous.aestronglyMeasurable
  simp only [Function.comp_apply, heq]
  have hdom : Continuous (fun (μ : Measure X) (h : X →C_c ℝ) ↦ ∫ x, h x ∂μ) :=
    continuous_induced_dom
  exact (continuous_apply g).comp hdom

private def crossingSet (W : Set Disk) : Set (Line × Line) :=
  {q | q.1 ≠ q.2 ∧ ∃ z ∈ W, onLine q.1 z ∧ onLine q.2 z}

private theorem crossing_transversal {Γ : Type*} [Group Γ]
    (d : Γ →* (Disk ≃ₜ Disk)) (action : Γ →* (Endpoints ≃ₜ Endpoints))
    (hfree : ∀ (δ : Γ) (z : Disk), d δ z = z → δ = 1)
    (hchord : ∀ (δ : Γ) (q : Endpoints) (z : Disk), MeetsChord z.val q →
      MeetsChord (d δ z).val (action δ q))
    {W : Set Disk} (hW : ∀ z : Disk, ∃! y : Disk, y ∈ W ∧ ∃ δ : Γ, y = d δ z)
    (hX : MeasurableSet (crossingSet W)) :
    ∃ D : IntersectionDomain action, D.val = Prod.map lineEquiv lineEquiv ⁻¹' crossingSet W := by
  let domain := Prod.map lineEquiv lineEquiv ⁻¹' crossingSet W
  have hdomain : MeasurableSet domain :=
    (lineEquiv.measurable.prodMap lineEquiv.measurable) hX
  have hsub : domain ⊆ (currentIntersection action).1 := by
    rintro q ⟨hne, z, _, h₁, h₂⟩
    exact (linked_iff_chords_cross action q).mpr
      ⟨fun heq ↦ hne (congrArg lineEquiv heq), z,
        (onLine_lineEquiv_iff q.1 z).mp h₁, (onLine_lineEquiv_iff q.2 z).mp h₂⟩
  refine ⟨⟨domain, hdomain, hsub, ?_⟩, rfl⟩
  intro q hq
  obtain ⟨hne, z, h₁, h₂⟩ := (linked_iff_chords_cross action q).mp hq
  obtain ⟨y, ⟨hyW, δ, rfl⟩, hunique⟩ := hW z
  refine ⟨(action δ q.1, action δ q.2), ⟨?_, δ, rfl⟩, ?_⟩
  · exact ⟨(lineEquiv.injective.comp (action δ).injective).ne hne, d δ z, hyW,
      (onLine_lineEquiv_iff _ _).mpr (hchord δ q.1 z h₁),
      (onLine_lineEquiv_iff _ _).mpr (hchord δ q.2 z h₂)⟩
  · rintro _ ⟨⟨_, w, hwW, hw₁, hw₂⟩, γ, rfl⟩
    have hw : w = d γ z := meetsChord_unique ((action γ).injective.ne hne)
      ((onLine_lineEquiv_iff _ _).mp hw₁) ((onLine_lineEquiv_iff _ _).mp hw₂)
      (hchord γ q.1 z h₁) (hchord γ q.2 z h₂)
    have heq : d γ z = d δ z := hunique _ ⟨hw ▸ hwW, γ, rfl⟩
    have hfix : d (δ⁻¹ * γ) z = z := by
      rw [map_mul, Homeomorph.mul_apply, heq, ← Homeomorph.mul_apply, ← map_mul,
        inv_mul_cancel, map_one, Homeomorph.one_apply]
    have hγ : δ = γ := eq_of_inv_mul_eq_one (hfree _ _ hfix)
    rw [hγ]

private theorem pairing_in_klein_coordinates {Γ : Type*} [Group Γ]
    (action : Γ →* (Endpoints ≃ₜ Endpoints))
    (D : IntersectionDomain action) (μ ν : Current action) {W : Set Disk}
    (hX : MeasurableSet (crossingSet W))
    (hD : D.val = Prod.map lineEquiv lineEquiv ⁻¹' crossingSet W) :
    (currentIntersection action).2 D μ ν =
      ((μ.val.map lineEquiv).prod (ν.val.map lineEquiv)) (crossingSet W) := by
  have : LocallyCompactSpace Endpoints :=
    GrassmannianYangyang.Library.KleinCover.ends_locallyCompact
  have : μ.val.Regular := μ.property.1
  have : ν.val.Regular := ν.property.1
  have : IsLocallyFiniteMeasure μ.val := inferInstance
  have : IsLocallyFiniteMeasure ν.val := inferInstance
  have : SigmaFinite μ.val := inferInstance
  have : SigmaFinite ν.val := inferInstance
  change (μ.val.prod ν.val) D.val = _
  rw [Measure.map_prod_map μ.val ν.val lineEquiv.measurable lineEquiv.measurable,
    Measure.map_apply (lineEquiv.measurable.prodMap lineEquiv.measurable) hX, ← hD]


open GrassmannianYangyang.Library.KleinCover
  (disk_subset_convexHull_circle limitSet_eq_circle)

private abbrev kleinArea := GrassmannianYangyang.Library.KleinCover.area

private def leafMeasure {Γ : Type*} [Group Γ] (act : Γ →* (Line ≃ₜ Line)) (l : Line) :
    Measure Line :=
  Measure.count.restrict (range (fun a : Γ ↦ act a l))

/-! ## Bonahon approximation and pairing for the full deck group -/

private theorem bonahon_density_and_pairing {Γ : Type*} [Group Γ] [Countable Γ]
    (action : Γ →* (Endpoints ≃ₜ Endpoints)) (d : Γ →* (Disk ≃ₜ Disk))
    (hcosh : ∀ (δ : Γ) (z w : Disk), coshSq (d δ z) (d δ w) = coshSq z w)
    (harea : ∀ (δ : Γ) (x y z : Disk), 0 < kleinArea (y.val - x.val) (z.val - x.val) →
      0 < kleinArea ((d δ y).val - (d δ x).val) ((d δ z).val - (d δ x).val))
    (hfree : ∀ (δ : Γ) (z : Disk), d δ z = z → δ = 1)
    (hproper : ∀ K : Set Disk, IsCompact K → {δ : Γ | (d δ '' K ∩ K).Nonempty}.Finite)
    (hchord : ∀ (δ : Γ) (q : Endpoints) (z : Disk),
      MeetsChord z.val q → MeetsChord (d δ z).val (action δ q))
    {W K : Set Disk} (hWm : MeasurableSet W)
    (hW : ∀ z : Disk, ∃! y : Disk, y ∈ W ∧ ∃ δ : Γ, y = d δ z)
    (hX : MeasurableSet (crossingSet W))
    (hK : IsCompact K) (hcover : ∀ z : Disk, ∃ δ : Γ, d δ z ∈ K)
    (hpair : ∀ (μ ν : Current action) (D₁ D₂ : IntersectionDomain action),
      (currentIntersection action).2 D₁ μ ν ≠ ⊤ ∧
      (currentIntersection action).2 D₁ μ ν = (currentIntersection action).2 D₂ μ ν) :
    letI : TopologicalSpace (Measure Line) := vagueTopology
    letI : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
    let a := conjugate_action lineEquiv action
    ∀ (D : IntersectionDomain action) (Cg : Current action),
      (∀ U ∈ 𝓝 (Cg.val.map lineEquiv), ∃ (w : ℝ≥0) (l : Line), 0 < w ∧
        (∃ δ : Γ, δ ≠ 1 ∧ a δ l = l) ∧ (leafMeasure a l).Regular ∧
        (w : ℝ≥0∞) • leafMeasure a l ∈ U) ∧
      Continuous (fun q : Current action × Current action ↦
        ((currentIntersection action).2 D q.1 q.2).toReal) := by
  dsimp only
  intro D Cg
  let : TopologicalSpace (Measure Line) := vagueTopology
  let : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
  let a := conjugate_action lineEquiv action
  have hline (δ : Γ) (l : Line) (z : Disk) : onLine (a δ l) (d δ z) ↔ onLine l z := by
    let q := lineEquiv.symm l
    have hq : l = lineEquiv q := (lineEquiv.apply_symm_apply l).symm
    have ha : a δ l = lineEquiv (action δ q) := rfl
    rw [ha, hq, onLine_lineEquiv_iff, onLine_lineEquiv_iff]
    refine ⟨fun hm ↦ ?_, hchord δ q z⟩
    have h := hchord δ⁻¹ (action δ q) (d δ z) hm
    simpa only [← Homeomorph.mul_apply, ← map_mul, inv_mul_cancel, map_one,
      Homeomorph.one_apply] using h
  let z₀ : Disk := ⟨0, Metric.mem_ball_self zero_lt_one⟩
  let core : Set Disk := {z | z.val ∈ closure (convexHull ℝ
    (Metric.sphere (0 : ℂ) 1 ∩ closure (range (fun δ : Γ ↦ (d δ z₀).val))))}
  have hcore : core = univ := by
    dsimp only [core, z₀]
    rw [limitSet_eq_circle d hcosh hK hcover]
    exact eq_univ_of_forall fun z ↦ subset_closure (disk_subset_convexHull_circle z)
  have hent : (interior core).Nonempty := by rw [hcore, interior_univ]; exact ⟨z₀, mem_univ _⟩
  have hcocompact : ∃ L : Set Disk, IsCompact L ∧ L ⊆ core ∧
      ∀ z ∈ core, ∃ δ : Γ, d δ z ∈ L :=
    ⟨K, hK, by rw [hcore]; exact subset_univ K, fun z _ ↦ hcover z⟩
  obtain ⟨hdense, hintersection⟩ :=
    externalBonahon d a hcosh harea hfree hproper hline hent hcocompact
  have hmem (μ : Current action) : (μ.val.map lineEquiv).Regular ∧
      (∀ δ : Γ, (μ.val.map lineEquiv).map (a δ) = μ.val.map lineEquiv) ∧
      ∀ᵐ l ∂(μ.val.map lineEquiv), ∀ z : Disk, onLine l z → z ∈ core := by
    have : μ.val.Regular := μ.property.1
    refine ⟨Measure.Regular.map lineEquiv, fun δ ↦ ?_,
      Eventually.of_forall fun _ z _ ↦ hcore.symm ▸ mem_univ z⟩
    have hcomp : (a δ : Line → Line) ∘ lineEquiv = lineEquiv ∘ action δ := by
      funext q
      change lineEquiv (action δ (lineEquiv.symm (lineEquiv q))) = _
      rw [lineEquiv.symm_apply_apply]
      rfl
    rw [Measure.map_map (a δ).measurable lineEquiv.measurable, hcomp,
      ← Measure.map_map lineEquiv.measurable (action δ).measurable, μ.property.2 δ]
  refine ⟨fun U hU ↦ ?_, ?_⟩
  · obtain ⟨w, l, hw, hl, hreg, hwU⟩ := hdense _ (hmem Cg) U hU
    exact ⟨w, l, hw, hl, hreg.1, hwU⟩
  · have hC := (hintersection W hWm hW).2.1
    have hpush : Continuous (fun μ : Current action ↦ μ.val.map lineEquiv) :=
      (continuous_vague_map lineEquiv).comp continuous_subtypeVal
    have hinter := hC.comp_continuous (hpush.prodMap hpush) (fun q ↦ ⟨hmem q.1, hmem q.2⟩)
    obtain ⟨D', hD'⟩ := crossing_transversal d action hfree hchord hW hX
    have hI (μ ν : Current action) : (currentIntersection action).2 D μ ν =
        ((μ.val.map lineEquiv).prod (ν.val.map lineEquiv)) (crossingSet W) :=
      (hpair μ ν D D').2.trans (pairing_in_klein_coordinates action D' μ ν hX hD')
    have hcontinuous : Continuous (fun q : Current action × Current action ↦
        (currentIntersection action).2 D q.1 q.2) :=
      hinter.congr (fun q ↦ (hI q.1 q.2).symm)
    exact continuous_iff_continuousAt.mpr fun q ↦
      (ENNReal.continuousAt_toReal (hpair q.1 q.2 D D).1).tendsto.comp (hcontinuous.tendsto q)


private theorem map_count_restrict_homeomorph
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [MeasurableSpace X] [BorelSpace X] [T1Space X]
    [MeasurableSpace Y] [BorelSpace Y] [T1Space Y] (e : X ≃ₜ Y) {S : Set X}
    (hS : MeasurableSet S) :
    (Measure.count.restrict S).map e = Measure.count.restrict (e '' S) := by
  ext A hA
  rw [Measure.map_apply e.measurable hA, Measure.restrict_apply (e.measurable hA),
    Measure.restrict_apply hA, Measure.count_apply ((e.measurable hA).inter hS),
    Measure.count_apply (hA.inter (e.measurableEmbedding.measurableSet_image.mpr hS))]
  have himg : e '' (e ⁻¹' A ∩ S) = A ∩ e '' S := by
    ext y
    constructor
    · rintro ⟨x, ⟨hx, hS⟩, rfl⟩
      exact ⟨hx, x, hS, rfl⟩
    · rintro ⟨hy, x, hx, rfl⟩
      exact ⟨x, ⟨hy, hx⟩, rfl⟩
  rw [← himg, e.injective.encard_image]

private theorem primitive_leaf_class
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) [Countable (FundamentalGroup M o)]
    (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
    (action : FundamentalGroup M o →* (Endpoints ≃ₜ Endpoints))
    (haction : ∀ (δ : FundamentalGroup M o) (a b : Circle) (q : Endpoints),
      q.val = (a.val + b.val, a.val * b.val) →
        (action δ q).val =
          ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val))
    (l : Line) (a b : Circle) (hab : a ≠ b)
    (hends : (lineEquiv.symm l).val = (a.val + b.val, a.val * b.val))
    (γ : FundamentalGroup M o)
    (hprimitive : γ ≠ 1 ∧ ∀ (c : FundamentalGroup M o) (n : ℕ), c ^ n = γ → n = 1)
    (ha : boundary γ a = a) (hb : boundary γ b = b) :
    (closedCurveCurrent g o boundary).1 γ
      ((leafMeasure (conjugate_action lineEquiv action) l).map lineEquiv.symm) := by
  refine ⟨γ, 1, a, b, hab, hprimitive, zero_lt_one, Or.inl (pow_one γ), ha, hb, ?_⟩
  dsimp only [leafMeasure]
  rw [Nat.cast_one, one_smul,
    map_count_restrict_homeomorph _ ((countable_range _).measurableSet)]
  congr 1
  rw [← range_comp]
  refine congrArg range (funext fun δ ↦ ?_)
  apply Subtype.ext
  have hq : lineEquiv.symm ((conjugate_action lineEquiv action) δ l) =
      action δ (lineEquiv.symm l) :=
    lineEquiv.symm_apply_apply (action δ (lineEquiv.symm l))
  change (lineEquiv.symm ((conjugate_action lineEquiv action) δ l)).val = _
  rw [hq]
  exact haction δ a b _ hends


open GrassmannianYangyang.Library.KleinCover
  (bonahon_crossingSet_measurable deck_preserves_diskRatio disk_isometry_holomorphic
  disk_norm_lt_one exists_compact_borel_section halfSpaceDeck_preserves_orientation_of_orientation
  klein_preserves_area_of_holomorphic universalCover_proper_compact)

private theorem coordinate_deck_free_proper
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M]
    (o : M) (φ : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ Disk) :
    let d := disk_deck_action (B := B) o φ
    (∀ (δ : FundamentalGroup M o) (z : Disk), d δ z = z → δ = 1) ∧
      ∀ K : Set Disk, IsCompact K → {δ : FundamentalGroup M o | (d δ '' K ∩ K).Nonempty}.Finite :=
  by
    let : LocallyPathConnectedSpace M :=
      𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    refine ⟨fun δ z hz ↦ ?_, fun K hK ↦ ?_⟩
    · have heq : φ (δ • φ.symm z) = φ ((1 : FundamentalGroup M o) • φ.symm z) := by
        rwa [one_smul, Homeomorph.apply_symm_apply]
      exact IsCancelSMul.right_cancel δ 1 _ (φ.injective heq)
    · have hU := universalCover_proper_compact (B := B) o (φ.symm '' K)
        (hK.image φ.symm.continuous)
      refine hU.subset ?_
      rintro δ ⟨_, ⟨z, hz, rfl⟩, hy⟩
      change φ (δ • φ.symm z) ∈ K at hy
      exact ⟨δ • φ.symm z, ⟨φ.symm z, mem_image_of_mem _ hz, rfl⟩,
        ⟨φ (δ • φ.symm z), hy, φ.symm_apply_apply _⟩⟩

private theorem coordinate_deck_section
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [CompactSpace M] [ConnectedSpace M]
    [MeasurableSpace M] [BorelSpace M] (o : M)
    (φ : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ Disk) :
    let d := disk_deck_action (B := B) o φ
    ∃ W K : Set Disk, MeasurableSet W ∧ IsCompact K ∧
      (∀ z : Disk, ∃! y : Disk, y ∈ W ∧ ∃ δ : FundamentalGroup M o, y = d δ z) ∧
      ∀ z : Disk, ∃ δ : FundamentalGroup M o, d δ z ∈ K := by
  let : LocallyPathConnectedSpace M :=
    𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let p : Disk → M := UniversalCover.proj ∘ φ.symm
  have hp := (UniversalCover.isCoveringMap (x₀ := o)).isLocalHomeomorph.comp
    φ.symm.isLocalHomeomorph
  have hsurj : Function.Surjective p := UniversalCover.proj_surjective.comp φ.symm.surjective
  have : LocallyCompactSpace Disk := Metric.isOpen_ball.locallyCompactSpace
  obtain ⟨W, K, hW, hK, hWK, hsection⟩ := exists_compact_borel_section hp hsurj
  have horbit (z : Disk) : ∀ y : Disk, p y = p z ↔
      ∃ δ : FundamentalGroup M o, y = disk_deck_action (B := B) o φ δ z := by
    intro y
    constructor
    · intro h
      obtain ⟨δ, hδ⟩ := UniversalCover.proj_eq_iff_mem_orbit.mp h
      exact ⟨δ, (φ.apply_symm_apply y).symm.trans (congrArg φ hδ.symm)⟩
    · rintro ⟨δ, rfl⟩
      change UniversalCover.proj (φ.symm (φ (δ • φ.symm z))) = _
      rw [φ.symm_apply_apply, UniversalCover.proj_smul]
      rfl
  have hfund (z : Disk) : ∃! y : Disk, y ∈ W ∧
      ∃ δ : FundamentalGroup M o, y = disk_deck_action (B := B) o φ δ z := by
    simpa only [← horbit z] using hsection (p z)
  refine ⟨W, K, hW, hK, hfund, fun z ↦ ?_⟩
  obtain ⟨_, ⟨hy, δ, rfl⟩, _⟩ := hfund z
  exact ⟨δ, hWK hy⟩


private theorem full_deck_bonahon
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [CompactSpace M] [ConnectedSpace M]
    [MeasurableSpace M] [BorelSpace M] (o : M) [Countable (FundamentalGroup M o)]
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ Disk)
    (action : FundamentalGroup M o →* (Endpoints ≃ₜ Endpoints))
    (hpair : ∀ (μ ν : Current action) (D₁ D₂ : IntersectionDomain action),
      (currentIntersection action).2 D₁ μ ν ≠ ⊤ ∧
      (currentIntersection action).2 D₁ μ ν = (currentIntersection action).2 D₂ μ ν) :
    let p := disk_deck_action (B := B) o e
    let d := disk_deck_action (B := B) o (e.trans toKleinEquiv)
    (∀ (δ : FundamentalGroup M o) (z w : Disk),
      diskRatio (p δ z).val (p δ w).val = diskRatio z.val w.val) →
    (∀ (δ : FundamentalGroup M o) (x y z : Disk), 0 < kleinArea (y.val - x.val) (z.val - x.val) →
      0 < kleinArea ((d δ y).val - (d δ x).val) ((d δ z).val - (d δ x).val)) →
    (∀ (δ : FundamentalGroup M o) (q : Endpoints) (z : Disk),
      MeetsChord (toKleinEquiv z).val q → MeetsChord (toKleinEquiv (p δ z)).val (action δ q)) →
    letI : TopologicalSpace (Measure Line) := vagueTopology
    letI : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
    let a := conjugate_action lineEquiv action
    ∀ (D : IntersectionDomain action) (Cg : Current action),
      (∀ U ∈ 𝓝 (Cg.val.map lineEquiv), ∃ (w : ℝ≥0) (l : Line), 0 < w ∧
        (∃ δ : FundamentalGroup M o, δ ≠ 1 ∧ a δ l = l) ∧ (leafMeasure a l).Regular ∧
        (w : ℝ≥0∞) • leafMeasure a l ∈ U) ∧
      Continuous (fun q : Current action × Current action ↦
        ((currentIntersection action).2 D q.1 q.2).toReal) := by
  dsimp only
  intro hratio harea hchord D Cg
  let p := disk_deck_action (B := B) o e
  let d := disk_deck_action (B := B) o (e.trans toKleinEquiv)
  have hcoord (δ : FundamentalGroup M o) (z : Disk) :
      d δ z = toKleinEquiv (p δ (toKleinEquiv.symm z)) := rfl
  have hcosh (δ : FundamentalGroup M o) (z w : Disk) :
      coshSq (d δ z) (d δ w) = coshSq z w := by
    rw [hcoord, hcoord, GrassmannianYangyang.Library.KleinCover.coshSq_toKlein,
      hratio, ← GrassmannianYangyang.Library.KleinCover.coshSq_toKlein,
      toKleinEquiv.apply_symm_apply, toKleinEquiv.apply_symm_apply]
  have hlink (δ : FundamentalGroup M o) (q : Endpoints) (w : Disk)
      (hw : MeetsChord w.val q) : MeetsChord (d δ w).val (action δ q) := by
    rw [hcoord]
    apply hchord
    rwa [toKleinEquiv.apply_symm_apply]
  obtain ⟨hfree, hproper⟩ := coordinate_deck_free_proper (B := B) o (e.trans toKleinEquiv)
  obtain ⟨W, K, hWm, hK, hW, hcover⟩ :=
    coordinate_deck_section (B := B) o (e.trans toKleinEquiv)
  exact bonahon_density_and_pairing action d hcosh harea hfree hproper hlink hWm hW
    (bonahon_crossingSet_measurable action hWm).1 hK hcover hpair D Cg

private theorem extract_class_sequence
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M)
    (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
    (action : FundamentalGroup M o →* (Endpoints ≃ₜ Endpoints)) :
    letI : TopologicalSpace (Measure Line) := vagueTopology
    letI : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
    let a := conjugate_action lineEquiv action
    ∀ (Cg : Current action),
      (∀ (S : Set (Measure Line)), (∀ μ ∈ S, μ.Regular) →
        (∀ U ∈ 𝓝 (Cg.val.map lineEquiv), ∃ μ ∈ S, μ ∈ U) →
        ∃ μ : ℕ → Measure Line, (∀ n, μ n ∈ S) ∧ Tendsto μ atTop (𝓝 (Cg.val.map lineEquiv))) →
      (∀ U ∈ 𝓝 (Cg.val.map lineEquiv), ∃ (w : ℝ≥0) (l : Line), 0 < w ∧
        (∃ δ : FundamentalGroup M o, δ ≠ 1 ∧ a δ l = l) ∧ (leafMeasure a l).Regular ∧
        (w : ℝ≥0∞) • leafMeasure a l ∈ U) →
      (∀ l : Line, (∃ δ : FundamentalGroup M o, δ ≠ 1 ∧ a δ l = l) →
        ∃ δ : FundamentalGroup M o,
          (closedCurveCurrent g o boundary).1 δ ((leafMeasure a l).map lineEquiv.symm)) →
      ∃ (w : ℕ → ℝ) (δ : ℕ → FundamentalGroup M o) (c : ℕ → Measure Endpoints),
        (∀ n : ℕ, 0 < w n) ∧ (∀ n : ℕ, (closedCurveCurrent g o boundary).1 (δ n) (c n)) ∧
        Tendsto (fun n ↦ ENNReal.ofReal (w n) • c n) atTop (𝓝 Cg.val) := by
  dsimp only
  intro Cg extract hdense hclass
  let : TopologicalSpace (Measure Line) := vagueTopology
  let : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
  let a := conjugate_action lineEquiv action
  let S : Set (Measure Line) := {μ | ∃ (w : ℝ≥0) (l : Line), 0 < w ∧
    (∃ δ : FundamentalGroup M o, δ ≠ 1 ∧ a δ l = l) ∧ (leafMeasure a l).Regular ∧
    μ = (w : ℝ≥0∞) • leafMeasure a l}
  have hreg : ∀ μ ∈ S, μ.Regular := by
    rintro _ ⟨w, l, _, _, hl, rfl⟩
    have : (leafMeasure a l).Regular := hl
    exact Measure.Regular.smul ENNReal.coe_ne_top
  have hone : ∀ U ∈ 𝓝 (Cg.val.map lineEquiv), ∃ μ ∈ S, μ ∈ U := by
    intro U hU
    obtain ⟨w, l, hw, hclosed, hl, hmem⟩ := hdense U hU
    exact ⟨_, ⟨w, l, hw, hclosed, hl, rfl⟩, hmem⟩
  obtain ⟨μ, hμ, hlim⟩ := extract S hreg hone
  have hterms (n : ℕ) : ∃ (w : ℝ) (δ : FundamentalGroup M o) (c : Measure Endpoints),
      0 < w ∧ (closedCurveCurrent g o boundary).1 δ c ∧
      (μ n).map lineEquiv.symm = ENNReal.ofReal w • c := by
    obtain ⟨w, l, hw, hclosed, _, heq⟩ := hμ n
    obtain ⟨δ, hδ⟩ := hclass l hclosed
    refine ⟨w, δ, _, NNReal.coe_pos.mpr hw, hδ, ?_⟩
    rw [heq, Measure.map_smul, ENNReal.ofReal_coe_nnreal]
    exact lineEquiv.symm.measurable.aemeasurable
  choose w δ c hw hc hterms using hterms
  refine ⟨w, δ, c, hw, hc, ?_⟩
  have hback := (continuous_vague_map lineEquiv.symm).tendsto (Cg.val.map lineEquiv)
  have hCg : (Cg.val.map lineEquiv).map lineEquiv.symm = Cg.val := by
    rw [Measure.map_map lineEquiv.symm.measurable lineEquiv.measurable]
    simp only [Function.comp_def, Homeomorph.symm_apply_apply, Measure.map_id']
  rw [hCg] at hback
  exact (hback.comp hlim).congr' (Eventually.of_forall hterms)


open GrassmannianYangyang.Library.KleinCover (mobius mobius_apply)

private theorem orientable_deck_holomorphic
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [T2Space M] [ConnectedSpace M]
    (h : SmoothMetric B M) (o : M) (hori : Orientable 𝓘(ℝ, B) M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ Disk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun z : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) z) :=
        ⟨(h.universalCover o).toRiemannianMetric⟩
      ∀ z w : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) z w =
          ENNReal.ofReal (2 * Real.arsinh (‖(e z).val - (e w).val‖ /
            Real.sqrt ((1 - ‖(e z).val‖ ^ 2) * (1 - ‖(e w).val‖ ^ 2))))) :
    let p := disk_deck_action (B := B) o e
    ∀ δ : FundamentalGroup M o, ∃ u : ℂ, ‖u‖ = 1 ∧
      ∀ z : Disk, (p δ z).val = mobius (-(p δ ⟨0, Metric.mem_ball_self zero_lt_one⟩).val)
        (u * z.val) := by
  dsimp only
  intro δ
  let : LocallyPathConnectedSpace M :=
    𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have oM : Manifold.Orientation 𝓘(ℝ, B) M (Fin 2) := by
    rw [← (Fact.out : finrank ℝ B = 2)]
    exact Classical.choice hori.nonempty_orientation
  obtain ⟨hdiff, hpres⟩ := halfSpaceDeck_preserves_orientation_of_orientation h o oM e hdist δ
  exact disk_isometry_holomorphic
    (fun z ↦ e (δ • e.symm z)) (deck_preserves_diskRatio h o e hdist δ) hdiff hpres

private theorem holomorphic_deck_has_positive_area
    {Γ : Type*} [Group Γ] (p : Γ →* (Disk ≃ₜ Disk))
    (hhol : ∀ δ : Γ, ∃ u : ℂ, ‖u‖ = 1 ∧
      ∀ z : Disk, (p δ z).val = mobius (-(p δ ⟨0, Metric.mem_ball_self zero_lt_one⟩).val)
        (u * z.val)) :
    let d := conjugate_action toKleinEquiv p
    ∀ (δ : Γ) (x y z : Disk), 0 < kleinArea (y.val - x.val) (z.val - x.val) →
      0 < kleinArea ((d δ y).val - (d δ x).val) ((d δ z).val - (d δ x).val) := by
  dsimp only
  intro δ x y z h
  obtain ⟨u, hu, hp⟩ := hhol δ
  exact klein_preserves_area_of_holomorphic (disk_norm_lt_one _) hu hp h


private theorem deck_extension_mobius
    {Γ : Type*} [Group Γ] (p : Γ →* (Disk ≃ₜ Disk)) (deck : Γ →* (ClosedDisk ≃ₜ ClosedDisk))
    (hdense : Dense {z : ClosedDisk | ‖z.val‖ < 1})
    (hdeck : ∀ (δ : Γ) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (p δ z).val)
    (hhol : ∀ δ : Γ, ∃ u : ℂ, ‖u‖ = 1 ∧
      ∀ z : Disk, (p δ z).val = mobius (-(p δ ⟨0, Metric.mem_ball_self zero_lt_one⟩).val)
        (u * z.val))
    (δ : Γ) :
    ∃ (a : Disk) (u : Circle),
      ∀ z : ClosedDisk, (deck δ z).val =
        u.val * ((z.val - a.val) / (1 - conj a.val * z.val)) := by
  obtain ⟨u, hu, hp⟩ := hhol δ
  let c := p δ ⟨0, Metric.mem_ball_self zero_lt_one⟩
  have huc : u * conj u = 1 := by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq, hu]
    norm_num
  let a : Disk := ⟨-(conj u * c.val), by
    rw [Metric.mem_ball, dist_zero_right, norm_neg, norm_mul, Complex.norm_conj, hu, one_mul]
    exact disk_norm_lt_one c⟩
  let v : Circle := ⟨u, by simpa [Circle] using hu⟩
  have happ (z : ℂ) :
      mobius (-c.val) (u * z) = v.val * ((z - a.val) / (1 - conj a.val * z)) := by
    rw [mobius_apply, ← mul_div_assoc]
    change (u * z - -c.val) / (1 - conj (-c.val) * (u * z)) =
      (u * (z - -(conj u * c.val))) / (1 - conj (-(conj u * c.val)) * z)
    congr 1
    · calc
        u * z - -c.val = u * z + (u * conj u) * c.val := by rw [huc]; ring
        _ = u * (z - -(conj u * c.val)) := by ring
    · rw [map_neg, map_neg, map_mul, Complex.conj_conj]
      ring
  have hden (z : ClosedDisk) : 1 - conj a.val * z.val ≠ 0 := by
    have hz : ‖z.val‖ ≤ 1 := by
      rw [← dist_zero_right]
      exact Metric.mem_closedBall.mp z.property
    have hn : ‖conj a.val * z.val‖ < 1 := by
      rw [norm_mul, Complex.norm_conj]
      exact (mul_le_of_le_one_right (norm_nonneg _) hz).trans_lt (disk_norm_lt_one a)
    intro heq
    have hnorm := congrArg norm (sub_eq_zero.mp heq)
    rw [norm_one] at hnorm
    exact (ne_of_lt hn) hnorm.symm
  have hleft : Continuous (fun z : ClosedDisk ↦ (deck δ z).val) :=
    continuous_subtypeVal.comp (deck δ).continuous
  have hright : Continuous fun z : ClosedDisk ↦
      v.val * ((z.val - a.val) / (1 - conj a.val * z.val)) :=
    continuous_const.mul ((continuous_subtypeVal.sub continuous_const).div
      (continuous_const.sub (continuous_const.mul continuous_subtypeVal)) hden)
  have hsub : {z : ClosedDisk | ‖z.val‖ < 1} ⊆
      {z : ClosedDisk | (deck δ z).val = v.val * ((z.val - a.val) / (1 - conj a.val * z.val))} :=
    fun z hz ↦ by
      let w : Disk := ⟨z.val, by simpa [Disk] using hz⟩
      exact ((hdeck δ w).trans (hp w)).trans (happ z.val)
  exact ⟨a, v, fun z ↦ (isClosed_eq hleft hright).closure_subset_iff.mpr hsub (hdense z)⟩


private theorem closed_leaf_class
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) [Countable (FundamentalGroup M o)]
    (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
    (action : FundamentalGroup M o →* (Endpoints ≃ₜ Endpoints))
    (haction : ∀ (δ : FundamentalGroup M o) (a b : Circle) (q : Endpoints),
      q.val = (a.val + b.val, a.val * b.val) →
        (action δ q).val =
          ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val))
    (hgen : ∀ (q : Endpoints) (a b : Circle), a ≠ b →
      q.val = (a.val + b.val, a.val * b.val) →
      (∃ δ : FundamentalGroup M o, δ ≠ 1 ∧ action δ q = q) →
      ∃ γ : FundamentalGroup M o, (γ ≠ 1 ∧ ∀ (c : FundamentalGroup M o) (n : ℕ),
        c ^ n = γ → n = 1) ∧ boundary γ a = a ∧ boundary γ b = b) :
    let A := conjugate_action lineEquiv action
    ∀ l : Line, (∃ δ : FundamentalGroup M o, δ ≠ 1 ∧ A δ l = l) →
      ∃ γ : FundamentalGroup M o,
        (closedCurveCurrent g o boundary).1 γ ((leafMeasure A l).map lineEquiv.symm) := by
  dsimp only
  rintro l ⟨δ, hδ, hfix⟩
  let q := lineEquiv.symm l
  have hqfix : action δ q = q := by
    apply lineEquiv.injective
    exact hfix.trans (lineEquiv.apply_symm_apply l).symm
  obtain ⟨a, b, ha, hb, hab, hq⟩ := q.property
  let x : Circle := ⟨a, by simpa [Circle] using ha⟩
  let y : Circle := ⟨b, by simpa [Circle] using hb⟩
  obtain ⟨γ, hp, hx, hy⟩ :=
    hgen q x y (fun hxy ↦ hab (congrArg Subtype.val hxy)) hq.symm ⟨δ, hδ, hqfix⟩
  exact ⟨γ, primitive_leaf_class g o boundary action haction l x y
    (fun hxy ↦ hab (congrArg Subtype.val hxy)) hq.symm γ hp hx hy⟩

private theorem orientable_approximation
    {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g hAux : SmoothMetric B M) (o : M) (hori : Orientable 𝓘(ℝ, B) M)
    (e : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      UniversalCover o ≃ₜ Disk)
    (hdist : letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun z : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) z) :=
        ⟨(hAux.universalCover o).toRiemannianMetric⟩
      ∀ z w : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) z w =
          ENNReal.ofReal (2 * Real.arsinh (‖(e z).val - (e w).val‖ /
            Real.sqrt ((1 - ‖(e z).val‖ ^ 2) * (1 - ‖(e w).val‖ ^ 2)))))
    (deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk))
    (boundary : FundamentalGroup M o →* (Circle ≃ₜ Circle))
    (action : FundamentalGroup M o →* (Endpoints ≃ₜ Endpoints))
    (hP : ∀ (δ : FundamentalGroup M o) (z : Disk),
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val =
        (disk_deck_action (B := B) o e δ z).val)
    (hboundary : ∀ (δ : FundamentalGroup M o) (z : Circle),
      (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val)
    (haction : ∀ (δ : FundamentalGroup M o) (a b : Circle) (q : Endpoints),
      q.val = (a.val + b.val, a.val * b.val) →
        (action δ q).val =
          ((boundary δ a).val + (boundary δ b).val, (boundary δ a).val * (boundary δ b).val))
    (hchord : ∀ (δ : FundamentalGroup M o) (q : Endpoints) (z : Disk),
      MeetsChord (toKleinEquiv z).val q →
      MeetsChord (toKleinEquiv (disk_deck_action (B := B) o e δ z)).val (action δ q))
    (hpair : ∀ (μ ν : Current action) (D₁ D₂ : IntersectionDomain action),
      (currentIntersection action).2 D₁ μ ν ≠ ⊤ ∧
      (currentIntersection action).2 D₁ μ ν = (currentIntersection action).2 D₂ μ ν) :
    letI : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
    ∀ (D : IntersectionDomain action) (Cg : Current action),
      (∃ (w : ℕ → ℝ) (δ : ℕ → FundamentalGroup M o) (c : ℕ → Measure Endpoints),
        (∀ n : ℕ, 0 < w n) ∧ (∀ n : ℕ, (closedCurveCurrent g o boundary).1 (δ n) (c n)) ∧
        Tendsto (fun n ↦ ENNReal.ofReal (w n) • c n) atTop (𝓝 Cg.val)) ∧
      Continuous (fun q : Current action × Current action ↦
        ((currentIntersection action).2 D q.1 q.2).toReal) := by
  intro D Cg
  let P := disk_deck_action (B := B) o e
  have hratio := deck_preserves_diskRatio hAux o e hdist
  have : Countable (FundamentalGroup M o) :=
    GrassmannianYangyang.Library.LinkedDeck.countable_fundamentalGroup (B := B) o e
  have hhol := orientable_deck_holomorphic hAux o hori e hdist
  have harea := holomorphic_deck_has_positive_area P hhol
  obtain ⟨hdense, hcontinuous⟩ :=
    full_deck_bonahon (B := B) o e action hpair hratio harea hchord D Cg
  have hhol_closed := deck_extension_mobius P deck
    GrassmannianYangyang.Library.Measures.dense_open_in_closedDisk hP hhol
  obtain ⟨hfree, hproper⟩ := coordinate_deck_free_proper (B := B) o e
  have hgen (q : Endpoints) (a b : Circle) (hab : a ≠ b)
      (hq : q.val = (a.val + b.val, a.val * b.val))
      (hfix : ∃ δ : FundamentalGroup M o, δ ≠ 1 ∧ action δ q = q) :
      ∃ γ : FundamentalGroup M o,
        (γ ≠ 1 ∧ ∀ (c : FundamentalGroup M o) (n : ℕ), c ^ n = γ → n = 1) ∧
        boundary γ a = a ∧ boundary γ b = b := by
    obtain ⟨δ, hδ, hf⟩ := hfix
    have hq_eq : q = GrassmannianYangyang.Library.Measures.mkE a b hab := Subtype.ext hq
    rw [hq_eq] at hf
    refine GrassmannianYangyang.Library.Measures.exists_primitive_stabilizer_gen
      deck boundary action hboundary haction hhol_closed ?_ ?_ hδ hab hf
    · intro γ z hz
      exact hfree γ z (Subtype.ext ((hP γ z).symm.trans hz))
    · intro K hK
      refine (hproper K hK).subset ?_
      rintro γ ⟨z, hz, w, hw, hwz⟩
      exact ⟨w, ⟨z, hz, Subtype.ext ((hP γ z).symm.trans hwz)⟩, hw⟩
  have hreg : (Cg.val.map lineEquiv).Regular := by
    have : Cg.val.Regular := Cg.property.1
    exact Measure.Regular.map lineEquiv
  exact ⟨extract_class_sequence g o boundary action Cg
    (fun _ hS hU ↦ GrassmannianYangyang.Library.Measures.sequential_vague_extract hreg hS hU)
    hdense (closed_leaf_class g o boundary action haction hgen), hcontinuous⟩

universe u v

/-- Choose one sequence of weighted closed-curve currents for all comparison metrics. -/
theorem fixedCurveCurrentSequence
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g hAux : SmoothMetric B M) (o : M)
    (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(hAux.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ u w : ℂ,
      ‖u‖ = 1 ∧ ‖w‖ = 1 ∧ u ≠ w ∧ (u + w, u * w) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (closedDisk ≃ₜ closedDisk))
        (boundary : FundamentalGroup M o →* (circle ≃ₜ circle))
        (action : FundamentalGroup M o →* (E ≃ₜ E)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : circle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (u w : circle) (q : E),
          q.val = (u.val + w.val, u.val * w.val) →
            (action δ q).val =
              ((boundary δ u).val + (boundary δ w).val,
                (boundary δ u).val * (boundary δ w).val)) →
        letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (Cg : (geodesicCurrents action).1) (_hCg : liouvilleCurrent g p hp Cg.val),
          ∃ (w : ℕ → ℝ) (δ : ℕ → FundamentalGroup M o) (c : ℕ → (geodesicCurrents action).1),
            (∀ n : ℕ, (0 : ℝ) < w n) ∧
            (∀ n : ℕ, δ n ≠ 1 ∧ (closedCurveCurrent g o boundary).1 (δ n) (c n).val) ∧
            Tendsto (fun n : ℕ ↦ ENNReal.ofReal (w n) • (c n).val) atTop (𝓝 Cg.val) ∧
            ∀ (h : SmoothMetric B M), NoConjugatePoints h →
              ∀ (Ch : (geodesicCurrents action).1) (hCh : liouvilleCurrent h p hp Ch.val),
                Tendsto (fun n : ℕ ↦ w n * currentLength h p hp action D (c n) Ch hCh) atTop
                  (𝓝 (currentLength h p hp action D Cg Ch hCh)) := by
  dsimp only
  intro e p hp hproj hdist deck boundary action hdeck hboundary haction D Cg _hCg
  let : LocallyPathConnectedSpace M :=
    𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let : TopologicalSpace (Measure Endpoints) := (geodesicCurrents action).2
  let P := disk_deck_action (B := B) o e
  have hP (δ : FundamentalGroup M o) (z : Disk) :
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (P δ z).val := by
    change (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val =
      (e (δ • e.symm z)).val
    simpa only [e.apply_symm_apply] using hdeck δ (e.symm z)
  have hratio := deck_preserves_diskRatio hAux o e hdist
  have hchord := preserves_chord P deck boundary action hP hboundary haction hratio
  have happrox :
      (∃ (w : ℕ → ℝ) (δ : ℕ → FundamentalGroup M o) (c : ℕ → Measure Endpoints),
        (∀ n : ℕ, 0 < w n) ∧ (∀ n : ℕ, (closedCurveCurrent g o boundary).1 (δ n) (c n)) ∧
        Tendsto (fun n ↦ ENNReal.ofReal (w n) • c n) atTop (𝓝 Cg.val)) ∧
      Continuous (fun q : Current action × Current action ↦
        ((currentIntersection action).2 D q.1 q.2).toReal) := by
    by_cases hconn : ConnectedSpace (Manifold.OrientationCover 𝓘(ℝ, B) M)
    · have hsurj : Function.Surjective (orientationCover hAux).1 :=
        VectorBundleOrientationCover.surjective_proj (F := B)
          (E := fun z : M ↦ TangentSpace 𝓘(ℝ, B) z) (Fintype.card_fin _)
      obtain ⟨x, rfl⟩ := hsurj o
      exact connected_cover_approximation g hAux x e hdist deck boundary action
        hdeck hboundary haction (preserves_linked P action hchord) D Cg
    · have hori : Orientable 𝓘(ℝ, B) M :=
        (Manifold.OrientationCover.orientable_iff_not_connectedSpace
          (I := 𝓘(ℝ, B)) (M := M)).mpr hconn
      exact orientable_approximation g hAux o hori e hdist deck boundary action hP hboundary
        haction hchord
        ((_root_.GrassmannianYangyang.intersectionFundamentalDomain
          hAux o e hdist deck boundary action hdeck hboundary haction).2) D Cg
  obtain ⟨⟨w, δ, d, hw, hd, hlim⟩, hcontinuous⟩ := happrox
  have hgN : NoConjugatePoints g := interior_subset hg
  have hmem (n : ℕ) : d n ∈ (geodesicCurrents action).1 :=
    class_current_mem g hAux o hgN e p hp hproj hdist deck boundary action
      hdeck hboundary haction (δ n) (d n) (hd n)
  obtain ⟨c, hclass, hlim, hlength⟩ :=
    finish_curve_approximation g o p hp boundary action D Cg w δ d hw hd hmem hlim hcontinuous
  exact ⟨w, δ, c, hw, hclass, hlim, hlength⟩

end GrassmannianYangyang.Provider
