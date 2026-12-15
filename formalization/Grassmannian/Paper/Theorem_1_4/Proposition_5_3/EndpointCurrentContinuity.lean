module

public import Grassmannian.Geometry.Riemannian.Reference
public import Grassmannian.Geometry.GeodesicCurrents.LiouvilleCurrent
public import Grassmannian.Paper.Theorem_1_4.Proposition_5_3.CurrentTestRepresentation
public import Grassmannian.Paper.Theorem_1_4.Proposition_5_3.LocalLiftConvergence
public import Grassmannian.MeasureTheory.InvariantMeasures.WeakContinuity
public import Grassmannian.Paper.Preliminaries.WeakLimits
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology

public noncomputable section

open Bundle Filter MeasureTheory Module TauCeti
open scoped CompactlySupported ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

universe u v w

/-- A measurable intertwining map transports finite-measure invariance. -/
private theorem mapInvariant {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (μ : FiniteMeasure X) (a : X → X) (b : Y → Y) (f : X → Y)
    (ha : Measurable a) (hb : Measurable b) (hf : Measurable f)
    (intertwines : b ∘ f = f ∘ a) (hμ : μ.map a = μ) : (μ.map f).map b = μ.map f := by
  apply FiniteMeasure.toMeasure_injective
  simp only [FiniteMeasure.toMeasure_map]
  rw [Measure.map_map hb hf, intertwines, ← Measure.map_map hf ha]
  exact congrArg (fun ν : FiniteMeasure X ↦ (ν : Measure X).map f) hμ

/-- An endpoint representative supplies a local lift through its transverse law. -/
private theorem representativeHasLocalLift
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] (k : SmoothMetric B M) (p : C(Metric.ball (0 : ℂ) 1, M))
    (hp : IsCoveringMap p) (μ : FiniteMeasure (UnitSphere k)) :
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ α : Measure E, (endpointCurrent k p hp).2.2 μ α →
      ∃ μup, (endpointCurrent k p hp).1 μ μup := by
  dsimp only
  intro α hα
  obtain ⟨τ, ends, hτ, _⟩ := hα.2.2.2
  obtain ⟨_, initial, _, _, hlocal⟩ := hτ
  exact ⟨_, hlocal⟩

/-- Weak continuity of the Liouville probabilities and area mass gives weak
continuity of the radially identified unnormalized Liouville measures. -/
private theorem unnormalizedLiouville_tendsto
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M)
    (hconv : Tendsto gSeq atTop (𝓝 g)) :
    Tendsto (fun j ↦ (unnormalizedLiouville (gSeq j)).map (radial (gSeq j) g))
      atTop (𝓝 (unnormalizedLiouville g)) := by
  have hcont := _root_.Grassmannian.Surfaces.weakContinuityMeasures g
  have harea := (FiniteMeasure.continuous_mass.comp hcont.1).tendsto g |>.comp hconv
  have hprob :=
    (ProbabilityMeasure.toFiniteMeasure_continuous.comp hcont.2.2.1).tendsto g |>.comp hconv
  have hmul := harea.smul hprob
  convert hmul using 1
  · funext j
    rw [unnormalizedLiouville, FiniteMeasure.map_smul _
      (radial (gSeq j) g).continuous.measurable.aemeasurable]
    rfl
  · change 𝓝 ((area g).mass • (liouville g).toFiniteMeasure) =
      𝓝 ((area g).mass • ((liouville g).map (radial g g)).toFiniteMeasure)
    have hr : radial g g = Homeomorph.refl (UnitSphere g) := Homeomorph.ext g.radial_self
    rw [hr]
    exact congrArg (fun μ : FiniteMeasure (UnitSphere g) ↦ 𝓝 ((area g).mass • μ))
      (FiniteMeasure.toMeasure_injective Measure.map_id.symm)

/-- Radial transport puts the varying invariant measures in the common reference
bundle before passing both invariance equations to the limit. -/
private theorem referenceWeakInvariance
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M) (hconv : Tendsto gSeq atTop (𝓝 g))
    (μ : ∀ j : ℕ, FiniteMeasure (UnitSphere (gSeq j))) (ν : FiniteMeasure (UnitSphere g))
    (hrev : ∀ j : ℕ, (μ j).map (reversal (gSeq j)) = μ j)
    (hflow : ∀ (j : ℕ) (t : ℝ), (μ j).map (geodesicFlow (gSeq j) t) = μ j)
    (hweak : Tendsto (fun j ↦ (μ j).map (radial (gSeq j) g)) atTop (𝓝 ν)) :
    ν.map (reversal g) = ν ∧ (∀ t : ℝ, ν.map (geodesicFlow g t) = ν) := by
  have hweak' := _root_.Grassmannian.Surfaces.weakLimitsInvariant g g hconv hweak
  have hF (t : ℝ) (j : ℕ) :
      ((μ j).map (radial (gSeq j) g)).map ((radial (gSeq j) g).conjFlow
        (geodesicFlow (gSeq j)) t) = (μ j).map (radial (gSeq j) g) :=
    mapInvariant (μ j) _ _ _ ((geodesicFlow (gSeq j)).continuous_toFun t).measurable
      (((radial (gSeq j) g).conjFlow (geodesicFlow (gSeq j))).continuous_toFun t).measurable
      (radial (gSeq j) g).continuous.measurable
      (funext fun z ↦ by simp [Homeomorph.conjFlow_apply]) (hflow j t)
  have hR (j : ℕ) :
      ((μ j).map (radial (gSeq j) g)).map (reversal g) = (μ j).map (radial (gSeq j) g) :=
    mapInvariant (μ j) _ _ _ (reversal (gSeq j)).continuous.measurable
      (reversal g).continuous.measurable (radial (gSeq j) g).continuous.measurable
      (funext fun z ↦ ((gSeq j).radial_reverse g z).symm) (hrev j)
  refine ⟨hweak'.2.2 hR, ?_⟩
  intro t
  have hr : radial g g = Homeomorph.refl (UnitSphere g) := Homeomorph.ext g.radial_self
  have hconj : (radial g g).conjFlow (geodesicFlow g) t = geodesicFlow g t := by
    funext z
    rw [hr, Homeomorph.conjFlow_apply]
    rfl
  rw [← hconj]
  exact hweak'.2.1 hF t

/-- Continuity of endpoint currents. A weakly convergent sequence of flow- and reversal-invariant finite measures,
transported radially to the limit sphere bundle, gives vaguely convergent endpoint currents
in one auxiliary disk model. The unnormalized Liouville currents converge as well. -/
theorem endpointCurrentContinuity
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M]
    [BorelSpace M] [ConnectedSpace M] [Nonempty M] {Γ : Type w} [Group Γ]
    (g h : SmoothMetric B M) (o : M) (gSeq : ℕ → SmoothMetric B M)
    (hg : NoConjugatePoints g) (hgSeq : ∀ j : ℕ, NoConjugatePoints (gSeq j))
    (hconv : Tendsto gSeq atTop (𝓝 g)) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
      ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o,
        let z : ℂ := (e x).val
        let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y =
          ENNReal.ofReal
            (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ action : Γ →* (E ≃ₜ E),
        letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
        (∀ (μ : ∀ j : ℕ, FiniteMeasure (UnitSphere (gSeq j)))
          (ν : FiniteMeasure (UnitSphere g)),
          (∀ j : ℕ, (μ j).map (reversal (gSeq j)) = μ j) →
          (∀ (j : ℕ) (t : ℝ), (μ j).map (geodesicFlow (gSeq j) t) = μ j) →
          Tendsto (fun j : ℕ ↦ (μ j).map (radial (gSeq j) g)) atTop (𝓝 ν) →
          ν.map (reversal g) = ν ∧ (∀ t : ℝ, ν.map (geodesicFlow g t) = ν) ∧
            ∀ (α : ℕ → Measure E) (β : Measure E),
              (∀ j : ℕ, (endpointCurrent (gSeq j) p hp).2.2 (μ j) (α j)) →
              (endpointCurrent g p hp).2.2 ν β →
              Tendsto α atTop (𝓝 β)) ∧
        (∀ (C : ℕ → Measure E) (K : Measure E),
          (∀ j : ℕ, liouvilleCurrent (gSeq j) p hp (C j)) →
          liouvilleCurrent g p hp K → Tendsto C atTop (𝓝 K)) := by
  dsimp only
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  intro e p hp hproj hdisk action
  let E : Type := {q : ℂ × ℂ // ∃ a b : ℂ,
    ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}
  let tests (μ : Measure E) (ψ : E →C_c ℝ) := ∫ x, ψ x ∂μ
  let _ : TopologicalSpace (Measure E) := (geodesicCurrents action).2
  have hvague
      (μ : ∀ j : ℕ, FiniteMeasure (UnitSphere (gSeq j))) (ν : FiniteMeasure (UnitSphere g))
      (hweak : Tendsto (fun j ↦ (μ j).map (radial (gSeq j) g)) atTop (𝓝 ν))
      (α : ℕ → Measure E) (β : Measure E)
      (hα : ∀ j : ℕ, (endpointCurrent (gSeq j) p hp).2.2 (μ j) (α j))
      (hβ : (endpointCurrent g p hp).2.2 ν β) : Tendsto α atTop (𝓝 β) := by
    change Tendsto α atTop (@nhds _ (TopologicalSpace.induced tests inferInstance) β)
    rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
    intro ψ
    obtain ⟨χ, r, δ, K, FSeq, F, _, _, _, _, _, _, _, _, hK, hseq, hlim, hunif⟩ :=
      _root_.Grassmannian.Surfaces.currentTestRepresentation g h o gSeq hg hgSeq hconv
        e p hp hproj hdisk ψ
    choose lift hlift using fun j ↦ representativeHasLocalLift (gSeq j) p hp (μ j) (α j) (hα j)
    obtain ⟨limitLift, hlimitLift⟩ := representativeHasLocalLift g p hp ν β hβ
    have hlocal := (_root_.Grassmannian.Surfaces.localLiftConvergence g gSeq p hp μ ν
      hweak lift limitLift hlift hlimitLift).2.2 K FSeq F hK hlim.1 hlim.2.1
      (fun j ↦ ⟨(hseq j).1, (hseq j).2.1⟩) hunif.tendstoUniformlyOn
    have hSeqTest (j : ℕ) : tests (α j) ψ =
        ∫ z, FSeq j z ∂(lift j).map (fun q ↦ (q.1, radial (gSeq j) g q.2)) := by
      change (∫ x, ψ x ∂α j) = _
      rw [(hseq j).2.2.2 (μ j) (lift j) (α j) (hlift j) (hα j)]
      exact (integral_map_of_stronglyMeasurable
        (continuous_fst.prodMk ((radial (gSeq j) g).continuous.comp continuous_snd)).measurable
        (hseq j).1.stronglyMeasurable).symm
    have hLimitTest : tests β ψ = ∫ z, F z ∂limitLift := by
      have hrad (v : UnitSphere g) : radial g g v = v := g.radial_self v
      simpa only [hrad, Prod.mk.eta] using hlim.2.2.2 ν limitLift β hlimitLift hβ
    change Tendsto (fun j ↦ tests (α j) ψ) atTop (𝓝 (tests β ψ))
    rw [hLimitTest]
    exact hlocal.congr (fun j ↦ (hSeqTest j).symm)
  constructor
  · intro μ ν hrev hflow hweak
    obtain ⟨hνrev, hνflow⟩ := referenceWeakInvariance g gSeq hconv μ ν hrev hflow hweak
    exact ⟨hνrev, hνflow, hvague μ ν hweak⟩
  · intro C K hC hK
    apply hvague (fun j ↦ unnormalizedLiouville (gSeq j)) (unnormalizedLiouville g) _ C K hC hK
    exact unnormalizedLiouville_tendsto g gSeq hconv

end Grassmannian.Surfaces
