module

public import GrassmannianYangyang.Provider.Paper.LoweringInjective.ChartDistribution
import GrassmannianPorted.Analysis.Normed.Module.ProductDeterminant
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.MeasureTheory.Function.Jacobian
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart

/-!
# Coordinate Liouville density, Jacobian transformation, and divergence-free integration by parts

For an oriented angular chart `c : AngularFrame o ∞`, defines the strictly positive smooth
coordinate density `chartDensity c w = |det(v₀, v₁)|⁻¹` where `v₀, v₁` are the base chart
pullbacks of the orthonormal frame `c.s`. Proves:
1. Overlap transformation `chartDensity c w = |det Dτ(w)| * chartDensity d (τ w)`.
2. Divergence-free integration by parts for `V`, `X`, and `H = [V, X]` against `chartDensity c`
   directly from the 2D torsion equation (`SurfaceFrameAt.torsion`), without `GE-X-liouville`.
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

section Density

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [T2Space M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

/-- Canonical orthonormal basis of the 2-dimensional model space `B`. -/
def baseONB : OrthonormalBasis (Fin 2) ℝ B :=
  (stdOrthonormalBasis ℝ B).reindex (finCongr Fact.out)

/-- 2D determinant of two vectors in `B` with respect to `baseONB`. -/
def det2 (u w : B) : ℝ :=
  ⟪baseONB (B := B) 0, u⟫ * ⟪baseONB (B := B) 1, w⟫ -
    ⟪baseONB (B := B) 1, u⟫ * ⟪baseONB (B := B) 0, w⟫

/-- Trace of a continuous linear endomorphism of `B` in `baseONB`. -/
def trace2 (L : B →L[ℝ] B) : ℝ :=
  ⟪baseONB (B := B) 0, L (baseONB (B := B) 0)⟫ +
    ⟪baseONB (B := B) 1, L (baseONB (B := B) 1)⟫

omit [Fact (finrank ℝ B = 2)] in
private lemma expand_baseONB [Fact (finrank ℝ B = 2)] (u : B) :
    u = ⟪baseONB (B := B) 0, u⟫ • baseONB (B := B) 0 +
      ⟪baseONB (B := B) 1, u⟫ • baseONB (B := B) 1 := by
  have h := (baseONB (B := B)).sum_repr' u
  rw [Fin.sum_univ_two] at h
  exact h.symm

private lemma det2_linear_identity (L : B →L[ℝ] B) (u w : B) :
    det2 (L u) w + det2 u (L w) = trace2 L * det2 u w := by
  have hu := expand_baseONB u
  have hw := expand_baseONB w
  have hLu : L u = ⟪baseONB (B := B) 0, u⟫ • L (baseONB 0) +
      ⟪baseONB (B := B) 1, u⟫ • L (baseONB 1) := by
    conv_lhs => rw [hu]
    rw [map_add, map_smul, map_smul]
  have hLw : L w = ⟪baseONB (B := B) 0, w⟫ • L (baseONB 0) +
      ⟪baseONB (B := B) 1, w⟫ • L (baseONB 1) := by
    conv_lhs => rw [hw]
    rw [map_add, map_smul, map_smul]
  unfold det2 trace2
  rw [hLu, hLw]
  simp only [inner_add_right, real_inner_smul_right]
  ring

private lemma det2_map_map (L : B →L[ℝ] B) (u w : B) :
    det2 (L u) (L w) = L.det * det2 u w := by
  have hdet : L.det =
      ⟪baseONB (B := B) 0, L (baseONB 0)⟫ * ⟪baseONB (B := B) 1, L (baseONB 1)⟫ -
      ⟪baseONB (B := B) 0, L (baseONB 1)⟫ * ⟪baseONB (B := B) 1, L (baseONB 0)⟫ := by
    have hm := LinearMap.det_toMatrix (baseONB (B := B)).toBasis L.toLinearMap
    change LinearMap.det L.toLinearMap = _
    rw [← hm, Matrix.det_fin_two]
    simp only [LinearMap.toMatrix_apply, OrthonormalBasis.coe_toBasis_repr_apply,
      OrthonormalBasis.repr_apply_apply, OrthonormalBasis.coe_toBasis,
      ContinuousLinearMap.coe_coe]
  have hLu : L u = ⟪baseONB (B := B) 0, u⟫ • L (baseONB 0) +
      ⟪baseONB (B := B) 1, u⟫ • L (baseONB 1) := by
    conv_lhs => rw [expand_baseONB u]
    rw [map_add, map_smul, map_smul]
  have hLw : L w = ⟪baseONB (B := B) 0, w⟫ • L (baseONB 0) +
      ⟪baseONB (B := B) 1, w⟫ • L (baseONB 1) := by
    conv_lhs => rw [expand_baseONB w]
    rw [map_add, map_smul, map_smul]
  unfold det2
  rw [hdet, hLu, hLw]
  simp only [inner_add_right, real_inner_smul_right]
  ring

private lemma det2_linear_comb (a₀₀ a₁₀ a₀₁ a₁₁ : ℝ) (u w : B) :
    det2 (a₀₀ • u + a₁₀ • w) (a₀₁ • u + a₁₁ • w) =
      (a₀₀ * a₁₁ - a₀₁ * a₁₀) * det2 u w := by
  unfold det2
  simp only [inner_add_right, real_inner_smul_right]
  ring

private lemma det2_ne_zero_of_span {u w : B} (hspan : ∀ v : B, ∃ r s : ℝ, v = r • u + s • w) :
    det2 u w ≠ 0 := by
  obtain ⟨r₀, s₀, h0⟩ := hspan (baseONB 0)
  obtain ⟨r₁, s₁, h1⟩ := hspan (baseONB 1)
  have hdet1 : det2 (baseONB (B := B) 0) (baseONB 1) = 1 := by
    unfold det2
    have h00 : ⟪baseONB (B := B) 0, baseONB 0⟫ = 1 := by
      rw [real_inner_self_eq_norm_sq, baseONB.orthonormal.1 0, one_pow]
    have h11 : ⟪baseONB (B := B) 1, baseONB 1⟫ = 1 := by
      rw [real_inner_self_eq_norm_sq, baseONB.orthonormal.1 1, one_pow]
    have h01 : ⟪baseONB (B := B) 0, baseONB 1⟫ = 0 := baseONB.orthonormal.2 (by decide)
    have h10 : ⟪baseONB (B := B) 1, baseONB 0⟫ = 0 := by rw [real_inner_comm]; exact h01
    rw [h00, h11, h01, h10]; ring
  rw [h0, h1, det2_linear_comb] at hdet1
  intro hzero
  rw [hzero, mul_zero] at hdet1
  exact zero_ne_one hdet1

/-- Determinant of the chart pullbacks of the frame `c.s` at `x : B`. -/
def frameDet {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞) (x : B) : ℝ :=
  let f := (chartAt B c.center).symm
  det2 (B := B) (mpullback IB IB f (c.s 0) x) (mpullback IB IB f (c.s 1) x)

/-- Strictly positive smooth coordinate density `|frameDet c (baseCoord ι w)|⁻¹` on `c.target ι`. -/
def chartDensity {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    (w : ℰ) : ℝ :=
  |frameDet c (baseCoord ι w)|⁻¹

/-- The frame determinant `frameDet c` is nonzero at every point of `c.target ι`. -/
lemma frameDet_ne_zero {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {w : ℰ} (hw : w ∈ c.target ι) :
    frameDet c (baseCoord ι w) ≠ 0 := by
  unfold frameDet
  exact det2_ne_zero_of_span (c.frame_equations_of_le ι le_rfl hw).span

/-- The coordinate density `chartDensity c` is strictly positive on `c.target ι`. -/
lemma chartDensity_pos {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {w : ℰ} (hw : w ∈ c.target ι) :
    0 < chartDensity c w :=
  inv_pos.mpr (abs_pos.mpr (frameDet_ne_zero c hw))

omit [Fact (finrank ℝ B = 2)] [T2Space M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
private lemma contDiffAt_mpullback_frame {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {w : ℰ} (hw : w ∈ c.target ι) (i : Fin 2) :
    ContDiffAt ℝ ∞ (mpullback IB IB (chartAt B c.center).symm (c.s i)) (baseCoord ι w) :=
  contMDiffAt_vectorSpace_iff_contDiffAt.mp
    ((c.frame.contMDiffAt c.isOpen hw.2.1 i).mpullback_vectorField_preimage
      (c.regular_base ι hw) (c.invertible_base ι hw) le_rfl)

omit [T2Space M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
/-- The frame determinant `frameDet c` is smooth at every base coordinate in `c.target ι`. -/
lemma contDiffAt_frameDet {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {w : ℰ} (hw : w ∈ c.target ι) :
    ContDiffAt ℝ ∞ (frameDet c) (baseCoord ι w) := by
  have h0 : ContDiffAt ℝ ∞ (fun x : B ↦ (mpullback IB IB (chartAt B c.center).symm (c.s 0) x : B))
      (baseCoord ι w) := contDiffAt_mpullback_frame c hw 0
  have h1 : ContDiffAt ℝ ∞ (fun x : B ↦ (mpullback IB IB (chartAt B c.center).symm (c.s 1) x : B))
      (baseCoord ι w) := contDiffAt_mpullback_frame c hw 1
  unfold frameDet det2
  exact (((innerSL ℝ (baseONB (B := B) 0)).contDiff.contDiffAt.comp _ h0).mul
      ((innerSL ℝ (baseONB (B := B) 1)).contDiff.contDiffAt.comp _ h1)).sub
    (((innerSL ℝ (baseONB (B := B) 1)).contDiff.contDiffAt.comp _ h0).mul
      ((innerSL ℝ (baseONB (B := B) 0)).contDiff.contDiffAt.comp _ h1))

/-- The coordinate density `chartDensity c` is smooth on `c.target ι`. -/
lemma contDiffOn_chartDensity {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) :
    ContDiffOn ℝ ∞ (chartDensity c) (c.target ι) := by
  intro w hw
  have hdet := (contDiffAt_frameDet c hw).comp w (baseCoord ι).contDiff.contDiffAt
  have hne : frameDet c (baseCoord ι w) ≠ 0 := frameDet_ne_zero c hw
  have habs_eq : (fun u ↦ |frameDet c (baseCoord ι u)|⁻¹) =ᶠ[𝓝 w]
      (fun u ↦ if 0 < frameDet c (baseCoord ι w)
        then (frameDet c (baseCoord ι u))⁻¹
        else -(frameDet c (baseCoord ι u))⁻¹) := by
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · filter_upwards [hdet.continuousAt.eventually (Iio_mem_nhds hlt)] with u hu
      dsimp only [Function.comp_apply] at hu
      simp [abs_of_neg hu, hlt.not_gt]
    · filter_upwards [hdet.continuousAt.eventually (Ioi_mem_nhds hgt)] with u hu
      dsimp only [Function.comp_apply] at hu
      simp [abs_of_pos hu, hgt]
  have hcd : ContDiffAt ℝ ∞ (fun u ↦ if 0 < frameDet c (baseCoord ι w)
      then (frameDet c (baseCoord ι u))⁻¹
      else -(frameDet c (baseCoord ι u))⁻¹) w := by
    split_ifs
    · exact hdet.inv hne
    · exact (hdet.inv hne).neg
  exact (hcd.congr_of_eventuallyEq habs_eq).contDiffWithinAt

/-! ### Overlap Jacobian transformation of `chartDensity` -/

omit [Fact (finrank ℝ B = 2)] [T2Space M] in
private lemma det_change_smooth {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c d : AngularFrame o ∞) {w : ℰ}
    (hw : w ∈ ((c.chart ι).symm.trans (d.chart ι)).source) :
    let τ := (c.chart ι).symm.trans (d.chart ι)
    let β := (chartAt B c.center).symm.trans (chartAt B d.center)
    (fderiv ℝ τ w).det = (fderiv ℝ β (baseCoord ι w)).det := by
  intro τ β
  have hτ_cd : ContDiffAt ℝ ∞ τ w := c.change_regular ι d hw
  have hβ_mem : baseCoord ι w ∈ β.source := by
    refine ⟨hw.1.1, d.sub ?_⟩
    have h : ((c.chart ι).symm w).val.proj ∈ d.U := hw.2.1
    rw [c.chart_symm_val ι hw.1] at h
    exact h
  have hβ_cd : ContDiffAt ℝ ∞ β (baseCoord ι w) :=
    TauCeti.contDiffAt_symm_trans_of_mem_maximalAtlas
      (IsManifold.chart_mem_maximalAtlas (I := IB) (n := ∞) _)
      (IsManifold.chart_mem_maximalAtlas _) hβ_mem
  have hV : fderiv ℝ τ w (ι (0, 1)) = ι (0, 1) := by
    have hz : (c.chart ι).symm w ∈ c.source := (c.chart ι).map_target hw.1
    have hzd : (c.chart ι).symm w ∈ d.source := hw.2
    have hrot_c := c.hasDerivAt_rotate ι hz
    have hrot_d := d.hasDerivAt_rotate ι hzd
    have hcomp : HasDerivAt (τ ∘ fun t ↦ c.chart ι (rotate o t ((c.chart ι).symm w)))
        (fderiv ℝ τ w (ι (0, 1))) 0 := by
      have hfd : HasFDerivAt τ (fderiv ℝ τ w) (c.chart ι (rotate o 0 ((c.chart ι).symm w))) := by
        rw [rotate_zero, (c.chart ι).right_inv hw.1]
        exact (hτ_cd.differentiableAt (by simp)).hasFDerivAt
      exact hfd.comp_hasDerivAt (0 : ℝ) hrot_c
    have heq : (τ ∘ fun t ↦ c.chart ι (rotate o t ((c.chart ι).symm w))) =ᶠ[𝓝 (0 : ℝ)]
        (fun t ↦ d.chart ι (rotate o t ((c.chart ι).symm w))) := by
      filter_upwards [c.eventually_rotate ι hz] with t ht
      change d.chart ι ((c.chart ι).symm (c.chart ι (rotate o t ((c.chart ι).symm w)))) = _
      rw [(c.chart ι).left_inv ht.1]
    exact (hcomp.congr_of_eventuallyEq heq.symm).unique hrot_d
  have hbase_eq : baseCoord ι ∘ τ =ᶠ[𝓝 w] β ∘ baseCoord ι := by
    filter_upwards [τ.open_source.mem_nhds hw] with u hu
    change baseCoord ι (d.read ι ((c.chart ι).symm u).val) =
      chartAt B d.center ((chartAt B c.center).symm (baseCoord ι u))
    rw [c.chart_symm_val ι hu.1]
    rfl
  have h1 := (baseCoord ι).hasFDerivAt.comp w (hτ_cd.differentiableAt (by simp)).hasFDerivAt
  have h2 := (hβ_cd.differentiableAt (by simp)).hasFDerivAt.comp w (baseCoord ι).hasFDerivAt
  exact det_eq_of_vertical ι (fderiv ℝ τ w) (fderiv ℝ β (baseCoord ι w)) hV
    (fun v ↦ DFunLike.congr_fun (h1.unique (h2.congr_of_eventuallyEq hbase_eq)) v)

omit [T2Space M]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)] in
private lemma frame_ortho_transition {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c d : AngularFrame o ∞) {p : M} (hpc : p ∈ c.U) (hpd : p ∈ d.U) :
    ∃ R : Fin 2 → Fin 2 → ℝ,
      (∀ j : Fin 2, d.s j p = R 0 j • c.s 0 p + R 1 j • c.s 1 p) ∧
      |R 0 0 * R 1 1 - R 0 1 * R 1 0| = 1 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ‹_›
  have horth_c := c.ortho p hpc
  have horth_d := d.ortho p hpd
  let bC : OrthonormalBasis (Fin 2) ℝ (TangentSpace IB p) :=
    OrthonormalBasis.mk horth_c
      (horth_c.linearIndependent.span_eq_top_of_card_eq_finrank
        ((Fintype.card_fin 2).trans (Fact.out : finrank ℝ B = 2).symm)).ge
  let R (i j : Fin 2) : ℝ := ⟪c.s i p, d.s j p⟫
  refine ⟨R, fun j ↦ ?_, ?_⟩
  · have h := bC.sum_repr' (d.s j p)
    rw [Fin.sum_univ_two] at h
    simpa [bC, R] using h.symm
  · have h00 : R 0 0 ^ 2 + R 1 0 ^ 2 = 1 := by
      have h := bC.sum_sq_inner_right (d.s 0 p)
      rw [Fin.sum_univ_two, horth_d.1 0, one_pow] at h
      simpa [bC, R, real_inner_comm] using h
    have h11 : R 0 1 ^ 2 + R 1 1 ^ 2 = 1 := by
      have h := bC.sum_sq_inner_right (d.s 1 p)
      rw [Fin.sum_univ_two, horth_d.1 1, one_pow] at h
      simpa [bC, R, real_inner_comm] using h
    have h01 : R 0 0 * R 0 1 + R 1 0 * R 1 1 = 0 := by
      have h := bC.sum_inner_mul_inner (d.s 0 p) (d.s 1 p)
      rw [Fin.sum_univ_two, horth_d.2 (by decide)] at h
      simpa [bC, R, real_inner_comm] using h
    have hsq : (R 0 0 * R 1 1 - R 0 1 * R 1 0) ^ 2 = 1 := by
      nlinarith [sq_nonneg (R 0 0 * R 1 1 - R 0 1 * R 1 0),
        show (R 0 0 * R 1 1 - R 0 1 * R 1 0) ^ 2 + (R 0 0 * R 0 1 + R 1 0 * R 1 1) ^ 2 =
          (R 0 0 ^ 2 + R 1 0 ^ 2) * (R 0 1 ^ 2 + R 1 1 ^ 2) by ring]
    rcases sq_eq_one_iff.mp hsq with h | h <;> simp [h]

/-- On an overlap of two angular charts, `chartDensity` transforms by `|det Dτ|`. -/
lemma chartDensity_change {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c d : AngularFrame o ∞) {w : ℰ}
    (hw : w ∈ ((c.chart ι).symm.trans (d.chart ι)).source) :
    let τ := (c.chart ι).symm.trans (d.chart ι)
    chartDensity c w = |(fderiv ℝ τ w).det| * chartDensity d (τ w) := by
  intro τ
  let β := (chartAt B c.center).symm.trans (chartAt B d.center)
  let xB : B := baseCoord ι w
  let fc := (chartAt B c.center).symm
  let fd := (chartAt B d.center).symm
  let p : M := fc xB
  have hpc : p ∈ c.U := hw.1.2.1
  have hpd : p ∈ d.U := by
    have h : ((c.chart ι).symm w).val.proj ∈ d.U := hw.2.1; rwa [c.chart_symm_val ι hw.1] at h
  have hpsrc_c : p ∈ (chartAt B c.center).source := c.sub hpc
  have hpsrc_d : p ∈ (chartAt B d.center).source := d.sub hpd
  have hτ_base : baseCoord ι (τ w) = β xB := by
    change baseCoord ι (d.read ι ((c.chart ι).symm w).val) = _
    rw [c.chart_symm_val ι hw.1]; rfl
  have hfd_β : fd (β xB) = p := (chartAt B d.center).left_inv hpsrc_d
  have hτw : τ w ∈ d.target ι := (τ.map_source hw).1
  have hinv_c := c.invertible_base ι hw.1
  have hinv_d : (mfderiv IB IB fd (β xB)).IsInvertible := hτ_base ▸ d.invertible_base ι hτw
  obtain ⟨R, hds_exp, hR_abs⟩ := frame_ortho_transition c d hpc hpd
  -- Pushforward identity via `mfderiv (chartAt B d.center) p`
  have hfd_comp : mfderiv IB IB (chartAt B d.center) (fd (β xB)) ∘L mfderiv IB IB fd (β xB) =
      ContinuousLinearMap.id ℝ (TangentSpace IB (β xB)) := by
    have h1 : ContMDiffAt IB IB ∞ (chartAt B d.center) (fd (β xB)) :=
      contMDiffOn_chart.contMDiffAt ((chartAt B d.center).open_source.mem_nhds (by rwa [hfd_β]))
    have h2 : ContMDiffAt IB IB ∞ fd (β xB) := by
      have h := d.regular_base ι hτw
      rwa [hτ_base] at h
    have hc := mfderiv_comp (I := IB) (I' := IB) (I'' := IB) (β xB)
      (h1.mdifferentiableAt (by simp)) (h2.mdifferentiableAt (by simp))
    have hid : (chartAt B d.center) ∘ fd =ᶠ[𝓝 (β xB)] id := by
      filter_upwards [(chartAt B d.center).open_target.mem_nhds
        ((chartAt B d.center).map_source hpsrc_d)] with y hy
      exact (chartAt B d.center).right_inv hy
    rw [← hc, show mfderiv IB IB (chartAt B d.center ∘ fd) (β xB) = mfderiv IB IB id (β xB) from
      hid.mfderiv_eq, mfderiv_id]
  have hinv_eq : (mfderiv IB IB fd (β xB)).inverse =
      mfderiv IB IB (chartAt B d.center) (fd (β xB)) :=
    (hinv_d.eq_inverse_of_comp_eq_id_left hfd_comp).symm
  have hβ_mf : mfderiv IB IB β xB =
      mfderiv IB IB (chartAt B d.center) p ∘L mfderiv IB IB fc xB := by
    have h1 : ContMDiffAt IB IB ∞ (chartAt B d.center) (fc xB) :=
      contMDiffOn_chart.contMDiffAt ((chartAt B d.center).open_source.mem_nhds hpsrc_d)
    have h2 : ContMDiffAt IB IB ∞ fc xB := c.regular_base ι hw.1
    exact mfderiv_comp (I := IB) (I' := IB) (I'' := IB) xB
      (h1.mdifferentiableAt (by simp)) (h2.mdifferentiableAt (by simp))
  have hpush (i : Fin 2) :
      fderiv ℝ β xB (mpullback IB IB fc (c.s i) xB) =
        mfderiv IB IB (chartAt B d.center) p (c.s i p) := by
    have hmf_eq : fderiv ℝ β xB (mpullback IB IB fc (c.s i) xB) =
        mfderiv IB IB β xB (mpullback IB IB fc (c.s i) xB) := by
      rw [mfderiv_eq_fderiv]; rfl
    rw [hmf_eq, hβ_mf]
    change mfderiv IB IB (chartAt B d.center) p
        (mfderiv IB IB fc xB (mpullback IB IB fc (c.s i) xB)) = _
    rw [VectorField.mpullback_apply]
    have h1 : mfderiv IB IB fc xB ((mfderiv IB IB fc xB).inverse (c.s i (fc xB))) = c.s i (fc xB) :=
      congrArg (fun L ↦ L (c.s i (fc xB))) hinv_c.self_comp_inverse
    rw [h1]
  have hvd (j : Fin 2) :
      (mpullback IB IB fd (d.s j) (β xB) : B) =
        R 0 j • fderiv ℝ β xB (mpullback IB IB fc (c.s 0) xB) +
        R 1 j • fderiv ℝ β xB (mpullback IB IB fc (c.s 1) xB) := by
    rw [hpush 0, hpush 1, VectorField.mpullback_apply, hinv_eq]
    have hmove : (mfderiv IB IB (chartAt B d.center) (fd (β xB)) (d.s j (fd (β xB))) : B) =
        (mfderiv IB IB (chartAt B d.center) p (d.s j p) : B) := by
      rw [hfd_β]
    change (mfderiv IB IB (chartAt B d.center) (fd (β xB)) (d.s j (fd (β xB))) : B) = _
    rw [hmove, hds_exp j, map_add, map_smul, map_smul]
    rfl
  have hdet_rel : frameDet d (β xB) =
      (R 0 0 * R 1 1 - R 0 1 * R 1 0) * (fderiv ℝ β xB).det * frameDet c xB := by
    let vc0 : B := mpullback IB IB fc (c.s 0) xB
    let vc1 : B := mpullback IB IB fc (c.s 1) xB
    change det2 (B := B) (mpullback IB IB fd (d.s 0) (β xB) : B)
        (mpullback IB IB fd (d.s 1) (β xB) : B) =
      (R 0 0 * R 1 1 - R 0 1 * R 1 0) * (fderiv ℝ β xB).det * det2 (B := B) vc0 vc1
    rw [hvd 0, hvd 1, det2_linear_comb]
    change (R 0 0 * R 1 1 - R 0 1 * R 1 0) * det2 (fderiv ℝ β xB vc0) (fderiv ℝ β xB vc1) = _
    rw [det2_map_map]
    ring
  have habs_rel : |frameDet d (baseCoord ι (τ w))| =
      |(fderiv ℝ τ w).det| * |frameDet c (baseCoord ι w)| := by
    rw [hτ_base, hdet_rel, abs_mul, abs_mul, hR_abs, one_mul, det_change_smooth c d hw]
  unfold chartDensity
  rw [habs_rel, mul_inv]
  have hpos : |(fderiv ℝ τ w).det| ≠ 0 := by
    have hne := abs_ne_zero.mpr (frameDet_ne_zero d hτw)
    rw [habs_rel] at hne; exact left_ne_zero_of_mul hne
  field_simp [hpos]

/-! ### Divergence-free integration by parts on `ℰ` -/

omit [Fact (finrank ℝ B = 2)] in
/-- Integral of the directional derivative of any `C^1` compactly supported function vanishes. -/
lemma integral_fderiv_eq_zero [MeasurableSpace ℰ] [BorelSpace ℰ]
    {ψ : ℰ → ℂ} (hψ : ContDiff ℝ 1 ψ) (hsupp : HasCompactSupport ψ) (v : ℰ) :
    ∫ y : ℰ, fderiv ℝ ψ y v = 0 := by
  let F (t : ℝ) : ℂ := ∫ y : ℰ, ψ (y + t • v)
  have hF_const : F = fun _ ↦ ∫ y : ℰ, ψ y := funext fun t ↦
    integral_add_right_eq_self ψ (t • v)
  have hderiv0 : HasDerivAt F 0 0 := by
    rw [hF_const]; exact hasDerivAt_const 0 _
  -- Dominated differentiation under the integral on `Metric.ball (0 : ℝ) 1`
  obtain ⟨R, hR⟩ := hsupp.isCompact.isBounded.subset_closedBall (0 : ℰ)
  let K : Set ℰ := Metric.closedBall (0 : ℰ) (R + ‖v‖ + 1)
  have hKc : IsCompact K := isCompact_closedBall _ _
  have hcont_df : Continuous (fun y : ℰ ↦ ‖fderiv ℝ ψ y v‖) :=
    ((hψ.continuous_fderiv one_ne_zero).clm_apply continuous_const).norm
  obtain ⟨C, hC⟩ := hsupp.isCompact.exists_bound_of_continuousOn hcont_df.continuousOn
  let bound : ℰ → ℝ := K.indicator (fun _ ↦ max C 0)
  have hbound_int : Integrable bound :=
    (integrable_indicator_iff hKc.measurableSet).mpr
      (integrableOn_const (hs := hKc.measure_lt_top.ne))
  have hF_diff : HasDerivAt F (∫ y : ℰ, fderiv ℝ ψ (y + (0 : ℝ) • v) v) 0 := by
    refine (hasDerivAt_integral_of_dominated_loc_of_deriv_le (F := fun t y ↦ ψ (y + t • v))
      (F' := fun t y ↦ fderiv ℝ ψ (y + t • v) v) (x₀ := (0 : ℝ)) (s := Metric.ball 0 1)
      (bound := bound) (Metric.ball_mem_nhds 0 one_pos) ?_ ?_ ?_ ?_ hbound_int ?_).2
    · exact Eventually.of_forall fun t ↦
        (hψ.continuous.comp (continuous_id.add continuous_const)).aestronglyMeasurable
    · have h0 : (fun y : ℰ ↦ ψ (y + (0 : ℝ) • v)) = ψ := by funext y; simp
      rw [h0]
      exact hψ.continuous.integrable_of_hasCompactSupport hsupp
    · exact (((hψ.continuous_fderiv one_ne_zero).comp
        (continuous_id.add continuous_const)).clm_apply continuous_const).aestronglyMeasurable
    · refine Eventually.of_forall fun y t ht ↦ ?_
      have ht1 : |t| < 1 := by simpa [Real.dist_eq] using ht
      by_cases hy : y + t • v ∈ tsupport ψ
      · have hyK : y ∈ K := by
          have h1 : ‖y + t • v‖ ≤ R := by simpa using hR hy
          have h2 : ‖y‖ ≤ ‖y + t • v‖ + ‖t • v‖ := by
            have := norm_sub_le (y + t • v) (t • v); simpa using this
          have h3 : ‖t • v‖ ≤ ‖v‖ := by
            rw [norm_smul, Real.norm_eq_abs]; nlinarith [norm_nonneg v]
          show dist y 0 ≤ R + ‖v‖ + 1
          rw [dist_zero_right]; linarith
        dsimp only [bound]
        rw [Set.indicator_of_mem hyK]
        have hleC : ‖fderiv ℝ ψ (y + t • v) v‖ ≤ C := by simpa using hC _ hy
        exact hleC.trans (le_max_left C 0)
      · have h0 : fderiv ℝ ψ (y + t • v) = 0 := by
          rw [(notMem_tsupport_iff_eventuallyEq.mp hy).fderiv_eq]; simp
        rw [h0]
        change ‖(0 : ℂ)‖ ≤ bound y
        rw [norm_zero]
        exact Set.indicator_nonneg (fun _ _ ↦ le_max_right C 0) y
    · refine Eventually.of_forall fun y t _ ↦ ?_
      have hline : HasDerivAt (fun s : ℝ ↦ y + s • v) v t := by
        simpa using ((hasDerivAt_id' t).smul_const v).const_add y
      exact (hψ.differentiable one_ne_zero (y + t • v)).hasFDerivAt.comp_hasDerivAt t hline
  have heq := hF_diff.unique hderiv0
  simpa using heq

omit [Fact (finrank ℝ B = 2)] in
/-- Any function continuous on an open set `U` and vanishing outside a compact subset `K ⊆ U` is
integrable. -/
lemma integrable_of_continuousOn_support_subset [MeasurableSpace ℰ] [BorelSpace ℰ]
    {U K : Set ℰ} (hU : IsOpen U) (hK : IsCompact K) (hKU : K ⊆ U)
    {g : ℰ → ℂ} (hg : ContinuousOn g U) (hzero : ∀ y ∉ K, g y = 0) :
    Integrable g := by
  have hcont : Continuous g := by
    rw [continuous_iff_continuousAt]; intro y
    by_cases hy : y ∈ U
    · exact hg.continuousAt (hU.mem_nhds hy)
    · refine (continuousAt_const (y := (0 : ℂ))).congr ?_
      filter_upwards [hK.isClosed.isOpen_compl.mem_nhds fun hm ↦ hy (hKU hm)] with u hu
      exact (hzero u hu).symm
  exact hcont.integrable_of_hasCompactSupport
    (HasCompactSupport.of_support_subset_isCompact hK fun y hy ↦ by
      by_contra hnot; exact hy (hzero y hnot))

omit [Fact (finrank ℝ B = 2)] in
private lemma ibp_pointwise_div {U : Set ℰ} (hU : IsOpen U)
    {Y : ℰ → ℰ} (hY : ContDiffOn ℝ 1 Y U) {ρ : ℰ → ℝ} (hρ : ContDiffOn ℝ 1 ρ U)
    (hdiv : ∀ y ∈ U,
      ∑ j : Fin (finrank ℝ ℰ),
        fderiv ℝ (fun u ↦ ⟪stdOrthonormalBasis ℝ ℰ j, Y u⟫ * ρ u) y
          (stdOrthonormalBasis ℝ ℰ j) = 0)
    {φ : ℰ → ℝ} (hφ : ContDiff ℝ 1 φ) (hφU : tsupport φ ⊆ U)
    {F : ℰ → ℂ} (hF : ContDiffOn ℝ 1 F U) (y : ℰ) :
    let b := stdOrthonormalBasis ℝ ℰ
    let ψ : ℰ → ℂ := fun u ↦ if u ∈ U then (φ u : ℂ) * F u else 0
    let G : Fin (finrank ℝ ℰ) → ℰ → ℂ := fun j u ↦
      if u ∈ U then ((⟪b j, Y u⟫ * ρ u : ℝ) : ℂ) * ψ u else 0
    (∑ j : Fin (finrank ℝ ℰ), fderiv ℝ (G j) y (b j)) =
      ((fderiv ℝ φ y (Y y) : ℝ) : ℂ) * F y * (ρ y : ℂ) +
        (φ y : ℂ) * fderiv ℝ F y (Y y) * (ρ y : ℂ) := by
  intro b ψ G
  by_cases hy : y ∈ U
  · have hGj_ev (j : Fin (finrank ℝ ℰ)) : G j =ᶠ[𝓝 y]
        (fun u ↦ ((⟪b j, Y u⟫ * ρ u : ℝ) : ℂ) * ((φ u : ℂ) * F u)) := by
      filter_upwards [hU.mem_nhds hy] with u hu; simp [G, ψ, hu]
    have hterm (j : Fin (finrank ℝ ℰ)) : fderiv ℝ (G j) y (b j) =
        ((fderiv ℝ (fun u ↦ ⟪b j, Y u⟫ * ρ u) y (b j) : ℝ) : ℂ) * ((φ y : ℂ) * F y) +
        ((⟪b j, Y y⟫ * ρ y : ℝ) : ℂ) *
          (((fderiv ℝ φ y (b j) : ℝ) : ℂ) * F y + (φ y : ℂ) * fderiv ℝ F y (b j)) := by
      rw [(hGj_ev j).fderiv_eq]
      have ha : DifferentiableAt ℝ (fun u ↦ ⟪b j, Y u⟫ * ρ u) y :=
        (((innerSL ℝ (b j)).differentiableAt.comp y
          ((hY.contDiffAt (hU.mem_nhds hy)).differentiableAt one_ne_zero)).mul
          ((hρ.contDiffAt (hU.mem_nhds hy)).differentiableAt one_ne_zero))
      have haC := Complex.ofRealCLM.hasFDerivAt.comp y ha.hasFDerivAt
      have hφC := Complex.ofRealCLM.hasFDerivAt.comp y (hφ.differentiable one_ne_zero y).hasFDerivAt
      have hF_d := ((hF.contDiffAt (hU.mem_nhds hy)).differentiableAt one_ne_zero).hasFDerivAt
      have hprod := haC.mul (hφC.mul hF_d)
      change fderiv ℝ ((⇑Complex.ofRealCLM ∘ fun u ↦ ⟪b j, Y u⟫ * ρ u) *
          (⇑Complex.ofRealCLM ∘ φ * F)) y (b j) = _
      rw [hprod.fderiv]
      change ((⟪b j, Y y⟫ * ρ y : ℝ) : ℂ) *
          ((φ y : ℂ) * fderiv ℝ F y (b j) + F y * ((fderiv ℝ φ y (b j) : ℝ) : ℂ)) +
        ((φ y : ℂ) * F y) * ((fderiv ℝ (fun u ↦ ⟪b j, Y u⟫ * ρ u) y (b j) : ℝ) : ℂ) = _
      ring
    simp_rw [hterm]
    rw [Finset.sum_add_distrib, ← Finset.sum_mul]
    have hdiv0 : (∑ j : Fin (finrank ℝ ℰ),
        ((fderiv ℝ (fun u ↦ ⟪b j, Y u⟫ * ρ u) y (b j) : ℝ) : ℂ)) = 0 := by
      norm_cast; exact hdiv y hy
    rw [hdiv0, zero_mul, zero_add]
    have hYexp : Y y = ∑ j : Fin (finrank ℝ ℰ), ⟪b j, Y y⟫ • b j := (b.sum_repr' (Y y)).symm
    have hsumφ : (∑ j : Fin (finrank ℝ ℰ),
          ((⟪b j, Y y⟫ * ρ y : ℝ) : ℂ) * (((fderiv ℝ φ y (b j) : ℝ) : ℂ) * F y)) =
        ((fderiv ℝ φ y (Y y) : ℝ) : ℂ) * F y * (ρ y : ℂ) := by
      conv_rhs => rw [hYexp, map_sum]
      simp only [map_smul, smul_eq_mul, Complex.ofReal_sum, Complex.ofReal_mul, Finset.sum_mul]
      exact Finset.sum_congr rfl fun j _ ↦ by ring
    have hsumF : (∑ j : Fin (finrank ℝ ℰ),
          ((⟪b j, Y y⟫ * ρ y : ℝ) : ℂ) * ((φ y : ℂ) * fderiv ℝ F y (b j))) =
        (φ y : ℂ) * fderiv ℝ F y (Y y) * (ρ y : ℂ) := by
      conv_rhs => rw [hYexp, map_sum]
      simp only [map_smul, Complex.real_smul, Finset.mul_sum, Finset.sum_mul, Complex.ofReal_mul]
      exact Finset.sum_congr rfl fun j _ ↦ by ring
    simp_rw [mul_add]
    rw [Finset.sum_add_distrib, hsumφ, hsumF]
  · have hnot : y ∉ tsupport φ := fun h ↦ hy (hφU h)
    have hφ0 : φ =ᶠ[𝓝 y] 0 := notMem_tsupport_iff_eventuallyEq.mp hnot
    have hφy : φ y = 0 := hφ0.self_of_nhds
    have hdf0 : fderiv ℝ φ y = 0 := by rw [hφ0.fderiv_eq]; simp
    have hG0 (j : Fin (finrank ℝ ℰ)) : fderiv ℝ (G j) y = 0 := by
      have hev : G j =ᶠ[𝓝 y] 0 := by filter_upwards [hφ0] with u hu; simp [G, ψ, hu]
      rw [hev.fderiv_eq]; simp
    simp [hφy, hdf0, hG0]

omit [Fact (finrank ℝ B = 2)] in
/-- Divergence theorem for a smooth vector field on an open set `U ⊆ ℰ`: if
`∑ j, fderiv ℝ (fun y ↦ ⟪b j, Y y⟫ * ρ y) y (b j) = 0` on `U`, then `Y` is skew-adjoint
against `ρ` on compactly supported smooth functions. -/
lemma ibp_divergence_free [MeasurableSpace ℰ] [BorelSpace ℰ]
    {U : Set ℰ} (hU : IsOpen U) {Y : ℰ → ℰ} (hY : ContDiffOn ℝ 1 Y U)
    {ρ : ℰ → ℝ} (hρ : ContDiffOn ℝ 1 ρ U)
    (hdiv : ∀ y ∈ U,
      ∑ j : Fin (finrank ℝ ℰ),
        fderiv ℝ (fun u ↦ ⟪stdOrthonormalBasis ℝ ℰ j, Y u⟫ * ρ u) y
          (stdOrthonormalBasis ℝ ℰ j) = 0)
    {φ : ℰ → ℝ} (hφ : ContDiff ℝ 1 φ) (hφsupp : HasCompactSupport φ) (hφU : tsupport φ ⊆ U)
    {F : ℰ → ℂ} (hF : ContDiffOn ℝ 1 F U) :
    ∫ y : ℰ, ((fderiv ℝ φ y (Y y) : ℝ) : ℂ) * F y * (ρ y : ℂ) =
      -∫ y : ℰ, (φ y : ℂ) * fderiv ℝ F y (Y y) * (ρ y : ℂ) := by
  let b := stdOrthonormalBasis ℝ ℰ
  let d := finrank ℝ ℰ
  let ψ : ℰ → ℂ := fun y ↦ if y ∈ U then (φ y : ℂ) * F y else 0
  have hψ_cd : ContDiff ℝ 1 ψ := by
    rw [contDiff_iff_contDiffAt]; intro y
    by_cases hy : y ∈ U
    · refine ((Complex.ofRealCLM.contDiff.comp hφ).contDiffAt.mul
        (hF.contDiffAt (hU.mem_nhds hy))).congr_of_eventuallyEq ?_
      filter_upwards [hU.mem_nhds hy] with u hu; simp [ψ, hu]
    · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
      filter_upwards [notMem_tsupport_iff_eventuallyEq.mp fun h ↦ hy (hφU h)] with u hu
      simp [ψ, hu]
  let G (j : Fin d) (y : ℰ) : ℂ :=
    if y ∈ U then ((⟪b j, Y y⟫ * ρ y : ℝ) : ℂ) * ψ y else 0
  have hG_cd (j : Fin d) : ContDiff ℝ 1 (G j) := by
    rw [contDiff_iff_contDiffAt]; intro y
    by_cases hy : y ∈ U
    · have hcoeff : ContDiffAt ℝ 1 (fun u ↦ ⟪b j, Y u⟫ * ρ u) y :=
        ((innerSL ℝ (b j)).contDiff.contDiffAt.comp _ (hY.contDiffAt (hU.mem_nhds hy))).mul
          (hρ.contDiffAt (hU.mem_nhds hy))
      refine ((Complex.ofRealCLM.contDiff.contDiffAt.comp _ hcoeff).mul
        hψ_cd.contDiffAt).congr_of_eventuallyEq ?_
      filter_upwards [hU.mem_nhds hy] with u hu; simp [G, hu]
    · refine (contDiffAt_const (c := (0 : ℂ))).congr_of_eventuallyEq ?_
      filter_upwards [notMem_tsupport_iff_eventuallyEq.mp fun h ↦ hy (hφU h)] with u hu
      simp [G, ψ, hu]
  have hG_supp (j : Fin d) : HasCompactSupport (G j) :=
    HasCompactSupport.of_support_subset_isCompact hφsupp.isCompact fun y hy ↦ by
      by_contra hnot
      have h0 : φ y = 0 := (notMem_tsupport_iff_eventuallyEq.mp
        (fun h ↦ hnot (by simpa using h))).self_of_nhds
      exact hy (by simp [G, ψ, h0])
  have hsum0 : ∑ j : Fin d, ∫ y : ℰ, fderiv ℝ (G j) y (b j) = 0 :=
    Finset.sum_eq_zero fun j _ ↦ integral_fderiv_eq_zero (hG_cd j) (hG_supp j) (b j)
  have hint_j (j : Fin d) : Integrable (fun y : ℰ ↦ fderiv ℝ (G j) y (b j)) :=
    (((hG_cd j).continuous_fderiv one_ne_zero).clm_apply
      continuous_const).integrable_of_hasCompactSupport
      ((hG_supp j).fderiv ℝ |>.comp_left (g := fun L : ℰ →L[ℝ] ℂ ↦ L (b j)) rfl)
  have hsum_int : ∀ s : Finset (Fin d),
      Integrable (fun y : ℰ ↦ ∑ j ∈ s, fderiv ℝ (G j) y (b j)) ∧
      ∑ j ∈ s, ∫ y : ℰ, fderiv ℝ (G j) y (b j) =
        ∫ y : ℰ, ∑ j ∈ s, fderiv ℝ (G j) y (b j) := fun s ↦ by
    induction s using Finset.induction_on with
    | empty => exact ⟨by simp, by simp⟩
    | insert a s ha ih =>
      refine ⟨?_, ?_⟩
      · have heq : (fun y : ℰ ↦ ∑ j ∈ insert a s, fderiv ℝ (G j) y (b j)) =
            fun y ↦ fderiv ℝ (G a) y (b a) + ∑ j ∈ s, fderiv ℝ (G j) y (b j) := by
          funext y; exact Finset.sum_insert ha
        rw [heq]; exact (hint_j a).add ih.1
      · rw [Finset.sum_insert ha, ih.2, ← integral_add (hint_j a) ih.1]
        refine integral_congr_ae (Eventually.of_forall fun y ↦ ?_)
        dsimp only; exact (Finset.sum_insert (f := fun j ↦ fderiv ℝ (G j) y (b j)) ha).symm
  rw [(hsum_int Finset.univ).2] at hsum0
  have hpt : ∀ y : ℰ, (∑ j : Fin d, fderiv ℝ (G j) y (b j)) =
      ((fderiv ℝ φ y (Y y) : ℝ) : ℂ) * F y * (ρ y : ℂ) +
        (φ y : ℂ) * fderiv ℝ F y (Y y) * (ρ y : ℂ) :=
    fun y ↦ ibp_pointwise_div hU hY hρ hdiv hφ hφU hF y
  simp_rw [hpt] at hsum0
  have hint1 : Integrable (fun y : ℰ ↦ ((fderiv ℝ φ y (Y y) : ℝ) : ℂ) * F y * (ρ y : ℂ)) :=
    integrable_of_continuousOn_support_subset hU hφsupp.isCompact hφU
      (fun y hy ↦ (((Complex.ofRealCLM.continuous.continuousAt.comp
          ((hφ.continuous_fderiv one_ne_zero).continuousAt.clm_apply
            (hY.contDiffAt (hU.mem_nhds hy)).continuousAt)).mul
          (hF.contDiffAt (hU.mem_nhds hy)).continuousAt).mul
          (Complex.ofRealCLM.continuous.continuousAt.comp
            (hρ.contDiffAt (hU.mem_nhds hy)).continuousAt)).continuousWithinAt)
      (fun y hy ↦ by
        have hdf : fderiv ℝ φ y = 0 := by
          rw [(notMem_tsupport_iff_eventuallyEq.mp hy).fderiv_eq]; simp
        simp [hdf])
  have hint2 : Integrable (fun y : ℰ ↦ (φ y : ℂ) * fderiv ℝ F y (Y y) * (ρ y : ℂ)) :=
    integrable_of_continuousOn_support_subset hU hφsupp.isCompact hφU
      (fun y hy ↦ (((Complex.ofRealCLM.continuous.continuousAt.comp
          hφ.continuous.continuousAt).mul
          (((hF.contDiffAt (hU.mem_nhds hy)).fderiv_right (m := (0 : ℕ∞ω))
            (by norm_num)).continuousAt.clm_apply
            (hY.contDiffAt (hU.mem_nhds hy)).continuousAt)).mul
          (Complex.ofRealCLM.continuous.continuousAt.comp
            (hρ.contDiffAt (hU.mem_nhds hy)).continuousAt)).continuousWithinAt)
      (fun y hy ↦ by
        have h0 : φ y = 0 := (notMem_tsupport_iff_eventuallyEq.mp hy).self_of_nhds
        simp [h0])
  rw [integral_add hint1 hint2] at hsum0
  exact eq_neg_of_add_eq_zero_left hsum0

/-! ### Vanishing divergence of `V` and `X` against `chartDensity c` -/

/-- Basis-independence of the divergence sum: `∑ j, fderiv (⟪b j, W ·⟫) y (b j) = tr(D W(y))`
equals the trace in the product basis `{ι (e₀, 0), ι (e₁, 0), ι (0, 1)}`. -/
private lemma div_sum_eq_product_trace {W : ℰ → ℰ} {y : ℰ} (hW : DifferentiableAt ℝ W y) :
    (∑ j : Fin (finrank ℝ ℰ),
      fderiv ℝ (fun u ↦ ⟪stdOrthonormalBasis ℝ ℰ j, W u⟫) y (stdOrthonormalBasis ℝ ℰ j)) =
    ⟪baseONB (B := B) 0, baseCoord ι (fderiv ℝ W y (ι (baseONB 0, 0)))⟫ +
    ⟪baseONB (B := B) 1, baseCoord ι (fderiv ℝ W y (ι (baseONB 1, 0)))⟫ +
    angleCoord ι (fderiv ℝ W y (ι (0, 1))) := by
  let b := stdOrthonormalBasis ℝ ℰ
  have hterm (j : Fin (finrank ℝ ℰ)) :
      fderiv ℝ (fun u ↦ ⟪stdOrthonormalBasis ℝ ℰ j, W u⟫) y (stdOrthonormalBasis ℝ ℰ j) =
        ⟪stdOrthonormalBasis ℝ ℰ j, fderiv ℝ W y (stdOrthonormalBasis ℝ ℰ j)⟫ := by
    have h := (innerSL ℝ (stdOrthonormalBasis ℝ ℰ j)).hasFDerivAt.comp y hW.hasFDerivAt
    change fderiv ℝ (⇑(innerSL ℝ (stdOrthonormalBasis ℝ ℰ j)) ∘ W) y (stdOrthonormalBasis ℝ ℰ j) = _
    rw [h.fderiv]
    rfl
  simp_rw [hterm]
  -- Both sides equal `LinearMap.trace ℝ ℰ (fderiv ℝ W y)`
  have hlhs : (∑ j : Fin (finrank ℝ ℰ), ⟪b j, fderiv ℝ W y (b j)⟫) =
      LinearMap.trace ℝ ℰ (fderiv ℝ W y).toLinearMap := by
    rw [LinearMap.trace_eq_matrix_trace ℝ b.toBasis]
    simp only [Matrix.trace, Matrix.diag, LinearMap.toMatrix_apply,
      OrthonormalBasis.coe_toBasis_repr_apply, OrthonormalBasis.repr_apply_apply,
      OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe]
  let eProd : Fin 3 → ℰ := ![ι (baseONB 0, 0), ι (baseONB 1, 0), ι (0, 1)]
  have horth : Orthonormal ℝ eProd := by
    rw [orthonormal_iff_ite]
    intro i j
    fin_cases i <;> fin_cases j <;>
      simp [eProd, WithLp.prod_inner_apply, baseONB.orthonormal.1,
        baseONB.orthonormal.2 (by decide : (0 : Fin 2) ≠ 1),
        baseONB.orthonormal.2 (by decide : (1 : Fin 2) ≠ 0)]
  have hcard : Fintype.card (Fin 3) = finrank ℝ ℰ := by
    have h1 : finrank ℝ ℰ = finrank ℝ (B × ℝ) :=
      (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).toLinearEquiv.finrank_eq
    rw [h1, Module.finrank_prod, Module.finrank_self, (Fact.out : finrank ℝ B = 2)]
    rfl
  let bProd : OrthonormalBasis (Fin 3) ℝ ℰ :=
    OrthonormalBasis.mk horth (horth.linearIndependent.span_eq_top_of_card_eq_finrank hcard).ge
  have hrhs : LinearMap.trace ℝ ℰ (fderiv ℝ W y).toLinearMap =
      ⟪baseONB (B := B) 0, baseCoord ι (fderiv ℝ W y (ι (baseONB 0, 0)))⟫ +
      ⟪baseONB (B := B) 1, baseCoord ι (fderiv ℝ W y (ι (baseONB 1, 0)))⟫ +
      angleCoord ι (fderiv ℝ W y (ι (0, 1))) := by
    rw [LinearMap.trace_eq_matrix_trace ℝ bProd.toBasis]
    simp only [Matrix.trace, Matrix.diag, Fin.sum_univ_three, LinearMap.toMatrix_apply,
      OrthonormalBasis.coe_toBasis_repr_apply, OrthonormalBasis.repr_apply_apply,
      OrthonormalBasis.coe_toBasis, ContinuousLinearMap.coe_coe, bProd, OrthonormalBasis.coe_mk,
      eProd, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.tail_cons,
      Matrix.head_cons]
    simp [WithLp.prod_inner_apply, baseCoord, angleCoord]
  rw [hlhs, hrhs]

private lemma fderiv_base_density {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {w : ℰ} (hw : w ∈ c.target ι) :
    let f := (chartAt B c.center).symm
    let v0 : B → B := fun u ↦ mpullback IB IB f (c.s 0) u
    let v1 : B → B := fun u ↦ mpullback IB IB f (c.s 1) u
    let ρB : B → ℝ := fun x ↦ |frameDet c x|⁻¹
    let x := baseCoord ι w
    DifferentiableAt ℝ ρB x ∧
    (∀ u : B, fderiv ℝ (frameDet c) x u =
      det2 (fderiv ℝ v0 x u) (v1 x) + det2 (v0 x) (fderiv ℝ v1 x u)) ∧
    (∀ u : B, fderiv ℝ ρB x u = -ρB x * (frameDet c x)⁻¹ * fderiv ℝ (frameDet c) x u) := by
  intro f v0 v1 ρB x
  have hsf := c.frame_equations_of_le ι le_rfl hw
  have hdet_ne : frameDet c x ≠ 0 := frameDet_ne_zero c hw
  have hdet_cd : DifferentiableAt ℝ (frameDet c) x :=
    (contDiffAt_frameDet c hw).differentiableAt (by simp)
  have habs : ρB =ᶠ[𝓝 x] (fun y ↦ if 0 < frameDet c x
      then (frameDet c y)⁻¹ else -(frameDet c y)⁻¹) := by
    rcases lt_or_gt_of_ne hdet_ne with hlt | hgt
    · filter_upwards [hdet_cd.continuousAt.eventually (Iio_mem_nhds hlt)] with y hy
      simp [ρB, abs_of_neg hy, hlt.not_gt]
    · filter_upwards [hdet_cd.continuousAt.eventually (Ioi_mem_nhds hgt)] with y hy
      simp [ρB, abs_of_pos hy, hgt]
  refine ⟨?_, fun u ↦ ?_, fun u ↦ ?_⟩
  · refine DifferentiableAt.congr_of_eventuallyEq ?_ habs
    split_ifs
    · exact hdet_cd.inv hdet_ne
    · exact (hdet_cd.inv hdet_ne).neg
  · have h00 := (innerSL ℝ (baseONB (B := B) 0)).hasFDerivAt.comp x hsf.da.hasFDerivAt
    have h11 := (innerSL ℝ (baseONB (B := B) 1)).hasFDerivAt.comp x hsf.db.hasFDerivAt
    have h10 := (innerSL ℝ (baseONB (B := B) 1)).hasFDerivAt.comp x hsf.da.hasFDerivAt
    have h01 := (innerSL ℝ (baseONB (B := B) 0)).hasFDerivAt.comp x hsf.db.hasFDerivAt
    have hd := (h00.mul h11).sub (h10.mul h01)
    change fderiv ℝ (⇑(innerSL ℝ (baseONB (B := B) 0)) ∘ v0 *
        ⇑(innerSL ℝ (baseONB (B := B) 1)) ∘ v1 -
      ⇑(innerSL ℝ (baseONB (B := B) 1)) ∘ v0 *
        ⇑(innerSL ℝ (baseONB (B := B) 0)) ∘ v1) x u = _
    rw [hd.fderiv]
    unfold det2
    change (⟪baseONB 0, v0 x⟫ * ⟪baseONB 1, fderiv ℝ v1 x u⟫ +
        ⟪baseONB 1, v1 x⟫ * ⟪baseONB 0, fderiv ℝ v0 x u⟫) -
      (⟪baseONB 1, v0 x⟫ * ⟪baseONB 0, fderiv ℝ v1 x u⟫ +
        ⟪baseONB 0, v1 x⟫ * ⟪baseONB 1, fderiv ℝ v0 x u⟫) = _
    ring
  · rw [habs.fderiv_eq]
    have hinv_d := (hasDerivAt_inv hdet_ne).comp_hasFDerivAt x hdet_cd.hasFDerivAt
    rcases lt_or_gt_of_ne hdet_ne with hlt | hgt
    · simp only [hlt.not_gt, ↓reduceIte]
      have h1 := hinv_d.neg
      change fderiv ℝ (-(fun y : ℝ ↦ y⁻¹) ∘ frameDet c) x u = _
      rw [h1.fderiv]
      change -(-(frameDet c x ^ 2)⁻¹ • fderiv ℝ (frameDet c) x u) = _
      simp only [ρB, abs_of_neg hlt, smul_eq_mul]; field_simp [hdet_ne]
    · simp only [hgt, ↓reduceIte]
      change fderiv ℝ ((fun y : ℝ ↦ y⁻¹) ∘ frameDet c) x u = _
      rw [hinv_d.fderiv]
      change -(frameDet c x ^ 2)⁻¹ • fderiv ℝ (frameDet c) x u = _
      simp only [ρB, abs_of_pos hgt, smul_eq_mul]; field_simp [hdet_ne]

/-- Base divergence identity `trace2(D(ρ • v₀)) = α₁ * ρ` and `trace2(D(ρ • v₁)) = -α₀ * ρ`
directly from the 2D torsion equation `SurfaceFrameAt.torsion`. -/
private lemma base_frame_div {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {w : ℰ} (hw : w ∈ c.target ι) :
    let f := (chartAt B c.center).symm
    let v0 : B → B := fun u ↦ mpullback IB IB f (c.s 0) u
    let v1 : B → B := fun u ↦ mpullback IB IB f (c.s 1) u
    let ρB : B → ℝ := fun x ↦ |frameDet c x|⁻¹
    let x := baseCoord ι w
    trace2 (fderiv ℝ (fun u ↦ ρB u • v0 u) x) = spin c.s 1 (f x) * ρB x ∧
    trace2 (fderiv ℝ (fun u ↦ ρB u • v1 u) x) = -(spin c.s 0 (f x) * ρB x) := by
  intro f v0 v1 ρB x
  have hsf := c.frame_equations_of_le ι le_rfl hw
  have hdet_ne : frameDet c x ≠ 0 := frameDet_ne_zero c hw
  obtain ⟨hρ_diff, hdet_deriv', hρ_deriv'⟩ := fderiv_base_density c hw
  have hdet_deriv (u : B) : fderiv ℝ (frameDet c) x u =
      det2 (fderiv ℝ v0 x u) (v1 x) + det2 (v0 x) (fderiv ℝ v1 x u) := hdet_deriv' u
  have hρ_deriv (u : B) :
      fderiv ℝ ρB x u = -ρB x * (frameDet c x)⁻¹ * fderiv ℝ (frameDet c) x u := hρ_deriv' u
  have htrace_smul (v : B → B) (hv : DifferentiableAt ℝ v x) :
      trace2 (fderiv ℝ (fun u ↦ ρB u • v u) x) =
        ρB x * trace2 (fderiv ℝ v x) + fderiv ℝ ρB x (v x) := by
    have h1 := hρ_diff.hasFDerivAt.smul hv.hasFDerivAt
    change trace2 (fderiv ℝ (ρB • v) x) = _
    rw [h1.fderiv]
    unfold trace2
    change ⟪baseONB 0, ρB x • fderiv ℝ v x (baseONB 0) + fderiv ℝ ρB x (baseONB 0) • v x⟫ +
      ⟪baseONB 1, ρB x • fderiv ℝ v x (baseONB 1) + fderiv ℝ ρB x (baseONB 1) • v x⟫ = _
    simp only [inner_add_right, real_inner_smul_right]
    have hfd_v : fderiv ℝ ρB x (v x) =
        ⟪baseONB 0, v x⟫ * fderiv ℝ ρB x (baseONB 0) +
        ⟪baseONB 1, v x⟫ * fderiv ℝ ρB x (baseONB 1) := by
      conv_lhs => rw [expand_baseONB (v x)]
      rw [map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]
    rw [hfd_v]; ring
  have hbracket : fderiv ℝ v1 x (v0 x) - fderiv ℝ v0 x (v1 x) =
      (-(spin c.s 0 (f x))) • v0 x + (-(spin c.s 1 (f x))) • v1 x := hsf.torsion
  constructor
  · rw [htrace_smul v0 hsf.da, hρ_deriv (v0 x), hdet_deriv (v0 x)]
    have hid := det2_linear_identity (fderiv ℝ v0 x) (v0 x) (v1 x)
    have hdiff : trace2 (fderiv ℝ v0 x) * frameDet c x -
        (det2 (fderiv ℝ v0 x (v0 x)) (v1 x) + det2 (v0 x) (fderiv ℝ v1 x (v0 x))) =
        det2 (v0 x) (fderiv ℝ v0 x (v1 x) - fderiv ℝ v1 x (v0 x)) := by
      change trace2 (fderiv ℝ v0 x) * det2 (v0 x) (v1 x) - _ = _
      rw [← hid]; unfold det2; simp only [inner_sub_right]; ring
    have hsub : fderiv ℝ v0 x (v1 x) - fderiv ℝ v1 x (v0 x) =
        spin c.s 0 (f x) • v0 x + spin c.s 1 (f x) • v1 x := by
      rw [← neg_sub, hbracket, neg_add, ← neg_smul, ← neg_smul, neg_neg, neg_neg]
    have hdet_val : det2 (v0 x) (fderiv ℝ v0 x (v1 x) - fderiv ℝ v1 x (v0 x)) =
        spin c.s 1 (f x) * frameDet c x := by
      have hc := det2_linear_comb 1 0 (spin c.s 0 (f x)) (spin c.s 1 (f x)) (v0 x) (v1 x)
      simpa [hsub, frameDet] using hc
    have hkey := hdiff.trans hdet_val
    field_simp [hdet_ne]; linear_combination ρB x * hkey
  · rw [htrace_smul v1 hsf.db, hρ_deriv (v1 x), hdet_deriv (v1 x)]
    have hid := det2_linear_identity (fderiv ℝ v1 x) (v0 x) (v1 x)
    have hdiff : trace2 (fderiv ℝ v1 x) * frameDet c x -
        (det2 (fderiv ℝ v0 x (v1 x)) (v1 x) + det2 (v0 x) (fderiv ℝ v1 x (v1 x))) =
        det2 (fderiv ℝ v1 x (v0 x) - fderiv ℝ v0 x (v1 x)) (v1 x) := by
      change trace2 (fderiv ℝ v1 x) * det2 (v0 x) (v1 x) - _ = _
      rw [← hid]; unfold det2; simp only [inner_sub_right]; ring
    have hdet_val : det2 (fderiv ℝ v1 x (v0 x) - fderiv ℝ v0 x (v1 x)) (v1 x) =
        -(spin c.s 0 (f x)) * frameDet c x := by
      have hc := det2_linear_comb (-(spin c.s 0 (f x))) (-(spin c.s 1 (f x))) 0 1 (v0 x) (v1 x)
      simpa [hbracket, frameDet] using hc
    have hkey := hdiff.trans hdet_val
    field_simp [hdet_ne]; linear_combination ρB x * hkey

/-- Integration by parts for `V`, `X`, and `H` on an open `V ⊆ c.target ι` against
`chartDensity c`. -/
lemma ibp_V_chart [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {V : Set ℰ} (hV : IsOpen V) (hVc : V ⊆ c.target ι)
    {φ : ℰ → ℝ} (hφ : ContDiff ℝ ∞ φ) (hφsupp : HasCompactSupport φ) (hφV : tsupport φ ⊆ V)
    {F : ℰ → ℂ} (hF : ContDiffOn ℝ ∞ F V) :
    ∫ y : ℰ, ((fderiv ℝ φ y (ι (0, 1)) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ) =
      -∫ y : ℰ, (φ y : ℂ) * fderiv ℝ F y (ι (0, 1)) * (chartDensity c y : ℂ) := by
  refine ibp_divergence_free hV contDiffOn_const
    (((contDiffOn_chartDensity c).mono hVc).of_le (by simp)) ?_
    (hφ.of_le (by simp)) hφsupp hφV (hF.of_le (by simp))
  intro y hy
  have hρ_diff : DifferentiableAt ℝ (chartDensity c) y :=
    ((contDiffOn_chartDensity c).contDiffAt ((c.open_target ι).mem_nhds (hVc hy))).differentiableAt
      (by simp)
  have hW_diff : DifferentiableAt ℝ (fun u : ℰ ↦ chartDensity c u • ι (0, 1)) y :=
    hρ_diff.smul (differentiableAt_const _)
  have hsum_eq : (∑ j : Fin (finrank ℝ ℰ),
      fderiv ℝ (fun u ↦ ⟪stdOrthonormalBasis ℝ ℰ j, ι (0, 1)⟫ * chartDensity c u) y
        (stdOrthonormalBasis ℝ ℰ j)) =
      ∑ j : Fin (finrank ℝ ℰ),
        fderiv ℝ (fun u ↦ ⟪stdOrthonormalBasis ℝ ℰ j, chartDensity c u • ι (0, 1)⟫) y
          (stdOrthonormalBasis ℝ ℰ j) := by
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    congr 1; congr 1; funext u; rw [real_inner_smul_right, mul_comm]
  rw [hsum_eq, div_sum_eq_product_trace hW_diff]
  have hfd : fderiv ℝ (fun u : ℰ ↦ chartDensity c u • ι (0, 1)) y =
      (fderiv ℝ (chartDensity c) y).smulRight (ι (0, 1)) := by
    have h := hρ_diff.hasFDerivAt.smul (hasFDerivAt_const (ι (0, 1)) y)
    change fderiv ℝ (chartDensity c • fun _ : ℰ ↦ ι (0, 1)) y = _
    simpa using h.fderiv
  rw [hfd]
  simp only [ContinuousLinearMap.smulRight_apply, map_smul, baseCoord_apply, smul_zero,
    inner_zero_right, zero_add, angleCoord_apply, smul_eq_mul, mul_one]
  have hconst : (fun t : ℝ ↦ chartDensity c (y + t • ι (0, 1))) = fun _ ↦ chartDensity c y := by
    funext t; simp [chartDensity, baseCoord]
  have hline : HasDerivAt (fun t : ℝ ↦ chartDensity c (y + t • ι (0, 1)))
      (fderiv ℝ (chartDensity c) y (ι (0, 1))) 0 := by
    have h1 : HasDerivAt (fun t : ℝ ↦ y + t • ι (0, 1)) (ι (0, 1)) 0 := by
      simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const (ι (0, 1))).const_add y
    have h0 : y + (0 : ℝ) • ι (0, 1) = y := by simp
    have hfd_at : HasFDerivAt (chartDensity c) (fderiv ℝ (chartDensity c) y)
        (y + (0 : ℝ) • ι (0, 1)) := by
      rw [h0]; exact hρ_diff.hasFDerivAt
    exact hfd_at.comp_hasDerivAt 0 h1
  rw [hconst] at hline
  exact hline.unique (hasDerivAt_const 0 _)

private lemma chartDensity_X_base_deriv {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {y : ℰ} (hyc : y ∈ c.target ι) (k : Fin 2) :
    let f := (chartAt B c.center).symm
    let v0 : B → B := fun u ↦ mpullback IB IB f (c.s 0) u
    let v1 : B → B := fun u ↦ mpullback IB IB f (c.s 1) u
    let ρB : B → ℝ := fun x ↦ |frameDet c x|⁻¹
    let x := baseCoord ι y
    let θ := angleCoord ι y
    baseCoord ι (fderiv ℝ (fun u : ℰ ↦ chartDensity c u • c.X ι u) y (ι (baseONB k, 0))) =
      Real.cos θ • fderiv ℝ (fun z ↦ ρB z • v0 z) x (baseONB k) +
      Real.sin θ • fderiv ℝ (fun z ↦ ρB z • v1 z) x (baseONB k) := by
  intro f v0 v1 ρB x θ
  have hb_ι (a : B) (t : ℝ) : baseCoord ι (ι (a, t)) = a := rfl
  have ha_ι (a : B) (t : ℝ) : angleCoord ι (ι (a, t)) = t := rfl
  have hW_diff : DifferentiableAt ℝ (fun u : ℰ ↦ chartDensity c u • c.X ι u) y :=
    (((contDiffOn_chartDensity c).contDiffAt ((c.open_target ι).mem_nhds hyc)).differentiableAt
      (by simp)).smul
      (((contDiffOn_chart_XH c).1.contDiffAt ((c.open_target ι).mem_nhds hyc)).differentiableAt
        (by simp))
  have hcurve : (fun z : B ↦ baseCoord ι (chartDensity c (ι (z, θ)) • c.X ι (ι (z, θ)))) =
      fun z : B ↦ Real.cos θ • (ρB z • v0 z) + Real.sin θ • (ρB z • v1 z) := by
    funext z
    change baseCoord ι (chartDensity c (ι (z, θ)) •
      (Real.cos (angleCoord ι (ι (z, θ))) • liftField ι v0 (spin c.s 0 ∘ f) (ι (z, θ)) +
        Real.sin (angleCoord ι (ι (z, θ))) • liftField ι v1 (spin c.s 1 ∘ f) (ι (z, θ)))) = _
    simp only [map_smul, map_add, liftField, hb_ι, ha_ι, smul_add, smul_smul]
    dsimp only [chartDensity, ρB]
    rw [hb_ι, mul_comm (|frameDet c z|⁻¹) (Real.cos θ),
      mul_comm (|frameDet c z|⁻¹) (Real.sin θ)]
  have hsf := c.frame_equations_of_le ι le_rfl hyc
  have hρB_diff : DifferentiableAt ℝ ρB x := (fderiv_base_density c hyc).1
  have hd1 : HasFDerivAt (fun z : B ↦ baseCoord ι (chartDensity c (ι (z, θ)) • c.X ι (ι (z, θ))))
      ((baseCoord ι).comp ((fderiv ℝ (fun u ↦ chartDensity c u • c.X ι u) y).comp
        ((WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm.toContinuousLinearMap.comp
          ((ContinuousLinearMap.id ℝ B).prod (0 : B →L[ℝ] ℝ))))) x := by
    have hι : HasFDerivAt (fun z : B ↦ ι (z, θ))
        ((WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm.toContinuousLinearMap.comp
          ((ContinuousLinearMap.id ℝ B).prod (0 : B →L[ℝ] ℝ))) x :=
      ((WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm.hasFDerivAt
        (x := (x, θ))).comp x ((hasFDerivAt_id x).prodMk (hasFDerivAt_const θ x))
    have hiy : ι (x, θ) = y := (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm_apply_apply y
    have hW_at : HasFDerivAt (fun u ↦ chartDensity c u • c.X ι u)
        (fderiv ℝ (fun u ↦ chartDensity c u • c.X ι u) y) (ι (x, θ)) := by
      rw [hiy]; exact hW_diff.hasFDerivAt
    have hcomp := (baseCoord ι).hasFDerivAt.comp x (hW_at.comp x hι)
    exact hcomp
  have hd2 : HasFDerivAt (fun z : B ↦ Real.cos θ • (ρB z • v0 z) + Real.sin θ • (ρB z • v1 z))
      (Real.cos θ • fderiv ℝ (fun z ↦ ρB z • v0 z) x +
        Real.sin θ • fderiv ℝ (fun z ↦ ρB z • v1 z) x) x :=
    ((hρB_diff.smul hsf.da).hasFDerivAt.const_smul (Real.cos θ)).add
      ((hρB_diff.smul hsf.db).hasFDerivAt.const_smul (Real.sin θ))
  rw [hcurve] at hd1
  simpa using congrArg (fun L : B →L[ℝ] B ↦ L (baseONB k)) (hd1.unique hd2)

private lemma chartDensity_X_angle_deriv {o : TauCeti.Manifold.Orientation IB M (Fin 2)}
    (c : AngularFrame o ∞) {y : ℰ} (hyc : y ∈ c.target ι) :
    let f := (chartAt B c.center).symm
    let α0 := spin c.s 0 ∘ f
    let α1 := spin c.s 1 ∘ f
    let ρB : B → ℝ := fun x ↦ |frameDet c x|⁻¹
    let x := baseCoord ι y
    let θ := angleCoord ι y
    angleCoord ι (fderiv ℝ (fun u : ℰ ↦ chartDensity c u • c.X ι u) y (ι (0, 1))) =
      ρB x * (Real.sin θ * α0 x - Real.cos θ * α1 x) := by
  intro f α0 α1 ρB x θ
  let v0 : B → B := fun u ↦ mpullback IB IB f (c.s 0) u
  let v1 : B → B := fun u ↦ mpullback IB IB f (c.s 1) u
  have ha_ι (a : B) (t : ℝ) : angleCoord ι (ι (a, t)) = t := rfl
  have hW_diff : DifferentiableAt ℝ (fun u : ℰ ↦ chartDensity c u • c.X ι u) y :=
    (((contDiffOn_chartDensity c).contDiffAt ((c.open_target ι).mem_nhds hyc)).differentiableAt
      (by simp)).smul
      (((contDiffOn_chart_XH c).1.contDiffAt ((c.open_target ι).mem_nhds hyc)).differentiableAt
        (by simp))
  have hcurve : (fun t : ℝ ↦ angleCoord ι (chartDensity c (y + t • ι (0, 1)) •
      c.X ι (y + t • ι (0, 1)))) =
      fun t : ℝ ↦ -(ρB x * (Real.cos (θ + t) * α0 x + Real.sin (θ + t) * α1 x)) := by
    funext t
    change angleCoord ι (chartDensity c (y + t • ι (0, 1)) •
      (Real.cos (angleCoord ι (y + t • ι (0, 1))) • liftField ι v0 α0 (y + t • ι (0, 1)) +
        Real.sin (angleCoord ι (y + t • ι (0, 1))) • liftField ι v1 α1 (y + t • ι (0, 1)))) = _
    simp only [map_smul, map_add, liftField, ha_ι, smul_eq_mul]
    have hb0 : baseCoord ι (ι (0, 1)) = 0 := rfl
    have hb1 : baseCoord ι (y + t • ι (0, 1)) = baseCoord ι y := by simp [baseCoord]
    dsimp only [chartDensity, ρB, x, θ]
    rw [hb1, hb0, smul_zero, add_zero, mul_one]; ring
  have hd1 : HasDerivAt (fun t : ℝ ↦ angleCoord ι (chartDensity c (y + t • ι (0, 1)) •
      c.X ι (y + t • ι (0, 1))))
      (angleCoord ι (fderiv ℝ (fun u ↦ chartDensity c u • c.X ι u) y (ι (0, 1)))) 0 := by
    have h1 : HasDerivAt (fun t : ℝ ↦ y + t • ι (0, 1)) (ι (0, 1)) 0 := by
      simpa using ((hasDerivAt_id' (0 : ℝ)).smul_const (ι (0, 1))).const_add y
    have h0 : y + (0 : ℝ) • ι (0, 1) = y := by simp
    have hfd_at : HasFDerivAt ((angleCoord ι) ∘ fun u ↦ chartDensity c u • c.X ι u)
        ((angleCoord ι).comp (fderiv ℝ (fun u ↦ chartDensity c u • c.X ι u) y))
        (y + (0 : ℝ) • ι (0, 1)) := by
      rw [h0]; exact (angleCoord ι).hasFDerivAt.comp y hW_diff.hasFDerivAt
    have hc := hfd_at.comp_hasDerivAt 0 h1
    exact hc
  have hd2 : HasDerivAt (fun t : ℝ ↦ -(ρB x * (Real.cos (θ + t) * α0 x +
      Real.sin (θ + t) * α1 x)))
      (ρB x * (Real.sin θ * α0 x - Real.cos θ * α1 x)) 0 := by
    have hadd : HasDerivAt (fun t : ℝ ↦ θ + t) 1 0 := by
      simpa using (hasDerivAt_id' (0 : ℝ)).const_add θ
    have hcos := (Real.hasDerivAt_cos (θ + 0)).comp 0 hadd
    have hsin := (Real.hasDerivAt_sin (θ + 0)).comp 0 hadd
    have hcomb := ((hcos.mul_const (α0 x)).add (hsin.mul_const (α1 x))).const_mul (ρB x) |>.neg
    exact hcomb.congr_deriv (by rw [add_zero]; ring)
  rw [hcurve] at hd1
  exact hd1.unique hd2

/-- Integration by parts for `X` on an open `V ⊆ c.target ι` against `chartDensity c`. -/
lemma ibp_X_chart [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {V : Set ℰ} (hV : IsOpen V) (hVc : V ⊆ c.target ι)
    {φ : ℰ → ℝ} (hφ : ContDiff ℝ ∞ φ) (hφsupp : HasCompactSupport φ) (hφV : tsupport φ ⊆ V)
    {F : ℰ → ℂ} (hF : ContDiffOn ℝ ∞ F V) :
    ∫ y : ℰ, ((fderiv ℝ φ y (c.X ι y) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ) =
      -∫ y : ℰ, (φ y : ℂ) * fderiv ℝ F y (c.X ι y) * (chartDensity c y : ℂ) := by
  refine ibp_divergence_free hV (((contDiffOn_chart_XH c).1.mono hVc).of_le (by simp))
    (((contDiffOn_chartDensity c).mono hVc).of_le (by simp)) ?_
    (hφ.of_le (by simp)) hφsupp hφV (hF.of_le (by simp))
  intro y hy
  have hyc : y ∈ c.target ι := hVc hy
  have hW_diff : DifferentiableAt ℝ (fun u : ℰ ↦ chartDensity c u • c.X ι u) y :=
    (((contDiffOn_chartDensity c).contDiffAt ((c.open_target ι).mem_nhds hyc)).differentiableAt
      (by simp)).smul
      (((contDiffOn_chart_XH c).1.contDiffAt ((c.open_target ι).mem_nhds hyc)).differentiableAt
        (by simp))
  have hsum_eq : (∑ j : Fin (finrank ℝ ℰ),
      fderiv ℝ (fun u ↦ ⟪stdOrthonormalBasis ℝ ℰ j, c.X ι u⟫ * chartDensity c u) y
        (stdOrthonormalBasis ℝ ℰ j)) =
      ∑ j : Fin (finrank ℝ ℰ),
        fderiv ℝ (fun u ↦ ⟪stdOrthonormalBasis ℝ ℰ j, chartDensity c u • c.X ι u⟫) y
          (stdOrthonormalBasis ℝ ℰ j) :=
    Finset.sum_congr rfl fun j _ ↦ by
      congr 1; congr 1; funext u; rw [real_inner_smul_right, mul_comm]
  rw [hsum_eq, div_sum_eq_product_trace hW_diff,
    chartDensity_X_base_deriv c hyc 0, chartDensity_X_base_deriv c hyc 1,
    chartDensity_X_angle_deriv c hyc]
  simp only [inner_add_right, real_inner_smul_right]
  obtain ⟨hdiv0, hdiv1⟩ := base_frame_div c hyc
  let f := (chartAt B c.center).symm
  let v0 : B → B := fun u ↦ mpullback IB IB f (c.s 0) u
  let v1 : B → B := fun u ↦ mpullback IB IB f (c.s 1) u
  let ρB : B → ℝ := fun x ↦ |frameDet c x|⁻¹
  let x := baseCoord ι y
  let θ := angleCoord ι y
  have htr0 : ⟪baseONB 0, fderiv ℝ (fun z ↦ ρB z • v0 z) x (baseONB 0)⟫ +
      ⟪baseONB 1, fderiv ℝ (fun z ↦ ρB z • v0 z) x (baseONB 1)⟫ = spin c.s 1 (f x) * ρB x := hdiv0
  have htr1 : ⟪baseONB 0, fderiv ℝ (fun z ↦ ρB z • v1 z) x (baseONB 0)⟫ +
      ⟪baseONB 1, fderiv ℝ (fun z ↦ ρB z • v1 z) x (baseONB 1)⟫ =
      -(spin c.s 0 (f x) * ρB x) := hdiv1
  change (Real.cos θ * ⟪baseONB 0, fderiv ℝ (fun z ↦ ρB z • v0 z) x (baseONB 0)⟫ +
      Real.sin θ * ⟪baseONB 0, fderiv ℝ (fun z ↦ ρB z • v1 z) x (baseONB 0)⟫) +
    (Real.cos θ * ⟪baseONB 1, fderiv ℝ (fun z ↦ ρB z • v0 z) x (baseONB 1)⟫ +
      Real.sin θ * ⟪baseONB 1, fderiv ℝ (fun z ↦ ρB z • v1 z) x (baseONB 1)⟫) +
    ρB x * (Real.sin θ * spin c.s 0 (f x) - Real.cos θ * spin c.s 1 (f x)) = 0
  linear_combination Real.cos θ * htr0 + Real.sin θ * htr1

omit [Fact (finrank ℝ B = 2)] [T2Space M] in
private lemma ibp_H_chart_Xφ_props
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {V : Set ℰ} (hVc : V ⊆ c.target ι)
    {φ : ℰ → ℝ} (hφ : ContDiff ℝ ∞ φ) (hφsupp : HasCompactSupport φ) (hφV : tsupport φ ⊆ V) :
    let Xφ : ℰ → ℝ := fun y ↦ if y ∈ c.target ι then fderiv ℝ φ y (c.X ι y) else 0
    ContDiff ℝ ∞ Xφ ∧ tsupport Xφ ⊆ V ∧ HasCompactSupport Xφ := by
  intro Xφ
  refine ⟨?_, ?_, ?_⟩
  · rw [contDiff_iff_contDiffAt]; intro y
    by_cases hy : y ∈ c.target ι
    · refine ((hφ.fderiv_right (by simp)).contDiffAt.clm_apply
        ((contDiffOn_chart_XH c).1.contDiffAt
          ((c.open_target ι).mem_nhds hy))).congr_of_eventuallyEq ?_
      filter_upwards [(c.open_target ι).mem_nhds hy] with u hu; simp [Xφ, hu]
    · refine (contDiffAt_const (c := (0 : ℝ))).congr_of_eventuallyEq ?_
      filter_upwards [(isClosed_tsupport φ).isOpen_compl.mem_nhds fun h ↦ hy (hVc (hφV h))]
        with u hu
      have hdf : fderiv ℝ φ u = 0 := by
        rw [(notMem_tsupport_iff_eventuallyEq.mp hu).fderiv_eq]; simp
      simp [Xφ, hdf]
  · refine (closure_minimal (fun y hy ↦ ?_) (isClosed_tsupport φ)).trans hφV
    by_contra hnot
    have hdf : fderiv ℝ φ y = 0 := by
      rw [(notMem_tsupport_iff_eventuallyEq.mp hnot).fderiv_eq]; simp
    exact hy (by simp [Xφ, hdf])
  · refine HasCompactSupport.of_support_subset_isCompact hφsupp.isCompact fun y hy ↦ ?_
    by_contra hnot
    have hdf : fderiv ℝ φ y = 0 := by
      rw [(notMem_tsupport_iff_eventuallyEq.mp (fun h ↦ hnot (by simpa using h))).fderiv_eq]; simp
    exact hy (by simp [Xφ, hdf])

omit [Fact (finrank ℝ B = 2)] in
private lemma ibp_H_chart_comm_φ
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {V : Set ℰ} (hVc : V ⊆ c.target ι)
    {φ : ℰ → ℝ} (hφ : ContDiff ℝ ∞ φ) (hφV : tsupport φ ⊆ V)
    (hXφ_V : tsupport (fun y ↦ if y ∈ c.target ι then fderiv ℝ φ y (c.X ι y) else 0) ⊆ V)
    (hVφ_V : tsupport (fun y ↦ fderiv ℝ φ y (ι (0, 1))) ⊆ V) (y : ℰ) :
    fderiv ℝ φ y (c.H ι y) =
      fderiv ℝ (fun u ↦ if u ∈ c.target ι then fderiv ℝ φ u (c.X ι u) else 0) y (ι (0, 1)) -
      fderiv ℝ (fun u ↦ fderiv ℝ φ u (ι (0, 1))) y (c.X ι y) := by
  by_cases hy : y ∈ c.target ι
  · have hev : (fun u ↦ if u ∈ c.target ι then fderiv ℝ φ u (c.X ι u) else 0) =ᶠ[𝓝 y]
        fun u ↦ fderiv ℝ φ u (c.X ι u) := by
      filter_upwards [(c.open_target ι).mem_nhds hy] with u hu; simp [hu]
    rw [hev.fderiv_eq, fderiv_commutator ((hφ.of_le (by simp)).contDiffAt)
      (differentiableAt_const (ι (0, 1)))
      (((contDiffOn_chart_XH c).1.contDiffAt ((c.open_target ι).mem_nhds hy)).differentiableAt
        (by simp))]
    exact congrArg (fderiv ℝ φ y) (c.frame_equations_of_le ι le_rfl hy).bracket_VX.symm
  · have hdf : fderiv ℝ φ y = 0 := by
      rw [(notMem_tsupport_iff_eventuallyEq.mp fun h ↦ hy (hVc (hφV h))).fderiv_eq]; simp
    have hX0 : fderiv ℝ (fun u ↦ if u ∈ c.target ι then fderiv ℝ φ u (c.X ι u) else 0) y = 0 := by
      rw [(notMem_tsupport_iff_eventuallyEq.mp fun h ↦ hy (hVc (hXφ_V h))).fderiv_eq]; simp
    have hV0 : fderiv ℝ (fun u ↦ fderiv ℝ φ u (ι (0, 1))) y = 0 := by
      rw [(notMem_tsupport_iff_eventuallyEq.mp fun h ↦ hy (hVc (hVφ_V h))).fderiv_eq]; simp
    rw [hdf, hX0, hV0]; simp

private lemma integrable_deriv_mul_chartDensity [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {V : Set ℰ} (hV : IsOpen V) (hVc : V ⊆ c.target ι)
    {ψ : ℰ → ℝ} (hψ : ContDiff ℝ ∞ ψ) (hψsupp : HasCompactSupport ψ) (hψV : tsupport ψ ⊆ V)
    {Y : ℰ → ℰ} (hY : ContinuousOn Y V) {F : ℰ → ℂ} (hF : ContinuousOn F V) :
    Integrable (fun y : ℰ ↦
      ((fderiv ℝ ψ y (Y y) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ)) :=
  integrable_of_continuousOn_support_subset hV hψsupp.isCompact hψV
    (((Complex.ofRealCLM.continuous.comp_continuousOn
      ((hψ.continuous_fderiv (by simp)).continuousOn.clm_apply hY)).mul hF).mul
      (Complex.ofRealCLM.continuous.comp_continuousOn
        ((contDiffOn_chartDensity c).continuousOn.mono hVc)))
    (fun y hy ↦ by rw [(notMem_tsupport_iff_eventuallyEq.mp hy).fderiv_eq]; simp)

private lemma integrable_mul_deriv_chartDensity [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {V : Set ℰ} (hV : IsOpen V) (hVc : V ⊆ c.target ι)
    {φ : ℰ → ℝ} (hφ : ContDiff ℝ ∞ φ) (hφsupp : HasCompactSupport φ) (hφV : tsupport φ ⊆ V)
    {Y : ℰ → ℰ} (hY : ContinuousOn Y V) {G : ℰ → ℂ} (hG : ContDiffOn ℝ ∞ G V) :
    Integrable (fun y : ℰ ↦
      (φ y : ℂ) * fderiv ℝ G y (Y y) * (chartDensity c y : ℂ)) :=
  integrable_of_continuousOn_support_subset hV hφsupp.isCompact hφV
    ((((Complex.ofRealCLM.continuous.comp hφ.continuous).continuousOn).mul
      (fun y hy ↦ (((hG.contDiffAt (hV.mem_nhds hy)).fderiv_right (m := (1 : ℕ∞ω))
        (by norm_num)).continuousAt.clm_apply
        (hY.continuousAt (hV.mem_nhds hy))).continuousWithinAt)).mul
      (Complex.ofRealCLM.continuous.comp_continuousOn
        ((contDiffOn_chartDensity c).continuousOn.mono hVc)))
    (fun y hy ↦ by simp [(notMem_tsupport_iff_eventuallyEq.mp hy).self_of_nhds])

/-- Integration by parts for `H = [V, X]` follows algebraically by integrating by parts twice
using `ibp_V_chart` and `ibp_X_chart`. -/
lemma ibp_H_chart [MeasurableSpace ℰ] [BorelSpace ℰ]
    {o : TauCeti.Manifold.Orientation IB M (Fin 2)} (c : AngularFrame o ∞)
    {V : Set ℰ} (hV : IsOpen V) (hVc : V ⊆ c.target ι)
    {φ : ℰ → ℝ} (hφ : ContDiff ℝ ∞ φ) (hφsupp : HasCompactSupport φ) (hφV : tsupport φ ⊆ V)
    {F : ℰ → ℂ} (hF : ContDiffOn ℝ ∞ F V) :
    ∫ y : ℰ, ((fderiv ℝ φ y (c.H ι y) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ) =
      -∫ y : ℰ, (φ y : ℂ) * fderiv ℝ F y (c.H ι y) * (chartDensity c y : ℂ) := by
  let Vφ : ℰ → ℝ := fun y ↦ fderiv ℝ φ y (ι (0, 1))
  let Xφ : ℰ → ℝ := fun y ↦ if y ∈ c.target ι then fderiv ℝ φ y (c.X ι y) else 0
  have hVφ_cd : ContDiff ℝ ∞ Vφ := (hφ.fderiv_right (by simp)).clm_apply contDiff_const
  have hVφ_supp : HasCompactSupport Vφ :=
    (hφsupp.fderiv ℝ).comp_left (g := fun L : ℰ →L[ℝ] ℝ ↦ L (ι (0, 1))) rfl
  have hVφ_V : tsupport Vφ ⊆ V := (tsupport_comp_subset (g := fun L : ℰ →L[ℝ] ℝ ↦ L (ι (0, 1)))
    rfl (fderiv ℝ φ)).trans ((tsupport_fderiv_subset ℝ).trans hφV)
  obtain ⟨hXφ_cd, hXφ_V, hXφ_supp⟩ := ibp_H_chart_Xφ_props c hVc hφ hφsupp hφV
  let VF : ℰ → ℂ := fun y ↦ fderiv ℝ F y (ι (0, 1))
  let XF : ℰ → ℂ := fun y ↦ fderiv ℝ F y (c.X ι y)
  have hVF_cd : ContDiffOn ℝ ∞ VF V := fun y hy ↦
    (((hF.contDiffAt (hV.mem_nhds hy)).fderiv_right (by simp)).clm_apply
      contDiffAt_const).contDiffWithinAt
  have hXF_cd : ContDiffOn ℝ ∞ XF V := fun y hy ↦
    (((hF.contDiffAt (hV.mem_nhds hy)).fderiv_right (by simp)).clm_apply
      ((contDiffOn_chart_XH c).1.contDiffAt ((c.open_target ι).mem_nhds (hVc hy)))).contDiffWithinAt
  have hcomm_φ (y : ℰ) :
      fderiv ℝ φ y (c.H ι y) = fderiv ℝ Xφ y (ι (0, 1)) - fderiv ℝ Vφ y (c.X ι y) :=
    ibp_H_chart_comm_φ c hVc hφ hφV hXφ_V hVφ_V y
  have hcomm_F (y : ℰ) (hy : y ∈ V) :
      fderiv ℝ F y (c.H ι y) = fderiv ℝ XF y (ι (0, 1)) - fderiv ℝ VF y (c.X ι y) := by
    rw [fderiv_commutator ((hF.contDiffAt (hV.mem_nhds hy)).of_le (by simp))
      (differentiableAt_const (ι (0, 1)))
      (((contDiffOn_chart_XH c).1.contDiffAt
        ((c.open_target ι).mem_nhds (hVc hy))).differentiableAt (by simp))]
    exact congrArg (fderiv ℝ F y) (c.frame_equations_of_le ι le_rfl (hVc hy)).bracket_VX.symm
  have h13 : ∫ y : ℰ, ((fderiv ℝ Xφ y (ι (0, 1)) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ) =
      ∫ y : ℰ, (φ y : ℂ) * fderiv ℝ VF y (c.X ι y) * (chartDensity c y : ℂ) := by
    rw [ibp_V_chart c hV hVc hXφ_cd hXφ_supp hXφ_V hF,
      show (∫ y : ℰ, (Xφ y : ℂ) * VF y * (chartDensity c y : ℂ)) =
        ∫ y : ℰ, ((fderiv ℝ φ y (c.X ι y) : ℝ) : ℂ) * VF y * (chartDensity c y : ℂ) from
        integral_congr_ae (Eventually.of_forall fun y ↦ by
          by_cases hy : y ∈ c.target ι
          · simp [Xφ, hy]
          · dsimp only
            rw [(notMem_tsupport_iff_eventuallyEq.mp fun h ↦ hy (hVc (hφV h))).fderiv_eq]
            simp [Xφ, hy]),
      ibp_X_chart c hV hVc hφ hφsupp hφV hVF_cd, neg_neg]
  have h24 : ∫ y : ℰ, ((fderiv ℝ Vφ y (c.X ι y) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ) =
      ∫ y : ℰ, (φ y : ℂ) * fderiv ℝ XF y (ι (0, 1)) * (chartDensity c y : ℂ) := by
    rw [ibp_X_chart c hV hVc hVφ_cd hVφ_supp hVφ_V hF,
      ibp_V_chart c hV hVc hφ hφsupp hφV hXF_cd, neg_neg]
  have hXc : ContinuousOn (c.X ι) V := (contDiffOn_chart_XH c).1.continuousOn.mono hVc
  have hint_a := integrable_deriv_mul_chartDensity c hV hVc hXφ_cd hXφ_supp hXφ_V
    (Y := fun _ ↦ ι (0, 1)) continuousOn_const hF.continuousOn
  have hint_b := integrable_deriv_mul_chartDensity c hV hVc hVφ_cd hVφ_supp hVφ_V
    hXc hF.continuousOn
  have hint_c := integrable_mul_deriv_chartDensity c hV hVc hφ hφsupp hφV hXc hVF_cd
  have hint_d := integrable_mul_deriv_chartDensity c hV hVc hφ hφsupp hφV
    (Y := fun _ ↦ ι (0, 1)) continuousOn_const hXF_cd
  calc ∫ y : ℰ, ((fderiv ℝ φ y (c.H ι y) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ)
      = ∫ y : ℰ, (((fderiv ℝ Xφ y (ι (0, 1)) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ) -
          ((fderiv ℝ Vφ y (c.X ι y) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ)) :=
        integral_congr_ae (Eventually.of_forall fun y ↦ by
          dsimp only; rw [hcomm_φ y, Complex.ofReal_sub]; ring)
    _ = (∫ y : ℰ, ((fderiv ℝ Xφ y (ι (0, 1)) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ)) -
        (∫ y : ℰ, ((fderiv ℝ Vφ y (c.X ι y) : ℝ) : ℂ) * F y * (chartDensity c y : ℂ)) :=
        integral_sub hint_a hint_b
    _ = (∫ y : ℰ, (φ y : ℂ) * fderiv ℝ VF y (c.X ι y) * (chartDensity c y : ℂ)) -
        (∫ y : ℰ, (φ y : ℂ) * fderiv ℝ XF y (ι (0, 1)) * (chartDensity c y : ℂ)) := by
        rw [h13, h24]
    _ = ∫ y : ℰ, ((φ y : ℂ) * fderiv ℝ VF y (c.X ι y) * (chartDensity c y : ℂ) -
        (φ y : ℂ) * fderiv ℝ XF y (ι (0, 1)) * (chartDensity c y : ℂ)) :=
        (integral_sub hint_c hint_d).symm
    _ = -∫ y : ℰ, (φ y : ℂ) * fderiv ℝ F y (c.H ι y) * (chartDensity c y : ℂ) := by
        rw [← integral_neg]
        refine integral_congr_ae (Eventually.of_forall fun y ↦ ?_)
        dsimp only
        by_cases hy : y ∈ V
        · rw [hcomm_F y hy]; ring
        · simp [(notMem_tsupport_iff_eventuallyEq.mp fun h ↦ hy (hφV h)).self_of_nhds]

end Density

end GrassmannianYangyang.Provider.LoweringInjective
