module

public import GrassmannianYangyang.Provider.Paper.OrientationCoverAxisCounting.DiskAlgebra
public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.DiskGeometry
public import GrassmannianYangyang.Frozen.Paper.UniformHyperbolicTracking
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import TauCeti.Geometry.Manifold.Riemannian.Covering.Deck
import TauCeti.Geometry.Manifold.Riemannian.Isometry.Distance

/-!
# Periodic geodesic lifts and deck-action helpers for `GE-S4-orbit`

Provides boundary convergence at bounded hyperbolic distance, the free properly discontinuous deck
action on the open disk (with countability of `FundamentalGroup M o`), and the global continuous
lift `c₀ : C(ℝ, Disk)` of a marked closed geodesic from its monodromy witness.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.OrbitalCurrent

universe u v

open GrassmannianYangyang.Provider.OrientationCoverAxisCounting

/-- The unit circle `Metric.sphere (0 : ℂ) 1` as a subset of `ℂ`, disambiguated from
`_root_.Circle`. -/
abbrev UnitCircle : Set ℂ := Metric.sphere 0 1

/-- Points at uniformly bounded hyperbolic distance from a sequence converging to the boundary
circle converge to the same boundary point. -/
lemma tendsto_of_diskDist_bounded {ι : Type*} {l : Filter ι} {z w : ι → Disk} {u : UnitCircle}
    {C : ℝ} (hdist : ∀ i, diskDist (z i) (w i) ≤ C)
    (hw : Tendsto (fun i ↦ (w i).val) l (𝓝 u.val)) :
    Tendsto (fun i ↦ (z i).val) l (𝓝 u.val) := by
  have hnorm : ∀ i, ‖(z i).val - (w i).val‖ ≤
      Real.sinh (max C 0 / 2) * Real.sqrt (1 - ‖(w i).val‖ ^ 2) := by
    intro i
    have hz : 0 < 1 - ‖(z i).val‖ ^ 2 := by
      have := norm_lt_one_of_mem_disk (z i); nlinarith [norm_nonneg (z i).val]
    have hw0 : 0 < 1 - ‖(w i).val‖ ^ 2 := by
      have := norm_lt_one_of_mem_disk (w i); nlinarith [norm_nonneg (w i).val]
    have hprod_pos : 0 < Real.sqrt ((1 - ‖(z i).val‖ ^ 2) * (1 - ‖(w i).val‖ ^ 2)) :=
      Real.sqrt_pos.mpr (mul_pos hz hw0)
    have hars : Real.arsinh (‖(z i).val - (w i).val‖ /
        Real.sqrt ((1 - ‖(z i).val‖ ^ 2) * (1 - ‖(w i).val‖ ^ 2))) ≤ max C 0 / 2 := by
      have h1 := hdist i
      unfold diskDist at h1
      linarith [le_max_left C 0]
    have hsinh := Real.sinh_le_sinh.mpr hars
    rw [Real.sinh_arsinh, div_le_iff₀ hprod_pos] at hsinh
    have hsq : Real.sqrt ((1 - ‖(z i).val‖ ^ 2) * (1 - ‖(w i).val‖ ^ 2)) ≤
        Real.sqrt (1 - ‖(w i).val‖ ^ 2) :=
      Real.sqrt_le_sqrt (mul_le_of_le_one_left hw0.le (by nlinarith [norm_nonneg (z i).val]))
    exact hsinh.trans (mul_le_mul_of_nonneg_left hsq
      (Real.sinh_nonneg_iff.mpr (by linarith [le_max_right C 0])))
  have hrad : Tendsto (fun i ↦ Real.sinh (max C 0 / 2) * Real.sqrt (1 - ‖(w i).val‖ ^ 2)) l
      (𝓝 0) := by
    have h0 : Tendsto (fun i ↦ 1 - ‖(w i).val‖ ^ 2) l (𝓝 0) := by
      have hn := (hw.norm.pow 2)
      rw [norm_eq_one_of_mem_circle u, one_pow] at hn
      simpa using (tendsto_const_nhds (x := (1 : ℝ))).sub hn
    have h1 := (Real.continuous_sqrt.tendsto 0).comp h0
    simpa [Real.sqrt_zero] using h1.const_mul (Real.sinh (max C 0 / 2))
  have hdiff : Tendsto (fun i ↦ (z i).val - (w i).val) l (𝓝 0) :=
    squeeze_zero_norm hnorm hrad
  simpa using hdiff.add hw

/-- A group acting properly discontinuously on the open unit disk is countable. -/
lemma countable_of_proper_disk_action {Γ : Type*} [Group Γ] (act : Γ →* Equiv.Perm Disk)
    (hproper : ∀ K : Set Disk, IsCompact K → {δ : Γ | ∃ z ∈ K, act δ z ∈ K}.Finite) :
    Countable Γ := by
  let z₀ : Disk := ⟨0, by simp⟩
  let K : ℕ → Set Disk := fun k ↦ {z : Disk | ‖z.val‖ ≤ 1 - 1 / ((k : ℝ) + 2)}
  have hK_comp : ∀ k : ℕ, IsCompact (K k) := fun k ↦ by
    have hsub : Metric.closedBall (0 : ℂ) (1 - 1 / ((k : ℝ) + 2)) ⊆ Disk := by
      intro w hw
      have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 2) := by positivity
      simp only [Metric.mem_closedBall, dist_zero_right] at hw
      simp only [Disk, Metric.mem_ball, dist_zero_right]; linarith
    have heq : K k = Subtype.val ⁻¹' Metric.closedBall (0 : ℂ) (1 - 1 / ((k : ℝ) + 2)) := by
      ext z; simp [K, Metric.mem_closedBall, dist_zero_right]
    rw [heq]
    exact (Topology.IsInducing.subtypeVal.isCompact_preimage_iff
      (by rw [Subtype.range_coe]; exact hsub)).mpr (isCompact_closedBall _ _)
  have huniv : (univ : Set Γ) = ⋃ k : ℕ, {δ : Γ | ∃ z ∈ K k, act δ z ∈ K k} := by
    ext δ; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt (sub_pos.mpr (norm_lt_one_of_mem_disk (act δ z₀)))
    refine ⟨k, z₀, ?_, ?_⟩
    · have hk1 : (1 : ℝ) / ((k : ℝ) + 2) ≤ 1 := by
        rw [div_le_one (by positivity)]; linarith
      simpa [K, z₀] using sub_nonneg.mpr hk1
    · change ‖(act δ z₀).val‖ ≤ 1 - 1 / ((k : ℝ) + 2)
      have h2 : (1 : ℝ) / ((k : ℝ) + 2) ≤ 1 / ((k : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) (by linarith)
      linarith
  have hcu : (univ : Set Γ).Countable := by
    rw [huniv]
    exact Set.countable_iUnion fun k ↦ (hproper (K k) (hK_comp k)).countable
  exact Set.countable_univ_iff.mp hcu

/-- Induce the free, properly discontinuous hyperbolic-isometry deck action on the open disk,
together with countability of the fundamental group. -/
lemma deck_action_props
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (h : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    ∀ (e : UniversalCover o ≃ₜ Disk),
      (∀ x y : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (diskDist (e x) (e y))) →
      ∀ deck : FundamentalGroup M o →* (ClosedDisk ≃ₜ ClosedDisk),
        (∀ (δ : FundamentalGroup M o) (x : UniversalCover o),
          (deck δ ⟨(e x).val, Metric.ball_subset_closedBall (e x).property⟩).val =
            (e (δ • x)).val) →
        ∃ act : FundamentalGroup M o →* Equiv.Perm Disk,
          (∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = e (δ • e.symm z)) ∧
          (∀ (δ : FundamentalGroup M o) (z : Disk),
            (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val) ∧
          (∀ (δ : FundamentalGroup M o) (z w : Disk),
            diskDist (act δ z) (act δ w) = diskDist z w) ∧
          (∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = z → δ = 1) ∧
          (∀ K : Set Disk, IsCompact K →
            {δ : FundamentalGroup M o | ∃ z ∈ K, act δ z ∈ K}.Finite) ∧
          Countable (FundamentalGroup M o) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  let _ : RiemannianBundle (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y) := ⟨h.toRiemannianMetric⟩
  let _ : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.universalCover o).toRiemannianMetric⟩
  intro e he deck hdeck_int
  obtain ⟨⟨μ, hμ_top, hμ_proper, hμ_dist⟩, _⟩ := GrassmannianYangyang.diskGeometry
  let act : FundamentalGroup M o →* Equiv.Perm Disk :=
    { toFun := fun δ ↦ (e.symm.toEquiv.trans (Homeomorph.smul δ).toEquiv).trans e.toEquiv
      map_one' := by ext z; simp
      map_mul' := fun δ₁ δ₂ ↦ by
        apply Equiv.ext; intro z
        change e ((δ₁ * δ₂) • e.symm z) = e (δ₁ • e.symm (e (δ₂ • e.symm z)))
        rw [Homeomorph.symm_apply_apply, mul_smul] }
  have hact_eq : ∀ δ z, act δ z = e (δ • e.symm z) := fun _ _ ↦ rfl
  have hact_deck : ∀ δ z,
      (deck δ ⟨z.val, Metric.ball_subset_closedBall z.property⟩).val = (act δ z).val := by
    intro δ z
    change (deck δ ⟨z.val, _⟩).val = (e (δ • e.symm z)).val
    simpa only [Homeomorph.apply_symm_apply] using hdeck_int δ (e.symm z)
  have hact_dist : ∀ δ z w, diskDist (act δ z) (act δ w) = diskDist z w := by
    intro δ z w
    have hp : IsQuotientCoveringMap (UniversalCover.proj (x₀ := o)) (FundamentalGroup M o) :=
      UniversalCover.isQuotientCoveringMap
    have hloc : IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) (UniversalCover.proj (x₀ := o)) :=
      h.isLocalRiemannianIsometry_universalCoverProj o
    have hed : Manifold.riemannianEDist 𝓘(ℝ, B) (δ • e.symm z) (δ • e.symm w) =
        Manifold.riemannianEDist 𝓘(ℝ, B) (e.symm z) (e.symm w) := by
      simpa using (hp.deckIsometry hloc δ).riemannianEDist_eq (e.symm z) (e.symm w)
    rw [he, he, Homeomorph.apply_symm_apply, Homeomorph.apply_symm_apply] at hed
    exact (ENNReal.ofReal_eq_ofReal_iff (diskDist_nonneg _ _) (diskDist_nonneg _ _)).mp hed
  have hfree : ∀ δ z, act δ z = z → δ = 1 := fun δ z hz ↦ by
    have h1 : δ • e.symm z = e.symm z := e.injective (hz.trans (e.apply_symm_apply z).symm)
    exact IsCancelSMul.right_cancel δ 1 (e.symm z) (h1.trans (one_smul _ _).symm)
  have hproper : ∀ K : Set Disk, IsCompact K →
      {δ : FundamentalGroup M o | ∃ z ∈ K, act δ z ∈ K}.Finite := fun K hK ↦ by
    have hK' : @IsCompact Disk μ.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace K := by
      rwa [hμ_top]
    have hcov' : @IsCoveringMap Disk M μ.toPseudoMetricSpace.toUniformSpace.toTopologicalSpace _
        (UniversalCover.proj (x₀ := o) ∘ e.symm) := by
      rw [hμ_top]; exact (UniversalCover.isCoveringMap o).comp_homeomorph e.symm
    have hiso : ∀ δ : FundamentalGroup M o,
        @Isometry Disk Disk μ.toPseudoEMetricSpace μ.toPseudoEMetricSpace (act δ) := fun δ ↦
      @Isometry.of_dist_eq Disk Disk μ.toPseudoMetricSpace μ.toPseudoMetricSpace _ fun z w ↦ by
        change μ.toDist.dist (act δ z) (act δ w) = μ.toDist.dist z w
        rw [hμ_dist, hμ_dist]; exact hact_dist δ z w
    exact @finite_deck_translates_on_proper Disk M (FundamentalGroup M o) μ hμ_proper _ _ _
      act (UniversalCover.proj (x₀ := o) ∘ e.symm) hcov'
      (fun δ z ↦ by simp [act, UniversalCover.proj_smul]) hfree hiso ⟨0, by simp⟩ K hK'
  exact ⟨act, hact_eq, hact_deck, hact_dist, hfree, hproper,
    countable_of_proper_disk_action act hproper⟩

private lemma flow_zmul_period
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (γ : MarkedOrbit g) (k : ℤ) :
    geodesicFlow g ((k : ℝ) * γ.period) γ.point = γ.point := by
  have hp_nat (n : ℕ) : geodesicFlow g ((n : ℝ) * γ.period) γ.point = γ.point := by
    induction n with
    | zero => simp
    | succ n ih =>
      rw [Nat.cast_succ, add_mul, one_mul, (geodesicFlow g).map_add, γ.apply_period, ih]
  rcases Int.eq_nat_or_neg k with ⟨n, rfl | rfl⟩
  · simpa using hp_nat n
  · rw [Int.cast_neg, Int.cast_natCast]
    calc geodesicFlow g (-(n : ℝ) * γ.period) γ.point
        = geodesicFlow g (-(n : ℝ) * γ.period)
            (geodesicFlow g ((n : ℝ) * γ.period) γ.point) := by rw [hp_nat n]
      _ = geodesicFlow g 0 γ.point := by
            rw [← (geodesicFlow g).map_add]; congr 1; ring
      _ = γ.point := by simp

/-- Build the global continuous lift `c₀ : C(ℝ, Disk)` of a marked closed geodesic from its
monodromy witness, with exact deck-period equivariance `act (δ ^ k) (c₀ t) = c₀ (t + k * T)`. -/
lemma exists_periodic_lift
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      ∀ (act : FundamentalGroup M o →* Equiv.Perm Disk),
        (∀ (δ : FundamentalGroup M o) (z : Disk), act δ z = e (δ • e.symm z)) →
        ∀ (γ : MarkedOrbit g) (δ : FundamentalGroup M o), g.represents δ γ →
          ∃ c₀ : C(ℝ, Disk),
            (∀ t : ℝ, p (c₀ t) = baseProjection g (geodesicFlow g t γ.point)) ∧
            (∀ (k : ℤ) (t : ℝ), act (δ ^ k) (c₀ t) = c₀ (t + (k : ℝ) * γ.period)) := by
  have _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  have _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  have _ : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  intro e p hpe act hact γ δ hrep
  obtain ⟨l, hl_proj, hl_end⟩ := hrep
  have hT : 0 < γ.period := γ.period_pos
  have _ : ContinuousConstSMul (FundamentalGroup M o) (UniversalCover o) :=
    UniversalCover.isQuotientCoveringMap.toContinuousConstSMul
  let piece (k : ℤ) (t : ℝ) : Disk :=
    e (δ ^ k • l (Set.projIcc (0 : ℝ) 1 zero_le_one (t / γ.period - k)))
  have hpiece_cont (k : ℤ) : Continuous (piece k) :=
    e.continuous.comp ((l.continuous.comp (continuous_projIcc.comp
      ((continuous_id.div_const γ.period).sub continuous_const))).const_smul (δ ^ k))
  let f (t : ℝ) : Disk := piece ⌊t / γ.period⌋ t
  have hf_Icc (k : ℤ) {t : ℝ} (ht : t ∈ Icc ((k : ℝ) * γ.period) (((k : ℝ) + 1) * γ.period)) :
      f t = piece k t := by
    have hle : (k : ℝ) ≤ t / γ.period := (le_div_iff₀ hT).mpr ht.1
    have hge : t / γ.period ≤ (k : ℝ) + 1 := (div_le_iff₀ hT).mpr ht.2
    rcases lt_or_eq_of_le hge with hlt | heq
    · simp only [f, Int.floor_eq_iff.mpr ⟨hle, hlt⟩]
    · have hfl : ⌊t / γ.period⌋ = k + 1 := by
        rw [heq]; norm_cast; exact Int.floor_intCast (k + 1)
      have hp0 : Set.projIcc (0 : ℝ) 1 zero_le_one (t / γ.period - ((k + 1 : ℤ) : ℝ)) = 0 := by
        rw [show t / γ.period - ((k + 1 : ℤ) : ℝ) = 0 by rw [heq]; push_cast; ring]
        exact Set.projIcc_left zero_le_one
      have hp1 : Set.projIcc (0 : ℝ) 1 zero_le_one (t / γ.period - (k : ℝ)) = 1 := by
        rw [show t / γ.period - (k : ℝ) = 1 by rw [heq]; ring]
        exact Set.projIcc_right zero_le_one
      change piece ⌊t / γ.period⌋ t = piece k t
      rw [hfl]; dsimp only [piece]; rw [hp0, hp1, hl_end, ← mul_smul, ← zpow_add_one]
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]; intro t₀
    set k : ℤ := ⌊t₀ / γ.period⌋
    have hmem : t₀ ∈ Ioo (((k : ℝ) - 1) * γ.period) (((k : ℝ) + 1) * γ.period) :=
      ⟨by have := (le_div_iff₀ hT).mp (Int.floor_le (t₀ / γ.period)); nlinarith,
        (div_lt_iff₀ hT).mp (Int.lt_floor_add_one _)⟩
    have hsub : Ioo (((k : ℝ) - 1) * γ.period) (((k : ℝ) + 1) * γ.period) ⊆
        Icc (((k : ℝ) - 1) * γ.period) ((k : ℝ) * γ.period) ∪
          Icc ((k : ℝ) * γ.period) (((k : ℝ) + 1) * γ.period) := fun x hx ↦ by
      rcases le_or_gt x ((k : ℝ) * γ.period) with hle | hgt
      · exact Or.inl ⟨hx.1.le, hle⟩
      · exact Or.inr ⟨hgt.le, hx.2.le⟩
    have hc1 : ContinuousOn f (Icc (((k : ℝ) - 1) * γ.period) ((k : ℝ) * γ.period)) :=
      (hpiece_cont (k - 1)).continuousOn.congr fun x hx ↦
        hf_Icc (k - 1) (by simpa [sub_add_cancel] using hx)
    have hc2 : ContinuousOn f (Icc ((k : ℝ) * γ.period) (((k : ℝ) + 1) * γ.period)) :=
      (hpiece_cont k).continuousOn.congr fun x hx ↦ hf_Icc k hx
    exact (hc1.union_of_isClosed hc2 isClosed_Icc isClosed_Icc).continuousAt
      (mem_of_superset (isOpen_Ioo.mem_nhds hmem) hsub)
  have hf_proj : ∀ t : ℝ, p (f t) = baseProjection g (geodesicFlow g t γ.point) := by
    intro t
    set k : ℤ := ⌊t / γ.period⌋
    have hu0 : 0 ≤ t / γ.period - (k : ℝ) := sub_nonneg.mpr (Int.floor_le _)
    have hu1 : t / γ.period - (k : ℝ) ≤ 1 := by linarith [Int.lt_floor_add_one (t / γ.period)]
    let u : unitInterval := ⟨t / γ.period - (k : ℝ), hu0, hu1⟩
    change p (e (δ ^ k • l (Set.projIcc 0 1 zero_le_one (t / γ.period - k)))) = _
    rw [Set.projIcc_of_mem zero_le_one ⟨hu0, hu1⟩, hpe,
      UniversalCover.isQuotientCoveringMap.map_smul]
    have hlu : UniversalCover.proj (l u) = g.traversal γ u.val := congrFun hl_proj u
    rw [hlu]; dsimp only [GrassmannianEquidistribution.SmoothMetric.traversal]
    have htime : u.val * γ.period + (k : ℝ) * γ.period = t := by
      dsimp only [u]; field_simp [hT.ne']; ring
    change baseProjection g (geodesicFlow g (u.val * γ.period) γ.point) = _
    conv_lhs => rw [← flow_zmul_period g γ k, ← (geodesicFlow g).map_add, htime]
  have hf_eqv : ∀ (k : ℤ) (t : ℝ), act (δ ^ k) (f t) = f (t + (k : ℝ) * γ.period) := by
    intro k t
    have hfl : ⌊(t + (k : ℝ) * γ.period) / γ.period⌋ = ⌊t / γ.period⌋ + k := by
      rw [add_div, mul_div_cancel_right₀ _ hT.ne', Int.floor_add_intCast]
    have hfrac : (t + (k : ℝ) * γ.period) / γ.period - ((⌊t / γ.period⌋ + k : ℤ) : ℝ) =
        t / γ.period - (⌊t / γ.period⌋ : ℝ) := by
      rw [add_div, mul_div_cancel_right₀ _ hT.ne']; push_cast; ring
    rw [hact]
    change e (δ ^ k • e.symm (e (δ ^ ⌊t / γ.period⌋ • _))) = piece _ _
    rw [Homeomorph.symm_apply_apply, ← mul_smul, ← zpow_add, add_comm k, hfl]
    dsimp only [piece]; rw [hfrac]
  exact ⟨⟨f, hf_cont⟩, hf_proj, hf_eqv⟩

end GrassmannianYangyang.Provider.OrbitalCurrent
