module

public import GrassmannianYangyang.Frozen.Paper.AnalyticWaveFront
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianEquidistribution.Paper.Definitions.Measures.Borel
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.AngularChart
import GrassmannianYangyang.Frozen.Paper.Cone
import GrassmannianYangyang.Frozen.Paper.AnalyticRules
import GrassmannianYangyang.Frozen.Paper.Characteristic
import GrassmannianYangyang.Frozen.Paper.JacobiCotangentTransport
import GrassmannianYangyang.Provider.Paper.StrictPositive.Density
import GrassmannianYangyang.Provider.Paper.StrictPositive.Multiplier
import GrassmannianYangyang.Provider.Paper.StrictPositive.FlowInvariance
import Mathlib.Analysis.Calculus.LocalExtr.Basic

/-!
# Provider for `GE-S3-positive`: Strict positivity after transport

Assembles Steps 1–5 of `GE-S3-positive` (`paper/sections/03-conjugate-points.tex:144-151`)
directly from the four registered proof inputs:
- `GE-S2-WF-X` (`GrassmannianYangyang.characteristic`) for `⟪ξ, X_z⟫ = 0`,
- `GE-L2.9` (`GrassmannianYangyang.analyticRules`) for analytic covariance along time maps,
- `GE-S3-cone` (`GrassmannianYangyang.cone`) for `j(t) ≥ 0` in every destination chart,
- `GE-L2.5` (`GrassmannianYangyang.jacobiCotangentTransport`) for `j(t) = 0 → j'(t) ≠ 0`,
together with the native helper modules `Density`, `Multiplier`, and `FlowInvariance`,
without importing `Paper.ConjugatePoints.*` or `Paper.Section03.*`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Distribution
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Distributions RealInnerProductSpace
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open Bundle Real
open GrassmannianEquidistribution.Surface GrassmannianEquidistribution.Microlocal
open GrassmannianYangyang.Provider.StrictPositive

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (ha : g.IsAnalytic)

local notation "S" => UnitSphere g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "RA" => IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "D" => (S → ℂ) → ℂ

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Relating the `e_id = refl (B × ℝ)` chart evaluation in `GE-L2.5` to the `L`-chart evaluation
at `a = AngularFrame.atPoint o (geodesicFlow g t z)`. -/
private theorem jacobi_vertical_eq_chart_eval :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ {c : AngularFrame o ω} {z : S} {ξ : E}, z ∈ c.source → ∀ (t : ℝ),
    let e_id := ContinuousLinearEquiv.refl ℝ (B × ℝ)
    let a := AngularFrame.atPoint o (geodesicFlow g t z)
    let ξ' : (B × ℝ) →L[ℝ] ℝ := (innerSL ℝ ξ).comp (L).toContinuousLinearMap
    ξ' (fderiv ℝ (fun y ↦ (toSmoothFrame c).chart e_id
        (geodesicFlow g (-t) (((toSmoothFrame a).chart e_id).symm y)))
      ((toSmoothFrame a).chart e_id (geodesicFlow g t z)) (0, 1)) =
    ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((a.chart L).symm y)))
      (a.chart L (geodesicFlow g t z)) (L (0, 1))⟫ := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  dsimp only
  intro c z ξ hz t
  let e_id := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  let a := AngularFrame.atPoint o (geodesicFlow g t z)
  have hmem : geodesicFlow g t z ∈ a.source := AngularFrame.mem_atPoint o _
  have hchart_L (b : AngularFrame o ω) (q : S) : b.chart L q = L ((toSmoothFrame b).chart e_id q) :=
    rfl
  have hchart_symm_L {y : B × ℝ} (hy : y ∈ (toSmoothFrame a).target e_id) :
      ((toSmoothFrame a).chart e_id).symm y = (a.chart L).symm (L y) := by
    have hL_mem : L y ∈ a.target L := hy
    apply Subtype.ext
    rw [(toSmoothFrame a).chart_symm_val e_id hy, a.chart_symm_val L hL_mem]
    rfl
  let fL : E → E := fun y ↦ c.chart L (geodesicFlow g (-t) ((a.chart L).symm y))
  let f0 : B × ℝ → B × ℝ := fun y ↦ (toSmoothFrame c).chart e_id
    (geodesicFlow g (-t) (((toSmoothFrame a).chart e_id).symm y))
  have hfL_diff : DifferentiableAt ℝ fL (a.chart L (geodesicFlow g t z)) := by
    have htm : a.chart L (geodesicFlow g t z) ∈ (c.timeMap L a t).target := by
      rw [AngularFrame.timeMap_target, AngularFrame.timeMap_source, (a.chart L).left_inv hmem]
      exact ⟨a.read_mem L hmem, by
        change geodesicFlow g (-t) (geodesicFlow g t z) ∈ c.source
        rw [← (geodesicFlow g).map_add, neg_add_cancel, Flow.map_zero_apply]
        exact hz⟩
    exact ((c.smooth_inverse L a t _ htm).differentiableWithinAt (by simp)).differentiableAt
      ((c.timeMap L a t).open_target.mem_nhds htm)
  have hfL_at : HasFDerivAt fL (fderiv ℝ fL (a.chart L (geodesicFlow g t z)))
      (L ((toSmoothFrame a).chart e_id (geodesicFlow g t z))) := by
    rw [← hchart_L a]; exact hfL_diff.hasFDerivAt
  have hev_f0 : (L ∘ f0) =ᶠ[𝓝 ((toSmoothFrame a).chart e_id (geodesicFlow g t z))] (fL ∘ L) := by
    filter_upwards [((toSmoothFrame a).open_target e_id).mem_nhds
      ((toSmoothFrame a).read_mem e_id hmem)] with y hy
    change L ((toSmoothFrame c).chart e_id
        (geodesicFlow g (-t) (((toSmoothFrame a).chart e_id).symm y))) =
      c.chart L (geodesicFlow g (-t) ((a.chart L).symm (L y)))
    rw [hchart_L, hchart_symm_L hy]
  have hf0_diff : DifferentiableAt ℝ f0 ((toSmoothFrame a).chart e_id (geodesicFlow g t z)) := by
    have hcomp :=
      (((L).symm.hasFDerivAt.comp _ (hfL_at.comp _ (L).hasFDerivAt))).differentiableAt
    refine hcomp.congr_of_eventuallyEq ?_
    filter_upwards [hev_f0] with y hy
    have h1 := congrArg (L).symm hy
    simpa using h1
  have h1 :=
    (L).hasFDerivAt.comp ((toSmoothFrame a).chart e_id (geodesicFlow g t z)) hf0_diff.hasFDerivAt
  have h2 := hfL_at.comp ((toSmoothFrame a).chart e_id (geodesicFlow g t z)) (L).hasFDerivAt
  have heq_fd := (h1.congr_of_eventuallyEq hev_f0.symm).unique h2
  have hvec := congrArg (fun T : (B × ℝ) →L[ℝ] E ↦ T (0, 1)) heq_fd
  change ⟪ξ, L (fderiv ℝ f0 ((toSmoothFrame a).chart e_id (geodesicFlow g t z)) (0, 1))⟫ =
    ⟪ξ, fderiv ℝ fL (a.chart L (geodesicFlow g t z)) (L (0, 1))⟫
  exact congrArg (fun v : E ↦ ⟪ξ, v⟫) hvec

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] in
/-- Independence of the vertical pullback derivative from the destination angular frame `d`. -/
private theorem frame_independent_vertical_eval :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ {c d : AngularFrame o ω} {z : S}, z ∈ c.source → ∀ {t : ℝ},
    geodesicFlow g t z ∈ d.source →
    let a := AngularFrame.atPoint o (geodesicFlow g t z)
    fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)))
      (d.chart L (geodesicFlow g t z)) (L (0, 1)) =
    fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((a.chart L).symm y)))
      (a.chart L (geodesicFlow g t z)) (L (0, 1)) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  dsimp only
  intro c d z hz t ht
  let a := AngularFrame.atPoint o (geodesicFlow g t z)
  have hmem_a : geodesicFlow g t z ∈ a.source := AngularFrame.mem_atPoint o _
  let τ := (d.chart L).symm.trans (a.chart L)
  have hτ_src : d.chart L (geodesicFlow g t z) ∈ τ.source := by
    refine ⟨d.read_mem L ht, ?_⟩
    change (d.chart L).symm (d.chart L (geodesicFlow g t z)) ∈ a.source
    rwa [(d.chart L).left_inv ht]
  have hτ_val : τ (d.chart L (geodesicFlow g t z)) = a.chart L (geodesicFlow g t z) := by
    change a.chart L ((d.chart L).symm (d.chart L (geodesicFlow g t z))) = _
    rw [(d.chart L).left_inv ht]
  let f_a : E → E := fun y ↦ c.chart L (geodesicFlow g (-t) ((a.chart L).symm y))
  let f_d : E → E := fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y))
  have hfa_diff : DifferentiableAt ℝ f_a (a.chart L (geodesicFlow g t z)) := by
    have htm : a.chart L (geodesicFlow g t z) ∈ (c.timeMap L a t).target := by
      rw [AngularFrame.timeMap_target, AngularFrame.timeMap_source, (a.chart L).left_inv hmem_a]
      exact ⟨a.read_mem L hmem_a, by
        change geodesicFlow g (-t) (geodesicFlow g t z) ∈ c.source
        rw [← (geodesicFlow g).map_add, neg_add_cancel, Flow.map_zero_apply]
        exact hz⟩
    exact ((c.smooth_inverse L a t _ htm).differentiableWithinAt (by simp)).differentiableAt
      ((c.timeMap L a t).open_target.mem_nhds htm)
  have hτ_diff : DifferentiableAt ℝ τ (d.chart L (geodesicFlow g t z)) :=
    (d.analytic_change L a hτ_src).differentiableAt
  have hev : f_d =ᶠ[𝓝 (d.chart L (geodesicFlow g t z))] f_a ∘ τ := by
    filter_upwards [τ.open_source.mem_nhds hτ_src] with y hy
    have hy_a : (d.chart L).symm y ∈ a.source := hy.2
    change c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)) =
      c.chart L (geodesicFlow g (-t) ((a.chart L).symm (a.chart L ((d.chart L).symm y))))
    rw [(a.chart L).left_inv hy_a]
  have hfd_eq : fderiv ℝ f_d (d.chart L (geodesicFlow g t z)) =
      (fderiv ℝ f_a (a.chart L (geodesicFlow g t z))).comp
        (fderiv ℝ τ (d.chart L (geodesicFlow g t z))) := by
    rw [hev.fderiv_eq]
    have hfa_at : HasFDerivAt f_a (fderiv ℝ f_a (a.chart L (geodesicFlow g t z)))
        (τ (d.chart L (geodesicFlow g t z))) := by
      rw [hτ_val]; exact hfa_diff.hasFDerivAt
    exact (hfa_at.comp (d.chart L (geodesicFlow g t z)) hτ_diff.hasFDerivAt).fderiv
  rw [hfd_eq, ContinuousLinearMap.comp_apply, d.change_V L a hτ_src]

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Step 5: upgrading global nonnegativity of transported vertical evaluations to strict positivity
via `GE-L2.5` (`GrassmannianYangyang.jacobiCotangentTransport`). -/
private theorem strictPos_from_nonneg :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    ∀ {c : AngularFrame o ω} {z : S} {ξ : E}, z ∈ c.source → ξ ≠ 0 →
      ⟪c.X L (c.chart L z), ξ⟫ = 0 →
      (∀ (t : ℝ) (d : AngularFrame o ω), geodesicFlow g t z ∈ d.source →
        0 ≤ ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)))
          (d.chart L (geodesicFlow g t z)) (L (0, 1))⟫) →
    0 < ⟪ξ, L (0, 1)⟫ ∧ ∀ (t : ℝ) (d : AngularFrame o ω), geodesicFlow g t z ∈ d.source →
      0 < ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)))
        (d.chart L (geodesicFlow g t z)) (L (0, 1))⟫ := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  intro c z ξ hz hξ_ne hchar_X hnonneg
  let e_id := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  let d_fam : ℝ → AngularFrame o ∞ :=
    fun t ↦ toSmoothFrame (AngularFrame.atPoint o (geodesicFlow g t z))
  let ξ' : (B × ℝ) →L[ℝ] ℝ := (innerSL ℝ ξ).comp (L).toContinuousLinearMap
  have hξ'_ne : ξ' ≠ 0 := by
    intro h0
    have hval := congrArg (fun T : (B × ℝ) →L[ℝ] ℝ ↦ T ((L).symm ξ)) h0
    have hinner : ⟪ξ, ξ⟫ = 0 := by simpa [ξ'] using hval
    exact hξ_ne (inner_self_eq_zero.mp hinner)
  have hchar_ξ' : ξ' ((toSmoothFrame c).X e_id ((toSmoothFrame c).chart e_id z)) = 0 := by
    have hX_eq : L ((toSmoothFrame c).X e_id ((toSmoothFrame c).chart e_id z)) =
        c.X L (c.chart L z) := by
      change L (geodesicField e_id _ _ _ _ ((toSmoothFrame c).chart e_id z)) =
        geodesicField L _ _ _ _ (c.chart L z)
      simp only [geodesicField, rotateFrame, liftField, baseCoord, angleCoord, e_id,
        ContinuousLinearEquiv.refl_symm, ContinuousLinearEquiv.refl_apply, map_add, map_smul]
      rfl
    change ⟪ξ, L ((toSmoothFrame c).X e_id ((toSmoothFrame c).chart e_id z))⟫ = 0
    rw [hX_eq, real_inner_comm]
    exact hchar_X
  have hjac := (GrassmannianYangyang.jacobiCotangentTransport g z o (toSmoothFrame c) d_fam
    hz (fun t ↦ AngularFrame.mem_atPoint o (geodesicFlow g t z))).1 ξ'
  let j : ℝ → ℝ := fun t ↦
    ξ' (fderiv ℝ (fun y ↦ (toSmoothFrame c).chart e_id
        (geodesicFlow g (-t) (((d_fam t).chart e_id).symm y)))
      ((d_fam t).chart e_id (geodesicFlow g t z)) (0, 1))
  have hj_eq (t : ℝ) : j t =
      ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t)
          (((AngularFrame.atPoint o (geodesicFlow g t z)).chart L).symm y)))
        ((AngularFrame.atPoint o (geodesicFlow g t z)).chart L (geodesicFlow g t z))
        (L (0, 1))⟫ :=
    jacobi_vertical_eq_chart_eval g o ha hz t
  have hj_pos (t : ℝ) : 0 < j t := by
    have hge : 0 ≤ j t := by
      rw [hj_eq t]
      exact hnonneg t (AngularFrame.atPoint o (geodesicFlow g t z)) (AngularFrame.mem_atPoint o _)
    refine lt_of_le_of_ne hge fun h0 ↦ ?_
    have hmin : IsLocalMin j t := Filter.Eventually.of_forall fun s ↦ by
      rw [← h0, hj_eq s]
      exact hnonneg s (AngularFrame.atPoint o (geodesicFlow g s z)) (AngularFrame.mem_atPoint o _)
    exact hjac.2.2.2 hξ'_ne hchar_ξ' t h0.symm hmin.deriv_eq_zero
  have hpos_all (t : ℝ) (d : AngularFrame o ω) (ht : geodesicFlow g t z ∈ d.source) :
      0 < ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)))
        (d.chart L (geodesicFlow g t z)) (L (0, 1))⟫ := by
    rw [frame_independent_vertical_eval g o ha hz ht, ← hj_eq t]
    exact hj_pos t
  refine ⟨?_, hpos_all⟩
  have hz0 : geodesicFlow g 0 z ∈ c.source := by rw [Flow.map_zero_apply]; exact hz
  have h0 := hpos_all 0 c hz0
  have hev_id :
      (fun y ↦ c.chart L (geodesicFlow g (-0) ((c.chart L).symm y))) =ᶠ[𝓝 (c.chart L z)] id := by
    filter_upwards [(c.open_target L).mem_nhds (c.read_mem L hz)] with y hy
    simp [Flow.map_zero_apply, (c.chart L).right_inv hy]
  simp only [Flow.map_zero_apply] at h0
  rw [hev_id.fderiv_eq, fderiv_id, ContinuousLinearMap.id_apply] at h0
  exact h0

/-- Provider proof of `GE-S3-positive` (`GrassmannianYangyang.strictPositive`). -/
theorem strictPositive (u : D) :
    letI : R := ⟨g.toRiemannianMetric⟩
    letI : RA := ha.bundle
    let Expansion := fun (u : D) (bound : Option ℝ) ↦
      (verticalModes g o u).1 ∧ WeakFirstIntegral o u ∧
      ∀ c : AngularFrame o ω, ∃ a : ℕ → M → ℂ, (∀ n : ℕ, Measurable (a n)) ∧
        (∀ K : Set M, K ⊆ c.U → IsCompact K → ∃ C : ℝ, (∀ b : ℝ, bound = some b → C ≤ b) ∧
          ∀ᵐ x ∂(area g).toMeasure, x ∈ K → ∀ n : ℕ, ‖a n x‖ ≤ C) ∧
        ∀ f : S → ℂ, SmoothTest o f → tsupport f ⊆ c.source →
          Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n, ∫ z : S,
            a k (baseProjection g z) *
              Complex.exp (Complex.I * ((k+1:ℝ) * angleCoord L (c.chart L z))) *
              f z ∂(liouville g).toMeasure) atTop (𝓝 (u f))
    let Ω := fun c : AngularFrame o ω ↦ (⟨c.target L, c.open_target L⟩ : Opens E)
    let lawOn := fun (c : AngularFrame o ω) (u : D) (v : 𝓓'(Ω c, ℂ)) ↦
      ∀ φ : 𝓓(Ω c, ℂ), v.complexPairing φ = u (c.source.indicator (φ ∘ c.chart L))
    let Pos := fun u : D ↦
      ∀ (c : AngularFrame o ω) (v : 𝓓'(Ω c, ℂ)), lawOn c u v →
        ∀ (z : S) (ξ : E), z ∈ c.source → (c.chart L z, ξ) ∈ analyticWaveFront v →
          ⟪ξ, deriv (fun t ↦ c.chart L (geodesicFlow g t z)) 0⟫ = 0 ∧
          0 < ⟪ξ,L (0,1)⟫ ∧ ∀ (t : ℝ) (d : AngularFrame o ω),
            geodesicFlow g t z ∈ d.source →
            0 < ⟪ξ,fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)))
              (d.chart L (geodesicFlow g t z)) (L (0,1))⟫
    Expansion u none → Pos u := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  borelize E
  dsimp only
  intro hexp c v hlaw z ξ hz hwf
  have hdist : IsDistribution o u := hexp.1
  have hWFI : WeakFirstIntegral o u := hexp.2.1
  have hv_eq : v = chartDist o u hdist c := chartDist_eq_of_lawOn o u hdist c v hlaw
  have hwf_scalar : (c.chart L z, ξ) ∈ analyticWaveFront (scalarDist o u hdist c) := by
    have hmul := analyticWaveFront_smulLeft_eq (chartDist o u hdist c)
      (analyticOnNhd_inv_frameDensity o c)
      (fun w hw ↦ inv_ne_zero (frameDensity_pos o c hw).ne')
    exact hmul.symm ▸ (hv_eq ▸ hwf)
  have hchar_X : ⟪c.X L (c.chart L z), ξ⟫ = 0 :=
    GrassmannianYangyang.characteristic (scalarDist o u hdist c) (c.X L) (c.chart L z) ξ
      (solvesAnalyticTransport_scalarDist o u hdist hWFI c) hwf_scalar
  have hderiv_orb : deriv (fun t ↦ c.chart L (geodesicFlow g t z)) 0 = c.X L (c.chart L z) := by
    have hz0 : geodesicFlow g 0 z ∈ c.source := by rw [Flow.map_zero_apply]; exact hz
    have h0 := c.hasDerivAt_orbit L (t := 0) (z := z) hz0
    rw [Flow.map_zero_apply] at h0
    exact h0.deriv
  have hnonneg : ∀ (t : ℝ) (d : AngularFrame o ω), geodesicFlow g t z ∈ d.source →
      0 ≤ ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (geodesicFlow g (-t) ((d.chart L).symm y)))
        (d.chart L (geodesicFlow g t z)) (L (0, 1))⟫ := by
    intro t d ht
    let e := c.timeMap L d t
    obtain ⟨han_fwd, han_inv, U, hzU, hUΩ, hUs, hU_map, hpull⟩ :=
      analytic_and_pullback_timeMap o u hdist hWFI c d hz ht
    have he_z : e (c.chart L z) = d.chart L (geodesicFlow g t z) := by
      change d.chart L (geodesicFlow g t ((c.chart L).symm (c.chart L z))) = _
      rw [(c.chart L).left_inv hz]
    have hcov := (GrassmannianYangyang.analyticRules (scalarDist o u hdist c)).2.1
      U (d.domain L) (scalarDist o u hdist d) e
      (c.smooth_timeMap L d t) (c.smooth_inverse L d t) hUs hU_map hUΩ hpull
      (c.chart L z) ξ hzU han_fwd (he_z ▸ han_inv)
    let η : E := ContinuousLinearMap.adjoint (fderiv ℝ e.symm (d.chart L (geodesicFlow g t z))) ξ
    have hwf_d_scalar : (d.chart L (geodesicFlow g t z), η) ∈
        analyticWaveFront (scalarDist o u hdist d) := by
      simpa only [he_z] using hcov.mp hwf_scalar
    have hwf_d_chart : (d.chart L (geodesicFlow g t z), η) ∈
        analyticWaveFront (chartDist o u hdist d) :=
      (analyticWaveFront_smulLeft_eq (chartDist o u hdist d)
        (analyticOnNhd_inv_frameDensity o d)
        (fun w hw ↦ inv_ne_zero (frameDensity_pos o d hw).ne')) ▸ hwf_d_scalar
    have hcone := (GrassmannianYangyang.cone g o ha u hexp d (chartDist o u hdist d)
      (chartDist_lawOn o u hdist d) (d.chart L (geodesicFlow g t z)) (d.read_mem L ht)).1 η
    have hge : 0 ≤ ⟪η, L (0, 1)⟫ := le_of_not_gt fun hlt ↦ hcone hlt hwf_d_chart
    rwa [ContinuousLinearMap.adjoint_inner_left] at hge
  refine ⟨by rw [hderiv_orb, real_inner_comm]; exact hchar_X,
    strictPos_from_nonneg g o ha hz hwf.2.1 hchar_X hnonneg⟩

end GrassmannianYangyang.Provider
