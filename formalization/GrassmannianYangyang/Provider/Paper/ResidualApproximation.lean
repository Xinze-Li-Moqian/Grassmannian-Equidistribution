module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.ReferenceOrbit
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Radial
import GrassmannianYangyang.Frozen.Paper.Proposition53
import GrassmannianYangyang.Frozen.Paper.OrbitPersistence
import GrassmannianYangyang.Frozen.Paper.WeakContinuity
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.MeasureTheory.Measure.Prokhorov

/-! # Provider for `GE-S5-residual` (`residualApproximation`)

Constructs the countable family of relatively open dense approximation sets `E n` on
`O = interior {NoConjugatePoints}` for negative Euler characteristic using `GE-S2-cont`,
`GE-S5-move`, and `GE-P5.3`, and extracts weakly convergent orbit sequences on `⋂ n, E n`
via compactness of `ProbabilityMeasure (UnitSphere r)`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

local notation "O" => interior (Set.ofPred (fun k : SmoothMetric B M ↦ NoConjugatePoints k))

/-- Provider sketch/proof for `GrassmannianYangyang.residualApproximation` (`GE-S5-residual`).
Uses only the frozen declarations of `GE-S2-cont`, `GE-S5-move`, and `GE-P5.3`. -/
theorem residualApproximation
    (r : SmoothMetric B M)
    (χ : surfaceEuler B M < 0)
    (d : ProbabilityMeasure (UnitSphere r) → ProbabilityMeasure (UnitSphere r) → ℝ)
    (hc : Continuous (Function.uncurry d))
    (hz : ∀ u v : ProbabilityMeasure (UnitSphere r), 0 ≤ d u v ∧ (d u v = 0 ↔ u = v))
    (_hs : ∀ u v : ProbabilityMeasure (UnitSphere r), d u v = d v u)
    (_ht : ∀ u v w : ProbabilityMeasure (UnitSphere r), d u w ≤ d u v + d v w) :
    let E := fun n : ℕ ↦ {h : ↥O | ∃ a : MarkedOrbit h.val,
      d (referenceOrbit r h.val a) ((liouville h.val).map (radial h.val r)) < 1/(n+1:ℝ)}
    (∀ n : ℕ, IsOpen (E n) ∧ Dense (E n)) ∧
    ∀ h : ↥O, h ∈ ⋂ n, E n → ∃ a : ℕ → MarkedOrbit h.val,
      Tendsto (fun n ↦ referenceOrbit r h.val (a n)) atTop
        (𝓝 ((liouville h.val).map (radial h.val r))) := by
  let m : ↥O → ProbabilityMeasure (UnitSphere r) :=
    fun h ↦ (liouville h.val).map (radial h.val r)
  have hm : Continuous m :=
    (_root_.GrassmannianYangyang.weakContinuityMeasures r).2.2.1.comp continuous_subtypeVal
  have hopen (n : ℕ) :
      IsOpen {h : ↥O | ∃ a : MarkedOrbit h.val,
        d (referenceOrbit r h.val a) (m h) < 1 / (n + 1 : ℝ)} := by
    rw [isOpen_iff_mem_nhds]
    rintro g ⟨a, ha⟩
    obtain ⟨V, hV, W, hW, hVW⟩ := mem_nhds_prod_iff.mp
      ((hc.continuousAt (x := (referenceOrbit r g.val a, m g))).preimage_mem_nhds
        (gt_mem_nhds ha))
    filter_upwards [_root_.GrassmannianYangyang.orbitPersistence r g a V hV,
      hm.continuousAt.preimage_mem_nhds hW] with h' ⟨b, hb⟩ hw
    exact ⟨b, hVW (show (referenceOrbit r h'.val b, m h') ∈ V ×ˢ W from ⟨hb, hw⟩)⟩
  have hdense (n : ℕ) :
      Dense {h : ↥O | ∃ a : MarkedOrbit h.val,
        d (referenceOrbit r h.val a) (m h) < 1 / (n + 1 : ℝ)} := by
    intro g
    obtain ⟨hseq, a, hh, hμ⟩ := _root_.GrassmannianYangyang.proposition53 χ r g
    have hml : Tendsto (fun j ↦ m (hseq j)) atTop (𝓝 (m g)) := (hm.tendsto g).comp hh
    have hd0 :
        Tendsto (fun j ↦ d (referenceOrbit r (hseq j).val (a j)) (m (hseq j)))
          atTop (𝓝 0) := by
      have hdlim := (hc.tendsto (m g, m g)).comp (hμ.prodMk_nhds hml)
      simpa only [Function.comp_def, Function.uncurry_apply_pair,
        (hz (m g) (m g)).2.mpr rfl] using hdlim
    have hpos : (0 : ℝ) < 1 / (n + 1 : ℝ) := by positivity
    exact mem_closure_of_tendsto hh
      ((hd0.eventually (eventually_lt_nhds hpos)).mono fun j hj ↦ ⟨a j, hj⟩)
  have htendsto {u : ℕ → ProbabilityMeasure (UnitSphere r)}
      {v : ProbabilityMeasure (UnitSphere r)}
      (hdu : Tendsto (fun n ↦ d (u n) v) atTop (𝓝 0)) :
      Tendsto u atTop (𝓝 v) := by
    rw [tendsto_nhds]
    intro U hU hv
    by_cases hK : Uᶜ.Nonempty
    · have hKc : IsCompact Uᶜ := hU.isClosed_compl.isCompact
      have hcont : Continuous (fun w : ProbabilityMeasure (UnitSphere r) ↦ d w v) :=
        hc.comp (continuous_id.prodMk continuous_const)
      obtain ⟨w₀, hw₀K, hmin⟩ := hKc.exists_isMinOn hK hcont.continuousOn
      have hw₀ne : w₀ ≠ v := fun heq ↦ hw₀K (heq ▸ hv)
      have hδ : 0 < d w₀ v :=
        lt_of_le_of_ne (hz w₀ v).1 (Ne.symm (mt (hz w₀ v).2.mp hw₀ne))
      filter_upwards [hdu.eventually (eventually_lt_nhds hδ)] with n hn
      by_contra hnot
      exact not_lt_of_ge (hmin hnot) hn
    · rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hK
      exact Eventually.of_forall fun n ↦ hK ▸ mem_univ (u n)
  refine ⟨fun n ↦ ⟨hopen n, hdense n⟩, fun h hh ↦ ?_⟩
  have hmem : ∀ n : ℕ, ∃ a : MarkedOrbit h.val,
      d (referenceOrbit r h.val a) (m h) < 1 / (n + 1 : ℝ) :=
    fun n ↦ mem_iInter.mp hh n
  choose a ha using hmem
  exact ⟨a, htendsto (squeeze_zero (fun n ↦ (hz _ _).1) (fun n ↦ (ha n).le)
    tendsto_one_div_add_atTop_nhds_zero_nat)⟩

end GrassmannianYangyang.Provider
