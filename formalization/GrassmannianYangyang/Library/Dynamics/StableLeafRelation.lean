module

public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
import GrassmannianYangyang.Frozen.Paper.AuxiliaryHyperbolicModel
import GrassmannianYangyang.Frozen.Paper.ExternalGRStrip
import GrassmannianYangyang.Provider.Paper.StripQuotient.CoverMetric
import GrassmannianYangyang.Provider.Paper.StripQuotient.Busemann
import GrassmannianYangyang.Provider.Paper.StripQuotient.BusemannGradient
import GrassmannianYangyang.Provider.Paper.StripQuotient.HyperbolicDeck

/-!
# Stable-leaf relation equivalence for no-focal-points surfaces (`GE-S6-quotient` / `GE-S6-spec`)

Shared library module implementing Step 3 of `GE-S6-quotient` and `GE-S6-spec`:

* `tendsto_sqrt_sq_add_sub_sq_sub`: elementary asymptotic `√(A² + (u - T)²) - T → -u`.
* `unique_stable_lift`: for a fixed lifted geodesic `c`, any two lifts `b₁, b₂` of the same
  unit tangent vector `w` that are both forward-stable relative to `c` coincide identically.
* `grRelated_iff_related`: equivalence between the Gelfert–Ruggiero stable-leaf relation
  (required by `externalGRModel` and `externalGRSpec`) and the project synchronous-bounded /
  normalized-Busemann relation (used by `stripQuotient` and `quotientSpecification`).
-/

public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Dynamics

open GrassmannianYangyang.Provider.StripQuotient

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle Real ContMDiffRiemannianMetric
local notation "IB" => 𝓘(ℝ, B)
local notation "𝔻" => (Metric.ball (0 : ℂ) 1)

/-- Elementary asymptotic: `√(A² + (u - T)²) - T → -u` as `T → ∞`. -/
theorem tendsto_sqrt_sq_add_sub_sq_sub (A u : ℝ) :
    Tendsto (fun T : ℝ ↦ Real.sqrt (A ^ 2 + (u - T) ^ 2) - T) atTop (𝓝 (-u)) := by
  have hdiff : Tendsto (fun T : ℝ ↦ Real.sqrt (A ^ 2 + (T - u) ^ 2) - (T - u)) atTop (𝓝 0) := by
    have hinv : Tendsto (fun T : ℝ ↦ A ^ 2 / (Real.sqrt (A ^ 2 + (T - u) ^ 2) + (T - u)))
        atTop (𝓝 0) := by
      have hden : Tendsto (fun T : ℝ ↦ Real.sqrt (A ^ 2 + (T - u) ^ 2) + (T - u)) atTop atTop := by
        refine tendsto_atTop_mono' atTop (Filter.eventually_atTop.mpr ⟨u, fun T _ ↦ ?_⟩)
          (tendsto_id.atTop_add tendsto_const_nhds : Tendsto (fun T : ℝ ↦ T + (-u)) atTop atTop)
        have hsq : 0 ≤ Real.sqrt (A ^ 2 + (T - u) ^ 2) := Real.sqrt_nonneg _
        dsimp only [id_eq]
        linarith
      exact tendsto_const_nhds.div_atTop hden
    refine hinv.congr' ?_
    filter_upwards [eventually_gt_atTop u] with T hT
    have hpos : 0 < Real.sqrt (A ^ 2 + (T - u) ^ 2) + (T - u) :=
      add_pos_of_nonneg_of_pos (Real.sqrt_nonneg _) (sub_pos.mpr hT)
    rw [div_eq_iff hpos.ne']
    have hsq : Real.sqrt (A ^ 2 + (T - u) ^ 2) ^ 2 = A ^ 2 + (T - u) ^ 2 :=
      Real.sq_sqrt (by positivity)
    nlinarith
  have hsub : Tendsto (fun T : ℝ ↦ (Real.sqrt (A ^ 2 + (T - u) ^ 2) - (T - u)) - u)
      atTop (𝓝 (0 - u)) := hdiff.sub tendsto_const_nhds
  rw [zero_sub] at hsub
  refine hsub.congr fun T ↦ ?_
  have : (u - T) ^ 2 = (T - u) ^ 2 := by ring
  rw [this]
  ring

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem riemannianEDist_universalCover_eq_inst (g : SmoothMetric B M) (x₀ : M)
    (x y : UniversalCover x₀) :
    letI : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
    (letI : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
      ⟨(g.universalCover x₀).toRiemannianMetric⟩;
      Manifold.riemannianEDist IB x y) =
    (letI : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
      UniversalCover.instRiemannianBundle x₀;
      Manifold.riemannianEDist IB x y) := by
  let : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨g.toRiemannianMetric⟩
  let rb1 : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
    ⟨(g.universalCover x₀).toRiemannianMetric⟩
  let rb2 : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
    UniversalCover.instRiemannianBundle x₀
  have hplen_eq : ∀ γ : ℝ → UniversalCover x₀,
      (letI := rb1; Manifold.pathELength IB γ 0 1) =
      (letI := rb2; Manifold.pathELength IB γ 0 1) := fun γ ↦ by
    have hL := (letI := rb1;
      Manifold.pathELength_eq_lintegral_mfderiv_Ioo (I := IB) (γ := γ) (a := 0) (b := 1))
    have hR := (letI := rb2;
      Manifold.pathELength_eq_lintegral_mfderiv_Ioo (I := IB) (γ := γ) (a := 0) (b := 1))
    rw [hL, hR]
    refine MeasureTheory.setLIntegral_congr_fun measurableSet_Ioo fun s _ ↦ ?_
    set v : TangentSpace IB (γ s) := mfderiv 𝓘(ℝ, ℝ) IB γ s 1
    have h1 : @eNorm (TangentSpace IB (γ s))
        (letI := rb1; @ContinuousENorm.toENorm (TangentSpace IB (γ s)) _ _) v =
        ENNReal.ofReal (@norm (TangentSpace IB (γ s)) (letI := rb1; inferInstance) v) := by
      let := rb1; exact (ofReal_norm v).symm
    have h2 : @eNorm (TangentSpace IB (γ s))
        (letI := rb2; @ContinuousENorm.toENorm (TangentSpace IB (γ s)) _ _) v =
        ENNReal.ofReal (@norm (TangentSpace IB (γ s)) (letI := rb2; inferInstance) v) := by
      let := rb2; exact (ofReal_norm v).symm
    rw [h1, h2]
    congr 1
    have hsq1 : (@norm (TangentSpace IB (γ s)) (letI := rb1; inferInstance) v) ^ 2 =
        g.inner (UniversalCover.proj (γ s)) (mfderiv IB IB UniversalCover.proj (γ s) v)
          (mfderiv IB IB UniversalCover.proj (γ s) v) := by
      let := rb1
      change ‖v‖ ^ 2 = _
      rw [← real_inner_self_eq_norm_sq]
      exact g.universalCover_inner (γ s) v v
    have hsq2 : (@norm (TangentSpace IB (γ s)) (letI := rb2; inferInstance) v) ^ 2 =
        g.inner (UniversalCover.proj (γ s)) (mfderiv IB IB UniversalCover.proj (γ s) v)
          (mfderiv IB IB UniversalCover.proj (γ s) v) := by
      let := rb2
      change ‖v‖ ^ 2 = _
      rw [← real_inner_self_eq_norm_sq]
      exact UniversalCover.inner_tangentSpace x₀ (γ s) v v
    have hn1 : 0 ≤ @norm (TangentSpace IB (γ s)) (letI := rb1; inferInstance) v := by
      let := rb1; exact norm_nonneg v
    have hn2 : 0 ≤ @norm (TangentSpace IB (γ s)) (letI := rb2; inferInstance) v := by
      let := rb2; exact norm_nonneg v
    nlinarith
  refine le_antisymm ?_ ?_
  · exact (letI := rb2; TauCeti.Manifold.le_riemannianEDist_of_forall_le_pathELength
      fun γ h0 h1 hγ ↦ (hplen_eq γ) ▸
        (letI := rb1; Manifold.riemannianEDist_le_pathELength hγ h0 h1 zero_le_one))
  · exact (letI := rb1; TauCeti.Manifold.le_riemannianEDist_of_forall_le_pathELength
      fun γ h0 h1 hγ ↦ (hplen_eq γ).symm ▸
        (letI := rb2; Manifold.riemannianEDist_le_pathELength hγ h0 h1 zero_le_one))

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] in
private theorem deck_hyperbolic_displacement_pos (x₀ : M)
    (h_hyp : SmoothMetric B M) (e_hyp : UniversalCover x₀ ≃ₜ 𝔻)
    (hed_hyp : letI : LocallyPathConnectedSpace M :=
        𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
        ⟨(h_hyp.universalCover x₀).toRiemannianMetric⟩
      ∀ x y : UniversalCover x₀, Manifold.riemannianEDist IB x y =
        ENNReal.ofReal (2 * Real.arsinh (‖(e_hyp x : ℂ) - (e_hyp y : ℂ)‖ /
          Real.sqrt ((1 - ‖(e_hyp x : ℂ)‖ ^ 2) * (1 - ‖(e_hyp y : ℂ)‖ ^ 2)))))
    (hiso_hyp : letI : LocallyPathConnectedSpace M :=
        𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
        ⟨(h_hyp.universalCover x₀).toRiemannianMetric⟩
      ∀ (b' : FundamentalGroup M x₀) (x y : UniversalCover x₀),
        Manifold.riemannianEDist IB (b' • x) (b' • y) = Manifold.riemannianEDist IB x y)
    (hfree_hyp : ∀ (b' : FundamentalGroup M x₀) (x : UniversalCover x₀), b' • x = x → b' = 1)
    (hprop_hyp : ∀ K : Set (UniversalCover x₀), IsCompact K →
      {b' : FundamentalGroup M x₀ | ∃ x ∈ K, b' • x ∈ K}.Finite)
    (hcocomp_hyp : ∃ K : Set (UniversalCover x₀), IsCompact K ∧
      ∀ x : UniversalCover x₀, ∃ b' : FundamentalGroup M x₀, b' • x ∈ K)
    {a : FundamentalGroup M x₀} (ha_ne : a ≠ 1) :
    ∃ δ₀ > (0 : ℝ), ∀ z : 𝔻, δ₀ ≤ diskDist z (e_hyp (a • e_hyp.symm z)) := by
  let : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
    ⟨(h_hyp.universalCover x₀).toRiemannianMetric⟩
  have := GrassmannianEquidistribution.SmoothMetric.continuous_metric (h_hyp.universalCover x₀)
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  have hgc_hyp :
      (letI : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨h_hyp.toRiemannianMetric⟩
      TauCeti.Manifold.IsGeodesicallyCompleteAt IB M x₀) := by
    let : RiemannianBundle (fun z : M ↦ TangentSpace IB z) := ⟨h_hyp.toRiemannianMetric⟩
    have := h_hyp.continuous_metric
    have := Manifold.locallyCompact_of_finiteDimensional (M := M) IB
    let : MetricSpace M := TauCeti.MetricSpace.ofRiemannianMetric IB M
    exact TauCeti.Manifold.isGeodesicallyCompleteAt_of_completeSpace (I := IB) x₀
  have hcomp_h : CompleteSpace (UniversalCover x₀) := h_hyp.completeSpace_universalCover x₀ hgc_hyp
  have : ProperSpace (UniversalCover x₀) := TauCeti.Manifold.properSpace_of_completeSpace IB
  have hdist_eq_disk : ∀ x y : UniversalCover x₀, dist x y = diskDist (e_hyp x) (e_hyp y) := by
    intro x y
    rw [dist_edist, _root_.IsRiemannianManifold.out (I := IB), hed_hyp x y,
      ENNReal.toReal_ofReal (mul_nonneg two_pos.le (Real.arsinh_nonneg_iff.mpr
        (div_nonneg (norm_nonneg _) (Real.sqrt_nonneg _))))]
    rfl
  have hiso_d : ∀ (b' : FundamentalGroup M x₀) (x y : UniversalCover x₀),
      dist (b' • x) (b' • y) = dist x y := fun b' x y ↦ by
    rw [dist_edist, dist_edist, _root_.IsRiemannianManifold.out (I := IB),
      _root_.IsRiemannianManifold.out (I := IB)]
    exact congrArg ENNReal.toReal (hiso_hyp b' x y)
  have hproper_cthick : ∀ K : Set (UniversalCover x₀), IsCompact K →
      IsCompact (Metric.cthickening 1 K) := fun K hK ↦ by
    by_cases hne : K.Nonempty
    · obtain ⟨y₀, hy₀⟩ := hne
      obtain ⟨R, hR⟩ := hK.isBounded.subset_closedBall y₀
      refine (isCompact_closedBall y₀ (R + 2)).of_isClosed_subset Metric.isClosed_cthickening
        fun y hy ↦ ?_
      obtain ⟨k, hkK, hky⟩ := Metric.mem_thickening_iff.mp
        (Metric.cthickening_subset_thickening' (by norm_num : (0 : ℝ) < 2)
          (by norm_num : (1 : ℝ) < 2) K hy)
      rw [Metric.mem_closedBall]
      have hky₀ := Metric.mem_closedBall.mp (hR hkK)
      linarith [dist_triangle y k y₀]
    · rw [Set.not_nonempty_iff_eq_empty.mp hne, Metric.cthickening_empty]
      exact isCompact_empty
  obtain ⟨δ₀, hδ₀, hδ_le⟩ := exists_pos_le_hyperbolic_displacement hiso_d hfree_hyp hprop_hyp
    hcocomp_hyp hproper_cthick
  refine ⟨δ₀, hδ₀, fun z ↦ ?_⟩
  have h1 := hδ_le a ha_ne (e_hyp.symm z)
  rw [hdist_eq_disk, Homeomorph.apply_symm_apply] at h1
  exact h1

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
private theorem conjugated_deck_zpow_iso {x₀ : M} (h_hyp : SmoothMetric B M)
    (e_hyp : UniversalCover x₀ ≃ₜ 𝔻)
    (hed_hyp : letI : LocallyPathConnectedSpace M :=
        𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
        ⟨(h_hyp.universalCover x₀).toRiemannianMetric⟩
      ∀ x y : UniversalCover x₀, Manifold.riemannianEDist IB x y =
        ENNReal.ofReal (2 * Real.arsinh (‖(e_hyp x : ℂ) - (e_hyp y : ℂ)‖ /
          Real.sqrt ((1 - ‖(e_hyp x : ℂ)‖ ^ 2) * (1 - ‖(e_hyp y : ℂ)‖ ^ 2)))))
    (hiso_hyp : letI : LocallyPathConnectedSpace M :=
        𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
      letI : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
      letI : RiemannianBundle (fun z : UniversalCover x₀ ↦ TangentSpace IB z) :=
        ⟨(h_hyp.universalCover x₀).toRiemannianMetric⟩
      ∀ (b' : FundamentalGroup M x₀) (x y : UniversalCover x₀),
        Manifold.riemannianEDist IB (b' • x) (b' • y) = Manifold.riemannianEDist IB x y)
    (a : FundamentalGroup M x₀) :
    let F : Equiv.Perm 𝔻 := e_hyp.symm.toEquiv.trans ((MulAction.toPerm a).trans e_hyp.toEquiv)
    (∀ (k : ℤ) (z : 𝔻), (F ^ k) z = e_hyp ((a ^ k) • e_hyp.symm z)) ∧
    (∀ z w : 𝔻, diskDist (F z) (F w) = diskDist z w) := by
  intro F
  have hF_apply : ∀ z : 𝔻, F z = e_hyp (a • e_hyp.symm z) := fun _ ↦ rfl
  constructor
  · intro k z
    induction k using Int.induction_on generalizing z with
    | zero => simp
    | succ n ih =>
      rw [zpow_add, zpow_one, zpow_add, zpow_one, Equiv.Perm.mul_apply, hF_apply, ih,
        Homeomorph.symm_apply_apply, mul_smul]
    | pred n ih =>
      rw [zpow_sub, zpow_one, zpow_sub, zpow_one, Equiv.Perm.mul_apply, mul_smul]
      have hFinv : F⁻¹ z = e_hyp (a⁻¹ • e_hyp.symm z) := by
        apply F.injective
        change F (F.symm z) = F (e_hyp (a⁻¹ • e_hyp.symm z))
        rw [Equiv.apply_symm_apply, hF_apply, Homeomorph.symm_apply_apply, smul_inv_smul,
          Homeomorph.apply_symm_apply]
      rw [hFinv, ih, Homeomorph.symm_apply_apply]
  · intro z w
    have h1 := hed_hyp (a • e_hyp.symm z) (a • e_hyp.symm w)
    have h2 := hed_hyp (e_hyp.symm z) (e_hyp.symm w)
    rw [hiso_hyp a] at h1
    have h3 : ENNReal.ofReal (diskDist (F z) (F w)) = ENNReal.ofReal (diskDist z w) := by
      simpa only [diskDist, hF_apply, Homeomorph.apply_symm_apply] using h1.symm.trans h2
    have hnn : ∀ u v : 𝔻, 0 ≤ diskDist u v := fun u v ↦
      mul_nonneg two_pos.le (Real.arsinh_nonneg_iff.mpr (div_nonneg (norm_nonneg _)
        (Real.sqrt_nonneg _)))
    exact (ENNReal.ofReal_eq_ofReal_iff (hnn _ _) (hnn _ _)).mp h3

private theorem deck_eq_one_of_busemann_invariant_and_bdd
    [LocallyPathConnectedSpace M] [SemilocallySimplyConnectedSpace M]
    (g : SmoothMetric B M) (x₀ : M) (hχ : surfaceEuler B M < 0)
    (hf : (∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t))
    (a : FundamentalGroup M x₀)
    (x_b : UniversalCover x₀)
    (v_b : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      TangentSpace IB x_b)
    (hvb_norm : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      ‖v_b‖ = 1)
    (hB_inv : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      ∀ x : UniversalCover x₀,
        busemann (fun t : ℝ ↦ riemannianExp IB (UniversalCover x₀) x_b (t • v_b)) (a • x) =
        busemann (fun t : ℝ ↦ riemannianExp IB (UniversalCover x₀) x_b (t • v_b)) x)
    (C_g : ℝ)
    (hbdd_g : letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
      letI : MetricSpace (UniversalCover x₀) :=
        haveI := g.continuous_metric
        haveI := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
        TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
      ∀ t : ℝ, 0 ≤ t →
        dist (riemannianExp IB (UniversalCover x₀) x_b (t • v_b))
          (a • riemannianExp IB (UniversalCover x₀) x_b (t • v_b)) ≤ C_g) :
    a = 1 := by
  by_contra ha_ne
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover x₀) IB
  let : MetricSpace (UniversalCover x₀) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover x₀)
  let U := UniversalCover x₀
  let bU : ℝ → U := fun t ↦ riemannianExp IB U x_b (t • v_b)
  have hB_zpow : ∀ (k : ℤ) (x : U), busemann bU ((a ^ k) • x) = busemann bU x := by
    intro k x
    induction k using Int.induction_on generalizing x with
    | zero => simp
    | succ n ih => rw [zpow_add, zpow_one, mul_smul, ih, hB_inv]
    | pred n ih =>
      rw [zpow_sub, zpow_one, mul_smul, ih]
      have hinv := hB_inv (a⁻¹ • x)
      rw [smul_inv_smul] at hinv
      exact hinv.symm
  obtain ⟨h_hyp, -, e_hyp, -, -, hed_hyp, -, -, hiso_hyp, hfree_hyp, hprop_hyp, hcocomp_hyp⟩ :=
    auxiliaryHyperbolicModel x₀ hχ
  obtain ⟨c₁, _, hc₁, _, hcomp_gh⟩ := riemannianEDist_comparable g h_hyp x₀
  have hdisp_hyp := deck_hyperbolic_displacement_pos x₀ h_hyp e_hyp hed_hyp hiso_hyp
    hfree_hyp hprop_hyp hcocomp_hyp ha_ne
  let F : Equiv.Perm 𝔻 := e_hyp.symm.toEquiv.trans ((MulAction.toPerm a).trans e_hyp.toEquiv)
  obtain ⟨hF_zpow, hF_iso⟩ := conjugated_deck_zpow_iso h_hyp e_hyp hed_hyp hiso_hyp a
  have hF_bdd : ∀ t : ℝ, 0 ≤ t → diskDist (e_hyp (bU t)) (F (e_hyp (bU t))) ≤ C_g / c₁ := by
    intro t ht
    change diskDist (e_hyp (bU t)) (e_hyp (a • e_hyp.symm (e_hyp (bU t)))) ≤ C_g / c₁
    rw [Homeomorph.symm_apply_apply]
    have hcmp := (hcomp_gh (bU t) (a • bU t)).1
    have hdh : (letI : RiemannianBundle (fun z : U ↦ TangentSpace IB z) :=
          ⟨(h_hyp.universalCover x₀).toRiemannianMetric⟩;
          (Manifold.riemannianEDist IB (bU t) (a • bU t)).toReal) =
        diskDist (e_hyp (bU t)) (e_hyp (a • bU t)) := by
      rw [hed_hyp, ENNReal.toReal_ofReal (mul_nonneg two_pos.le (Real.arsinh_nonneg_iff.mpr
        (div_nonneg (norm_nonneg _) (Real.sqrt_nonneg _))))]; rfl
    have hdg : (letI : RiemannianBundle (fun z : U ↦ TangentSpace IB z) :=
          ⟨(g.universalCover x₀).toRiemannianMetric⟩;
          (Manifold.riemannianEDist IB (bU t) (a • bU t)).toReal) = dist (bU t) (a • bU t) := by
      rw [dist_edist, _root_.IsRiemannianManifold.out (I := IB),
        riemannianEDist_universalCover_eq_inst g x₀]
    rw [hdh, hdg] at hcmp
    exact (le_div_iff₀' hc₁).mpr (hcmp.trans (hbdd_g t ht))
  obtain ⟨K_D, hK_D, hret⟩ := exists_compact_orbit_return_of_bounded_displacement
    F hF_iso hdisp_hyp (fun t ↦ e_hyp (bU t)) (C_g / c₁) hF_bdd
  have hbU_iso : ∀ s t, dist (bU s) (bU t) = |s - t| :=
    dist_geodesic_universalCover g x₀ hf x_b v_b hvb_norm
  obtain ⟨M₀, hM₀⟩ : ∃ M₀ : ℝ, ∀ x ∈ e_hyp.symm '' K_D, M₀ ≤ busemann bU x := by
    by_cases hne : (e_hyp.symm '' K_D).Nonempty
    · obtain ⟨x_min, -, hmin⟩ := (hK_D.image e_hyp.symm.continuous).exists_isMinOn hne
        (continuous_busemann hbU_iso).continuousOn
      exact ⟨busemann bU x_min, fun x hx ↦ hmin hx⟩
    · exact ⟨0, fun x hx ↦ (hne ⟨x, hx⟩).elim⟩
  set T_bad : ℝ := |M₀| + 1
  obtain ⟨k, hk⟩ := hret T_bad (by positivity)
  have hge : M₀ ≤ busemann bU ((a ^ k) • bU T_bad) := hM₀ _ ⟨(F ^ k) (e_hyp (bU T_bad)), hk, by
    rw [hF_zpow, Homeomorph.symm_apply_apply, Homeomorph.symm_apply_apply]⟩
  rw [hB_zpow, busemann_self hbU_iso T_bad] at hge
  linarith [neg_abs_le M₀]

/-- **Uniqueness of a stable lift (Step 3A).** If `b₁` and `b₂` both lift the same unit tangent
vector `w` and are both forward-stable relative to a lifted geodesic `c`, then `b₁ = b₂`. -/
theorem unique_stable_lift (g : SmoothMetric B M)
    (p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val))
    (hχ : surfaceEuler B M < 0)
    (hf : (∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : UnitSphere g) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)
    let stable := fun c b : ℝ → ℂ ↦ ∀ u : ℝ,
      Tendsto (fun t ↦ d (b u) (c t) - t) atTop (𝓝 (-u))
    ∀ {v w : UnitSphere g} {c b₁ b₂ : ℝ → ℂ},
      lifts v c → lifts w b₁ → lifts w b₂ → stable c b₁ → stable c b₂ →
      ∀ t : ℝ, b₁ t = b₂ t := by
  intro d lifts stable v w c b₁ b₂ hvc hwb₁ hwb₂ hstab₁ hstab₂
  let : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover (p 0)) IB
  let : MetricSpace (UniversalCover (p 0)) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover (p 0))
  let U := UniversalCover (p 0)
  let Φ_cov : 𝔻 ≃ₜ U := diskHomeomorphUniversalCover p hp
  have hproj_iso := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) (p 0)
  have : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr ‹ConnectedSpace M›
  have hquot := UniversalCover.isQuotientCoveringMap (x₀ := p 0)
  have hdeck_dist : ∀ (a : FundamentalGroup M (p 0)) (x y : U),
      dist (a • x) (a • y) = dist x y := fun a x y ↦ by
    have hiso := (hquot.deckIsometry hproj_iso a).riemannianEDist_eq x y
    rw [IsQuotientCoveringMap.coe_deckIsometry] at hiso
    rw [dist_edist, dist_edist, _root_.IsRiemannianManifold.out (I := IB),
      _root_.IsRiemannianManifold.out (I := IB), hiso]
  obtain ⟨a, ha⟩ := UniversalCover.proj_eq_iff_mem_orbit.mp (show UniversalCover.proj
      (Φ_cov ⟨b₂ 0, hwb₂.2.1 ⟨0, rfl⟩⟩) = UniversalCover.proj (Φ_cov ⟨b₁ 0, hwb₁.2.1 ⟨0, rfl⟩⟩) by
    rw [proj_diskHomeomorphUniversalCover p hp, proj_diskHomeomorphUniversalCover p hp,
      hwb₁.2.2 0, hwb₂.2.2 0])
  have hlift_eq : ∀ t : ℝ, a • Φ_cov ⟨b₁ t, hwb₁.2.1 ⟨t, rfl⟩⟩ =
      Φ_cov ⟨b₂ t, hwb₂.2.1 ⟨t, rfl⟩⟩ := by
    refine congrFun ((UniversalCover.isCoveringMap (p 0)).eq_of_comp_eq
      ((Isometry.of_dist_eq (hdeck_dist a)).continuous.comp
        (Φ_cov.continuous.comp (hwb₁.1.subtype_mk _)))
      (Φ_cov.continuous.comp (hwb₂.1.subtype_mk _))
      (funext fun s ↦ by
        simp only [Function.comp_apply, Φ_cov, hquot.map_smul a,
          proj_diskHomeomorphUniversalCover p hp, hwb₁.2.2 s, hwb₂.2.2 s]) 0 ha)
  suffices ha_one : a = 1 by
    intro t; have ht := hlift_eq t; rw [ha_one, one_smul] at ht
    exact congrArg Subtype.val (Φ_cov.injective ht)
  obtain ⟨x_c, v_c, -, -, hvc_norm, hc_eq⟩ :=
    (lifts_iff_universalCover_geodesic g p hp v c).mp hvc
  obtain ⟨x_b, v_b, -, -, hvb_norm, hb_eq⟩ :=
    (lifts_iff_universalCover_geodesic g p hp w b₁).mp hwb₁
  let cU : ℝ → U := fun t ↦ riemannianExp IB U x_c (t • v_c)
  let bU : ℝ → U := fun t ↦ riemannianExp IB U x_b (t • v_b)
  have hΦc : ∀ t, Φ_cov ⟨c t, hvc.2.1 ⟨t, rfl⟩⟩ = cU t := fun t ↦ by
    rw [show (⟨c t, hvc.2.1 ⟨t, rfl⟩⟩ : 𝔻) = Φ_cov.symm (cU t) from Subtype.ext (hc_eq t),
      Homeomorph.apply_symm_apply]
  have hΦb₁ : ∀ t, Φ_cov ⟨b₁ t, hwb₁.2.1 ⟨t, rfl⟩⟩ = bU t := fun t ↦ by
    rw [show (⟨b₁ t, hwb₁.2.1 ⟨t, rfl⟩⟩ : 𝔻) = Φ_cov.symm (bU t) from Subtype.ext (hb_eq t),
      Homeomorph.apply_symm_apply]
  have hstabU₁ : ∀ u : ℝ, busemann cU (bU u) = -u := fun u ↦
    busemann_eq_of_tendsto ((hstab₁ u).congr fun t ↦ by
      have hd := diskDist_eq_dist g p hp ⟨b₁ u, hwb₁.2.1 ⟨u, rfl⟩⟩ ⟨c t, hvc.2.1 ⟨t, rfl⟩⟩
      change d (b₁ u) (c t) = _ at hd; rw [hd, hΦb₁ u, hΦc t])
  let Φ_a := hquot.deckIsometry hproj_iso a
  set v_ab : TangentSpace IB (Φ_a x_b) := mfderiv IB IB Φ_a x_b v_b
  have hvab_norm : ‖v_ab‖ = 1 := by rw [Φ_a.isLocalRiemannianIsometry.norm_mfderiv, hvb_norm]
  have hab_eq : ∀ t : ℝ, a • bU t = riemannianExp IB U (Φ_a x_b) (t • v_ab) := fun t ↦ by
    have h1 := (Φ_a.riemannianExp_mfderiv x_b (t • v_b)).symm; rw [map_smul] at h1
    rw [← show Φ_a (bU t) = a • bU t from
      congrFun (IsQuotientCoveringMap.coe_deckIsometry _ _ a) _, h1]
  have hstabU₂ : ∀ u : ℝ, busemann cU (riemannianExp IB U (Φ_a x_b) (u • v_ab)) = -u := fun u ↦ by
    rw [← hab_eq u]
    exact busemann_eq_of_tendsto ((hstab₂ u).congr fun t ↦ by
      have hd := diskDist_eq_dist g p hp ⟨b₂ u, hwb₂.2.1 ⟨u, rfl⟩⟩ ⟨c t, hvc.2.1 ⟨t, rfl⟩⟩
      change d (b₂ u) (c t) = _ at hd; rw [hd, ← hlift_eq u, hΦb₁ u, hΦc t])
  have hB_inv : ∀ x : U, busemann bU (a • x) = busemann bU x := fun x ↦ by
    have h1 := busemann_eq_of_stable g (p 0) hf x_b x_c v_b v_c hvb_norm hvc_norm hstabU₁
    have h2 := busemann_eq_of_stable g (p 0) hf (Φ_a x_b) x_c v_ab v_c hvab_norm hvc_norm hstabU₂
    have h3 : busemann (fun t ↦ a • bU t) = busemann bU := funext fun z ↦ by
      rw [show (fun t ↦ a • bU t) = fun t ↦ riemannianExp IB U (Φ_a x_b) (t • v_ab) from
        funext hab_eq, h2 z, h1 z]
    exact (congrFun h3 (a • x)).symm.trans
      (busemann_comp_isometry (c := bU) (h := fun z ↦ a • z) (hdeck_dist a) x)
  have hbdd_g : ∀ t : ℝ, 0 ≤ t →
      dist (bU t) (a • bU t) ≤ dist (bU 0) (cU 0) + dist (a • bU 0) (cU 0) := fun t ht ↦ by
    have h1 := dist_le_dist_zero_of_stable g (p 0) hf x_b x_c v_b v_c hvb_norm hvc_norm hstabU₁ t ht
    have h2 := dist_le_dist_zero_of_stable g (p 0) hf (Φ_a x_b) x_c v_ab v_c hvab_norm hvc_norm
      hstabU₂ t ht
    dsimp only at h1 h2; rw [← hab_eq t, ← hab_eq 0] at h2
    have htri := dist_triangle (bU t) (cU t) (a • bU t)
    rw [dist_comm (cU t) (a • bU t)] at htri; linarith
  exact deck_eq_one_of_busemann_invariant_and_bdd g (p 0) hχ hf a x_b v_b hvb_norm hB_inv _ hbdd_g

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] in
private theorem exists_deck_action_on_disk (g : SmoothMetric B M)
    (p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : UnitSphere g) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)
    ∃ deckℂ : FundamentalGroup M (p 0) → ℂ → ℂ,
      (∀ (a : FundamentalGroup M (p 0)) {z w' : ℂ}, z ∈ 𝔻 → w' ∈ 𝔻 →
        d (deckℂ a z) (deckℂ a w') = d z w') ∧
      (∀ (a : FundamentalGroup M (p 0)) {u : UnitSphere g} {c : ℝ → ℂ},
        lifts u c → lifts u (fun t ↦ deckℂ a (c t))) ∧
      (∀ {u : UnitSphere g} {c₁ c₂ : ℝ → ℂ}, lifts u c₁ → lifts u c₂ →
        ∃ a : FundamentalGroup M (p 0), ∀ t : ℝ, deckℂ a (c₁ t) = c₂ t) := by
  intro d lifts
  classical
  let : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover (p 0)) IB
  let : MetricSpace (UniversalCover (p 0)) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover (p 0))
  let U := UniversalCover (p 0)
  let Φ_cov : 𝔻 ≃ₜ U := diskHomeomorphUniversalCover p hp
  have hproj_iso := TauCeti.UniversalCover.isLocalRiemannianIsometry_proj (I := IB) (p 0)
  have : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr ‹ConnectedSpace M›
  have hquot := UniversalCover.isQuotientCoveringMap (x₀ := p 0)
  have hdeck_dist : ∀ (a : FundamentalGroup M (p 0)) (x y : U),
      dist (a • x) (a • y) = dist x y := fun a x y ↦ by
    have hiso := (hquot.deckIsometry hproj_iso a).riemannianEDist_eq x y
    rw [IsQuotientCoveringMap.coe_deckIsometry] at hiso
    rw [dist_edist, dist_edist, _root_.IsRiemannianManifold.out (I := IB),
      _root_.IsRiemannianManifold.out (I := IB), hiso]
  let deckℂ : FundamentalGroup M (p 0) → (ℂ → ℂ) := fun a z ↦
    if hz : z ∈ 𝔻 then (Φ_cov.symm (a • Φ_cov ⟨z, hz⟩)).val else z
  have hdeckℂ_mem : ∀ (a : FundamentalGroup M (p 0)) {z : ℂ}, z ∈ 𝔻 → deckℂ a z ∈ 𝔻 := by
    intro a z hz
    simp only [deckℂ, hz, ↓reduceDIte]
    exact (Φ_cov.symm _).property
  have hdeckℂ_Φ : ∀ (a : FundamentalGroup M (p 0)) (z : 𝔻),
      Φ_cov ⟨deckℂ a z.val, hdeckℂ_mem a z.property⟩ = a • Φ_cov z := fun a z ↦ by
    simp only [deckℂ, z.property, ↓reduceDIte, Subtype.coe_eta, Homeomorph.apply_symm_apply]
  have hdeckℂ_p : ∀ (a : FundamentalGroup M (p 0)) {z : ℂ}, z ∈ 𝔻 → p (deckℂ a z) = p z := by
    intro a z hz
    rw [← proj_diskHomeomorphUniversalCover p hp ⟨deckℂ a z, hdeckℂ_mem a hz⟩,
      hdeckℂ_Φ a ⟨z, hz⟩, hquot.map_smul a, proj_diskHomeomorphUniversalCover p hp ⟨z, hz⟩]
  refine ⟨deckℂ, ?_, ?_, ?_⟩
  · intro a z w' hz hw'
    have h1 := diskDist_eq_dist g p hp ⟨deckℂ a z, hdeckℂ_mem a hz⟩ ⟨deckℂ a w', hdeckℂ_mem a hw'⟩
    have h2 := diskDist_eq_dist g p hp ⟨z, hz⟩ ⟨w', hw'⟩
    change d (deckℂ a z) (deckℂ a w') = _ at h1
    change d z w' = _ at h2
    rw [h1, h2, hdeckℂ_Φ a ⟨z, hz⟩, hdeckℂ_Φ a ⟨w', hw'⟩, hdeck_dist]
  · intro a u c ⟨hccont, hcrange, hpc⟩
    have hfun : (fun t ↦ deckℂ a (c t)) =
        fun t ↦ (Φ_cov.symm (a • Φ_cov ⟨c t, hcrange ⟨t, rfl⟩⟩)).val := funext fun t ↦ by
      simp only [deckℂ, hcrange ⟨t, rfl⟩, ↓reduceDIte]
    have hact_cont : Continuous (fun x : U ↦ a • x) :=
      (Isometry.of_dist_eq (hdeck_dist a)).continuous
    refine ⟨(by
        rw [hfun]
        exact continuous_subtypeVal.comp
          (Φ_cov.symm.continuous.comp
            (hact_cont.comp (Φ_cov.continuous.comp (hccont.subtype_mk _))))),
      (by rintro _ ⟨t, rfl⟩; exact hdeckℂ_mem a (hcrange ⟨t, rfl⟩)),
      fun t ↦ (hdeckℂ_p a (hcrange ⟨t, rfl⟩)).trans (hpc t)⟩
  · intro u c₁ c₂ h₁ h₂
    set x₁ : U := Φ_cov ⟨c₁ 0, h₁.2.1 ⟨0, rfl⟩⟩
    set x₂ : U := Φ_cov ⟨c₂ 0, h₂.2.1 ⟨0, rfl⟩⟩
    have hpx : UniversalCover.proj x₁ = UniversalCover.proj x₂ := by
      rw [proj_diskHomeomorphUniversalCover p hp, proj_diskHomeomorphUniversalCover p hp,
        h₁.2.2 0, h₂.2.2 0]
    obtain ⟨a, ha⟩ := UniversalCover.proj_eq_iff_mem_orbit.mp hpx.symm
    refine ⟨a, fun t ↦ ?_⟩
    let l₁ : ℝ → U := fun s ↦ a • Φ_cov ⟨c₁ s, h₁.2.1 ⟨s, rfl⟩⟩
    let l₂ : ℝ → U := fun s ↦ Φ_cov ⟨c₂ s, h₂.2.1 ⟨s, rfl⟩⟩
    have hl₁ : Continuous l₁ :=
      (Isometry.of_dist_eq (hdeck_dist a)).continuous.comp
        (Φ_cov.continuous.comp (h₁.1.subtype_mk _))
    have hl₂ : Continuous l₂ := Φ_cov.continuous.comp (h₂.1.subtype_mk _)
    have hcomp : UniversalCover.proj ∘ l₁ = UniversalCover.proj ∘ l₂ := funext fun s ↦ by
      simp only [Function.comp_apply, l₁, l₂, Φ_cov, hquot.map_smul a,
        proj_diskHomeomorphUniversalCover p hp, h₁.2.2 s, h₂.2.2 s]
    have heq := (UniversalCover.isCoveringMap (p 0)).eq_of_comp_eq hl₁ hl₂ hcomp 0 ha
    have := congrArg (fun z : U ↦ (Φ_cov.symm z).val) (congrFun heq t)
    simpa only [deckℂ, h₁.2.1 ⟨t, rfl⟩, ↓reduceDIte, l₁, l₂, Homeomorph.symm_apply_apply] using this

/-- **Equivalence of the Gelfert–Ruggiero stable-leaf relation and the project relation
(Step 3B).** Shared by `GE-S6-quotient` and `GE-S6-spec`. -/
theorem grRelated_iff_related (g : SmoothMetric B M)
    (p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val)) (hs : SurjOn p 𝔻 univ)
    (hχ : surfaceEuler B M < 0) (ho : Orientable IB M)
    (hf : (∀ (z : UnitSphere g) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (geodesicFlow g t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : UnitSphere g) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)
    let stable := fun c b : ℝ → ℂ ↦ ∀ u : ℝ,
      Tendsto (fun t ↦ d (b u) (c t) - t) atTop (𝓝 (-u))
    let grRelated := fun v w : UnitSphere g ↦
      (∃ c b : ℝ → ℂ, lifts v c ∧ lifts w b ∧ stable c b) ∧
      ∀ c b : ℝ → ℂ, lifts v c → lifts w b → stable c b →
        ∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C
    let related := fun v w : UnitSphere g ↦ ∃ c b : ℝ → ℂ, lifts v c ∧ lifts w b ∧
      (∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C) ∧
      Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)
    ∀ v w : UnitSphere g, grRelated v w ↔ related v w := by
  intro d lifts stable grRelated related v w
  let : LocallyPathConnectedSpace M := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let : SemilocallySimplyConnectedSpace M := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have := g.continuous_metric
  have := Manifold.locallyCompact_of_finiteDimensional (M := UniversalCover (p 0)) IB
  let : MetricSpace (UniversalCover (p 0)) :=
    TauCeti.MetricSpace.ofRiemannianMetric IB (UniversalCover (p 0))
  let U := UniversalCover (p 0)
  let Φ_cov : 𝔻 ≃ₜ U := diskHomeomorphUniversalCover p hp
  obtain ⟨deckℂ, hdeckℂ_d, hdeckℂ_lifts, hdeck_between_lifts⟩ := exists_deck_action_on_disk g p hp
  obtain ⟨_, _, hstrip⟩ := externalGRStrip g p hp hs hχ ho hf
  constructor
  · rintro ⟨⟨c, b, hvc, hwb, hstab⟩, hbd⟩
    exact ⟨c, b, hvc, hwb, hbd c b hvc hwb hstab, by simpa only [neg_zero] using hstab 0⟩
  · rintro ⟨c, b, hvc, hwb, hbd, htend⟩
    obtain ⟨L, -, -, a, ha_img, ha_dist, -⟩ := hstrip v c hvc
    have hc_mem : c ∈ a '' Icc 0 L := by
      rw [ha_img]
      refine ⟨⟨v, hvc⟩, ⟨0, fun t ↦ ?_⟩, ?_⟩
      · have hd := diskDist_eq_dist g p hp ⟨c t, hvc.2.1 ⟨t, rfl⟩⟩ ⟨c t, hvc.2.1 ⟨t, rfl⟩⟩
        change d (c t) (c t) = _ at hd
        dsimp only [d] at hd ⊢
        rw [hd, dist_self]
      · obtain ⟨x_c, v_c, -, -, hvc_norm, hc_eq⟩ :=
          (lifts_iff_universalCover_geodesic g p hp v c).mp hvc
        refine tendsto_const_nhds.congr' ?_
        filter_upwards [eventually_ge_atTop (0 : ℝ)] with t ht
        have hd := diskDist_eq_dist g p hp ⟨c 0, hvc.2.1 ⟨0, rfl⟩⟩ ⟨c t, hvc.2.1 ⟨t, rfl⟩⟩
        change d (c 0) (c t) = _ at hd
        have hΦ0 : Φ_cov ⟨c 0, hvc.2.1 ⟨0, rfl⟩⟩ = riemannianExp IB U x_c ((0 : ℝ) • v_c) := by
          rw [show (⟨c 0, hvc.2.1 ⟨0, rfl⟩⟩ : 𝔻) = Φ_cov.symm _ from Subtype.ext (hc_eq 0),
            Homeomorph.apply_symm_apply]
        have hΦt : Φ_cov ⟨c t, hvc.2.1 ⟨t, rfl⟩⟩ = riemannianExp IB U x_c (t • v_c) := by
          rw [show (⟨c t, hvc.2.1 ⟨t, rfl⟩⟩ : 𝔻) = Φ_cov.symm _ from Subtype.ext (hc_eq t),
            Homeomorph.apply_symm_apply]
        dsimp only [d] at hd ⊢
        rw [hd, hΦ0, hΦt, dist_geodesic_universalCover g (p 0) hf x_c v_c hvc_norm,
          zero_sub, abs_neg, abs_of_nonneg ht, sub_self]
    have hb_mem : b ∈ a '' Icc 0 L := by rw [ha_img]; exact ⟨⟨w, hwb⟩, hbd, htend⟩
    obtain ⟨s_c, hs_c, hsc_eq⟩ := hc_mem
    obtain ⟨s_b, hs_b, hsb_eq⟩ := hb_mem
    have hstab_cb : stable c b := fun u ↦ by
      refine (tendsto_sqrt_sq_add_sub_sq_sub (s_b - s_c) u).congr fun t ↦ ?_
      have hdist := ha_dist s_b hs_b s_c hs_c u t
      dsimp only at hdist
      dsimp only [d]
      rw [← hsb_eq, ← hsc_eq, hdist]
    refine ⟨⟨c, b, hvc, hwb, hstab_cb⟩, fun c' b' hvc' hwb' hstab' ↦ ?_⟩
    obtain ⟨h₁, hh₁⟩ := hdeck_between_lifts hvc' hvc
    set b'' : ℝ → ℂ := fun t ↦ deckℂ h₁ (b' t)
    have hb''_lift : lifts w b'' := hdeckℂ_lifts h₁ hwb'
    have hb''_stab : stable c b'' := fun u ↦ by
      refine (hstab' u).congr fun t ↦ ?_
      have hd := hdeckℂ_d h₁ (hwb'.2.1 ⟨u, rfl⟩) (hvc'.2.1 ⟨t, rfl⟩)
      change d (deckℂ h₁ (b' u)) (deckℂ h₁ (c' t)) = d (b' u) (c' t) at hd
      rw [← hh₁ t, hd]
    have hb''_eq_b : ∀ t : ℝ, b'' t = b t :=
      unique_stable_lift g p hp hχ hf hvc hb''_lift hwb hb''_stab hstab_cb
    obtain ⟨C, hC⟩ := hbd
    refine ⟨C, fun t ↦ ?_⟩
    have hd := hdeckℂ_d h₁ (hvc'.2.1 ⟨t, rfl⟩) (hwb'.2.1 ⟨t, rfl⟩)
    change d (deckℂ h₁ (c' t)) (deckℂ h₁ (b' t)) = d (c' t) (b' t) at hd
    rw [← hd, hh₁ t]
    change d (c t) (b'' t) ≤ C
    rw [hb''_eq_b t]
    exact hC t

end GrassmannianYangyang.Library.Dynamics
