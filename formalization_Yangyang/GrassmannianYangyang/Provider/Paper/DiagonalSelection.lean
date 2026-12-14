module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.CurrentLength
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.SimultaneousMoments
import GrassmannianYangyang.Frozen.Paper.PenaltyMaximizers
import GrassmannianYangyang.Frozen.Paper.ClassMinimizer
import GrassmannianYangyang.Frozen.Paper.OrbitalCurrent
import GrassmannianYangyang.Frozen.Paper.Crofton
import GrassmannianYangyang.Frozen.Paper.EndpointCurrentRadon
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Conformal
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Topology
import Mathlib.Geometry.Manifold.SmoothApprox
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.ContinuousMap.SecondCountableSpace

/-!
# Provider for `GE-S5-diagonal`: Diagonal selection of metrics and orbits

Proves `GrassmannianYangyang.Provider.diagonalSelection` from `GE-S5-moments`, `GE-S5-penalty`,
`GE-S5-exist`, `GE-S4-orbit`, `GE-S4-crofton`, `GE-S4-radon`, and `GE-S2-liouville`.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti TopologicalSpace
open scoped BoundedContinuousFunction ContDiff ENNReal Manifold NNReal TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private lemma exists_dense_smooth_seq
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] :
    ∃ φ : ℕ → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯,
      (∀ x : M, φ 0 x = 1) ∧
      ∀ (F : M →ᵇ ℝ) (ε : ℝ), 0 < ε →
        ∃ j : ℕ, ∀ x : M, |F x - φ j x| < ε := by
  obtain ⟨u, hu⟩ := TopologicalSpace.exists_dense_seq C(M, ℝ)
  have happrox : ∀ (k q : ℕ), ∃ G : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯,
      ∀ x : M, dist (G x) ((u k) x) < ((q : ℝ) + 1)⁻¹ := fun k q ↦ by
    obtain ⟨G, hG, _⟩ := (u k).continuous.exists_contMDiff_approx 𝓘(ℝ, B) ⊤
      continuous_const (fun _ ↦ by positivity : ∀ _ : M, (0 : ℝ) < ((q : ℝ) + 1)⁻¹)
    exact ⟨G, hG⟩
  choose v hv using happrox
  let oneFun : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯ := ⟨fun _ ↦ 1, contMDiff_const⟩
  let φ : ℕ → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯ := fun n ↦
    match n with
    | 0 => oneFun
    | n + 1 => v (Nat.unpair n).1 (Nat.unpair n).2
  refine ⟨φ, fun _ ↦ rfl, fun F ε hε ↦ ?_⟩
  obtain ⟨q, hq⟩ := exists_nat_one_div_lt (half_pos hε)
  obtain ⟨k, hk⟩ :=
    Metric.mem_closure_range_iff.mp (hu.closure_eq ▸ mem_univ F.toContinuousMap)
      (ε / 2) (half_pos hε)
  refine ⟨Nat.pair k q + 1, fun x ↦ ?_⟩
  have h1 : |F x - (u k) x| < ε / 2 := by
    have hle : dist (F.toContinuousMap x) ((u k) x) ≤ dist F.toContinuousMap (u k) :=
      ContinuousMap.dist_apply_le_dist x
    simpa [Real.dist_eq] using hle.trans_lt hk
  have h2 : |(v k q) x - (u k) x| < ε / 2 := by
    have hlt := hv k q x
    rw [Real.dist_eq] at hlt
    exact hlt.trans (by simpa [one_div] using hq)
  have hφ : φ (Nat.pair k q + 1) = v k q := by simp [φ, Nat.unpair_pair]
  rw [hφ]
  have htri : |F x - (v k q) x| ≤ |F x - (u k) x| + |(v k q) x - (u k) x| := by
    calc |F x - (v k q) x| = |(F x - (u k) x) - ((v k q) x - (u k) x)| := by ring_nf
      _ ≤ |F x - (u k) x| + |(v k q) x - (u k) x| := abs_sub _ _
  linarith

private lemma exists_antitone_open_basis_interior
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    (g : SmoothMetric B M) (hg : g ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) :
    ∃ U : ℕ → Set (SmoothMetric B M),
      Antitone U ∧ (∀ m : ℕ, IsOpen (U m)) ∧ (∀ m : ℕ, g ∈ U m) ∧
      (∀ m : ℕ, U m ⊆ interior {k : SmoothMetric B M | NoConjugatePoints k}) ∧
      ∀ h : ℕ → SmoothMetric B M,
        (∀ m : ℕ, h m ∈ U m) → Tendsto h atTop (𝓝 g) := by
  have := GrassmannianEquidistribution.smoothMetric_completelyMetrizable B M
  obtain ⟨V, hV_basis, hV_anti⟩ := Filter.exists_antitone_basis (𝓝 g)
  let O : Set (SmoothMetric B M) := interior {k : SmoothMetric B M | NoConjugatePoints k}
  let U : ℕ → Set (SmoothMetric B M) := fun m ↦ interior (V m) ∩ O
  refine ⟨U, fun i j hij ↦ inter_subset_inter_left O (interior_mono (hV_anti hij)),
    fun m ↦ isOpen_interior.inter isOpen_interior,
    fun m ↦ ⟨mem_interior_iff_mem_nhds.mpr (hV_basis.mem_of_mem trivial), hg⟩,
    fun _ ↦ inter_subset_right, fun h hh ↦ ?_⟩
  rw [hV_basis.tendsto_right_iff]
  intro m _
  exact eventually_atTop.mpr ⟨m, fun k hk ↦ hV_anti hk (interior_subset (hh k).1)⟩

private lemma sum_smul_contMDiff_apply {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] {m : ℕ}
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    (t : EuclideanSpace ℝ (Fin m)) (x : M) :
    (∑ i : Fin m, t i • f i) x = ∑ i : Fin m, t i * f i x := by
  have haux : ∀ s : Finset (Fin m),
      (∑ i ∈ s, t i • f i) x = ∑ i ∈ s, t i * f i x := fun s ↦ by
    induction s using Finset.induction_on with
    | empty => simp
    | insert a s ha ih => simp [Finset.sum_insert ha, ih]
  exact haux Finset.univ

private lemma continuous_conformal_fin
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) {m : ℕ} [NeZero m]
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) :
    Continuous (fun t : EuclideanSpace ℝ (Fin m) ↦ conformalFamily g f (fun i ↦ t i)) := by
  let P := EuclideanSpace ℝ (Fin m)
  have hsmooth : ContMDiff (𝓘(ℝ, P).prod 𝓘(ℝ, B)) 𝓘(ℝ) ∞
      (fun p : P × M ↦ (∑ i : Fin m, p.1 i • f i) p.2) := by
    have hEq : (fun p : P × M ↦ (∑ i : Fin m, p.1 i • f i) p.2) =
        fun p : P × M ↦ ∑ i : Fin m, p.1 i * f i p.2 :=
      funext fun p ↦ sum_smul_contMDiff_apply f p.1 p.2
    rw [hEq]
    have haux : ∀ s : Finset (Fin m),
        ContMDiff (𝓘(ℝ, P).prod 𝓘(ℝ, B)) 𝓘(ℝ) ∞
          (fun p : P × M ↦ ∑ i ∈ s, p.1 i * f i p.2) := by
      intro s
      induction s using Finset.induction_on with
      | empty => simpa using contMDiff_const
      | insert a s ha ih =>
        simp only [Finset.sum_insert ha]
        have h1 : ContMDiff (𝓘(ℝ, P).prod 𝓘(ℝ, B)) 𝓘(ℝ) ∞
            (fun p : P × M ↦ p.1 a) := by
          let L : P →L[ℝ] ℝ := EuclideanSpace.proj a
          exact L.contDiff.contMDiff.comp contMDiff_fst
        have h2 : ContMDiff (𝓘(ℝ, P).prod 𝓘(ℝ, B)) 𝓘(ℝ) ∞
            (fun p : P × M ↦ f a p.2) :=
          (f a).contMDiff.comp contMDiff_snd
        exact (h1.mul h2).add ih
    exact haux Finset.univ
  exact g.continuous_conformal (f := fun t : P ↦ ∑ i : Fin m, t i • f i) hsmooth

private lemma unnormalizedLiouville_invariance_diag
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) :
    ((unnormalizedLiouville g : Measure (UnitSphere g)).map (reversal g) =
      (unnormalizedLiouville g : Measure (UnitSphere g))) ∧
    ∀ t : ℝ, (unnormalizedLiouville g : Measure (UnitSphere g)).map (geodesicFlow g t) =
      (unnormalizedLiouville g : Measure (UnitSphere g)) := by
  have hAdm := GrassmannianYangyang.liouvilleMemAdmissible g
  refine ⟨?_, fun t ↦ ?_⟩
  · change (((area g).mass : ℝ≥0∞) •
      (liouville g : Measure (UnitSphere g))).map (reversal g) = _
    rw [Measure.map_smul, ← ProbabilityMeasure.toMeasure_map, hAdm.reversalInvariant]
    · rfl
    · exact (reversal g).continuous.aemeasurable
  · change (((area g).mass : ℝ≥0∞) •
      (liouville g : Measure (UnitSphere g))).map (geodesicFlow g t) = _
    rw [Measure.map_smul, ← ProbabilityMeasure.toMeasure_map, hAdm.flowInvariant t]
    · rfl
    · exact ((geodesicFlow g).toHomeomorph t).continuous.aemeasurable

private abbrev diagDisk : Set ℂ := Metric.ball 0 1
private abbrev diagClosedDisk : Set ℂ := Metric.closedBall 0 1
private abbrev diagCircle : Set ℂ := Metric.sphere 0 1
private abbrev diagE : Type :=
  {q : ℂ × ℂ // ∃ u w : ℂ, ‖u‖ = 1 ∧ ‖w‖ = 1 ∧ u ≠ w ∧ (u + w, u * w) = q}

private lemma endpointCurrent_smul
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (h : SmoothMetric B M) (p : C(diagDisk, M)) (hp : IsCoveringMap p)
    {ν : FiniteMeasure (UnitSphere h)} {α : Measure diagE} {w : ℝ}
    (hEnd : (endpointCurrent h p hp).2.2 ν α) :
    (endpointCurrent h p hp).2.2 (Real.toNNReal w • ν) (ENNReal.ofReal w • α) := by
  rcases hEnd with ⟨hnc, hrev, hflow, τ, ends, ⟨hsf, initial, hinit_m, hae, hl1, hl2⟩,
    hends_m, hae_ends, hmap⟩
  have : SigmaFinite τ := hsf
  have : SigmaFinite (ENNReal.ofReal w • τ) := by
    change SigmaFinite ((Real.toNNReal w : ℝ≥0) • τ)
    infer_instance
  have hsmul_coe : ((Real.toNNReal w • ν : FiniteMeasure (UnitSphere h)) :
      Measure (UnitSphere h)) = ENNReal.ofReal w • (ν : Measure (UnitSphere h)) := rfl
  let _ : MeasurableSpace C(ℝ, Metric.ball (0 : ℂ) 1) := borel C(ℝ, Metric.ball (0 : ℂ) 1)
  have _ : BorelSpace C(ℝ, Metric.ball (0 : ℂ) 1) := ⟨rfl⟩
  have hmap_m : Measurable (fun z : C(ℝ, Metric.ball (0 : ℂ) 1) × ℝ ↦
      (z.1 z.2, geodesicFlow h z.2 (initial z.1))) :=
    continuous_eval.measurable.prodMk
      (((geodesicFlow h).continuous continuous_fst continuous_snd).measurable.comp
        (measurable_snd.prodMk (hinit_m.comp measurable_fst)))
  refine ⟨hnc, ?_, fun t ↦ ?_, ENNReal.ofReal w • τ, ends,
    ⟨inferInstance, initial, hinit_m, Measure.ae_smul_measure hae (ENNReal.ofReal w), ?_, ?_⟩,
    hends_m, Measure.ae_smul_measure hae_ends (ENNReal.ofReal w), ?_⟩
  · rw [hsmul_coe, Measure.map_smul, hrev]
    exact (reversal h).continuous.aemeasurable
  · rw [hsmul_coe, Measure.map_smul, hflow t]
    exact ((geodesicFlow h).toHomeomorph t).continuous.aemeasurable
  · rw [Measure.prod_smul_left, Measure.map_smul]
    · exact Measure.ae_smul_measure hl1 (ENNReal.ofReal w)
    · exact hmap_m.aemeasurable
  · intro W hW hInj
    rw [Measure.prod_smul_left, Measure.map_smul, Measure.restrict_smul, Measure.map_smul,
      hl2 W hW hInj, hsmul_coe, Measure.restrict_smul]
    · exact measurable_snd.aemeasurable
    · exact hmap_m.aemeasurable
  · rw [Measure.map_smul, hmap]
    exact hends_m.aemeasurable

private lemma finiteMeasure_tendsto_of_dense_smooth
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [MeasurableSpace M] [BorelSpace M]
    (μ : ℕ → FiniteMeasure M) (L : FiniteMeasure M)
    (φ : ℕ → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (hφ0 : ∀ x : M, φ 0 x = 1)
    (hdense : ∀ (F : M →ᵇ ℝ) (ε : ℝ), 0 < ε →
      ∃ j : ℕ, ∀ x : M, |F x - φ j x| < ε)
    (hlim : ∀ j : ℕ, Tendsto (fun m ↦ ∫ x, φ j x ∂(μ m : Measure M)) atTop
      (𝓝 (∫ x, φ j x ∂(L : Measure M)))) :
    Tendsto μ atTop (𝓝 L) := by
  have hmass_eq : ∀ ν : FiniteMeasure M,
      ∫ x, φ 0 x ∂(ν : Measure M) = (ν.mass : ℝ) := fun ν ↦ by
    simp only [hφ0, integral_const, smul_eq_mul, mul_one, Measure.real]
    rw [← FiniteMeasure.ennreal_mass]; rfl
  have hmass_lim : Tendsto (fun m ↦ ((μ m).mass : ℝ)) atTop (𝓝 (L.mass : ℝ)) := by
    simpa only [hmass_eq] using hlim 0
  obtain ⟨M₀, hM₀⟩ := hmass_lim.isBoundedUnder_le
  have hM₀' : ∃ B₀ : ℝ, 0 ≤ B₀ ∧ ∀ m : ℕ, ((μ m).mass : ℝ) ≤ B₀ := by
    rw [Filter.eventually_map, Filter.eventually_atTop] at hM₀
    obtain ⟨N, hN⟩ := hM₀
    let S : Finset ℕ := Finset.range (N + 1)
    let B₀ : ℝ := max (max M₀ 0) (S.sup' ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ N)⟩
      fun m ↦ ((μ m).mass : ℝ))
    refine ⟨B₀, (le_max_right M₀ 0).trans (le_max_left _ _), fun m ↦ ?_⟩
    by_cases hm : m < N + 1
    · exact (Finset.le_sup' (f := fun k ↦ ((μ k).mass : ℝ)) (Finset.mem_range.mpr hm)).trans
        (le_max_right _ _)
    · exact (hN m (by omega)).trans ((le_max_left M₀ 0).trans (le_max_left _ _))
  obtain ⟨B₀, hB₀, hmass_le⟩ := hM₀'
  rw [FiniteMeasure.tendsto_iff_forall_integral_tendsto]
  intro F
  rw [Metric.tendsto_nhds]
  intro ε hε
  let D₀ : ℝ := B₀ + (L.mass : ℝ) + 1
  have hD₀ : 0 < D₀ := by have : (0 : ℝ) ≤ L.mass := NNReal.coe_nonneg _; linarith
  obtain ⟨j, hj⟩ := hdense F (ε / (3 * D₀)) (by positivity)
  have herr : ∀ (ν : FiniteMeasure M),
      |∫ x, F x ∂(ν : Measure M) - ∫ x, φ j x ∂(ν : Measure M)| ≤
        (ν.mass : ℝ) * (ε / (3 * D₀)) := fun ν ↦ by
    have hF_int : Integrable (fun x ↦ F x) (ν : Measure M) :=
      F.continuous.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)
    have hφ_int : Integrable (fun x ↦ φ j x) (ν : Measure M) :=
      (φ j).property.continuous.integrable_of_hasCompactSupport
        (HasCompactSupport.of_compactSpace _)
    rw [← integral_sub hF_int hφ_int]
    have hle := norm_integral_le_of_norm_le_const (μ := (ν : Measure M))
      (f := fun x ↦ F x - φ j x) (Eventually.of_forall fun x ↦ by
        rw [Real.norm_eq_abs]; exact (hj x).le)
    have hmass : ((ν : Measure M) univ).toReal = (ν.mass : ℝ) := by
      rw [← FiniteMeasure.ennreal_mass]; rfl
    rw [Real.norm_eq_abs, Measure.real, hmass, mul_comm] at hle
    exact hle
  filter_upwards [Metric.tendsto_nhds.mp (hlim j) (ε / 3) (by positivity)] with m hm
  rw [Real.dist_eq] at hm ⊢
  have h1 : |∫ x, F x ∂(μ m : Measure M) - ∫ x, φ j x ∂(μ m : Measure M)| ≤
      B₀ * (ε / (3 * D₀)) := (herr (μ m)).trans
    (mul_le_mul_of_nonneg_right (hmass_le m) (by positivity))
  have h2 : |∫ x, F x ∂(L : Measure M) - ∫ x, φ j x ∂(L : Measure M)| ≤
      (L.mass : ℝ) * (ε / (3 * D₀)) := herr L
  have h3 : (B₀ + (L.mass : ℝ)) * (ε / (3 * D₀)) < ε / 3 := by
    have hlt : B₀ + (L.mass : ℝ) < D₀ := by dsimp [D₀]; linarith
    calc (B₀ + (L.mass : ℝ)) * (ε / (3 * D₀))
        < D₀ * (ε / (3 * D₀)) := mul_lt_mul_of_pos_right hlt (by positivity)
      _ = ε / 3 := by field_simp [hD₀.ne']
  have htri : |∫ x, F x ∂(μ m : Measure M) - ∫ x, F x ∂(L : Measure M)| ≤
      |∫ x, F x ∂(μ m : Measure M) - ∫ x, φ j x ∂(μ m : Measure M)| +
      |∫ x, φ j x ∂(μ m : Measure M) - ∫ x, φ j x ∂(L : Measure M)| +
      |∫ x, F x ∂(L : Measure M) - ∫ x, φ j x ∂(L : Measure M)| := by
    have hA := abs_sub_le (∫ x, F x ∂(μ m : Measure M)) (∫ x, φ j x ∂(μ m : Measure M))
      (∫ x, F x ∂(L : Measure M))
    have hB := abs_sub_le (∫ x, φ j x ∂(μ m : Measure M)) (∫ x, φ j x ∂(L : Measure M))
      (∫ x, F x ∂(L : Measure M))
    rw [abs_sub_comm (∫ x, φ j x ∂(L : Measure M)) (∫ x, F x ∂(L : Measure M))] at hB
    linarith
  linarith

private lemma integral_weighted_base_eq
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
    (h : SmoothMetric B M) (a : MarkedOrbit h) {w : ℝ} (hw : 0 < w)
    (F : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) :
    ∫ x : M, F x ∂(((Real.toNNReal (w * a.period) •
        (symmetrizedOrbit (reversal h) a).toFiniteMeasure).map (baseProjection h) :
        FiniteMeasure M) : Measure M) =
      w * ∫ u in (0 : ℝ)..a.period, F (baseProjection h (geodesicFlow h u a.point)) := by
  have h1 := GrassmannianEquidistribution.period_mul_integral_projection
    (R := reversal h) (γ := a) (baseProjection h) h.base_reverse ⟨F, F.property.continuous⟩
  have hmap : (((Real.toNNReal (w * a.period) •
      (symmetrizedOrbit (reversal h) a).toFiniteMeasure).map (baseProjection h) :
      FiniteMeasure M) : Measure M) =
      ENNReal.ofReal (w * a.period) •
        (((symmetrizedOrbit (reversal h) a).map (baseProjection h) : ProbabilityMeasure M) :
          Measure M) := by
    rw [FiniteMeasure.toMeasure_map]
    change (ENNReal.ofReal (w * a.period) •
        (symmetrizedOrbit (reversal h) a : Measure (UnitSphere h))).map (baseProjection h) = _
    rw [Measure.map_smul, ProbabilityMeasure.toMeasure_map]
    exact (baseProjection h).continuous.aemeasurable
  dsimp only [ContinuousMap.coe_mk] at h1
  rw [hmap, integral_smul_measure, ENNReal.toReal_ofReal (mul_pos hw a.period_pos).le,
    smul_eq_mul, mul_assoc, h1]

private lemma exists_conformal_ball_in_open
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g : SmoothMetric B M) {m : ℕ} [NeZero m]
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    (U : Set (SmoothMetric B M)) (hUo : IsOpen U) (hgU : g ∈ U) :
    ∃ R : ℝ, 0 < R ∧ ∀ t ∈ Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R,
      conformalFamily g f (fun i ↦ t i) ∈ U := by
  have hcont := continuous_conformal_fin g f
  have h0U : conformalFamily g f (fun i ↦ (0 : EuclideanSpace ℝ (Fin m)) i) ∈ U := by
    simpa [conformalFamily] using hgU
  obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.mp (hUo.preimage hcont) 0 h0U
  refine ⟨r / 2, half_pos hr, fun t ht ↦ hrU ?_⟩
  rw [Metric.mem_ball]; rw [Metric.mem_closedBall] at ht; linarith

private lemma diagonalSelection_stage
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
    ∀ (e : UniversalCover o ≃ₜ diagDisk) (p : C(diagDisk, M)) (hp : IsCoveringMap p),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ x y : UniversalCover o, let z : ℂ := (e x).val; let w : ℂ := (e y).val
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal
          (2 * Real.arsinh (‖z - w‖ / Real.sqrt ((1 - ‖z‖ ^ 2) * (1 - ‖w‖ ^ 2))))) →
      ∀ (deck : FundamentalGroup M o →* (diagClosedDisk ≃ₜ diagClosedDisk))
        (boundary : FundamentalGroup M o →* (diagCircle ≃ₜ diagCircle))
        (action : FundamentalGroup M o →* (diagE ≃ₜ diagE)),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        (∀ (δ : FundamentalGroup M o) (z : diagCircle),
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val =
            (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (u w : diagCircle) (q : diagE),
          q.val = (u.val + w.val, u.val * w.val) →
            (action δ q).val = ((boundary δ u).val + (boundary δ w).val,
              (boundary δ u).val * (boundary δ w).val)) →
        letI : TopologicalSpace (Measure diagE) := (geodesicCurrents action).2
        ∀ (D : {S : Set (diagE × diagE) //
            MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
            ∀ q ∈ (currentIntersection action).1, ∃! z, z ∈ S ∧
              ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (Cg : (geodesicCurrents action).1) (_hCg : liouvilleCurrent g p hp Cg.val)
          (w : ℕ → ℝ) (δ : ℕ → FundamentalGroup M o)
          (c : ℕ → (geodesicCurrents action).1),
          (∀ n : ℕ, (0 : ℝ) < w n) →
          (∀ n : ℕ, δ n ≠ 1 ∧ (closedCurveCurrent g o boundary).1 (δ n) (c n).val) →
          Tendsto (fun n : ℕ ↦ ENNReal.ofReal (w n) • (c n).val) atTop (𝓝 Cg.val) →
          (∀ (h : SmoothMetric B M), NoConjugatePoints h →
            ∀ (Ch : (geodesicCurrents action).1) (hCh : liouvilleCurrent h p hp Ch.val),
              Tendsto (fun n : ℕ ↦ w n * currentLength h p hp action D (c n) Ch hCh) atTop
                (𝓝 (currentLength h p hp action D Cg Ch hCh))) →
          ∀ (m : ℕ) (U : Set (SmoothMetric B M)), IsOpen U → g ∈ U →
            U ⊆ interior {k : SmoothMetric B M | NoConjugatePoints k} →
            ∀ (φ : ℕ → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯),
              (∀ x : M, φ 0 x = 1) →
              ∃ (h : ℕ → SmoothMetric B M) (a : ∀ n : ℕ, MarkedOrbit (h n)) (N : ℕ),
                (∀ n : ℕ, h n ∈ U) ∧ (∀ n : ℕ, Represents (h n) (δ n) (a n)) ∧
                ∀ n ≥ N, ∀ j : Fin (m + 1),
                  |w n * (∫ u in (0 : ℝ)..(a n).period,
                    φ j.val (baseProjection (h n) (geodesicFlow (h n) u (a n).point))) -
                    ∫ x : M, φ j.val x ∂(area g : Measure M)| < ((m : ℝ) + 1)⁻¹ := by
  intro e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg
    w δ c hw hδ hVag hLim m U hUo hgU hUO φ hφ0
  classical
  let f : Fin (m + 1) → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯ := fun j ↦ φ j.val
  obtain ⟨R, hR, hBallU⟩ := exists_conformal_ball_in_open g f U hUo hgU
  let K : Set (EuclideanSpace ℝ (Fin (m + 1))) := Metric.closedBall 0 R
  let gm := fun t : EuclideanSpace ℝ (Fin (m + 1)) ↦ conformalFamily g f (fun i ↦ t i)
  let GC := (geodesicCurrents action).1
  have hBall : ∀ t ∈ K, gm t ∈ interior {k | NoConjugatePoints k} :=
    fun t ht ↦ hUO (hBallU t ht)
  have hEx : ∀ t ∈ K, ∃ Ct : GC, liouvilleCurrent (gm t) p hp Ct.val := fun t ht ↦ by
    have hI := unnormalizedLiouville_invariance_diag (gm t)
    obtain ⟨⟨α, hα⟩, hrad⟩ := (GrassmannianYangyang.endpointCurrentRadon _ hAux
      (interior_subset (hBall t ht)) o e p hp hpe hdist deck boundary action
      hdeckE hdeckB hact).2 (unnormalizedLiouville _) hI.1 hI.2
    exact ⟨⟨α, hrad α hα⟩, hα⟩
  let F : ℕ → EuclideanSpace ℝ (Fin (m + 1)) → ℝ := fun n t ↦
    if ht : t ∈ K then w n * currentLength (gm t) p hp action D (c n)
      (hEx t ht).choose (hEx t ht).choose_spec else 0
  have hF : ∀ t ∈ K, ∀ (Ct : GC) (hCt : liouvilleCurrent (gm t) p hp Ct.val) (n : ℕ),
      F n t = w n * currentLength (gm t) p hp action D (c n) Ct hCt := fun t ht Ct hCt n ↦ by
    obtain ⟨γ, hγ, _⟩ := GrassmannianYangyang.classMinimizer (gm t) (δ n) (hδ n).1
    have hcr := fun (C' : GC) (hC' : liouvilleCurrent (gm t) p hp C'.val) ↦
      (GrassmannianYangyang.crofton (gm t) hAux (interior_subset (hBall t ht)) o e p hp hpe
        hdist deck boundary action hdeckE hdeckB hact D C' hC').2.2 γ (c n)
        ⟨δ n, Or.inl hγ, (hδ n).2⟩
    simp only [F, ht, ↓reduceDIte]; rw [(hcr _ _).2, (hcr Ct hCt).2]
  choose t ht using (GrassmannianYangyang.penaltyMaximizers g hAux o hg f ⟨0, hφ0⟩ R hR hBall
    e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg w δ c hw hδ hVag hLim
    F hEx hF).1
  choose a ha using fun n ↦
    (GrassmannianYangyang.classMinimizer (gm (t n)) (δ n) (hδ n).1).imp fun _ hγ ↦ Or.inl hγ.1
  have hMom := (GrassmannianYangyang.simultaneousMoments g hAux o hg f ⟨0, hφ0⟩ R hR hBall e p
    hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg w δ c hw hδ hVag hLim F hEx
    hF t ht a ha).2
  choose Nj hNj using fun j : Fin (m + 1) ↦
    (Metric.tendsto_atTop.mp (hMom j) ((m : ℝ) + 1)⁻¹ (by positivity)).imp fun N hN n hn ↦ by
      simpa [Real.dist_eq] using hN n hn
  refine ⟨fun n ↦ gm (t n), a, Finset.univ.sup Nj, fun n ↦ hBallU (t n) (ht n).1, ha,
    fun n hn j ↦ hNj j n ((Finset.le_sup (Finset.mem_univ j)).trans hn)⟩

private def diagIndex (Nm : ℕ → ℕ) : ℕ → ℕ
  | 0 => Nm 0
  | m + 1 => max (diagIndex Nm m + 1) (Nm (m + 1))

private lemma diagIndex_strictMono (Nm : ℕ → ℕ) : StrictMono (diagIndex Nm) :=
  strictMono_nat_of_lt_succ fun m ↦ by simp only [diagIndex]; omega

private lemma diagIndex_ge (Nm : ℕ → ℕ) (m : ℕ) : Nm m ≤ diagIndex Nm m := by
  cases m with
  | zero => exact le_rfl
  | succ m => exact le_max_right _ _

/-- Provider proof for `GE-S5-diagonal` (`GrassmannianYangyang.diagonalSelection`). -/
theorem diagonalSelection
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
      (∀ x y : UniversalCover o, let z : ℂ := (e x).val; let w : ℂ := (e y).val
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
            (action δ q).val = ((boundary δ u).val + (boundary δ w).val,
              (boundary δ u).val * (boundary δ w).val)) →
        letI : TopologicalSpace (Measure E) := (geodesicCurrents action).2
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (Cg : (geodesicCurrents action).1) (_hCg : liouvilleCurrent g p hp Cg.val)
          (w : ℕ → ℝ) (δ : ℕ → FundamentalGroup M o)
          (c : ℕ → (geodesicCurrents action).1),
          (∀ n : ℕ, (0 : ℝ) < w n) →
          (∀ n : ℕ, δ n ≠ 1 ∧ (closedCurveCurrent g o boundary).1 (δ n) (c n).val) →
          Tendsto (fun n : ℕ ↦ ENNReal.ofReal (w n) • (c n).val) atTop (𝓝 Cg.val) →
          (∀ (h : SmoothMetric B M), NoConjugatePoints h →
            ∀ (Ch : (geodesicCurrents action).1) (hCh : liouvilleCurrent h p hp Ch.val),
              Tendsto (fun n : ℕ ↦ w n * currentLength h p hp action D (c n) Ch hCh) atTop
                (𝓝 (currentLength h p hp action D Cg Ch hCh))) →
          ∃ (i : ℕ → ℕ) (h : ℕ → SmoothMetric B M) (a : ∀ m : ℕ, MarkedOrbit (h m)),
            StrictMono i ∧
            (∀ m : ℕ, h m ∈ interior {k : SmoothMetric B M | NoConjugatePoints k}) ∧
            Tendsto h atTop (𝓝 g) ∧
            let ν : ∀ m : ℕ, FiniteMeasure (UnitSphere (h m)) := fun m ↦
              Real.toNNReal (w (i m) * (a m).period) •
                (symmetrizedOrbit (reversal (h m)) (a m)).toFiniteMeasure
            (∀ m : ℕ, (endpointCurrent (h m) p hp).2.2 (ν m)
              (ENNReal.ofReal (w (i m)) • (c (i m)).val)) ∧
            Tendsto (fun m : ℕ ↦ (ν m).map (baseProjection (h m))) atTop (𝓝 (area g)) ∧
            Tendsto (fun m : ℕ ↦ ENNReal.ofReal (w (i m)) • (c (i m)).val) atTop
              (𝓝 Cg.val) := by
  intro _ _ _ _ e p hp hpe hdist deck boundary action hdeckE hdeckB hact D Cg hCg
    w δ c hw hδ hVag hLim
  obtain ⟨φ, hφ0, hφ_dense⟩ := exists_dense_smooth_seq (B := B) (M := M)
  obtain ⟨U, _, hUo, hgU, hUO, hU_lim⟩ := exists_antitone_open_basis_interior g hg
  have hst : ∀ m : ℕ,
      ∃ (hm : ℕ → SmoothMetric B M) (am : ∀ n : ℕ, MarkedOrbit (hm n)) (Nm : ℕ),
      (∀ n, hm n ∈ U m) ∧ (∀ n, Represents (hm n) (δ n) (am n)) ∧
      ∀ n ≥ Nm, ∀ j : Fin (m + 1),
        |w n * (∫ u in (0 : ℝ)..(am n).period,
          φ j.val (baseProjection (hm n) (geodesicFlow (hm n) u (am n).point))) -
          ∫ x : M, φ j.val x ∂(area g : Measure M)| < ((m : ℝ) + 1)⁻¹ := fun m ↦
    diagonalSelection_stage g hAux o hg e p hp hpe hdist deck boundary action hdeckE hdeckB hact
      D Cg hCg w δ c hw hδ hVag hLim m (U m) (hUo m) (hgU m) (hUO m) φ hφ0
  choose hm am Nm hhmU ham_rep hhm_mom using hst
  let i : ℕ → ℕ := diagIndex Nm
  refine ⟨i, fun m ↦ hm m (i m), fun m ↦ am m (i m), diagIndex_strictMono Nm,
    fun m ↦ hUO m (hhmU m (i m)), hU_lim _ fun m ↦ hhmU m (i m), fun m ↦ ?_, ?_,
    hVag.comp (diagIndex_strictMono Nm).tendsto_atTop⟩
  · have horb := GrassmannianYangyang.orbitalCurrent (hm m (i m)) hAux
      (interior_subset (hUO m (hhmU m (i m)))) o e p hp hpe hdist deck boundary hdeckE hdeckB
      (am m (i m)) (c (i m)).val ⟨δ (i m), ham_rep m (i m), (hδ (i m)).2⟩
    have hsm := endpointCurrent_smul (hm m (i m)) p hp horb (w := w (i m))
    rwa [smul_smul, ← Real.toNNReal_mul (hw (i m)).le] at hsm
  · refine finiteMeasure_tendsto_of_dense_smooth _ (area g) φ hφ0 hφ_dense fun j ↦ ?_
    rw [Metric.tendsto_nhds]; intro ε hε
    obtain ⟨M₁, hM₁⟩ := exists_nat_one_div_lt hε
    refine eventually_atTop.mpr ⟨max j M₁, fun m hm_ge ↦ ?_⟩
    rw [Real.dist_eq, integral_weighted_base_eq _ _ (hw (i m))]
    refine (hhm_mom m (i m) (diagIndex_ge Nm m) ⟨j, by omega⟩).trans ?_
    have hle : ((m : ℝ) + 1)⁻¹ ≤ ((M₁ : ℝ) + 1)⁻¹ :=
      inv_anti₀ (by positivity)
        (by exact_mod_cast Nat.succ_le_succ (le_trans (le_max_right j M₁) hm_ge))
    exact hle.trans_lt (by simpa [one_div] using hM₁)

end GrassmannianYangyang.Provider
