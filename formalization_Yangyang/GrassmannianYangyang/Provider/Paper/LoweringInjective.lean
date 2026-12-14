module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
import GrassmannianYangyang.Frozen.Paper.ExternalBLPGenusZero
import GrassmannianYangyang.Provider.Paper.LoweringInjective.ChartDistribution
import GrassmannianYangyang.Provider.Paper.LoweringInjective.EllipticRegularity
import GrassmannianYangyang.Provider.Paper.LoweringInjective.LiouvilleDensity
import GrassmannianPorted.Geometry.Manifold.Riemannian.UnitTangent.Compact
import GrassmannianPorted.Paper.Definitions.Fourier.Bump
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.MeasureTheory.Function.Jacobian

/-!
# Injectivity of the positive-degree lowering operator on the two-sphere (`GE-S6-inject`)

Glues the local smooth densities from `EllipticRegularity` using the Jacobian transformation of
`chartDensity` in `LiouvilleDensity` into a global smooth function `F : UnitSphere g → ℂ`,
transfers the weak vertical-mode and lowering equations to pointwise PDEs on `F` via
divergence-free integration by parts, applies `GE-X-BLP-genusZero` (`externalBLPGenusZero`) to
force `F = 0` for `k ≥ 1`, and concludes `w f = 0` for every smooth test `f` by a finite smooth
partition of unity.
-/

@[expose] public noncomputable section

open Bundle Classical Filter MeasureTheory Module Real Set TauCeti TauCeti.Manifold
open TopologicalSpace VectorField
open scoped ContDiff Distributions Manifold RealInnerProductSpace Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider.LoweringInjective

open GrassmannianEquidistribution GrassmannianEquidistribution.Surface
open GrassmannianEquidistribution.Microlocal

universe u v

section Assembly

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

/-! ### Test-function separation and chart-overlap pullback -/

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
private lemma eq_zero_of_integral_test_eq_zero [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {V : Set ℰ} (hV : IsOpen V) (hVc : V ⊆ c.target ι)
    {g : ℰ → ℂ} (hg : ContinuousOn g V)
    (hzero : ∀ φ : 𝓓(chartOpens c, ℝ), tsupport (φ : ℰ → ℝ) ⊆ V →
      ∫ y : ℰ, (φ y : ℂ) * g y = 0)
    {w₀ : ℰ} (hw₀ : w₀ ∈ V) :
    g w₀ = 0 := by
  by_contra hg0
  let a : ℂ := starRingEnd ℂ (g w₀)
  let h : ℰ → ℝ := fun y ↦ (a * g y).re
  have hw_pos : 0 < h w₀ := by
    have : h w₀ = Complex.normSq (g w₀) := by
      simp [h, a, Complex.normSq_apply]
    rw [this]
    exact Complex.normSq_pos.mpr hg0
  have hh_cont : ContinuousAt h w₀ :=
    Complex.continuous_re.continuousAt.comp
      (continuousAt_const.mul (hg.continuousAt (hV.mem_nhds hw₀)))
  have hnhds : {y : ℰ | y ∈ V ∧ h w₀ / 2 ≤ h y} ∈ 𝓝 w₀ :=
    inter_mem (hV.mem_nhds hw₀) (hh_cont.eventually (Ici_mem_nhds (half_lt_self hw_pos)))
  obtain ⟨r, hr, hrsub⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hnhds
  let ρ : ContDiffBump w₀ := ⟨r / 2, r, by positivity, by linarith⟩
  have htsupp : tsupport (ρ : ℰ → ℝ) ⊆ V := by
    rw [ρ.tsupport_eq]
    exact fun y hy ↦ (hrsub hy).1
  let φ : 𝓓(chartOpens c, ℝ) :=
    ⟨ρ, ρ.contDiff, ρ.hasCompactSupport, htsupp.trans hVc⟩
  have hint0 : ∫ y : ℰ, (φ y : ℂ) * g y = 0 := hzero φ htsupp
  have hre0 : ∫ y : ℰ, φ y * h y = 0 := by
    have hint_ag : Integrable (fun y : ℰ ↦ a * ((φ y : ℂ) * g y)) := by
      have hcont : Continuous (fun y : ℰ ↦ a * ((φ y : ℂ) * g y)) := by
        rw [continuous_iff_continuousAt]; intro y
        by_cases hy : y ∈ V
        · exact continuousAt_const.mul
            ((Complex.ofRealCLM.continuous.continuousAt.comp φ.contDiff.continuous.continuousAt).mul
              (hg.continuousAt (hV.mem_nhds hy)))
        · have hnot : y ∉ tsupport (φ : ℰ → ℝ) := fun hm ↦ hy (htsupp hm)
          refine (continuousAt_const (y := (0 : ℂ))).congr ?_
          filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hnot] with u hu
          simp [hu]
      refine hcont.integrable_of_hasCompactSupport
        (HasCompactSupport.of_support_subset_isCompact φ.hasCompactSupport.isCompact fun y hy ↦ ?_)
      by_contra hnot
      have h0 : φ y = 0 := (notMem_tsupport_iff_eventuallyEq.mp
        (fun hm ↦ hnot (by simpa using hm))).self_of_nhds
      exact hy (by simp [h0])
    have hmul : ∫ y : ℰ, a * ((φ y : ℂ) * g y) = 0 := by
      rw [integral_const_mul, hint0, mul_zero]
    have hre := congrArg Complex.reCLM hmul
    rw [map_zero, ← Complex.reCLM.integral_comp_comm hint_ag] at hre
    refine Eq.trans (integral_congr_ae (Eventually.of_forall fun y ↦ ?_)) hre
    dsimp only [h, Function.comp_apply, Complex.reCLM_apply]
    have : a * ((φ y : ℂ) * g y) = (φ y : ℂ) * (a * g y) := by ring
    rw [this]; simp [Complex.mul_re]
  have hnonneg : ∀ y : ℰ, 0 ≤ φ y * h y := fun y ↦ by
    by_cases hy : y ∈ Metric.closedBall w₀ r
    · exact mul_nonneg ρ.nonneg (le_trans (by positivity) (hrsub hy).2)
    · have hnot : y ∉ tsupport (ρ : ℰ → ℝ) := by rwa [ρ.tsupport_eq]
      have h0 : φ y = 0 := (notMem_tsupport_iff_eventuallyEq.mp hnot).self_of_nhds
      simp [h0]
  have hint_rh : Integrable (fun y : ℰ ↦ φ y * h y) := by
    have hcont : Continuous (fun y : ℰ ↦ φ y * h y) := by
      rw [continuous_iff_continuousAt]; intro y
      by_cases hy : y ∈ V
      · exact φ.contDiff.continuous.continuousAt.mul
          (Complex.continuous_re.continuousAt.comp
            (continuousAt_const.mul (hg.continuousAt (hV.mem_nhds hy))))
      · have hnot : y ∉ tsupport (φ : ℰ → ℝ) := fun hm ↦ hy (htsupp hm)
        refine (continuousAt_const (y := (0 : ℝ))).congr ?_
        filter_upwards [notMem_tsupport_iff_eventuallyEq.mp hnot] with u hu; simp [hu]
    refine hcont.integrable_of_hasCompactSupport
      (HasCompactSupport.of_support_subset_isCompact φ.hasCompactSupport.isCompact fun y hy ↦ ?_)
    by_contra hnot
    have h0 : φ y = 0 := (notMem_tsupport_iff_eventuallyEq.mp
      (fun hm ↦ hnot (by simpa using hm))).self_of_nhds
    exact hy (by simp [h0])
  have hle1 : ∫ y in Metric.ball w₀ (r / 2), φ y * h y ≤ ∫ y : ℰ, φ y * h y :=
    setIntegral_le_integral hint_rh (Eventually.of_forall hnonneg)
  have hle2 : ∫ _ in Metric.ball w₀ (r / 2), (h w₀ / 2) ≤
      ∫ y in Metric.ball w₀ (r / 2), φ y * h y := by
    refine setIntegral_mono_on (integrableOn_const (hs := measure_ball_lt_top.ne))
      hint_rh.integrableOn Metric.isOpen_ball.measurableSet fun y hy ↦ ?_
    have hcb : y ∈ Metric.closedBall w₀ (r / 2) := Metric.ball_subset_closedBall hy
    have hφ1 : φ y = 1 := ρ.one_of_mem_closedBall hcb
    have hcb_r : y ∈ Metric.closedBall w₀ r :=
      Metric.closedBall_subset_closedBall (by linarith) hcb
    rw [hφ1, one_mul]
    exact (hrsub hcb_r).2
  have hpos_int : 0 < ∫ _ in Metric.ball w₀ (r / 2), (h w₀ / 2) := by
    rw [setIntegral_const, smul_eq_mul]
    have hvol : 0 < (volume (Metric.ball w₀ (r / 2))).toReal :=
      ENNReal.toReal_pos (Metric.measure_ball_pos volume w₀ (by positivity)).ne'
        measure_ball_lt_top.ne
    exact mul_pos hvol (half_pos hw_pos)
  linarith

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma exists_pullback_chartTest {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c₁ c₂ : AngularFrame o ∞) (φ : 𝓓(chartOpens c₁, ℝ))
    (hsupp : tsupport (φ : ℰ → ℝ) ⊆ ((c₁.chart ι).symm.trans (c₂.chart ι)).source) :
    ∃ ψ : 𝓓(chartOpens c₂, ℝ),
      tsupport (ψ : ℰ → ℝ) ⊆ ((c₁.chart ι).symm.trans (c₂.chart ι)) '' tsupport (φ : ℰ → ℝ) ∧
      (∀ u ∈ ((c₁.chart ι).symm.trans (c₂.chart ι)).target,
        ψ u = φ (((c₁.chart ι).symm.trans (c₂.chart ι)).symm u)) ∧
      extendChartTest c₂ ψ = extendChartTest c₁ φ := by
  let τ := (c₁.chart ι).symm.trans (c₂.chart ι)
  let g : ℰ → ℝ := fun u ↦ if u ∈ τ.target then φ (τ.symm u) else 0
  have hK : IsCompact (τ '' tsupport (φ : ℰ → ℝ)) :=
    φ.hasCompactSupport.isCompact.image_of_continuousOn (τ.continuousOn.mono hsupp)
  have htsupp : tsupport g ⊆ τ '' tsupport (φ : ℰ → ℝ) := by
    refine closure_minimal ?_ hK.isClosed
    intro u hu
    have hut : u ∈ τ.target := by
      by_contra h; exact hu (by simp [g, h])
    refine ⟨τ.symm u, subset_tsupport _ ?_, τ.right_inv hut⟩
    simpa [g, hut] using hu
  have hK_sub : τ '' tsupport (φ : ℰ → ℝ) ⊆ c₂.target ι := by
    rintro _ ⟨y, hy, rfl⟩
    exact (τ.map_source (hsupp hy)).1
  have hg_cd : ContDiff ℝ ∞ g := by
    rw [contDiff_iff_contDiffAt]; intro u
    by_cases hu : u ∈ τ.target
    · have hτinv : ContDiffAt ℝ ∞ τ.symm u := by
        have hu' : u ∈ ((c₂.chart ι).symm.trans (c₁.chart ι)).source := ⟨hu.1, hu.2⟩
        have hcd := c₂.change_regular ι c₁ hu'
        exact hcd.congr_of_eventuallyEq (Eventually.of_forall fun x ↦ by simp [τ])
      refine (φ.contDiff.contDiffAt.comp u hτinv).congr_of_eventuallyEq ?_
      filter_upwards [τ.open_target.mem_nhds hu] with x hx; simp [g, hx]
    · have hnot : u ∉ tsupport g := fun hm ↦ by
        obtain ⟨y, hy, rfl⟩ := htsupp hm
        exact hu (τ.map_source (hsupp hy))
      refine (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq ?_
      exact notMem_tsupport_iff_eventuallyEq.mp hnot
  let ψ : 𝓓(chartOpens c₂, ℝ) :=
    ⟨g, hg_cd, HasCompactSupport.of_support_subset_isCompact hK
      (subset_tsupport g |>.trans htsupp), htsupp.trans hK_sub⟩
  refine ⟨ψ, htsupp, fun u hu ↦ by
    have hu' : u ∈ τ.target := hu
    change (if u ∈ τ.target then φ (τ.symm u) else 0) = _
    simp [hu']; rfl, ?_⟩
  funext z
  by_cases hz2 : z ∈ c₂.source
  · by_cases hz1 : z ∈ c₁.source
    · have hu : c₂.chart ι z ∈ τ.target :=
        ⟨c₂.read_mem ι hz2, by show (c₂.chart ι).symm (c₂.chart ι z) ∈ c₁.source
                               rwa [(c₂.chart ι).left_inv hz2]⟩
      have hsym : τ.symm (c₂.chart ι z) = c₁.chart ι z := by
        change c₁.chart ι ((c₂.chart ι).symm (c₂.chart ι z)) = _
        rw [(c₂.chart ι).left_inv hz2]
      change (if z ∈ c₂.source then ((g (c₂.chart ι z) : ℝ) : ℂ) else 0) = _
      simp [extendChartTest, hz1, hz2, g, hu, hsym]
    · have hu : c₂.chart ι z ∉ τ.target := fun hm ↦ by
        have h1 : (c₂.chart ι).symm (c₂.chart ι z) ∈ c₁.source := hm.2
        rw [(c₂.chart ι).left_inv hz2] at h1
        exact hz1 h1
      change (if z ∈ c₂.source then ((g (c₂.chart ι z) : ℝ) : ℂ) else 0) = _
      simp [extendChartTest, hz1, hz2, g, hu]
  · by_cases hz1 : z ∈ c₁.source
    · have hnot : c₁.chart ι z ∉ tsupport (φ : ℰ → ℝ) := fun hm ↦ by
        have hmem : (c₁.chart ι).symm (c₁.chart ι z) ∈ c₂.source := (hsupp hm).2
        rw [(c₁.chart ι).left_inv hz1] at hmem
        exact hz2 hmem
      have h0 : φ (c₁.chart ι z) = 0 := (notMem_tsupport_iff_eventuallyEq.mp hnot).self_of_nhds
      simp [extendChartTest, hz1, hz2, h0]
    · simp [extendChartTest, hz1, hz2]

/-! ### Local smooth representative, overlap gluing, and global smooth function -/

omit [CompactSpace M] [SecondCountableTopology M] in
private lemma local_density_overlap_eq [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} {w : (SM → ℂ) → ℂ}
    {c₁ c₂ : AngularFrame o ∞} {V₁ V₂ : Set ℰ}
    (hV₁ : IsOpen V₁) (hV₁c : V₁ ⊆ c₁.target ι)
    (hV₂ : IsOpen V₂) (hV₂c : V₂ ⊆ c₂.target ι)
    {F₁ F₂ : ℰ → ℂ} (hF₁ : ContDiffOn ℝ ∞ F₁ V₁) (hF₂ : ContDiffOn ℝ ∞ F₂ V₂)
    (hrep₁ : ∀ φ : 𝓓(chartOpens c₁, ℝ), tsupport (φ : ℰ → ℝ) ⊆ V₁ →
      w (extendChartTest c₁ φ) = ∫ y : ℰ, (φ y : ℂ) * F₁ y * (chartDensity c₁ y : ℂ))
    (hrep₂ : ∀ ψ : 𝓓(chartOpens c₂, ℝ), tsupport (ψ : ℰ → ℝ) ⊆ V₂ →
      w (extendChartTest c₂ ψ) = ∫ u : ℰ, (ψ u : ℂ) * F₂ u * (chartDensity c₂ u : ℂ))
    {z : SM} (hz₁ : z ∈ (c₁.chart ι).symm '' V₁) (hz₂ : z ∈ (c₂.chart ι).symm '' V₂) :
    F₁ (c₁.chart ι z) = F₂ (c₂.chart ι z) := by
  let τ := (c₁.chart ι).symm.trans (c₂.chart ι)
  obtain ⟨y₁, hy₁V, rfl⟩ := hz₁
  obtain ⟨y₂, hy₂V, heqz⟩ := hz₂
  have hz1s : (c₁.chart ι).symm y₁ ∈ c₁.source := (c₁.chart ι).map_target (hV₁c hy₁V)
  have hz2s : (c₁.chart ι).symm y₁ ∈ c₂.source := by
    rw [← heqz]; exact (c₂.chart ι).map_target (hV₂c hy₂V)
  have hy1_eq : c₁.chart ι ((c₁.chart ι).symm y₁) = y₁ := (c₁.chart ι).right_inv (hV₁c hy₁V)
  have hy2_eq : c₂.chart ι ((c₁.chart ι).symm y₁) = y₂ := by
    rw [← heqz, (c₂.chart ι).right_inv (hV₂c hy₂V)]
  have hτ_y1 : τ y₁ = y₂ := by
    change c₂.chart ι ((c₁.chart ι).symm y₁) = y₂; exact hy2_eq
  rw [hy1_eq, hy2_eq, ← hτ_y1]
  let W : Set ℰ := V₁ ∩ τ.source ∩ τ ⁻¹' V₂
  have hW_open : IsOpen W := by
    have hpre : IsOpen (τ.source ∩ τ ⁻¹' V₂) :=
      τ.continuousOn.isOpen_inter_preimage τ.open_source hV₂
    simpa [W, Set.inter_assoc] using hV₁.inter hpre
  have hy1W : y₁ ∈ W := ⟨⟨hy₁V, ⟨hV₁c hy₁V, hz2s⟩⟩, by rw [Set.mem_preimage, hτ_y1]; exact hy₂V⟩
  have hW_V1 : W ⊆ V₁ := fun _ h ↦ h.1.1
  have hW_src : W ⊆ τ.source := fun _ h ↦ h.1.2
  have hW_V2 : τ '' W ⊆ V₂ := by rintro _ ⟨y, hy, rfl⟩; exact hy.2
  have hg_cont : ContinuousOn (fun y : ℰ ↦ (F₁ y - F₂ (τ y)) * (chartDensity c₁ y : ℂ)) W := by
    refine ((hF₁.continuousOn.mono hW_V1).sub
      (hF₂.continuousOn.comp (τ.continuousOn.mono hW_src) (fun _ h ↦ h.2))).mul
      (Complex.ofRealCLM.continuous.comp_continuousOn
        ((contDiffOn_chartDensity c₁).continuousOn.mono (hW_V1.trans hV₁c)))
  have hzero : ∀ φ : 𝓓(chartOpens c₁, ℝ), tsupport (φ : ℰ → ℝ) ⊆ W →
      ∫ y : ℰ, (φ y : ℂ) * ((F₁ y - F₂ (τ y)) * (chartDensity c₁ y : ℂ)) = 0 := by
    intro φ hφW
    obtain ⟨ψ, hψsupp, hψeq, hext⟩ := exists_pullback_chartTest c₁ c₂ φ (hφW.trans hW_src)
    have hψV2 : tsupport (ψ : ℰ → ℝ) ⊆ V₂ := (Set.image_mono hφW).trans hW_V2 |> hψsupp.trans
    have heq_w : ∫ y : ℰ, (φ y : ℂ) * F₁ y * (chartDensity c₁ y : ℂ) =
        ∫ u : ℰ, (ψ u : ℂ) * F₂ u * (chartDensity c₂ u : ℂ) := by
      rw [← hrep₁ φ (hφW.trans hW_V1), ← hext, hrep₂ ψ hψV2]
    have hjac : ∫ u : ℰ, (ψ u : ℂ) * F₂ u * (chartDensity c₂ u : ℂ) =
        ∫ y : ℰ, (φ y : ℂ) * F₂ (τ y) * (chartDensity c₁ y : ℂ) := by
      have hset1 : ∫ u : ℰ, (ψ u : ℂ) * F₂ u * (chartDensity c₂ u : ℂ) =
          ∫ u in τ '' W, (ψ u : ℂ) * F₂ u * (chartDensity c₂ u : ℂ) := by
        symm
        refine setIntegral_eq_integral_of_forall_compl_eq_zero fun u hu ↦ ?_
        have hnot : u ∉ tsupport (ψ : ℰ → ℝ) := fun hm ↦ hu ((Set.image_mono hφW) (hψsupp hm))
        have h0 : ψ u = 0 := (notMem_tsupport_iff_eventuallyEq.mp hnot).self_of_nhds
        simp [h0]
      have hset2 : ∫ y : ℰ, (φ y : ℂ) * F₂ (τ y) * (chartDensity c₁ y : ℂ) =
          ∫ y in W, (φ y : ℂ) * F₂ (τ y) * (chartDensity c₁ y : ℂ) := by
        symm
        refine setIntegral_eq_integral_of_forall_compl_eq_zero fun y hy ↦ ?_
        have hnot : y ∉ tsupport (φ : ℰ → ℝ) := fun hm ↦ hy (hφW hm)
        have h0 : φ y = 0 := (notMem_tsupport_iff_eventuallyEq.mp hnot).self_of_nhds
        simp [h0]
      rw [hset1, hset2, MeasureTheory.integral_image_eq_integral_abs_det_fderiv_smul volume
        hW_open.measurableSet
        (fun y hy ↦ ((c₁.change_regular ι c₂ (hW_src hy)).differentiableAt
          (by simp)).hasFDerivAt.hasFDerivWithinAt)
        (τ.injOn.mono hW_src)]
      refine setIntegral_congr_fun hW_open.measurableSet fun y hy ↦ ?_
      have hψy : ψ (τ y) = φ y := by
        rw [hψeq (τ y) (τ.map_source (hW_src hy)), τ.left_inv (hW_src hy)]
      have hρ := chartDensity_change c₁ c₂ (hW_src hy)
      rw [hψy, Complex.real_smul, hρ]
      push_cast; ring
    rw [hjac] at heq_w
    have hρC : ContinuousOn (fun y : ℰ ↦ (chartDensity c₁ y : ℂ)) W :=
      Complex.ofRealCLM.continuous.comp_continuousOn
        ((contDiffOn_chartDensity c₁).continuousOn.mono (hW_V1.trans hV₁c))
    have hφC : ContinuousOn (fun y : ℰ ↦ (φ y : ℂ)) W :=
      (Complex.ofRealCLM.continuous.comp φ.contDiff.continuous).continuousOn
    have hint1 : Integrable (fun y : ℰ ↦ (φ y : ℂ) * F₁ y * (chartDensity c₁ y : ℂ)) :=
      integrable_of_continuousOn_support_subset hW_open φ.hasCompactSupport.isCompact hφW
        ((hφC.mul (hF₁.continuousOn.mono hW_V1)).mul hρC)
        (fun y hy ↦ by simp [(notMem_tsupport_iff_eventuallyEq.mp hy).self_of_nhds])
    have hint2 : Integrable (fun y : ℰ ↦ (φ y : ℂ) * F₂ (τ y) * (chartDensity c₁ y : ℂ)) :=
      integrable_of_continuousOn_support_subset hW_open φ.hasCompactSupport.isCompact hφW
        ((hφC.mul (hF₂.continuousOn.comp (τ.continuousOn.mono hW_src) fun _ h ↦ h.2)).mul hρC)
        (fun y hy ↦ by simp [(notMem_tsupport_iff_eventuallyEq.mp hy).self_of_nhds])
    have hdiff := integral_sub hint1 hint2
    rw [heq_w, sub_self] at hdiff
    refine (integral_congr_ae (Eventually.of_forall fun y ↦ ?_)).trans hdiff
    ring
  have hres := eq_zero_of_integral_test_eq_zero c₁ hW_open (hW_V1.trans hV₁c) hg_cont hzero hy1W
  have hρ_ne : (chartDensity c₁ y₁ : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (chartDensity_pos c₁ (hV₁c hy₁V)).ne'
  exact sub_eq_zero.mp ((mul_eq_zero.mp hres).resolve_right hρ_ne)

/-- Local representation package around a point `a : SM`. -/
private structure LocalRep [MeasurableSpace ℰ] [BorelSpace ℰ]
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (w : (SM → ℂ) → ℂ) (a : SM) where
  c : AngularFrame o ∞
  ha : a ∈ c.source
  V : Set ℰ
  hV : IsOpen V
  haV : c.chart ι a ∈ V
  hVc : V ⊆ c.target ι
  F_loc : ℰ → ℂ
  hF_loc : ContDiffOn ℝ ∞ F_loc V
  hrep : ∀ φ : 𝓓(chartOpens c, ℝ), tsupport (φ : ℰ → ℝ) ⊆ V →
    w (extendChartTest c φ) = ∫ y : ℰ, (φ y : ℂ) * F_loc y * (chartDensity c y : ℂ)

omit [SecondCountableTopology M] in
private lemma exists_localRep [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} {k : ℤ} {w : (SM → ℂ) → ℂ}
    (hw : IsDistribution o w) (hmode : HasMode o w k w)
    (hlow : ∀ f : SM → ℂ, SmoothTest o f →
      w (fun z ↦ (flowDerivative f z + Complex.I * horizontalDerivative o f z) / 2) = 0)
    (a : SM) :
    Nonempty (LocalRep o w a) := by
  obtain ⟨c, ha, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o a
  have haw : c.chart ι a ∈ c.target ι := c.read_mem ι ha
  obtain ⟨V, hV, haV, hVc, f_loc, hf_loc, hrep⟩ :=
    exists_local_smooth_density_in_chart hw hmode hlow c haw
  let F_loc : ℰ → ℂ := fun y ↦ f_loc y * (chartDensity c y : ℂ)⁻¹
  have hF_loc : ContDiffOn ℝ ∞ F_loc V := by
    have hρC : ContDiffOn ℝ ∞ (fun y ↦ (chartDensity c y : ℂ)) V :=
      Complex.ofRealCLM.contDiff.comp_contDiffOn ((contDiffOn_chartDensity c).mono hVc)
    refine hf_loc.mul (hρC.inv fun y hy ↦ ?_)
    exact Complex.ofReal_ne_zero.mpr (chartDensity_pos c (hVc hy)).ne'
  refine ⟨⟨c, ha, V, hV, haV, hVc, F_loc, hF_loc, fun φ hφ ↦ ?_⟩⟩
  rw [hrep φ hφ]
  refine integral_congr_ae (Eventually.of_forall fun y ↦ ?_)
  dsimp only [F_loc]
  by_cases hy : y ∈ V
  · have hρ : (chartDensity c y : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (chartDensity_pos c (hVc hy)).ne'
    rw [Complex.real_smul, mul_assoc, mul_assoc, inv_mul_cancel₀ hρ, mul_one]
  · have hnot : y ∉ tsupport (φ : ℰ → ℝ) := fun hm ↦ hy (hφ hm)
    have h0 : φ y = 0 := (notMem_tsupport_iff_eventuallyEq.mp hnot).self_of_nhds
    simp [h0]

/-! ### Pointwise PDEs for the glued smooth function `F` -/

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] [SecondCountableTopology M] in
private lemma chartTest_deriv_field {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {V : Set ℰ} (hVc : V ⊆ c.target ι)
    (φ : 𝓓(chartOpens c, ℝ)) (hφV : tsupport (φ : ℰ → ℝ) ⊆ V)
    (Y : ℰ → ℰ) (hY : ContDiffOn ℝ ∞ Y (c.target ι))
    (D : (SM → ℂ) → SM → ℂ)
    (hD_in : ∀ z ∈ c.source,
      D (extendChartTest c φ) z =
        fderiv ℝ (extendChartTest c φ ∘ (c.chart ι).symm) (c.chart ι z) (Y (c.chart ι z)))
    (hD_out : ∀ z ∉ c.source, D (extendChartTest c φ) z = 0) :
    ∃ ψ : 𝓓(chartOpens c, ℝ),
      tsupport (ψ : ℰ → ℝ) ⊆ V ∧
      (∀ y ∈ c.target ι, ψ y = fderiv ℝ (φ : ℰ → ℝ) y (Y y)) ∧
      D (extendChartTest c φ) = extendChartTest c ψ := by
  let g : ℰ → ℝ := fun y ↦ if y ∈ c.target ι then fderiv ℝ (φ : ℰ → ℝ) y (Y y) else 0
  have htsupp : tsupport g ⊆ tsupport (φ : ℰ → ℝ) := by
    refine closure_minimal ?_ (isClosed_tsupport _)
    intro y hy
    by_contra hnot
    have hdf : fderiv ℝ (φ : ℰ → ℝ) y = 0 := by
      rw [(notMem_tsupport_iff_eventuallyEq.mp hnot).fderiv_eq]; simp
    exact hy (by simp [g, hdf])
  have hg_cd : ContDiff ℝ ∞ g := by
    rw [contDiff_iff_contDiffAt]; intro y
    by_cases hy : y ∈ c.target ι
    · refine ((φ.contDiff.fderiv_right (by simp)).contDiffAt.clm_apply
        (hY.contDiffAt ((c.open_target ι).mem_nhds hy))).congr_of_eventuallyEq ?_
      filter_upwards [(c.open_target ι).mem_nhds hy] with u hu; simp [g, hu]
    · have hnot : y ∉ tsupport (φ : ℰ → ℝ) := fun hm ↦ hy (φ.tsupport_subset hm)
      refine (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq ?_
      filter_upwards [(isClosed_tsupport _).isOpen_compl.mem_nhds hnot] with u hu
      have hdf : fderiv ℝ (φ : ℰ → ℝ) u = 0 := by
        rw [(notMem_tsupport_iff_eventuallyEq.mp hu).fderiv_eq]; simp
      simp [g, hdf]
  let ψ : 𝓓(chartOpens c, ℝ) :=
    ⟨g, hg_cd, φ.hasCompactSupport.of_isClosed_subset (isClosed_tsupport _) htsupp,
      htsupp.trans (hφV.trans hVc)⟩
  refine ⟨ψ, htsupp.trans hφV, fun y hy ↦ by change g y = _; simp [g, hy], ?_⟩
  funext z
  by_cases hz : z ∈ c.source
  · rw [hD_in z hz]
    have hchart : (extendChartTest c φ ∘ (c.chart ι).symm) =ᶠ[𝓝 (c.chart ι z)]
        (fun y : ℰ ↦ ((φ y : ℝ) : ℂ)) := by
      filter_upwards [(c.open_target ι).mem_nhds (c.read_mem ι hz)] with y hy
      exact extendChartTest_chart_symm c φ hy
    rw [hchart.fderiv_eq]
    have hcomp := (Complex.ofRealCLM.hasFDerivAt (x := φ (c.chart ι z))).comp (c.chart ι z)
      (φ.contDiff.differentiable (by simp) _).hasFDerivAt
    have hzt : c.chart ι z ∈ c.target ι := c.read_mem ι hz
    change fderiv ℝ (Complex.ofRealCLM ∘ (φ : ℰ → ℝ)) (c.chart ι z) (Y (c.chart ι z)) =
      if z ∈ c.source then ((g (c.chart ι z) : ℝ) : ℂ) else 0
    rw [hcomp.fderiv]
    simp [g, hz, hzt]
  · rw [hD_out z hz]
    simp [extendChartTest, hz]

omit [SecondCountableTopology M] in
private lemma global_vertical_pde_at [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} {k : ℤ} {w : (SM → ℂ) → ℂ}
    (hw : IsDistribution o w) (hmode : HasMode o w k w)
    {F : SM → ℂ} (hF : SmoothTest o F) {a : SM} (R : LocalRep o w a)
    (hagree : ∀ y ∈ R.V, R.F_loc y = F ((R.c.chart ι).symm y)) :
    verticalDerivative o F a = Complex.I * (k : ℂ) * F a := by
  let c := R.c
  let Fc : ℰ → ℂ := F ∘ (c.chart ι).symm
  have hFc_cd : ContDiffOn ℝ ∞ Fc R.V := R.hF_loc.congr fun y hy ↦ (hagree y hy).symm
  have hρC : ContinuousOn (fun y : ℰ ↦ (chartDensity c y : ℂ)) R.V :=
    Complex.ofRealCLM.continuous.comp_continuousOn
      ((contDiffOn_chartDensity c).continuousOn.mono R.hVc)
  have hVFc : ContinuousOn (fun y ↦ fderiv ℝ Fc y (ι (0, 1))) R.V := fun y hy ↦
    (((hFc_cd.contDiffAt (R.hV.mem_nhds hy)).fderiv_right (m := (0 : ℕ∞ω))
      (by norm_num)).continuousAt.clm_apply continuousAt_const).continuousWithinAt
  have hrepF (φ : 𝓓(chartOpens c, ℝ)) (hφV : tsupport (φ : ℰ → ℝ) ⊆ R.V) :
      w (extendChartTest c φ) = ∫ y : ℰ, (φ y : ℂ) * Fc y * (chartDensity c y : ℂ) := by
    rw [R.hrep φ hφV]
    refine integral_congr_ae (Eventually.of_forall fun y ↦ ?_)
    dsimp only [Fc]
    by_cases hy : y ∈ R.V
    · rw [hagree y hy]; rfl
    · simp [(notMem_tsupport_iff_eventuallyEq.mp fun hm ↦ hy (hφV hm)).self_of_nhds]
  let gV : ℰ → ℂ := fun y ↦ (-fderiv ℝ Fc y (ι (0, 1)) + Complex.I * (k : ℂ) * Fc y) *
    (chartDensity c y : ℂ)
  have hgV_cont : ContinuousOn gV R.V :=
    (hVFc.neg.add (continuousOn_const.mul hFc_cd.continuousOn)).mul hρC
  have hV_zero : ∀ φ : 𝓓(chartOpens c, ℝ), tsupport (φ : ℰ → ℝ) ⊆ R.V →
      ∫ y : ℰ, (φ y : ℂ) * gV y = 0 := by
    intro φ hφV
    obtain ⟨ψV, hψV_supp, hψV_eq, hV_ext⟩ := chartTest_deriv_field c R.hVc φ hφV
      (fun _ ↦ ι (0, 1)) contDiffOn_const (verticalDerivative o)
      (fun z hz ↦ verticalDerivative_chart c (smoothTest_extendChartTest c φ) hz)
      (fun z hz ↦ (derivs_extendChartTest_zero_outside c φ hz).1)
    have hweak := weak_vertical_mode_eq hw hmode (smoothTest_extendChartTest c φ)
    rw [hV_ext, hw.1 _ _ (smoothTest_extendChartTest c ψV)
        ((smoothTest_const _).mul (smoothTest_extendChartTest c φ)),
      hw.2.1 (Complex.I * (k : ℂ)) _ (smoothTest_extendChartTest c φ),
      hrepF ψV hψV_supp, hrepF φ hφV] at hweak
    have hmatch : ∫ y : ℰ, (ψV y : ℂ) * Fc y * (chartDensity c y : ℂ) =
        ∫ y : ℰ, ((fderiv ℝ (φ : ℰ → ℝ) y (ι (0, 1)) : ℝ) : ℂ) *
          Fc y * (chartDensity c y : ℂ) := by
      refine integral_congr_ae (Eventually.of_forall fun y ↦ ?_)
      dsimp only
      by_cases hy : y ∈ c.target ι
      · rw [hψV_eq y hy]
      · have h0 : ψV y = 0 :=
          (notMem_tsupport_iff_eventuallyEq.mp fun hm ↦ hy (R.hVc (hψV_supp hm))).self_of_nhds
        have hdf : fderiv ℝ (φ : ℰ → ℝ) y = 0 := by
          rw [(notMem_tsupport_iff_eventuallyEq.mp fun hm ↦ hy (φ.tsupport_subset hm)).fderiv_eq]
          simp
        simp [h0, hdf]
    rw [hmatch, ibp_V_chart c R.hV R.hVc φ.contDiff φ.hasCompactSupport hφV hFc_cd,
      ← integral_neg, ← integral_const_mul] at hweak
    have hφC : ContinuousOn (fun y : ℰ ↦ (φ y : ℂ)) R.V :=
      (Complex.ofRealCLM.continuous.comp φ.contDiff.continuous).continuousOn
    have hint1 : Integrable (fun y : ℰ ↦
        -((φ y : ℂ) * fderiv ℝ Fc y (ι (0, 1)) * (chartDensity c y : ℂ))) :=
      (integrable_of_continuousOn_support_subset R.hV φ.hasCompactSupport.isCompact hφV
        ((hφC.mul hVFc).mul hρC)
        (fun y hy ↦ by simp [(notMem_tsupport_iff_eventuallyEq.mp hy).self_of_nhds])).neg
    have hint2 : Integrable (fun y : ℰ ↦
        Complex.I * (k : ℂ) * ((φ y : ℂ) * Fc y * (chartDensity c y : ℂ))) :=
      (integrable_of_continuousOn_support_subset R.hV φ.hasCompactSupport.isCompact hφV
        ((hφC.mul hFc_cd.continuousOn).mul hρC)
        (fun y hy ↦ by simp [(notMem_tsupport_iff_eventuallyEq.mp hy).self_of_nhds])).const_mul _
    rw [← integral_add hint1 hint2] at hweak
    refine (integral_congr_ae (Eventually.of_forall fun y ↦ ?_)).trans hweak
    dsimp only [gV]; ring
  have hpt := eq_zero_of_integral_test_eq_zero c R.hV R.hVc hgV_cont hV_zero R.haV
  have hρ_ne : (chartDensity c (c.chart ι a) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (chartDensity_pos c (R.hVc R.haV)).ne'
  have hsub := (mul_eq_zero.mp hpt).resolve_right hρ_ne
  rw [verticalDerivative_chart c hF R.ha]
  have hFa : Fc (c.chart ι a) = F a := by
    dsimp only [Fc, Function.comp_apply]; rw [(c.chart ι).left_inv R.ha]
  rw [hFa] at hsub
  linear_combination -hsub

omit [CompactSpace M] [SecondCountableTopology M] [T2Space M]
  [IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x)] in
private lemma integral_chartTest_eq_deriv [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {V : Set ℰ} (hVc : V ⊆ c.target ι) (Fc : ℰ → ℂ)
    (φ ψ : 𝓓(chartOpens c, ℝ)) (hψs : tsupport (ψ : ℰ → ℝ) ⊆ V) (Y : ℰ → ℰ)
    (hψe : ∀ y ∈ c.target ι, ψ y = fderiv ℝ (φ : ℰ → ℝ) y (Y y)) :
    ∫ y : ℰ, (ψ y : ℂ) * Fc y * (chartDensity c y : ℂ) =
      ∫ y : ℰ, ((fderiv ℝ (φ : ℰ → ℝ) y (Y y) : ℝ) : ℂ) * Fc y * (chartDensity c y : ℂ) := by
  refine integral_congr_ae (Eventually.of_forall fun y ↦ ?_)
  dsimp only
  by_cases hy : y ∈ c.target ι
  · rw [hψe y hy]
  · have h0 : ψ y = 0 :=
      (notMem_tsupport_iff_eventuallyEq.mp fun hm ↦ hy (hVc (hψs hm))).self_of_nhds
    have hdf : fderiv ℝ (φ : ℰ → ℝ) y = 0 := by
      rw [(notMem_tsupport_iff_eventuallyEq.mp fun hm ↦ hy (φ.tsupport_subset hm)).fderiv_eq]; simp
    simp [h0, hdf]

omit [SecondCountableTopology M] in
private lemma global_lowering_pde_at [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} {w : (SM → ℂ) → ℂ}
    (hw : IsDistribution o w)
    (hlow : ∀ f : SM → ℂ, SmoothTest o f →
      w (fun z ↦ (flowDerivative f z + Complex.I * horizontalDerivative o f z) / 2) = 0)
    {F : SM → ℂ} (hF : SmoothTest o F) {a : SM} (R : LocalRep o w a)
    (hagree : ∀ y ∈ R.V, R.F_loc y = F ((R.c.chart ι).symm y)) :
    (flowDerivative F a + Complex.I * horizontalDerivative o F a) / 2 = 0 := by
  let c := R.c
  let Fc : ℰ → ℂ := F ∘ (c.chart ι).symm
  have hFc_cd : ContDiffOn ℝ ∞ Fc R.V := R.hF_loc.congr fun y hy ↦ (hagree y hy).symm
  have hρC : ContinuousOn (fun y : ℰ ↦ (chartDensity c y : ℂ)) R.V :=
    Complex.ofRealCLM.continuous.comp_continuousOn
      ((contDiffOn_chartDensity c).continuousOn.mono R.hVc)
  have hXFc : ContinuousOn (fun y ↦ fderiv ℝ Fc y (c.X ι y)) R.V := fun y hy ↦
    (((hFc_cd.contDiffAt (R.hV.mem_nhds hy)).fderiv_right (m := (0 : ℕ∞ω))
      (by norm_num)).continuousAt.clm_apply
      ((contDiffOn_chart_XH c).1.contDiffAt
        ((c.open_target ι).mem_nhds (R.hVc hy))).continuousAt).continuousWithinAt
  have hHFc : ContinuousOn (fun y ↦ fderiv ℝ Fc y (c.H ι y)) R.V := fun y hy ↦
    (((hFc_cd.contDiffAt (R.hV.mem_nhds hy)).fderiv_right (m := (0 : ℕ∞ω))
      (by norm_num)).continuousAt.clm_apply
      ((contDiffOn_chart_XH c).2.contDiffAt
        ((c.open_target ι).mem_nhds (R.hVc hy))).continuousAt).continuousWithinAt
  have hrepF (φ : 𝓓(chartOpens c, ℝ)) (hφV : tsupport (φ : ℰ → ℝ) ⊆ R.V) :
      w (extendChartTest c φ) = ∫ y : ℰ, (φ y : ℂ) * Fc y * (chartDensity c y : ℂ) := by
    rw [R.hrep φ hφV]
    refine integral_congr_ae (Eventually.of_forall fun y ↦ ?_)
    dsimp only [Fc]
    by_cases hy : y ∈ R.V
    · rw [hagree y hy]; rfl
    · simp [(notMem_tsupport_iff_eventuallyEq.mp fun hm ↦ hy (hφV hm)).self_of_nhds]
  let gL : ℰ → ℂ := fun y ↦ (-(fderiv ℝ Fc y (c.X ι y) +
    Complex.I * fderiv ℝ Fc y (c.H ι y))) * (chartDensity c y : ℂ)
  have hgL_cont : ContinuousOn gL R.V :=
    (hXFc.add (continuousOn_const.mul hHFc)).neg.mul hρC
  have hL_zero : ∀ φ : 𝓓(chartOpens c, ℝ), tsupport (φ : ℰ → ℝ) ⊆ R.V →
      ∫ y : ℰ, (φ y : ℂ) * gL y = 0 := by
    intro φ hφV
    obtain ⟨ψX, hψX_supp, hψX_eq, hX_ext⟩ := chartTest_deriv_field c R.hVc φ hφV
      (c.X ι) (contDiffOn_chart_XH c).1 flowDerivative
      (fun z hz ↦ flowDerivative_chart c (smoothTest_extendChartTest c φ) hz)
      (fun z hz ↦ (derivs_extendChartTest_zero_outside c φ hz).2.1)
    obtain ⟨ψH, hψH_supp, hψH_eq, hH_ext⟩ := chartTest_deriv_field c R.hVc φ hφV
      (c.H ι) (contDiffOn_chart_XH c).2 (horizontalDerivative o)
      (fun z hz ↦ horizontalDerivative_chart c (smoothTest_extendChartTest c φ) hz)
      (fun z hz ↦ (derivs_extendChartTest_zero_outside c φ hz).2.2)
    have hweak := hlow (extendChartTest c φ) (smoothTest_extendChartTest c φ)
    have hdiv : (fun z ↦ (flowDerivative (extendChartTest c φ) z +
        Complex.I * horizontalDerivative o (extendChartTest c φ) z) / 2) =
        fun z ↦ (2 : ℂ)⁻¹ * (extendChartTest c ψX z + Complex.I * extendChartTest c ψH z) := by
      funext z; rw [hX_ext, hH_ext, div_eq_inv_mul]
    rw [hdiv, hw.2.1 _ _ ((smoothTest_extendChartTest c ψX).add
        ((smoothTest_const _).mul (smoothTest_extendChartTest c ψH))),
      hw.1 _ _ (smoothTest_extendChartTest c ψX)
        ((smoothTest_const _).mul (smoothTest_extendChartTest c ψH)),
      hw.2.1 Complex.I _ (smoothTest_extendChartTest c ψH)] at hweak
    have hsum0 : w (extendChartTest c ψX) + Complex.I * w (extendChartTest c ψH) = 0 :=
      (mul_eq_zero.mp hweak).resolve_left (by norm_num)
    rw [hrepF ψX hψX_supp, hrepF ψH hψH_supp,
      integral_chartTest_eq_deriv c R.hVc Fc φ ψX hψX_supp (c.X ι) hψX_eq,
      integral_chartTest_eq_deriv c R.hVc Fc φ ψH hψH_supp (c.H ι) hψH_eq,
      ibp_X_chart c R.hV R.hVc φ.contDiff φ.hasCompactSupport hφV hFc_cd,
      ibp_H_chart c R.hV R.hVc φ.contDiff φ.hasCompactSupport hφV hFc_cd,
      ← integral_neg, ← integral_neg, ← integral_const_mul] at hsum0
    have hφC : ContinuousOn (fun y : ℰ ↦ (φ y : ℂ)) R.V :=
      (Complex.ofRealCLM.continuous.comp φ.contDiff.continuous).continuousOn
    have hintX : Integrable (fun y : ℰ ↦
        -((φ y : ℂ) * fderiv ℝ Fc y (c.X ι y) * (chartDensity c y : ℂ))) :=
      (integrable_of_continuousOn_support_subset R.hV φ.hasCompactSupport.isCompact hφV
        ((hφC.mul hXFc).mul hρC)
        (fun y hy ↦ by simp [(notMem_tsupport_iff_eventuallyEq.mp hy).self_of_nhds])).neg
    have hintH : Integrable (fun y : ℰ ↦
        Complex.I * -((φ y : ℂ) * fderiv ℝ Fc y (c.H ι y) * (chartDensity c y : ℂ))) :=
      (integrable_of_continuousOn_support_subset R.hV φ.hasCompactSupport.isCompact hφV
        ((hφC.mul hHFc).mul hρC)
        (fun y hy ↦ by simp [(notMem_tsupport_iff_eventuallyEq.mp hy).self_of_nhds])).neg.const_mul
        Complex.I
    rw [← integral_add hintX hintH] at hsum0
    refine (integral_congr_ae (Eventually.of_forall fun y ↦ ?_)).trans hsum0
    dsimp only [gL]; ring
  have hpt := eq_zero_of_integral_test_eq_zero c R.hV R.hVc hgL_cont hL_zero R.haV
  have hρ_ne : (chartDensity c (c.chart ι a) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (chartDensity_pos c (R.hVc R.haV)).ne'
  have hzero_sum : fderiv ℝ Fc (c.chart ι a) (c.X ι (c.chart ι a)) +
      Complex.I * fderiv ℝ Fc (c.chart ι a) (c.H ι (c.chart ι a)) = 0 :=
    neg_eq_zero.mp ((mul_eq_zero.mp hpt).resolve_right hρ_ne)
  rw [flowDerivative_chart c hF R.ha, horizontalDerivative_chart c hF R.ha, hzero_sum, zero_div]

/-! ### Partition of unity and vanishing on all smooth tests -/

omit [Fact (finrank ℝ B = 2)] [CompactSpace M] [SecondCountableTopology M] in
private lemma distrib_eq_zero_of_tsupport_subset_patch
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} {w : (SM → ℂ) → ℂ} (hw : IsDistribution o w)
    (c : AngularFrame o ∞) {V : Set ℰ} (hVc : V ⊆ c.target ι)
    (hvanish : ∀ φ : 𝓓(chartOpens c, ℝ), tsupport (φ : ℰ → ℝ) ⊆ V →
      w (extendChartTest c φ) = 0)
    {h : SM → ℂ} (hh : SmoothTest o h) (hsupp : tsupport h ⊆ (c.chart ι).symm '' V)
    (hsupp_compact : IsCompact (tsupport h)) :
    w h = 0 := by
  let reF : ℰ → ℝ := fun y ↦ if y ∈ c.target ι then (h ((c.chart ι).symm y)).re else 0
  let imF : ℰ → ℝ := fun y ↦ if y ∈ c.target ι then (h ((c.chart ι).symm y)).im else 0
  have hK : IsCompact (c.chart ι '' tsupport h) := by
    have hsub_src : tsupport h ⊆ c.source := fun z hz ↦ by
      obtain ⟨y, hy, rfl⟩ := hsupp hz
      exact (c.chart ι).map_target (hVc hy)
    exact hsupp_compact.image_of_continuousOn ((c.chart ι).continuousOn.mono hsub_src)
  have hK_V : c.chart ι '' tsupport h ⊆ V := by
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨y, hy, rfl⟩ := hsupp hz
    rwa [(c.chart ι).right_inv (hVc hy)]
  have htsupp_re : tsupport reF ⊆ c.chart ι '' tsupport h := by
    refine closure_minimal ?_ hK.isClosed
    intro y hy
    have hyt : y ∈ c.target ι := by by_contra hm; exact hy (by simp [reF, hm])
    refine ⟨(c.chart ι).symm y, subset_tsupport _ ?_, (c.chart ι).right_inv hyt⟩
    intro h0; exact hy (by simp [reF, hyt, h0])
  have htsupp_im : tsupport imF ⊆ c.chart ι '' tsupport h := by
    refine closure_minimal ?_ hK.isClosed
    intro y hy
    have hyt : y ∈ c.target ι := by by_contra hm; exact hy (by simp [imF, hm])
    refine ⟨(c.chart ι).symm y, subset_tsupport _ ?_, (c.chart ι).right_inv hyt⟩
    intro h0; exact hy (by simp [imF, hyt, h0])
  have hcd_chart : ContDiffOn ℝ ∞ (h ∘ (c.chart ι).symm) (c.target ι) := fun y hy ↦ by
    have hz : (c.chart ι).symm y ∈ c.source := (c.chart ι).map_target hy
    have hcd := hh ((c.chart ι).symm y) c hz
    rw [(c.chart ι).right_inv hy] at hcd
    exact hcd.contDiffWithinAt
  have hre_cd : ContDiff ℝ ∞ reF := by
    rw [contDiff_iff_contDiffAt]; intro y
    by_cases hy : y ∈ c.target ι
    · refine (Complex.reCLM.contDiff.contDiffAt.comp y
        (hcd_chart.contDiffAt ((c.open_target ι).mem_nhds hy))).congr_of_eventuallyEq ?_
      filter_upwards [(c.open_target ι).mem_nhds hy] with u hu; simp [reF, hu]
    · have hnot : y ∉ tsupport reF := fun hm ↦ hy (hVc (hK_V (htsupp_re hm)))
      exact (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
        (notMem_tsupport_iff_eventuallyEq.mp hnot)
  have him_cd : ContDiff ℝ ∞ imF := by
    rw [contDiff_iff_contDiffAt]; intro y
    by_cases hy : y ∈ c.target ι
    · refine (Complex.imCLM.contDiff.contDiffAt.comp y
        (hcd_chart.contDiffAt ((c.open_target ι).mem_nhds hy))).congr_of_eventuallyEq ?_
      filter_upwards [(c.open_target ι).mem_nhds hy] with u hu; simp [imF, hu]
    · have hnot : y ∉ tsupport imF := fun hm ↦ hy (hVc (hK_V (htsupp_im hm)))
      exact (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq
        (notMem_tsupport_iff_eventuallyEq.mp hnot)
  let φRe : 𝓓(chartOpens c, ℝ) :=
    ⟨reF, hre_cd, HasCompactSupport.of_support_subset_isCompact hK
      ((subset_tsupport reF).trans htsupp_re), (htsupp_re.trans hK_V).trans hVc⟩
  let φIm : 𝓓(chartOpens c, ℝ) :=
    ⟨imF, him_cd, HasCompactSupport.of_support_subset_isCompact hK
      ((subset_tsupport imF).trans htsupp_im), (htsupp_im.trans hK_V).trans hVc⟩
  have hdecomp : h = fun z ↦ extendChartTest c φRe z + Complex.I * extendChartTest c φIm z := by
    funext z
    by_cases hz : z ∈ c.source
    · have hzt : c.chart ι z ∈ c.target ι := c.read_mem ι hz
      change h z = (if z ∈ c.source then ((reF (c.chart ι z) : ℝ) : ℂ) else 0) +
        Complex.I * (if z ∈ c.source then ((imF (c.chart ι z) : ℝ) : ℂ) else 0)
      simp only [hz, ↓reduceIte, reF, imF, hzt, (c.chart ι).left_inv hz]
      rw [mul_comm Complex.I]
      exact (Complex.re_add_im (h z)).symm
    · have hnot : z ∉ tsupport h := fun hm ↦ by
        obtain ⟨y, hy, rfl⟩ := hsupp hm
        exact hz ((c.chart ι).map_target (hVc hy))
      have h0 : h z = 0 := (notMem_tsupport_iff_eventuallyEq.mp hnot).self_of_nhds
      simp [extendChartTest, hz, h0]
  rw [hdecomp, hw.1 _ _ (smoothTest_extendChartTest c φRe)
      ((smoothTest_const Complex.I).mul (smoothTest_extendChartTest c φIm)),
    hw.2.1 Complex.I _ (smoothTest_extendChartTest c φIm),
    hvanish φRe (htsupp_re.trans hK_V), hvanish φIm (htsupp_im.trans hK_V), mul_zero, add_zero]

omit [Fact (finrank ℝ B = 2)] [T2Space M] [SecondCountableTopology M] in
private lemma distrib_eq_zero_of_local_vanish [T2Space M]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} {w : (SM → ℂ) → ℂ} (hw : IsDistribution o w)
    (hlocal : ∀ a : SM, ∃ U : Set SM, IsOpen U ∧ a ∈ U ∧
      ∀ h : SM → ℂ, SmoothTest o h → tsupport h ⊆ U → w h = 0)
    {f : SM → ℂ} (hf : SmoothTest o f) :
    w f = 0 := by
  have : CompactSpace SM := GrassmannianEquidistribution.UnitTangent.compactSpace IB M
  have hbump : ∀ a : SM, ∃ ψ : SM → ℝ, SmoothTest o (fun z ↦ (ψ z : ℂ)) ∧
      (∀ z, 0 ≤ ψ z) ∧ ψ a = 1 ∧
      ∀ h : SM → ℂ, SmoothTest o h → tsupport h ⊆ tsupport ψ → w h = 0 := fun a ↦ by
    obtain ⟨U, hU, haU, hvan⟩ := hlocal a
    obtain ⟨ψ, hψ_sm, hψ_supp, hψ_nn, hψ_a⟩ := exists_direction_bump o (hU.mem_nhds haU)
    exact ⟨ψ, hψ_sm, hψ_nn, hψ_a, fun h hh hs ↦ hvan h hh (hs.trans hψ_supp)⟩
  choose ψ hψ_sm hψ_nn hψ_one hψ_van using hbump
  have hcov : (Set.univ : Set SM) ⊆ ⋃ a : SM, {z : SM | 0 < ψ a z} := fun a _ ↦
    Set.mem_iUnion.mpr ⟨a, by simp [hψ_one a]⟩
  have hopen (a : SM) : IsOpen {z : SM | 0 < ψ a z} :=
    isOpen_lt continuous_const (Complex.continuous_re.comp (hψ_sm a).continuous)
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun a : SM ↦ {z : SM | 0 < ψ a z})
    hopen hcov
  let Ssum : SM → ℝ := fun z ↦ ∑ a ∈ s, ψ a z
  have hSsum_pos : ∀ z : SM, 0 < Ssum z := fun z ↦ by
    obtain ⟨a, ha, hz⟩ := Set.mem_iUnion₂.mp (hs (Set.mem_univ z))
    exact lt_of_lt_of_le hz (Finset.single_le_sum (fun b _ ↦ hψ_nn b z) ha)
  have hsum_sm : ∀ t : Finset SM, SmoothTest o (fun z ↦ ∑ a ∈ t, (ψ a z : ℂ)) := fun t ↦ by
    induction t using Finset.induction_on with
    | empty => simpa using smoothTest_const (o := o) 0
    | insert a t ha ih =>
      have : (fun z ↦ ∑ b ∈ insert a t, (ψ b z : ℂ)) =
          fun z ↦ (ψ a z : ℂ) + ∑ b ∈ t, (ψ b z : ℂ) := by
        funext z; exact Finset.sum_insert ha
      rw [this]; exact (hψ_sm a).add ih
  have hSsum_sm : SmoothTest o (fun z ↦ (Ssum z : ℂ)) := by
    have : (fun z ↦ (Ssum z : ℂ)) = fun z ↦ ∑ a ∈ s, (ψ a z : ℂ) := by
      funext z; simp [Ssum]
    rw [this]; exact hsum_sm s
  have hinv_sm : SmoothTest o (fun z ↦ ((Ssum z)⁻¹ : ℂ)) := by
    intro z
    obtain ⟨c, hz, _⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
    refine SmoothAtDirection.of_chart hz ?_
    have hcd := hSsum_sm z c hz
    have hne : (Ssum ((c.chart ι).symm (c.chart ι z)) : ℂ) ≠ 0 := by
      rw [(c.chart ι).left_inv hz]
      exact Complex.ofReal_ne_zero.mpr (hSsum_pos z).ne'
    exact hcd.inv hne
  let term (a : SM) (z : SM) : ℂ := (ψ a z : ℂ) * (Ssum z : ℂ)⁻¹ * f z
  have hterm_sm (a : SM) : SmoothTest o (term a) := ((hψ_sm a).mul hinv_sm).mul hf
  have hterm_van (a : SM) : w (term a) = 0 := by
    refine hψ_van a (term a) (hterm_sm a) (closure_minimal ?_ (isClosed_tsupport _))
    intro z hz
    refine subset_tsupport _ ?_
    intro h0; exact hz (by simp [term, h0])
  have hf_eq : f = fun z ↦ ∑ a ∈ s, term a z := by
    funext z
    dsimp only [term]
    rw [← Finset.sum_mul, ← Finset.sum_mul, ← Complex.ofReal_sum]
    have hne : (Ssum z : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr (hSsum_pos z).ne'
    change f z = (Ssum z : ℂ) * (Ssum z : ℂ)⁻¹ * f z
    rw [mul_inv_cancel₀ hne, one_mul]
  have hsum_zero : ∀ t : Finset SM,
      SmoothTest o (fun z ↦ ∑ a ∈ t, term a z) ∧ w (fun z ↦ ∑ a ∈ t, term a z) = 0 := fun t ↦ by
    induction t using Finset.induction_on with
    | empty =>
      have hw0 : w (fun _ ↦ 0) = 0 := by
        have h := hw.2.1 0 (fun _ ↦ 0) (smoothTest_const 0)
        simpa using h
      exact ⟨by simpa using smoothTest_const (o := o) 0, by simpa using hw0⟩
    | insert a t ha ih =>
      have heq : (fun z ↦ ∑ b ∈ insert a t, term b z) =
          fun z ↦ term a z + ∑ b ∈ t, term b z := by
        funext z; exact Finset.sum_insert ha
      rw [heq]
      refine ⟨(hterm_sm a).add ih.1, ?_⟩
      rw [hw.1 _ _ (hterm_sm a) ih.1, hterm_van a, ih.2, add_zero]
  rw [hf_eq]
  exact (hsum_zero s).2

end Assembly

end GrassmannianYangyang.Provider.LoweringInjective

namespace GrassmannianYangyang.Provider

open GrassmannianYangyang.Provider.LoweringInjective
open GrassmannianEquidistribution.Surface

section Export

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ, B)
local notation "S" => UnitSphere g

/-- Provider for `GE-S6-inject` (`GrassmannianYangyang.loweringInjective`): on an oriented
genus-zero surface `(M, g)` (`surfaceEuler B M = 2`), any fiber-degree `k ≥ 1` distribution
annihilated by the lowering operator `(X + i H) / 2` vanishes on all smooth tests. -/
theorem loweringInjective
    (h : surfaceEuler B M = 2) (o : TauCeti.Manifold.Orientation IB M (Fin 2)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ∀ (k : ℤ), 1 ≤ k → ∀ w : (S → ℂ) → ℂ, (verticalModes g o w).1 → HasMode o w k w →
      (∀ f : S → ℂ, SmoothTest o f → w (fun z ↦ (flowDerivative f z +
        Complex.I * horizontalDerivative o f z)/2) = 0) →
      ∀ f : S → ℂ, SmoothTest o f → w f = 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro k hk w hw hmode hlow f hf
  let _ : MeasurableSpace (WithLp 2 (B × ℝ)) := borel (WithLp 2 (B × ℝ))
  have : BorelSpace (WithLp 2 (B × ℝ)) := ⟨rfl⟩
  let ι := ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
  have hrep_all : ∀ a : S, Nonempty (LocalRep o w a) :=
    fun a ↦ exists_localRep hw hmode hlow a
  let R : ∀ a : S, LocalRep o w a := fun a ↦ Classical.choice (hrep_all a)
  let F : S → ℂ := fun z ↦ (R z).F_loc ((R z).c.chart ι z)
  have hagree (a : S) {y : WithLp 2 (B × ℝ)} (hy : y ∈ (R a).V) :
      (R a).F_loc y = F (((R a).c.chart ι).symm y) := by
    let z := ((R a).c.chart ι).symm y
    have hz1 : z ∈ ((R a).c.chart ι).symm '' (R a).V := ⟨y, hy, rfl⟩
    have hz2 : z ∈ ((R z).c.chart ι).symm '' (R z).V :=
      ⟨(R z).c.chart ι z, (R z).haV, ((R z).c.chart ι).left_inv (R z).ha⟩
    have hov := local_density_overlap_eq (R a).hV (R a).hVc (R z).hV (R z).hVc
      (R a).hF_loc (R z).hF_loc (R a).hrep (R z).hrep hz1 hz2
    have hy_eq : (R a).c.chart ι z = y := ((R a).c.chart ι).right_inv ((R a).hVc hy)
    rwa [hy_eq] at hov
  have hF_smooth : SmoothTest o F := fun a ↦ by
    refine SmoothAtDirection.of_chart (R a).ha ?_
    refine ((R a).hF_loc.contDiffAt ((R a).hV.mem_nhds (R a).haV)).congr_of_eventuallyEq ?_
    filter_upwards [(R a).hV.mem_nhds (R a).haV] with y hy
    exact (hagree a hy).symm
  have hV_pde (a : S) := global_vertical_pde_at hw hmode hF_smooth (R a) (fun y hy ↦ hagree a hy)
  have hL_pde (a : S) := global_lowering_pde_at hw hlow hF_smooth (R a) (fun y hy ↦ hagree a hy)
  -- Apply `GE-X-BLP-genusZero` (`externalBLPGenusZero`): `Kminus` is 0-dimensional for `k ≥ 1`
  obtain ⟨_, Kminus, _, hKminus, _, ⟨b⟩⟩ := externalBLPGenusZero g h o k
  have hF_mem : F ∈ Kminus :=
    (hKminus F).mpr ⟨⟨hF_smooth, hV_pde⟩, hL_pde⟩
  have hzero_dim : (1 - 2 * k).toNat = 0 := by omega
  have hF_zero : F = 0 := by
    have hx : (⟨F, hF_mem⟩ : Kminus) = 0 := by
      rw [← b.sum_repr ⟨F, hF_mem⟩]
      refine Finset.sum_eq_zero fun i _ ↦ ?_
      exact False.elim (by have := i.isLt; omega)
    exact congrArg Subtype.val hx
  -- Conclude `w f = 0` via the local-to-global partition of unity
  have : CompactSpace S := GrassmannianEquidistribution.UnitTangent.compactSpace IB M
  refine distrib_eq_zero_of_local_vanish hw (fun a ↦ ?_) hf
  have hopen_img : IsOpen (((R a).c.chart ι).symm '' (R a).V) := by
    have heq : ((R a).c.chart ι).symm '' (R a).V =
        ((R a).c.chart ι).source ∩ ((R a).c.chart ι) ⁻¹' (R a).V := by
      ext z
      constructor
      · rintro ⟨y, hy, rfl⟩
        exact ⟨((R a).c.chart ι).map_target ((R a).hVc hy), by
          rw [Set.mem_preimage, ((R a).c.chart ι).right_inv ((R a).hVc hy)]; exact hy⟩
      · rintro ⟨hz, hy⟩
        exact ⟨(R a).c.chart ι z, hy, ((R a).c.chart ι).left_inv hz⟩
    rw [heq]
    exact ((R a).c.chart ι).continuousOn.isOpen_inter_preimage
      ((R a).c.chart ι).open_source (R a).hV
  refine ⟨((R a).c.chart ι).symm '' (R a).V, hopen_img,
    ⟨(R a).c.chart ι a, (R a).haV, ((R a).c.chart ι).left_inv (R a).ha⟩,
    fun h' hh' hsupp ↦ ?_⟩
  refine distrib_eq_zero_of_tsupport_subset_patch hw (R a).c (R a).hVc
    (fun φ hφV ↦ ?_) hh' hsupp (isClosed_tsupport h').isCompact
  rw [(R a).hrep φ hφV]
  have hzero_int : ∀ y : WithLp 2 (B × ℝ),
      (φ y : ℂ) * (R a).F_loc y * (chartDensity (R a).c y : ℂ) = 0 := fun y ↦ by
    by_cases hy : y ∈ (R a).V
    · rw [hagree a hy, hF_zero]; simp
    · have hnot : y ∉ tsupport (φ : WithLp 2 (B × ℝ) → ℝ) := fun hm ↦ hy (hφV hm)
      have h0 : φ y = 0 := (notMem_tsupport_iff_eventuallyEq.mp hnot).self_of_nhds
      simp [h0]
  simp [hzero_int]

end Export

end GrassmannianYangyang.Provider
