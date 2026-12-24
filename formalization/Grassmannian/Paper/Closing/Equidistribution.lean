module

public import Grassmannian.Paper.Closing.PeriodicDensity
public import Grassmannian.Paper.Closing.BlockEquidistribution
public import Grassmannian.Paper.Closing.MetricTopology
public import Grassmannian.Paper.Preliminaries.OrbitHull
public import Grassmannian.Paper.Preliminaries.ReturnGeometry
public import Grassmannian.MeasureTheory.OrbitalMeasures.ReferenceOrbit
import Grassmannian.Geometry.Liouville.WeakContinuity
import Grassmannian.Geometry.Liouville.Reference
import Grassmannian.Geometry.UnitTangentBundle.Surface
import Grassmannian.Paper.Conjugate.Proposition
import Grassmannian.Paper.NoConjugate.Proposition
import Grassmannian.Paper.Preliminaries.ClosedNoConjugate
import Grassmannian.Paper.Preliminaries.OrbitContinuation
import Grassmannian.Paper.Selection.Admissibility
import Grassmannian.Paper.Selection.FamilyPerturbation
import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric

/-! Strict finite-mixture approximation on a fixed reference sphere and Theorem 1.1. -/

@[expose] public noncomputable section

open Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian

open Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "G" => SmoothMetric B M

/-- Orbit persistence in any prescribed weak neighborhood of an individual
reference-sphere probability. Finitely many such neighborhoods can be
imposed together by taking the intersection of their metric neighborhoods. -/
def PrimitiveOrbitPersistence (r : G) : Prop :=
  ∀ (g : G) (γ : g.flow.PeriodicTrajectory),
    γ.period = γ.primitive.period → g.NondegenerateReturn γ.point γ.period →
    ∀ V ∈ 𝓝 (r.referenceOrbit g γ),
      ∀ᶠ h in 𝓝 g, ∃ δ : h.flow.PeriodicTrajectory, δ.period = δ.primitive.period ∧
        h.NondegenerateReturn δ.point δ.period ∧ r.referenceOrbit h δ ∈ V

/-- Conformal perturbation of a primitive finite family. The orbital probabilities
are compared on the reference sphere, where the meaning of equality is independent
of the lengths of representative vectors. -/
def SimultaneousOrbitPerturbation (r : G) : Prop :=
  ∀ (g : G) (n : ℕ) (γ : Fin (n + 1) → g.flow.PeriodicTrajectory),
    (∀ i, (γ i).period = (γ i).primitive.period) →
    ∀ W : Set g.conformalClass, W ∈ 𝓝 ⟨g, g.mem_conformalClass_self⟩ →
      ∃ h ∈ W, ∃ δ : Fin (n + 1) → h.val.flow.PeriodicTrajectory,
        (∀ i, (δ i).period = (δ i).primitive.period) ∧
        (∀ i, h.val.NondegenerateReturn (δ i).point (δ i).period) ∧
        ∀ i, r.referenceOrbit h.val (δ i) = r.referenceOrbit g (γ i)

variable (B M) in
/-- Orbit-hull membership in every relatively open window meeting the
conjugate-points locus. -/
def ConjugateOrbitHull : Prop :=
  ∀ (g : G) (W : Set g.conformalClass), IsOpen W →
    (∃ h ∈ W, ¬NoConjugatePoints h.val) →
    ∃ h ∈ W, h.val.liouville ∈ h.val.orbitHull

variable (B M) in
/-- Orbit-hull membership on the relative conformal interior of the
no-conjugate-points locus. -/
def NoConjugateOrbitHull : Prop :=
  ∀ g : G, (⟨g, g.mem_conformalClass_self⟩ : g.conformalClass) ∈
    interior {k : g.conformalClass | NoConjugatePoints k.val} →
    g.liouville ∈ g.orbitHull

section Approximation

/-- Transport a finite symmetrized orbital mixture to the reference sphere. -/
def referenceMixture (r : G) {n : ℕ} (g : G) (γ : Fin (n + 1) → g.flow.PeriodicTrajectory)
    (a : Fin (n + 1) → ℝ) (ha : ∀ i, 0 < a i) : ProbabilityMeasure r.Sphere :=
  weightedProbability (Y := r.Sphere) Finset.univ a (fun i _ ↦ (ha i).le)
    (Finset.sum_pos (fun i _ ↦ ha i) Finset.univ_nonempty)
    (fun i ↦ r.referenceOrbit g (γ i))

/-- The open approximation conditions of Lemma 6.1, using the weak metric on
probabilities on the fixed reference sphere. Index `n` uses error `1/(n+1)`. -/
def orbitApproximation (r : G) (d : ProbabilityMeasure r.Sphere → ProbabilityMeasure r.Sphere → ℝ)
    (n : ℕ) : Set G :=
  {g | ∃ (k : ℕ) (γ : Fin (k + 1) → g.flow.PeriodicTrajectory) (a : Fin (k + 1) → ℝ)
      (ha : ∀ i, 0 < a i),
    (∀ i, (γ i).period = (γ i).primitive.period) ∧
    (∀ i, g.NondegenerateReturn (γ i).point (γ i).period) ∧
    d (referenceMixture r g γ a ha) (g.liouville.map (g.radial r)) < 1 / (↑n + 1)}

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem continuous_mixture (r : G) {k : ℕ}
    (a : Fin (k + 1) → ℝ) (ha : ∀ i, 0 < a i) :
    Continuous (fun p : Fin (k + 1) → ProbabilityMeasure r.Sphere ↦
      weightedProbability (Y := r.Sphere) Finset.univ a (fun i _ ↦ (ha i).le)
        (Finset.sum_pos (fun i _ ↦ ha i) Finset.univ_nonempty) p) := by
  apply continuous_iff_continuousAt.mpr
  intro p
  apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr
  intro F
  let avg := fun q : Fin (k + 1) → ProbabilityMeasure r.Sphere ↦
    weightedProbability Finset.univ a (fun i _ ↦ (ha i).le)
      (Finset.sum_pos (fun i _ ↦ ha i) Finset.univ_nonempty) q
  change Tendsto (fun q ↦ ∫ y, F.toContinuousMap y ∂(avg q : Measure r.Sphere)) (𝓝 p)
    (𝓝 (∫ y, F.toContinuousMap y ∂(avg p : Measure r.Sphere)))
  simp only [avg, integral_weightedProbability]
  exact ((continuous_finsetSum _ fun i _ ↦ continuous_const.mul
    ((ProbabilityMeasure.continuous_integral_continuousMap F.toContinuousMap).comp
      (continuous_apply i))).div_const _).tendsto p

theorem isOpen_orbitApproximation (r : G)
    (d : ProbabilityMeasure r.Sphere → ProbabilityMeasure r.Sphere → ℝ)
    (hpersist : PrimitiveOrbitPersistence (B := B) (M := M) r)
    (hd : Continuous (Function.uncurry d)) (n : ℕ) :
    IsOpen (orbitApproximation r d n) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro g ⟨k, γ, a, ha, hp, hnd, hnear⟩
  let avg := fun p : Fin (k + 1) → ProbabilityMeasure r.Sphere ↦
    weightedProbability (Y := r.Sphere) Finset.univ a (fun i _ ↦ (ha i).le)
      (Finset.sum_pos (fun i _ ↦ ha i) Finset.univ_nonempty) p
  let V := {q : G × (Fin (k + 1) → ProbabilityMeasure r.Sphere) |
    d (avg q.2) (q.1.liouville.map (q.1.radial r)) < 1 / ((n : ℝ) + 1)}
  have hV : IsOpen V :=
    isOpen_lt (hd.comp (((continuous_mixture r a ha).comp continuous_snd).prodMk
      (r.continuous_liouville_reference.comp continuous_fst))) continuous_const
  obtain ⟨U, hU, P, hP, hsub⟩ := mem_nhds_prod_iff.mp
    (hV.mem_nhds (show (g, fun i ↦ r.referenceOrbit g (γ i)) ∈ V from hnear))
  rw [nhds_pi] at hP
  obtain ⟨I, -, V, hVs, hsubV⟩ := Filter.mem_pi.mp hP
  have hex : ∀ᶠ h in 𝓝 g, ∀ i, ∃ δ : h.flow.PeriodicTrajectory,
      δ.period = δ.primitive.period ∧ h.NondegenerateReturn δ.point δ.period ∧
      r.referenceOrbit h δ ∈ V i := by
    exact eventually_all.mpr fun i ↦ hpersist g (γ i) (hp i) (hnd i) (V i) (hVs i)
  filter_upwards [hU, hex] with h hh hδ
  choose δ hdprim hdnd hdV using hδ
  refine ⟨k, δ, a, ha, hdprim, hdnd, ?_⟩
  have hpair : (h, fun i ↦ r.referenceOrbit h (δ i)) ∈ U ×ˢ P :=
    ⟨hh, hsubV (fun i _ ↦ hdV i)⟩
  exact hsub hpair

theorem dense_orbitApproximation_in_conformalClass (r : G)
    (d : ProbabilityMeasure r.Sphere → ProbabilityMeasure r.Sphere → ℝ)
    (hsimul : SimultaneousOrbitPerturbation (B := B) (M := M) r)
    (hconj : ConjugateOrbitHull B M) (hnoConj : NoConjugateOrbitHull B M)
    (hd : Continuous (Function.uncurry d)) (hdzero : ∀ p, d p p = 0)
    (n : ℕ) (g₀ : G) :
    Dense ((Subtype.val : g₀.conformalClass → G) ⁻¹' orbitApproximation r d n) := by
  rw [dense_iff_inter_open]
  intro W hW hne
  have hhull : ∃ g ∈ W, g.val.liouville ∈ g.val.orbitHull := by
    by_cases hnc : ∃ h ∈ W, ¬NoConjugatePoints h.val
    · exact hconj g₀ W hW hnc
    · obtain ⟨g, hg⟩ := hne
      let e : g.val.conformalClass ≃ₜ g₀.conformalClass :=
        Homeomorph.setCongr (g₀.conformalClass_eq g.property)
      have he : e ⟨g.val, g.val.mem_conformalClass_self⟩ = g := Subtype.ext rfl
      have hsub : e ⁻¹' W ⊆ {h : g.val.conformalClass | NoConjugatePoints h.val} := by
        intro h hh
        exact not_not.mp (fun hn ↦ hnc ⟨e h, hh, hn⟩)
      have hg' : ⟨g.val, g.val.mem_conformalClass_self⟩ ∈ e ⁻¹' W := by
        simpa only [mem_preimage, he] using hg
      exact ⟨g, hg, hnoConj g.val (mem_interior.mpr ⟨_, hsub, hW.preimage e.continuous, hg'⟩)⟩
  obtain ⟨g, hgW, hgl⟩ := hhull
  let m := g.val.liouville.map (g.val.radial r)
  let ε := 1 / ((n : ℝ) + 1)
  have hε : 0 < ε := by positivity
  have hmap : Continuous (fun μ : ProbabilityMeasure g.val.Sphere ↦ μ.map (g.val.radial r)) := by
    apply continuous_iff_continuousAt.mpr
    intro μ
    exact ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ μ tendsto_id
      (g.val.radial r).continuous
  let U := {μ : ProbabilityMeasure g.val.Sphere | d (μ.map (g.val.radial r)) m < ε}
  have hU : IsOpen U :=
    isOpen_lt (hd.comp (hmap.prodMk continuous_const)) continuous_const
  have hmU : g.val.liouville ∈ U := by
    change d m m < ε
    rwa [hdzero]
  obtain ⟨p, hpU, hp⟩ := mem_closure_iff.mp hgl U hU hmU
  obtain ⟨k, γ, a, ha, hprim, rfl⟩ := hp
  have hnear : d (referenceMixture r g.val γ a ha) m < ε := by
    change d ((weightedProbability (Y := g.val.Sphere) _ _ _ _ _).map _) m < ε at hpU
    rwa [map_weightedProbability _ _ _ _ _ (g.val.radial r).continuous.measurable] at hpU
  let e : g.val.conformalClass ≃ₜ g₀.conformalClass :=
    Homeomorph.setCongr (g₀.conformalClass_eq g.property)
  have he : e ⟨g.val, g.val.mem_conformalClass_self⟩ = g := Subtype.ext rfl
  let W' : Set g.val.conformalClass := e ⁻¹' W ∩
    {h | d (referenceMixture r g.val γ a ha) (h.val.liouville.map (h.val.radial r)) < ε}
  have hWo : IsOpen W' := (hW.preimage e.continuous).inter
    (isOpen_lt (hd.comp (continuous_const.prodMk
      (r.continuous_liouville_reference.comp continuous_subtypeVal))) continuous_const)
  have hW' : W' ∈ 𝓝 (⟨g.val, g.val.mem_conformalClass_self⟩ : g.val.conformalClass) :=
    hWo.mem_nhds ⟨by simpa only [mem_preimage, he] using hgW, hnear⟩
  obtain ⟨h, hh, δ, hdprim, hdnd, hprob⟩ := hsimul g.val k γ hprim W' hW'
  have hmixture : referenceMixture r h.val δ a ha = referenceMixture r g.val γ a ha := by
    unfold referenceMixture
    rw [funext hprob]
  refine ⟨e h, hh.1, ⟨k, δ, a, ha, hdprim, hdnd, ?_⟩⟩
  change d (referenceMixture r h.val δ a ha) (h.val.liouville.map (h.val.radial r)) < ε
  rw [hmixture]
  exact hh.2

/-- Relative density in each conformal class implies density in the ambient
metric space. -/
theorem dense_orbitApproximation (r : G)
    (d : ProbabilityMeasure r.Sphere → ProbabilityMeasure r.Sphere → ℝ)
    (hsimul : SimultaneousOrbitPerturbation r)
    (hconj : ConjugateOrbitHull B M) (hnoConj : NoConjugateOrbitHull B M)
    (hd : Continuous (Function.uncurry d)) (hdzero : ∀ p, d p p = 0) (n : ℕ) :
    Dense (orbitApproximation r d n) := by
  intro g
  have hg := dense_orbitApproximation_in_conformalClass r d hsimul hconj hnoConj hd hdzero
    n g (⟨g, g.mem_conformalClass_self⟩ : g.conformalClass)
  exact map_mem_closure continuous_subtypeVal hg (fun _ hx ↦ hx)

end Approximation

/-- The weak closure condition supplies all approximation orders for a set
that is simultaneously residual in the metric space and its conformal classes. -/
theorem common_residual_orbitHull (r : G) (hpersist : PrimitiveOrbitPersistence r)
    (hsimul : SimultaneousOrbitPerturbation r) (hconj : ConjugateOrbitHull B M)
    (hnoConj : NoConjugateOrbitHull B M) (hbaire : ∀ g : G, BaireSpace g.conformalClass) :
    ∃ R : Set G, Dense R ∧ IsGδ R ∧
      (∀ g : G, Dense ((Subtype.val : g.conformalClass → G) ⁻¹' R) ∧
        IsGδ ((Subtype.val : g.conformalClass → G) ⁻¹' R)) ∧
      ∀ g ∈ R, g.liouville ∈ g.orbitHull := by
  have : MetrizableSpace r.Sphere := r.sphereMetrizable
  let _ : PseudoMetricSpace (ProbabilityMeasure r.Sphere) :=
    pseudoMetrizableSpacePseudoMetric _
  let A := orbitApproximation r dist
  have hopen (n : ℕ) : IsOpen (A n) := isOpen_orbitApproximation r dist hpersist continuous_dist n
  have hd (n : ℕ) (g : G) : Dense ((Subtype.val : g.conformalClass → G) ⁻¹' A n) :=
    dense_orbitApproximation_in_conformalClass r dist hsimul hconj hnoConj
      continuous_dist dist_self n g
  have hdense (n : ℕ) : Dense (A n) :=
    dense_orbitApproximation r dist hsimul hconj hnoConj continuous_dist dist_self n
  have := smoothMetric_baire B M
  refine ⟨⋂ n, A n, dense_iInter_of_isOpen hopen hdense, IsGδ.iInter_of_isOpen hopen, ?_, ?_⟩
  · intro g
    have := hbaire g
    rw [preimage_iInter]
    have ho (n : ℕ) := (hopen n).preimage (continuous_subtypeVal (p := (· ∈ g.conformalClass)))
    exact ⟨dense_iInter_of_isOpen ho (fun n ↦ hd n g), IsGδ.iInter_of_isOpen ho⟩
  · intro g hg
    have hmix (n : ℕ) : ∃ p ∈ g.orbitMixtures (fun γ ↦ γ.period = γ.primitive.period),
        dist (p.map (g.radial r)) (g.liouville.map (g.radial r)) < 1 / ((n : ℝ) + 1) := by
      obtain ⟨k, γ, a, ha, hprim, -, hall⟩ := mem_iInter.mp hg n
      refine ⟨_, ⟨k, γ, a, ha, hprim, rfl⟩, ?_⟩
      rwa [map_weightedProbability _ _ _ _ _ (g.radial r).continuous.measurable]
    choose p hp hap using hmix
    have hlim : Tendsto (fun n ↦ (p n).map (g.radial r)) atTop (𝓝 (g.liouville.map (g.radial r))) := by
      apply Metric.tendsto_atTop.mpr
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N, fun n hn ↦ (hap n).trans_le ?_ |>.trans hN⟩
      exact one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hn)
    have hlim' := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hlim
      (r.radial g).continuous
    simp only [SmoothMetric.radial_probability_inverse] at hlim'
    exact mem_closure_of_tendsto hlim' (Eventually.of_forall hp)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem negative_return (g : G) {z : g.Sphere} {t : ℝ} (h : g.flow t z = z) :
    g.flow (-t) z = z := by
  calc
    g.flow (-t) z = g.flow (-t) (g.flow t z) := congrArg (g.flow (-t)) h.symm
    _ = z := by rw [← g.flow.map_add, neg_add_cancel]; simp

private def reverseTrajectory (g : G) (γ : g.flow.PeriodicTrajectory) :
    g.flow.PeriodicTrajectory :=
  ⟨g.reverse γ.point, γ.period, γ.period_pos,
    by rw [g.flow_reverse, negative_return g γ.apply_period], g.exists_flow_ne _⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
private theorem reverseTrajectory_primitive (g : G) (γ : g.flow.PeriodicTrajectory)
    (hprim : γ.period = γ.primitive.period) :
    (reverseTrajectory g γ).period = (reverseTrajectory g γ).primitive.period := by
  let δ := reverseTrajectory g γ
  have hret := δ.primitive.apply_period
  rw [Flow.PeriodicTrajectory.point_primitive] at hret
  change g.flow δ.primitive.period (g.reverse γ.point) = g.reverse γ.point at hret
  rw [g.flow_reverse] at hret
  have hγ := negative_return g (g.reverse_involutive.injective hret)
  rw [neg_neg] at hγ
  have hle := g.flow.minimalPeriod_le hγ δ.primitive.period_pos
  rw [← γ.period_primitive, ← hprim] at hle
  apply le_antisymm hle
  exact (δ.period_primitive.trans_le (g.flow.minimalPeriod_le δ.apply_period δ.period_pos))

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem orbitProbability_reverseTrajectory (g : G) (γ : g.flow.PeriodicTrajectory) :
    orbitProbability (reverseTrajectory g γ) = (orbitProbability γ).map g.reverse := by
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro H
  change (∫ z, H.toContinuousMap z ∂(orbitProbability (reverseTrajectory g γ) : Measure g.Sphere)) =
    ∫ z, H.toContinuousMap z ∂((orbitProbability γ).map g.reverse : Measure g.Sphere)
  rw [integral_map_probability _ g.reverse H.toContinuousMap, integral_orbitProbability]
  change _ = ∫ z, (H.toContinuousMap.comp g.reverse) z ∂(orbitProbability γ : Measure g.Sphere)
  rw [integral_orbitProbability]
  change (∫ t in (0 : ℝ)..γ.period, H (g.flow t (g.reverse γ.point))) / γ.period =
    (∫ t in (0 : ℝ)..γ.period, H (g.reverse (g.flow t γ.point))) / γ.period
  simp_rw [g.flow_reverse]
  have hfun (t : ℝ) :
      H (g.reverse (g.flow (-t) γ.point)) = H (g.reverse (g.flow (γ.period - t) γ.point)) := by
    rw [show γ.period - t = -t + γ.period by ring, g.flow.map_add, γ.apply_period]
  simp_rw [hfun]
  rw [intervalIntegral.integral_comp_sub_left (fun t ↦ H (g.reverse (g.flow t γ.point))) γ.period,
    sub_self, sub_zero]

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem orientedMixtures_of_symmetric (g : G) :
    g.orbitMixtures (fun γ ↦ γ.period = γ.primitive.period) ⊆
      weightedWordMixtures (fun (x : {γ : g.flow.PeriodicTrajectory //
        γ.period = γ.primitive.period}) ↦ orbitProbability x.val) := by
  classical
  rintro _ ⟨n, γ, a, ha, hprim, rfl⟩
  let A := {γ : g.flow.PeriodicTrajectory // γ.period = γ.primitive.period}
  let w (x : Fin (n + 1) × Fin 2) : A :=
    if x.2 = 0 then ⟨γ x.1, hprim x.1⟩
    else ⟨reverseTrajectory g (γ x.1), reverseTrajectory_primitive g (γ x.1) (hprim x.1)⟩
  let N := Fintype.card (Fin (n + 1) × Fin 2)
  have hN : 0 < N := Fintype.card_pos
  let e : Fin (N - 1 + 1) ≃ Fin (n + 1) × Fin 2 :=
    (finCongr (show N - 1 + 1 = N by omega)).trans (Fintype.equivFin _).symm
  refine ⟨N - 1, w ∘ e, fun j ↦ a (e j).1, fun j ↦ ha (e j).1, ?_⟩
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro H
  let f := fun (x : A) ↦ ∫ z, H.toContinuousMap z ∂(orbitProbability x.val : Measure g.Sphere)
  change (∫ z, H.toContinuousMap z ∂(weightedProbability Finset.univ a
    (fun i _ ↦ (ha i).le) (Finset.sum_pos (fun i _ ↦ ha i) Finset.univ_nonempty)
    (fun i ↦ symmetrizedOrbit g.reverse (γ i)) : Measure g.Sphere)) =
    ∫ z, H.toContinuousMap z ∂(weightedProbability Finset.univ (fun j ↦ a (e j).1)
      (fun j _ ↦ (ha (e j).1).le) (Finset.sum_pos (fun j _ ↦ ha (e j).1) Finset.univ_nonempty)
      (fun j ↦ orbitProbability (w (e j)).val) : Measure g.Sphere)
  rw [integral_weightedProbability, integral_weightedProbability]
  change (∑ i, a i * ∫ z, H.toContinuousMap z ∂(symmetrizedOrbit g.reverse (γ i) : Measure g.Sphere)) /
      (∑ i, a i) = (∑ j, a (e j).1 * f (w (e j))) / (∑ j, a (e j).1)
  rw [e.sum_comp (fun x ↦ a x.1 * f (w x)), e.sum_comp (fun x ↦ a x.1)]
  simp only [Fintype.sum_prod_type]
  have hsum (i : Fin (n + 1)) :
      (∑ j : Fin 2, a i * f (w (i, j))) =
        2 * (a i * ∫ z, H.toContinuousMap z ∂(symmetrizedOrbit g.reverse (γ i) : Measure g.Sphere)) := by
    rw [Fin.sum_univ_two, symmetrizedOrbit, integral_midpointProbability]
    have h10 : (1 : Fin 2) ≠ 0 := by decide
    simp only [w, ite_eq_left rfl, ite_eq_right h10, f,
      orbitProbability_reverseTrajectory]
    ring
  simp only [hsum, Fin.sum_univ_two, ← Finset.mul_sum, ← two_mul]
  exact (mul_div_mul_left _ _ (by norm_num : (2 : ℝ) ≠ 0)).symm

/-- The block argument for a metric whose Liouville probability belongs to
its symmetrized orbital hull. Each block may use both orientations. -/
theorem primitive_equidistribution_of_orbitHull (g : G) (hg : g.liouville ∈ g.orbitHull) :
    ∃ γ : ℕ → g.flow.PeriodicTrajectory,
      (∀ j, (γ j).period = (γ j).primitive.period) ∧
      Tendsto (cumulative (fun j ↦ (γ j).period_pos) (fun j ↦ orbitProbability (γ j)))
        atTop (𝓝 g.liouville) := by
  have : MetrizableSpace g.Sphere := g.sphereMetrizable
  let A := {γ : g.flow.PeriodicTrajectory // γ.period = γ.primitive.period}
  let prob := fun γ : A ↦ orbitProbability γ.val
  obtain ⟨γ, hγ⟩ := exists_equidistributed_of_weightedWordMixtures
    (fun γ : A ↦ γ.val.period) (fun γ ↦ γ.val.period_pos) prob
    (closure_mono (orientedMixtures_of_symmetric g) hg)
  exact ⟨fun j ↦ (γ j).val, fun j ↦ (γ j).property, hγ⟩

/-- Theorem 1.1 from primitive persistence, simultaneous conformal
perturbation, and the two orbit-hull inputs. -/
theorem theorem11_of_inputs (hpersist : ∀ r : G, PrimitiveOrbitPersistence r)
    (hsimul : ∀ r : G, SimultaneousOrbitPerturbation r)
    (hConj : ConjugateOrbitHull B M) (hNoConj : NoConjugateOrbitHull B M) :
    Target11 B M := by
  by_cases hG : Nonempty G
  · obtain ⟨r⟩ := hG
    obtain ⟨R, hd, hGδ, hrel, hhull⟩ :=
      common_residual_orbitHull r (hpersist r) (hsimul r) hConj hNoConj conformalClass_baire
    exact ⟨R, hd, hGδ, hrel, fun g hg ↦ primitive_equidistribution_of_orbitHull g (hhull g hg)⟩
  · exact ⟨univ, dense_univ, isOpen_univ.isGδ, fun g ↦ (hG ⟨g⟩).elim,
      fun g _ ↦ (hG ⟨g⟩).elim⟩

private theorem conjugateOrbitHull : ConjugateOrbitHull B M := by
  intro g W hW hne
  obtain ⟨f, hf, _, _, hrelative⟩ :=
    Alternative.exists_denseGδ_admissibleMetrics (B := B) (M := M)
  let C : Set g.conformalClass := Subtype.val ⁻¹' {h : G | NoConjugatePoints h}ᶜ
  have hC : IsOpen C := closedNoConjugate.isOpen_compl.preimage continuous_subtypeVal
  obtain ⟨h, hh, ha⟩ :=
    (dense_iff_inter_open.mp (hrelative g).1) (W ∩ C) (hW.inter hC) hne
  exact ⟨h, hh.1, Alternative.liouville_mem_orbitHull_of_conjugate h.val hf ha hh.2⟩

/-- Theorem 1.1. Oriented primitive closed geodesics equidistribute on a
common dense Gδ set of metrics, residual in every conformal class. -/
theorem theorem11 : Target11 B M :=
  theorem11_of_inputs Alternative.primitive_nondegenerate_reference_persists
    (fun r g _ ↦ Alternative.simultaneous_referenceOrbit_near r g)
    conjugateOrbitHull Surfaces.liouville_mem_orbitHull_of_conformalInterior

end Grassmannian
