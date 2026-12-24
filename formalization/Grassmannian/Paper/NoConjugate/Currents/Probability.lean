module

public import Grassmannian.Paper.NoConjugate.Currents.Crofton
public import Grassmannian.Paper.NoConjugate.Currents.EndpointCurrentRadon
public import Grassmannian.Paper.NoConjugate.Crossings.EndpointCurrentContinuity
public import Grassmannian.MeasureTheory.Probability.WeightedProbability
import Grassmannian.Geometry.GeodesicCurrents.KleinCoverSection

import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real

public noncomputable section

open Filter MeasureTheory Module Set
open scoped CompactlySupported ContDiff ENNReal NNReal Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
  {k : SmoothMetric B M} {o : M}

local notation "Ends" => {q : ℂ × ℂ // ∃ a b : ℂ,
  ‖a‖ = 1 ∧ ‖b‖ = 1 ∧ a ≠ b ∧ (a + b, a * b) = q}

local notation "Paths" => C(ℝ, Metric.ball (0 : ℂ) 1)

local instance : MeasurableSpace Paths := borel Paths
local instance : BorelSpace Paths := ⟨rfl⟩

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] in
/-- Multiplying an invariant finite measure multiplies its endpoint current
by the same factor. -/
theorem endpointCurrent_smul (Q : CurrentDiskModel k o) (g : SmoothMetric B M)
    (m : FiniteMeasure (UnitSphere g)) (α : Measure Ends) (a : ℝ≥0)
    (hα : (endpointCurrent g Q.p Q.hp).2.2 m α) :
    (endpointCurrent g Q.p Q.hp).2.2 (a • m) ((a : ℝ≥0∞) • α) := by
  obtain ⟨hg, hR, hF, τ, ends, ⟨hσ, initial, hi, hline, hlift⟩, he, hlimit, hpush⟩ := hα
  have : SigmaFinite τ := hσ
  have hsmul (f : UnitSphere g → UnitSphere g) (hf : Measurable f)
      (h : (m : Measure (UnitSphere g)).map f = m) :
      ((a • m : FiniteMeasure (UnitSphere g)) : Measure (UnitSphere g)).map f = (a • m : FiniteMeasure (UnitSphere g)) := by
    rw [FiniteMeasure.toMeasure_smul, Measure.map_smul _ hf.aemeasurable, h]
  refine ⟨hg, hsmul _ (reversal g).continuous.measurable hR,
    fun t ↦ hsmul _ ((geodesicFlow g).continuous_toFun t).measurable (hF t),
    (a : ℝ≥0∞) • τ, ends, ?_, he, ?_, ?_⟩
  · refine ⟨?_, initial, hi, Measure.ae_smul_measure hline (a : ℝ≥0∞), ?_⟩
    · refine ⟨⟨spanningSets τ, fun _ ↦ trivial, fun n ↦ ?_, iUnion_spanningSets τ⟩⟩
      rw [smul_apply, smul_eq_mul]
      exact ENNReal.mul_lt_top ENNReal.coe_lt_top (measure_spanningSets_lt_top τ n)
    · let F := fun z : C(ℝ, Metric.ball (0 : ℂ) 1) × ℝ ↦
        (z.1 z.2, geodesicFlow g z.2 (initial z.1))
      have hF : Measurable F :=
        continuous_eval.measurable.prodMk
          (((geodesicFlow g).continuous continuous_fst continuous_snd).measurable.comp
            (measurable_snd.prodMk (hi.comp measurable_fst)))
      change (endpointCurrent g Q.p Q.hp).1 (a • m)
        ((((a : ℝ≥0∞) • τ).prod (volume : Measure ℝ)).map F)
      rw [Measure.prod_smul_left, Measure.map_smul _ hF.aemeasurable]
      refine ⟨Measure.ae_smul_measure hlift.1 (a : ℝ≥0∞), fun W hW hWi ↦ ?_⟩
      rw [Measure.restrict_smul, Measure.map_smul _ measurable_snd.aemeasurable,
        hlift.2 W hW hWi, FiniteMeasure.toMeasure_smul, Measure.restrict_smul]
      rfl
  · exact Measure.ae_smul_measure hlimit (a : ℝ≥0∞)
  · rw [Measure.map_smul _ he.aemeasurable, hpush]

/-- A source law preserved by the flow and velocity reversal represents a
Radon current in the fixed disk. -/
theorem CurrentDiskModel.exists_endpointCurrent (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (ν : FiniteMeasure (UnitSphere g))
    (hR : ν.map (reversal g) = ν) (hF : ∀ t : ℝ, ν.map (geodesicFlow g t) = ν) :
    ∃ α : (geodesicCurrents Q.action).1, (endpointCurrent g Q.p Q.hp).2.2 ν α.val := by
  have h := (endpointCurrentRadon g k hg o Q.e Q.p Q.hp Q.proj_eq Q.distance_eq
    Q.deck Q.boundary Q.action Q.deck_disk Q.deck_boundary Q.action_eq).2 ν
  have toMeasure := fun {m n : FiniteMeasure (UnitSphere g)} (h : m = n) ↦
    congrArg (fun m : FiniteMeasure (UnitSphere g) ↦ (m : Measure (UnitSphere g))) h
  obtain ⟨⟨α, hα⟩, hcur⟩ := h (by simpa only [FiniteMeasure.toMeasure_map] using toMeasure hR)
    (fun t ↦ by simpa only [FiniteMeasure.toMeasure_map] using toMeasure (hF t))
  exact ⟨⟨α, hcur α hα⟩, hα⟩

omit [Fact (finrank ℝ B = 2)] [ConnectedSpace M] [SecondCountableTopology M] [BorelSpace M] [MeasurableSpace M] in
/-- Symmetrization of a flow-invariant probability for the unordered endpoint
map. Tests unchanged by reversal have the same integral after symmetrizing. -/
theorem symmetrizeProbability_invariant (g : SmoothMetric B M)
    (m : ProbabilityMeasure (UnitSphere g))
    (hm : ∀ t : ℝ, m.map (geodesicFlow g t) = m) :
    let s := midpointProbability m (m.map (reversal g))
    s.map (reversal g) = s ∧ (∀ t : ℝ, s.map (geodesicFlow g t) = s) ∧
      ∀ H : C(UnitSphere g, ℝ), (∀ z, H (reversal g z) = H z) →
        (∫ z, H z ∂(s : Measure (UnitSphere g))) = ∫ z, H z ∂(m : Measure (UnitSphere g)) := by
  dsimp only
  have hR := (reversal g).continuous.measurable
  refine ⟨?_, fun t ↦ ?_, fun H hH ↦ ?_⟩
  · rw [map_midpointProbability _ _ hR, map_probability_comp _ hR hR,
      g.reverse_involutive.comp_self]
    rw [show m.map id = m from ProbabilityMeasure.toMeasure_injective Measure.map_id]
    exact midpointProbability_comm _ _
  · have hF (t : ℝ) := ((geodesicFlow g).continuous_toFun t).measurable
    rw [map_midpointProbability _ _ (hF t), hm, map_probability_comp _ hR (hF t),
      show geodesicFlow g t ∘ reversal g = reversal g ∘ geodesicFlow g (-t) from
        funext (g.flow_reverse t), ← map_probability_comp _ (hF (-t)) hR, hm]
  · rw [integral_midpointProbability, integral_map_probability,
      show (fun x ↦ H (reversal g x)) = H from funext hH]
    ring

/-- Endpoint currents add with their invariant finite measures. -/
theorem CurrentDiskModel.endpointCurrent_add (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g)
    (m n : FiniteMeasure (UnitSphere g)) (α β : Measure Ends)
    (hm : (endpointCurrent g Q.p Q.hp).2.2 m α)
    (hn : (endpointCurrent g Q.p Q.hp).2.2 n β) :
    (endpointCurrent g Q.p Q.hp).2.2 (m + n) (α + β) := by
  let Disk := Metric.ball (0 : ℂ) 1
  let X := Disk × UnitSphere g
  let L := (endpointCurrent g Q.p Q.hp).1
  let R := (endpointCurrent g Q.p Q.hp).2.2
  have hr (f : UnitSphere g → UnitSphere g) (hf : Measurable f)
      (hm' : (m : Measure (UnitSphere g)).map f = m)
      (hn' : (n : Measure (UnitSphere g)).map f = n) : (m + n).map f = m + n := by
    apply FiniteMeasure.toMeasure_injective
    change (((m : Measure (UnitSphere g)) + (n : Measure (UnitSphere g))).map f) = _
    rw [Measure.map_add _ _ hf, hm', hn']
    rfl
  obtain ⟨γ, hγ⟩ := Q.exists_endpointCurrent g hg (m + n)
    (hr _ (reversal g).continuous.measurable hm.2.1 hn.2.1)
    (fun t ↦ hr _ ((geodesicFlow g).continuous_toFun t).measurable (hm.2.2.1 t) (hn.2.2.1 t))
  have hlift (p : FiniteMeasure (UnitSphere g)) (σ : Measure Ends) (hp : R p σ) :
      ∃ τ : Measure X, L p τ := by
    obtain ⟨τ, ends, ⟨_, initial, _, _, hloc⟩, _⟩ := hp.2.2.2
    exact ⟨_, hloc⟩
  obtain ⟨μ, hμ⟩ := hlift _ _ hm
  obtain ⟨ν, hν⟩ := hlift _ _ hn
  have hs : L (m + n) (μ + ν) := by
    refine ⟨ae_add_measure_iff.mpr ⟨hμ.1, hν.1⟩, ?_⟩
    intro W hW hi
    change (((μ + ν).restrict (W ×ˢ Set.univ)).map Prod.snd) =
      (((m : Measure (UnitSphere g)) + (n : Measure (UnitSphere g))).restrict
        (baseProjection g ⁻¹' (Q.p '' W)))
    rw [Measure.restrict_add, Measure.map_add _ _ measurable_snd,
      hμ.2 W hW hi, hν.2 W hW hi, Measure.restrict_add]
  have hfin (p : FiniteMeasure (UnitSphere g)) (τ : Measure X) (hτ : L p τ) :
      IsFiniteMeasureOnCompacts τ := by
    constructor
    intro K hK
    have hconst : Tendsto (fun _ : ℕ ↦ p.map (radial g g)) atTop (𝓝 p) := by
      rw [show p.map (radial g g) = p from FiniteMeasure.toMeasure_injective
        (by rw [FiniteMeasure.toMeasure_map, show (radial g g : UnitSphere g → UnitSphere g) = id
          from funext g.radial_self, Measure.map_id])]
      exact tendsto_const_nhds
    obtain ⟨c, _, hc⟩ := (localLiftConvergence g (fun _ ↦ g) Q.p Q.hp (fun _ ↦ p) p
      hconst (fun _ ↦ τ) τ (fun _ ↦ hτ) hτ).2.1 K hK
    exact hc.trans_lt ENNReal.coe_lt_top
  let _ := KleinCover.ends_locallyCompact
  have _ := hfin _ _ hμ
  have _ := hfin _ _ hν
  have hregular (p : FiniteMeasure (UnitSphere g)) (σ : Measure Ends) (hσ : R p σ) : σ.Regular :=
    ((endpointCurrentRadon g k hg o Q.e Q.p Q.hp Q.proj_eq Q.distance_eq Q.deck Q.boundary
      Q.action Q.deck_disk Q.deck_boundary Q.action_eq).2 p hσ.2.1 hσ.2.2.1).2 _ hσ |>.1
  have _ := hregular _ _ hm
  have _ := hregular _ _ hn
  have _ := γ.property.1
  have _ : SigmaCompactSpace Ends :=
    sigmaCompactSpace_of_locallyCompact_secondCountable
  have _ : IsFiniteMeasureOnCompacts (α + β) := by
    constructor
    intro K hK
    rw [add_apply]
    exact ENNReal.add_lt_top.mpr ⟨hK.measure_lt_top, hK.measure_lt_top⟩
  have _ : (α + β).Regular := inferInstance
  suffices γ.val = α + β by rwa [← this]
  apply Measure.ext_of_integral_eq_on_compactlySupported
  intro ψ
  obtain ⟨χ, r, δ, K, _, F, _, _, _, _, _, _, _, _, hK, _, hF, _⟩ :=
    currentTestRepresentation g k o (fun _ ↦ g) hg (fun _ ↦ hg) tendsto_const_nhds
      Q.e Q.p Q.hp Q.proj_eq Q.distance_eq ψ
  have htest (p : FiniteMeasure (UnitSphere g)) (η : Measure X) (σ : Measure Ends)
      (hη : L p η) (hσ : R p σ) : (∫ x, ψ x ∂σ) = ∫ z, F z ∂η := by
    simpa only [g.radial_self, Prod.mk.eta] using hF.2.2.2 p η σ hη hσ
  have hsupport := hK.of_isClosed_subset isClosed_closure hF.2.1
  rw [htest _ _ _ hs hγ, integral_add_measure
    (hF.1.integrable_of_hasCompactSupport hsupport) (hF.1.integrable_of_hasCompactSupport hsupport),
    ← htest _ _ _ hμ hm, ← htest _ _ _ hν hn]
  have hψ {η : Measure Ends} [IsFiniteMeasureOnCompacts η] : Integrable (fun x ↦ ψ x) η :=
    ψ.continuous.integrable_of_hasCompactSupport ψ.hasCompactSupport
  exact (integral_add_measure (hψ (η := α)) (hψ (η := β))).symm

/-- The endpoint-current relation is linear on nonempty finite sums. -/
theorem CurrentDiskModel.endpointCurrent_fin_sum (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) {N : ℕ}
    (m : Fin (N + 1) → FiniteMeasure (UnitSphere g)) (σ : Fin (N + 1) → Measure Ends)
    (h : ∀ i, (endpointCurrent g Q.p Q.hp).2.2 (m i) (σ i)) :
    (endpointCurrent g Q.p Q.hp).2.2 (∑ i, m i) (∑ i, σ i) := by
  induction N with
  | zero => simpa using h 0
  | succ N ih =>
    rw [Fin.sum_univ_succ m, Fin.sum_univ_succ σ]
    exact Q.endpointCurrent_add g hg _ _ _ _ (h 0)
      (ih (m ∘ Fin.succ) (σ ∘ Fin.succ) (fun i ↦ h i.succ))

/-- The fiber of a fixed endpoint current is midpoint convex. -/
theorem CurrentDiskModel.endpointCurrent_midpoint_same (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g)
    (m n : ProbabilityMeasure (UnitSphere g)) (α : (geodesicCurrents Q.action).1)
    (hm : (endpointCurrent g Q.p Q.hp).2.2 m.toFiniteMeasure α.val)
    (hn : (endpointCurrent g Q.p Q.hp).2.2 n.toFiniteMeasure α.val) :
    (endpointCurrent g Q.p Q.hp).2.2 (midpointProbability m n).toFiniteMeasure α.val := by
  let c : ℝ≥0 := 2⁻¹
  have hc : (c : ℝ≥0∞) = (2 : ℝ≥0∞)⁻¹ := by
    simpa only [ENNReal.coe_ofNat] using (ENNReal.coe_inv (by norm_num : (2 : ℝ≥0) ≠ 0))
  have hm' : (midpointProbability m n).toFiniteMeasure =
      c • (m.toFiniteMeasure + n.toFiniteMeasure) := by
    apply FiniteMeasure.toMeasure_injective
    calc
      _ = ((2 : ℝ≥0∞)⁻¹) •
          ((m : Measure (UnitSphere g)) + (n : Measure (UnitSphere g))) := rfl
      _ = (c : ℝ≥0∞) •
          ((m : Measure (UnitSphere g)) + (n : Measure (UnitSphere g))) := by
        rw [hc]
      _ = _ := rfl
  rw [hm']
  convert endpointCurrent_smul Q g _ _ c (Q.endpointCurrent_add g hg _ _ _ _ hm hn)
    using 1
  rw [hc, ← two_smul ℕ α.val]
  ext S _
  simp only [smul_apply, smul_eq_mul]
  rw [two_nsmul, ← two_mul, ← mul_assoc, ENNReal.inv_mul_cancel (by norm_num) (by norm_num), one_mul]

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Endpoint-current convergence tested by one compactly supported function. -/
theorem CurrentDiskModel.tendsto_test (Q : CurrentDiskModel k o)
    {μ : ℕ → Measure Ends} {ν : Measure Ends}
    (h : letI := (geodesicCurrents Q.action).2; Tendsto μ atTop (𝓝 ν))
    (f : Ends →C_c ℝ) :
    Tendsto (fun n ↦ ∫ x, f x ∂μ n) atTop (𝓝 (∫ x, f x ∂ν)) := by
  let _ := (geodesicCurrents Q.action).2
  have hco : Continuous (fun (μ : Measure Ends) (f : Ends →C_c ℝ) ↦ ∫ x, f x ∂μ) :=
    continuous_induced_dom
  exact ((continuous_apply f).comp hco).continuousAt.tendsto.comp h

/-- Weak convergence in a fixed metric gives vague convergence of represented
probability currents. -/
theorem CurrentDiskModel.tendsto_endpointCurrent (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (hg : NoConjugatePoints g)
    (m : ℕ → ProbabilityMeasure (UnitSphere g)) (p : ProbabilityMeasure (UnitSphere g))
    (hlim : Tendsto m atTop (𝓝 p)) (μ : ℕ → Measure Ends) (ν : Measure Ends)
    (hμ : ∀ n, (endpointCurrent g Q.p Q.hp).2.2 (m n).toFiniteMeasure (μ n))
    (hν : (endpointCurrent g Q.p Q.hp).2.2 p.toFiniteMeasure ν) :
    let _ := (geodesicCurrents Q.action).2
    Tendsto μ atTop (𝓝 ν) := by
  let _ := (geodesicCurrents Q.action).2
  have hlim' : Tendsto (fun n ↦ (m n).toFiniteMeasure) atTop (𝓝 p.toFiniteMeasure) :=
    ProbabilityMeasure.toFiniteMeasure_continuous.continuousAt.tendsto.comp hlim
  have hr (m : FiniteMeasure (UnitSphere g)) : m.map (radial g g) = m := by
    apply FiniteMeasure.toMeasure_injective
    rw [FiniteMeasure.toMeasure_map, show (radial g g : UnitSphere g → UnitSphere g) = id
      from funext g.radial_self, Measure.map_id]
  have h := (endpointCurrentContinuity g k o (fun _ ↦ g) hg (fun _ ↦ hg) tendsto_const_nhds
    Q.e Q.p Q.hp Q.proj_eq Q.distance_eq Q.action).1
    (fun n ↦ (m n).toFiniteMeasure) p.toFiniteMeasure
    (fun n ↦ FiniteMeasure.toMeasure_injective (by
      simpa only [FiniteMeasure.toMeasure_map] using (hμ n).2.1))
    (fun n t ↦ FiniteMeasure.toMeasure_injective (by
      simpa only [FiniteMeasure.toMeasure_map] using (hμ n).2.2.1 t))
    (by simpa only [hr, Function.comp_apply] using hlim')
  exact h.2.2 μ ν hμ hν

/-- Weak continuity of normalized Liouville endpoint currents. -/
theorem CurrentDiskModel.tendsto_liouvilleProbabilityCurrent (Q : CurrentDiskModel k o)
    (g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M)
    (hg : NoConjugatePoints g) (hgSeq : ∀ n, NoConjugatePoints (gSeq n))
    (hconv : Tendsto gSeq atTop (𝓝 g)) (μ : ℕ → Measure Ends) (ν : Measure Ends)
    (hμ : ∀ n, (endpointCurrent (gSeq n) Q.p Q.hp).2.2
      (gSeq n).liouville.toFiniteMeasure (μ n))
    (hν : (endpointCurrent g Q.p Q.hp).2.2 g.liouville.toFiniteMeasure ν) :
    let _ := (geodesicCurrents Q.action).2
    Tendsto μ atTop (𝓝 ν) := by
  let _ := (geodesicCurrents Q.action).2
  have _ : Nonempty M := ⟨o⟩
  have hw := (ProbabilityMeasure.toFiniteMeasure_continuous.comp
    (weakContinuityMeasures g).2.2.1).continuousAt.tendsto.comp hconv
  change Tendsto (fun n ↦ ((gSeq n).liouville.map (radial (gSeq n) g)).toFiniteMeasure)
    atTop (𝓝 ((g.liouville.map (radial g g)).toFiniteMeasure)) at hw
  have he (f : SmoothMetric B M) :
      f.liouville.toFiniteMeasure.map (radial f g) =
        (f.liouville.map (radial f g)).toFiniteMeasure := rfl
  have hid : radial g g = Homeomorph.refl (UnitSphere g) := Homeomorph.ext g.radial_self
  have hself : (g.liouville.map (radial g g)).toFiniteMeasure = g.liouville.toFiniteMeasure := by
    rw [hid]
    exact congrArg ProbabilityMeasure.toFiniteMeasure
      (ProbabilityMeasure.toMeasure_injective Measure.map_id)
  have h := (endpointCurrentContinuity g k o gSeq hg hgSeq hconv
    Q.e Q.p Q.hp Q.proj_eq Q.distance_eq Q.action).1
    (fun n ↦ (gSeq n).liouville.toFiniteMeasure) g.liouville.toFiniteMeasure
    (fun n ↦ FiniteMeasure.toMeasure_injective (by
      simpa only [FiniteMeasure.toMeasure_map] using (hμ n).2.1))
    (fun n t ↦ FiniteMeasure.toMeasure_injective (by
      simpa only [FiniteMeasure.toMeasure_map] using (hμ n).2.2.1 t))
    (by simpa only [he, hself, Function.comp_apply] using hw)
  exact h.2.2 μ ν hμ hν

end Grassmannian.Surfaces
