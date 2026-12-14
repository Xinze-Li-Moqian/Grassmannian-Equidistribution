module

public import GrassmannianYangyang.Frozen.Geometry.OrbitProbability
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Frozen.Paper.AuxiliaryHyperbolicModel
import GrassmannianYangyang.Frozen.Paper.NullFibres
import GrassmannianYangyang.Frozen.Paper.OrientationDoubleCover
import GrassmannianYangyang.Frozen.Paper.PeriodicFibreLift
import GrassmannianYangyang.Frozen.Paper.QuotientSpecification
import GrassmannianYangyang.Frozen.Paper.StripQuotient
import Mathlib.MeasureTheory.Measure.Prokhorov
import Mathlib.Topology.ContinuousMap.SecondCountableSpace
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Covering
import TauCeti.Geometry.Manifold.Topology

/-!
# Single periodic orbit approximation in the absence of focal points
-/

public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

/-- On a compact domain, convergence of the image implies convergence to the
unique preimage of the limit. -/
private theorem tendsto_of_singleton_fibre {ι Y X : Type*} {l : Filter ι}
    [TopologicalSpace Y] [CompactSpace Y] [TopologicalSpace X] [T2Space X]
    {p : Y → X} (hp : Continuous p) {u : ι → Y} {a : Y}
    (hunique : ∀ b : Y, p b = p a → b = a)
    (ht : Tendsto (fun n ↦ p (u n)) l (𝓝 (p a))) : Tendsto u l (𝓝 a) := by
  refine tendsto_def.mpr fun V hV ↦ ?_
  obtain ⟨U, hUV, hU, ha⟩ := mem_nhds_iff.mp hV
  have hclosed : IsClosed (p '' Uᶜ) := (hU.isClosed_compl.isCompact.image hp).isClosed
  have hpa : p a ∈ (p '' Uᶜ)ᶜ := by
    rintro ⟨b, hb, he⟩
    exact hb (hunique b he ▸ ha)
  filter_upwards [ht.eventually_mem (hclosed.isOpen_compl.mem_nhds hpa)] with n hn
  apply hUV
  by_contra hnU
  exact hn ⟨u n, hnU, rfl⟩

/-- When nonsingleton fibres have zero mass, the pushforward determines the law.
A closed set and the preimage of its image differ only over exceptional fibres. -/
private theorem probability_eq_of_map_eq_on_singletons {Y X : Type*}
    [TopologicalSpace Y] [CompactSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    [TopologicalSpace X] [T2Space X] [MeasurableSpace X] [BorelSpace X]
    (q : C(Y, X)) (μ ν : ProbabilityMeasure Y)
    (hmap : μ.map q = ν.map q)
    (hN : MeasurableSet {y : X | ¬ (q ⁻¹' {y}).Subsingleton})
    (hnull : (ν : Measure Y).map q {y : X | ¬ (q ⁻¹' {y}).Subsingleton} = 0) :
    μ = ν := by
  let N := {y : X | ¬ (q ⁻¹' {y}).Subsingleton}
  have hmap' : (μ : Measure Y).map q = (ν : Measure Y).map q := by
    simpa only [ProbabilityMeasure.toMeasure_map] using
      congrArg ProbabilityMeasure.toMeasure hmap
  apply ProbabilityMeasure.toMeasure_injective
  refine ext_of_generate_finite _ ?_ isPiSystem_isClosed (fun F hF ↦ ?_) (by simp)
  · rw [BorelSpace.measurable_eq (α := Y), borel_eq_generateFrom_isClosed]
  have hqF : MeasurableSet (q '' F) := (hF.isCompact.image q.continuous).isClosed.measurableSet
  have hcover : q ⁻¹' (q '' F) ⊆ F ∪ q ⁻¹' N := by
    rintro z ⟨w, hw, hwz⟩
    by_cases hz : z ∈ F
    · exact Or.inl hz
    · refine Or.inr fun hsub ↦ hz ?_
      have hzw : z = w := hsub (show q z = q z from rfl) (show q w = q z from hwz)
      exact hzw ▸ hw
  have heval (η : ProbabilityMeasure Y) (hη : (η : Measure Y).map q N = 0) :
      (η : Measure Y).map q (q '' F) = (η : Measure Y) F := by
    rw [Measure.map_apply q.continuous.measurable hqF]
    have hpre : (η : Measure Y) (q ⁻¹' N) = 0 := by
      rw [← Measure.map_apply q.continuous.measurable hN, hη]
    apply le_antisymm
    · calc
        (η : Measure Y) (q ⁻¹' (q '' F)) ≤ (η : Measure Y) (F ∪ q ⁻¹' N) :=
          measure_mono hcover
        _ ≤ (η : Measure Y) F + (η : Measure Y) (q ⁻¹' N) := measure_union_le _ _
        _ = (η : Measure Y) F := by rw [hpre, add_zero]
    · exact measure_mono fun z hz ↦ ⟨z, hz, rfl⟩
  rw [← heval μ (by rw [hmap']; exact hnull), hmap', heval ν hnull]

/-- Simultaneously approximating larger finite prefixes of a dense test family
gives weak convergence of probabilities. -/
private theorem tendsto_probability_of_dense_tests {X : Type*}
    [MetricSpace X] [CompactSpace X] [MeasurableSpace X] [BorelSpace X]
    (F : ℕ → C(X, ℝ)) (hF : DenseRange F) (μ : ℕ → ProbabilityMeasure X)
    (ν : ProbabilityMeasure X)
    (h : ∀ n i : ℕ, i ≤ n →
      |(∫ x, F i x ∂(μ n : Measure X)) - ∫ x, F i x ∂(ν : Measure X)| < 1 / (n + 1 : ℝ)) :
    Tendsto μ atTop (𝓝 ν) := by
  rw [ProbabilityMeasure.tendsto_iff_forall_integral_tendsto]
  intro H
  rw [Metric.tendsto_nhds]
  intro ε hε
  obtain ⟨j, hj⟩ := Metric.mem_closure_range_iff.mp
    (hF.closure_eq ▸ mem_univ H.toContinuousMap) (ε / 3) (by positivity)
  have herr (η : ProbabilityMeasure X) :
      |(∫ x, H x ∂(η : Measure X)) - ∫ x, F j x ∂(η : Measure X)| ≤ ε / 3 := by
    have hH := H.continuous.integrable_of_hasCompactSupport (μ := (η : Measure X))
      (HasCompactSupport.of_compactSpace _)
    have hFj := (F j).continuous.integrable_of_hasCompactSupport (μ := (η : Measure X))
      (HasCompactSupport.of_compactSpace _)
    rw [← integral_sub hH hFj, ← Real.norm_eq_abs]
    simpa [Measure.real] using
      (norm_integral_le_of_norm_le_const (μ := (η : Measure X)) (f := fun x ↦ H x - F j x)
        (C := ε / 3)
        (Eventually.of_forall fun x ↦ by
          rw [← dist_eq_norm]
          exact ((ContinuousMap.dist_apply_le_dist x).trans_lt hj).le))
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < ε / 3 by positivity)
  filter_upwards [eventually_ge_atTop (max j k)] with n hn
  have htest := h n j ((le_max_left j k).trans hn)
  have hsmall : 1 / (n + 1 : ℝ) < ε / 3 := by
    apply (one_div_le_one_div_of_le (by positivity : 0 < (k : ℝ) + 1) _).trans_lt hk
    have hkn : (k : ℝ) ≤ n := by exact_mod_cast (le_max_right j k).trans hn
    linarith
  rw [Real.dist_eq]
  linarith [abs_sub_le (∫ x, H x ∂(μ n : Measure X)) (∫ x, F j x ∂(μ n : Measure X))
      (∫ x, H x ∂(ν : Measure X)),
    abs_sub_le (∫ x, F j x ∂(μ n : Measure X)) (∫ x, F j x ∂(ν : Measure X))
      (∫ x, H x ∂(ν : Measure X)),
    herr (μ n),
    abs_sub_comm (∫ x, F j x ∂(ν : Measure X)) (∫ x, H x ∂(ν : Measure X)),
    herr ν]

/-- A map that intertwines flows sends a marked orbit law to the law with the
same marked period and the projected point. -/
private theorem map_periodic_probability {Y X : Type*}
    [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y]
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [MeasurableSpace X] [BorelSpace X]
    [HasOuterApproxClosed X]
    {φ : Flow ℝ Y} {ψ : Flow ℝ X} (q : C(Y, X))
    (he : ∀ t z, q (φ t z) = ψ t (q z))
    (a : φ.PeriodicTrajectory) (b : ψ.PeriodicTrajectory)
    (hz : q a.point = b.point) (hT : a.period = b.period) :
    (GrassmannianEquidistribution.orbitProbability a).map q =
      GrassmannianEquidistribution.orbitProbability b := by
  apply (ProbabilityMeasure.toFiniteMeasure_isEmbedding X).injective
  refine FiniteMeasure.ext_of_forall_integral_eq fun H ↦ ?_
  change ∫ z, H.toContinuousMap z ∂(((GrassmannianEquidistribution.orbitProbability a).map q :
    ProbabilityMeasure X) : Measure X) =
      ∫ z, H.toContinuousMap z ∂(GrassmannianEquidistribution.orbitProbability b : Measure X)
  rw [GrassmannianEquidistribution.integral_map_probability _ q H.toContinuousMap]
  change (∫ z, (H.toContinuousMap.comp q) z
    ∂(GrassmannianEquidistribution.orbitProbability a : Measure Y)) =
      ∫ z, H.toContinuousMap z ∂(GrassmannianEquidistribution.orbitProbability b : Measure X)
  rw [GrassmannianEquidistribution.integral_orbitProbability,
    GrassmannianEquidistribution.integral_orbitProbability]
  simp only [ContinuousMap.comp_apply, he, hz, hT]

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
local notation "D" => (Metric.ball (0 : ℂ) 1)

/-- Use one strip quotient throughout the periodic approximation, then recover
the Liouville law by uniqueness over almost-everywhere singleton fibres. -/
private theorem noFocal_approximation_oriented
    (h : surfaceEuler B M < 0) (ho : Orientable IB M)
    (hn : ∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t + g.scalarCurvature (baseProjection g (Φ t z))/2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    ∃ a : ℕ → MarkedOrbit g,
      Tendsto (fun n ↦ orbitProbability (a n)) atTop (𝓝 (liouville g)) := by
  classical
  let : LocallyPathConnectedSpace M := (𝓘(ℝ, B)).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := (𝓘(ℝ, B)).semilocallySimplyConnectedSpace M
  let x₀ : M := Classical.arbitrary M
  obtain ⟨_, _, e, _, _, _⟩ := auxiliaryHyperbolicModel x₀ h
  let p (z : ℂ) : M := if hz : z ∈ D then UniversalCover.proj (e.symm ⟨z, hz⟩) else x₀
  have he (z : D) : p z.val = UniversalCover.proj (e.symm z) := dite_eq_left z.property
  have hp : IsCoveringMap (fun z : D ↦ p z.val) := by
    rw [funext he]
    exact (UniversalCover.isCoveringMap x₀).comp_homeomorph e.symm
  have hs : SurjOn p D univ := by
    intro y _
    obtain ⟨z, hz⟩ := UniversalCover.proj_surjective_of_preconnectedSpace x₀ y
    exact ⟨(e z).val, (e z).property, by rw [he (e z), e.symm_apply_apply, hz]⟩
  obtain ⟨X, mX, cX, ψ, q, hsurj, hflow, hrel, _, _, _, hInterval, _⟩ :=
    stripQuotient g p hp hs h ho hn
  let : MetricSpace X := mX
  let : CompactSpace X := cX
  let : MeasurableSpace X := borel X
  let : BorelSpace X := ⟨rfl⟩
  let ν := (liouville g).map q
  obtain ⟨hN, hnull⟩ := nullFibres g p hp hs ψ h ho hn q ⟨hsurj, hflow, hrel⟩
  obtain ⟨hlift, hmove⟩ := periodicFibreLift g p hp hs ψ q ⟨hsurj, hflow, hrel⟩ hInterval
  obtain ⟨F, hF⟩ := TopologicalSpace.exists_dense_seq C(X, ℝ)
  have hstage (n : ℕ) : ∃ b : ψ.PeriodicTrajectory,
      ∀ i : ℕ, i ≤ n →
        |(∫ x, F i x ∂(GrassmannianEquidistribution.orbitProbability b : Measure X))
          - ∫ x, F i x ∂(ν : Measure X)| < 1 / (n + 1 : ℝ) := by
    obtain ⟨y, T, hT, hy, htest⟩ := quotientSpecification g p hp hs ψ h ho hn q
      ⟨hsurj, hflow, hrel⟩ (fun i : Fin (n + 1) ↦ F i) (1 / (n + 1 : ℝ)) (by positivity)
    let b : ψ.PeriodicTrajectory := ⟨y, T, hT, hy, by simpa only [not_forall] using hmove y⟩
    refine ⟨b, fun i hi ↦ ?_⟩
    rw [GrassmannianEquidistribution.integral_orbitProbability,
      GrassmannianEquidistribution.integral_map_probability]
    exact htest ⟨i, Nat.lt_succ_of_le hi⟩
  choose b hb using hstage
  have hmarked (n : ℕ) : ∃ a : MarkedOrbit g,
      q a.point = (b n).point ∧ a.period = (b n).period := by
    obtain ⟨z, hz, hperiod⟩ := hlift (b n).point (b n).period (b n).period_pos (b n).apply_period
    refine ⟨⟨z, (b n).period, (b n).period_pos, hperiod, ?_⟩, hz, rfl⟩
    obtain ⟨t, ht⟩ := (b n).exists_apply_ne
    exact ⟨t, fun heq ↦ ht (by rw [← hz, ← hflow, heq])⟩
  choose a haz haT using hmarked
  have hmap (n : ℕ) : (orbitProbability (a n)).map q =
      GrassmannianEquidistribution.orbitProbability (b n) :=
    map_periodic_probability q hflow (a n) (b n) (haz n) (haT n)
  have ht : Tendsto (fun n ↦ (orbitProbability (a n)).map q) atTop (𝓝 ν) := by
    simp_rw [hmap]
    exact tendsto_probability_of_dense_tests F hF _ ν hb
  let : MetricSpace S := TopologicalSpace.metrizableSpaceMetric S
  refine ⟨a, tendsto_of_singleton_fibre (ProbabilityMeasure.continuous_map q.continuous) ?_ ht⟩
  intro μ hμ
  exact probability_eq_of_map_eq_on_singletons q μ (liouville g) hμ hN hnull

section OrientationCover

open GrassmannianEquidistribution.OrientationLift

local notation "Mc" => OrientationCover IB M

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- The two-sheeted orientation cover doubles the Euler characteristic.
The covering formula is applied after lifting the target universe. -/
private theorem noFocal_orientationCover_euler : surfaceEuler B Mc = 2 * surfaceEuler B M := by
  let : CompactSpace Mc := (OrientationCover.isProperMap_proj IB M).compactSpace
  let : FiniteCWType M := FiniteCWType.of_isManifold (I := IB) M
  let : FiniteCWType Mc := FiniteCWType.of_isManifold (I := IB) Mc
  let p : Mc → ULift M := fun x ↦ ⟨projection B M x⟩
  let q := quotient B M
  have hp : IsCoveringMap p := by
    refine Homeomorph.ulift.symm.isCoveringMap.comp q.isCoveringMap ?_
    intro y
    exact Set.Finite.preimage Homeomorph.ulift.symm.injective.injOn (Set.finite_singleton y)
  have hfibre (y : ULift M) : p ⁻¹' {y} = projection B M ⁻¹' {y.down} := by
    ext x
    simp [p, ULift.ext_iff]
  have hfin (y : ULift M) : Finite (p ⁻¹' {y}) := by
    rw [hfibre]
    exact q.finite_fiber y.down
  have hcard (y : ULift M) : Nat.card (p ⁻¹' {y}) = 2 := by
    rw [hfibre, q.natCard_fiber y.down, Nat.card_eq_fintype_card, Fintype.card_units_int]
  change eulerChar Mc = 2 * eulerChar M
  calc
    eulerChar Mc = 2 * eulerChar (ULift M) := eulerChar_eq_mul_of_isCoveringMap hp hfin hcard
    _ = 2 * eulerChar M := by rw [eulerChar_ulift]

/-- Apply the oriented argument upstairs and project each marked orbit
at its original time parameter and positive period. -/
private theorem noFocal_approximation_nonorientable (ho : ¬ Orientable IB M)
    (h : surfaceEuler B M < 0)
    (hn : ∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t + g.scalarCurvature (baseProjection g (Φ t z))/2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    ∃ a : ℕ → MarkedOrbit g,
      Tendsto (fun n ↦ orbitProbability (a n)) atTop (𝓝 (liouville g)) := by
  have : ConnectedSpace Mc := connected ho
  have : CompactSpace Mc := (OrientationCover.isProperMap_proj IB M).compactSpace
  have : SecondCountableTopology Mc := secondCountable B M
  let : MeasurableSpace Mc := borel Mc
  let : BorelSpace Mc := ⟨rfl⟩
  let gu := metric g
  let sphereProj := sphereProjection g
  have hflow (t : ℝ) (z : UnitSphere gu) :
      sphereProj (geodesicFlow gu t z) = Φ t (sphereProj z) := by
    let : RiemannianBundle (fun x : Mc ↦ TangentSpace IB x) := ⟨gu.toRiemannianMetric⟩
    let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    exact GrassmannianEquidistribution.UnitTangent.directionMap_flow (projection_isometry g) t z
  have hcurv (x : Mc) : gu.scalarCurvature x = g.scalarCurvature (projection B M x) :=
    g.scalarCurvature_pullback_of_isInvertible OrientationCover.contMDiff_proj
      (invertible B M) x
  have hχ : surfaceEuler B Mc < 0 := by
    rw [noFocal_orientationCover_euler]
    omega
  have hOrient : Orientable IB Mc := ⟨⟨OrientationCover.canonicalOrientation⟩⟩
  obtain ⟨a, ha⟩ := noFocal_approximation_oriented gu hχ hOrient (by
    intro z j hj hzero hderiv hEq
    apply hn (sphereProj z) j hj hzero hderiv
    intro t
    rw [← hflow]
    have ht := hEq t
    rw [hcurv] at ht
    exact ht)
  let b (n : ℕ) : MarkedOrbit g :=
    { point := sphereProj (a n).point
      period := (a n).period
      period_pos := (a n).period_pos
      apply_period := by rw [← hflow, (a n).apply_period]
      exists_apply_ne := g.exists_flow_ne _ }
  have hmap (n : ℕ) : (orbitProbability (a n)).map sphereProj = orbitProbability (b n) := by
    let : MetricSpace S := TopologicalSpace.metrizableSpaceMetric S
    exact map_periodic_probability sphereProj hflow (a n) (b n) rfl rfl
  have ht := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ha sphereProj.continuous
  have hlimit : (liouville gu).map sphereProj = liouville g := (orientationDoubleCover g).2.2.2.1
  simp_rw [hmap, hlimit] at ht
  exact ⟨b, ht⟩

end OrientationCover

/-- One sequence of marked orbits converges to Liouville before and after symmetrization. -/
theorem noFocalApproximation
    (h : surfaceEuler B M < 0)
    (hn : ∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t + g.scalarCurvature (baseProjection g (Φ t z))/2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t) :
    ∃ a : ℕ → MarkedOrbit g,
      Tendsto (fun n ↦ orbitProbability (a n)) atTop (𝓝 (liouville g)) ∧
        Tendsto (fun n ↦ symmetrizedOrbit (reversal g) (a n)) atTop (𝓝 (liouville g)) := by
  classical
  have horb : ∃ a : ℕ → MarkedOrbit g,
      Tendsto (fun n ↦ orbitProbability (a n)) atTop (𝓝 (liouville g)) := by
    by_cases ho : Orientable IB M
    · exact noFocal_approximation_oriented g h ho hn
    · exact noFocal_approximation_nonorientable g ho h hn
  obtain ⟨a, ha⟩ := horb
  refine ⟨a, ha, ?_⟩
  have hrev := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ ha
    (reversal g).continuous
  have hliouville : (liouville g).map (reversal g) = liouville g := g.liouville_reverse
  rw [hliouville] at hrev
  rw [ProbabilityMeasure.tendsto_iff_forall_integral_tendsto] at ha hrev ⊢
  intro H
  have hm := ((ha H).add (hrev H)).div_const 2
  convert hm using 1
  · funext n
    exact GrassmannianEquidistribution.integral_midpointProbability _ _ H.toContinuousMap
  · congr 1
    ring

end GrassmannianYangyang.Provider
