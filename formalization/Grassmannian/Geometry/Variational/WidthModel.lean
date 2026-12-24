module

public import Grassmannian.Analysis.Variational.MinMaxWidth
public import Grassmannian.Geometry.Riemannian.Conformal
public import Mathlib.Topology.ContinuousMap.Compact
import Grassmannian.Geometry.UnitTangentBundle.Radial

/-!
# Comparison and continuity of min-max widths

A fixed family of sweepouts and a mass comparison between metrics suffice for
continuity in the chart C⁰ topology. The proof uses the compact unit sphere
bundle of the reference metric to make the pointwise comparison uniform.
-/

@[expose] public noncomputable section

open Bundle Filter Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian

universe u v w

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => SmoothMetric B M
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

open ContMDiffRiemannianMetric

namespace SmoothMetric

/-- The identity between the two metrics has length distortion at most `c` in both directions. -/
def BiLipschitz (g h : G) (c : ℝ) : Prop :=
  ∀ (x : M) (v : TangentSpace IB x),
    h.inner x v v ≤ c ^ 2 * g.inner x v v ∧
    g.inner x v v ≤ c ^ 2 * h.inner x v v

variable [CompactSpace M]

/-- Metrics sufficiently close in chart C⁰ are `c`-comparable to a fixed metric for every `c > 1`. -/
theorem eventually_biLipschitz (g : G) {c : ℝ} (hc : 1 < c) :
    letI := chartCkTopology (I := IB) (M := M) 0
    ∀ᶠ h in 𝓝 g, g.BiLipschitz h c := by
  let _ := chartCkTopology (I := IB) (M := M) 0
  let _ := g.sphere_compact
  let ev (q : G × g.Sphere) := q.1.inner q.2.val.proj q.2.val.snd q.2.val.snd
  have hval : Continuous (fun q : G × g.Sphere ↦ q.2.val) :=
    continuous_subtypeVal.comp continuous_snd
  have hev : Continuous ev :=
    continuous_metric_pairing 0 hval hval continuous_fst
  have hopen : IsOpen {q | ev q < c ^ 2 ∧ 1 < c ^ 2 * ev q} :=
    (isOpen_lt hev continuous_const).inter (isOpen_lt continuous_const (continuous_const.mul hev))
  have hc₂ : 1 < c ^ 2 := by nlinarith [sq_nonneg (c - 1)]
  have hnear : ∀ᶠ h : G in 𝓝 g, ∀ z : g.Sphere, ev (h, z) < c ^ 2 ∧ 1 < c ^ 2 * ev (h, z) := by
    apply (isCompact_univ.eventually_forall_of_forall_eventually
      (K := (univ : Set g.Sphere))
      (P := fun h z ↦ ev (h, z) < c ^ 2 ∧ 1 < c ^ 2 * ev (h, z)) ?_).mono
    · intro h hh z
      exact hh z (mem_univ z)
    · intro z _
      apply hopen.mem_nhds
      change ev (g, z) < c ^ 2 ∧ 1 < c ^ 2 * ev (g, z)
      simpa only [ev, g.unit_inner z, mul_one] using And.intro hc₂ hc₂
  filter_upwards [hnear] with h hh
  intro x v
  by_cases hv : v = 0
  · simp [hv]
  let z : TangentBundle IB M := ⟨x, v⟩
  let a := (Real.sqrt (g.inner x v v))⁻¹
  let z' : TangentBundle IB M := ⟨x, a • v⟩
  have ha : 0 < a := inv_pos.mpr (Real.sqrt_pos.mpr (g.pos x v hv))
  have hu : g.inner x (a • v) (a • v) = 1 := g.normalizeVector_unit z hv
  let u : g.Sphere := ⟨z', (g.unit_iff z').mpr hu⟩
  have hle : h.inner x (a • v) (a • v) ≤ c ^ 2 * g.inner x (a • v) (a • v) ∧
      g.inner x (a • v) (a • v) ≤ c ^ 2 * h.inner x (a • v) (a • v) := by
    rw [hu, mul_one]
    exact ⟨(hh u).1.le, (hh u).2.le⟩
  rw [h.fiber_square_smul, g.fiber_square_smul] at hle
  constructor
  · apply le_of_mul_le_mul_left _ (pow_pos ha 2)
    simpa only [mul_left_comm (c ^ 2) (a ^ 2)] using hle.1
  · apply le_of_mul_le_mul_left _ (pow_pos ha 2)
    simpa only [mul_left_comm (c ^ 2) (a ^ 2)] using hle.2

omit [FiniteDimensional ℝ B] in
/-- The pointwise length distortion along a conformal ray is bounded by the sup norm
of the logarithmic conformal factor. -/
theorem conformal_ray_biLipschitz (g : G) (f : Tests) (s t : ℝ) :
    (g.conformal (s • f)).BiLipschitz (g.conformal (t • f))
      (Real.exp (|t - s| * ‖(⟨f, f.contMDiff.continuous⟩ : C(M, ℝ))‖)) := by
  let F : C(M, ℝ) := ⟨f, f.contMDiff.continuous⟩
  have upper (a b : ℝ) (x : M) (v : TangentSpace IB x) :
      (g.conformal (b • f)).inner x v v ≤
        Real.exp (|b - a| * ‖F‖) ^ 2 * (g.conformal (a • f)).inner x v v := by
    have hf : |f x| ≤ ‖F‖ := by
      rw [← Real.norm_eq_abs]
      exact F.norm_coe_le_norm x
    have hab : (b - a) * f x ≤ |b - a| * ‖F‖ :=
      (le_abs_self _).trans (by
        rw [abs_mul]
        exact mul_le_mul_of_nonneg_left hf (abs_nonneg _))
    have he : 2 * (b * f x) ≤ 2 * (|b - a| * ‖F‖) + 2 * (a * f x) := by linarith
    have hg : 0 ≤ g.inner x v v := by
      by_cases hv : v = 0
      · simp [hv]
      · exact (g.pos x v hv).le
    simp only [conformal_inner, ContMDiffMap.coe_smul, Pi.smul_apply, smul_eq_mul, sq,
      ← mul_assoc, ← Real.exp_add]
    apply mul_le_mul_of_nonneg_right _ hg
    apply Real.exp_le_exp.mpr
    linarith
  intro x v
  exact ⟨upper s t x v, by simpa only [abs_sub_comm s t] using upper t s x v⟩

end SmoothMetric

/-- A fixed admissible sweepout family with nonnegative mass and the length comparison
for one-dimensional cycles. Each parameter space and each sweepout family is nonempty. -/
structure MinMaxWidthModel (B : Type u) (M : Type v)
    [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M] where
  Cycle : Type w
  Param : ℕ → Type w
  param_nonempty : ∀ p, Nonempty (Param p)
  sweepouts : ∀ p, Set (Param p → Cycle)
  sweepouts_nonempty : ∀ p, (sweepouts p).Nonempty
  mass : SmoothMetric B M → Cycle → ℝ
  mass_nonneg : ∀ g T, 0 ≤ mass g T
  mass_bddAbove : ∀ p g, ∀ γ ∈ sweepouts p, BddAbove (range (mass g ∘ γ))
  mass_compare : ∀ {g h : SmoothMetric B M} {c : ℝ}, 1 ≤ c → g.BiLipschitz h c →
    ∀ T, c⁻¹ * mass g T ≤ mass h T ∧ mass h T ≤ c * mass g T

namespace MinMaxWidthModel

variable (W : MinMaxWidthModel B M)

/-- The infimum over admissible sweepouts of their maximal mass. -/
def width (p : ℕ) (g : G) : ℝ := minMaxWidth (W.mass g) (W.sweepouts p)

theorem width_nonneg (p : ℕ) (g : G) : 0 ≤ W.width p g := by
  let _ := W.param_nonempty p
  exact le_minMaxWidth (W.sweepouts_nonempty p) fun γ hγ ↦
    sweepoutSup_nonneg (W.mass_nonneg g) (W.mass_bddAbove p g γ hγ)

/-- Bi-Lipschitz width comparison with the same constant for every sweepout index. -/
theorem width_compare (p : ℕ) {g h : G} {c : ℝ} (hc : 1 ≤ c) (hcomp : g.BiLipschitz h c) :
    c⁻¹ * W.width p g ≤ W.width p h ∧ W.width p h ≤ c * W.width p g := by
  let _ := W.param_nonempty p
  have hc₀ : 0 ≤ c := zero_le_one.trans hc
  have hi : 0 ≤ c⁻¹ := inv_nonneg.mpr hc₀
  have hP := W.sweepouts_nonempty p
  have hbdd (k : G) := bddBelow_image_sweepoutSup (W.mass_nonneg k) (W.mass_bddAbove p k)
  have hscale {b : ℝ} (hb : 0 ≤ b) :
      minMaxWidth (fun T ↦ b * W.mass g T) (W.sweepouts p) = b * W.width p g :=
    minMaxWidth_const_mul hP (W.mass_bddAbove p g) (hbdd g) hb
  have hlo := minMaxWidth_mono hP (fun T ↦ (W.mass_compare hc hcomp T).1)
    (W.mass_bddAbove p h) (bddBelow_image_sweepoutSup
      (fun T ↦ mul_nonneg hi (W.mass_nonneg g T)) (fun γ hγ ↦
        bddAbove_range_const_mul (W.mass_bddAbove p g γ hγ) hi))
  have hhi := minMaxWidth_mono hP (fun T ↦ (W.mass_compare hc hcomp T).2)
    (fun γ hγ ↦ bddAbove_range_const_mul (W.mass_bddAbove p g γ hγ) hc₀) (hbdd h)
  rw [hscale hi] at hlo
  rw [hscale hc₀] at hhi
  exact ⟨hlo, hhi⟩

variable [CompactSpace M]

/-- CM23, Lemma 2.4 (`thm:widths`): min-max widths are continuous in the chart C⁰ topology. -/
theorem continuous_width (p : ℕ) :
    letI := chartCkTopology (I := IB) (M := M) 0
    Continuous (W.width p) := by
  let _ := chartCkTopology (I := IB) (M := M) 0
  refine continuous_iff_continuousAt.mpr fun g ↦ Metric.continuousAt_iff'.mpr fun ε hε ↦ ?_
  have hw : 0 ≤ W.width p g := W.width_nonneg p g
  let c := 1 + ε / (W.width p g + 1)
  have hd : 0 < ε / (W.width p g + 1) := div_pos hε (by linarith)
  have hc : 1 < c := by dsimp [c]; linarith
  have herr : (c - 1) * W.width p g < ε := by
    dsimp [c]
    rw [add_sub_cancel_left]
    calc
      ε / (W.width p g + 1) * W.width p g <
          ε / (W.width p g + 1) * (W.width p g + 1) :=
        mul_lt_mul_of_pos_left (lt_add_one _) hd
      _ = ε := div_mul_cancel₀ _ (by linarith)
  have hrecip : 2 - c ≤ c⁻¹ := by
    rw [← one_div, le_div_iff₀ (zero_lt_one.trans hc)]
    nlinarith [sq_nonneg (c - 1)]
  filter_upwards [g.eventually_biLipschitz hc] with h hh
  obtain ⟨hlo, hhi⟩ := W.width_compare p hc.le hh
  have hlo' := (mul_le_mul_of_nonneg_right hrecip hw).trans hlo
  rw [Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- Widths are also continuous in the smooth metric topology. -/
theorem continuous_width_smooth (p : ℕ) : Continuous (W.width p) :=
  continuous_def.mpr fun U hU ↦
    antitone_chartCkTopology (by simp : (0 : ℕ∞) ≤ ⊤) _
      (continuous_def.mp (W.continuous_width p) U hU)

/-- Widths are continuous along each smooth conformal ray. -/
theorem continuous_width_conformal_ray (p : ℕ) (g : G) (f : Tests) :
    Continuous (fun t : ℝ ↦ W.width p (g.conformal (t • f))) :=
  (W.continuous_width_smooth p).comp (g.continuous_conformal_ray f)

/-- Uniform multiplicative comparison along a conformal ray. -/
theorem width_conformal_compare (p : ℕ) (g : G) (f : Tests) (s t : ℝ) :
    let a := |t - s| * ‖(⟨f, f.contMDiff.continuous⟩ : C(M, ℝ))‖
    Real.exp (-a) * W.width p (g.conformal (s • f)) ≤ W.width p (g.conformal (t • f)) ∧
    W.width p (g.conformal (t • f)) ≤ Real.exp a * W.width p (g.conformal (s • f)) := by
  dsimp only
  rw [Real.exp_neg]
  exact W.width_compare p (Real.one_le_exp_iff.mpr (by positivity))
    (g.conformal_ray_biLipschitz f s t)

/-- Uniform log-Lipschitz bound for positive widths along a conformal ray. -/
theorem width_conformal_log_lipschitz (p : ℕ) (g : G) (f : Tests) (s t : ℝ)
    (hs : 0 < W.width p (g.conformal (s • f))) :
    |Real.log (W.width p (g.conformal (t • f))) -
      Real.log (W.width p (g.conformal (s • f)))| ≤
      |t - s| * ‖(⟨f, f.contMDiff.continuous⟩ : C(M, ℝ))‖ := by
  let a := |t - s| * ‖(⟨f, f.contMDiff.continuous⟩ : C(M, ℝ))‖
  obtain ⟨hlo, hhi⟩ := W.width_conformal_compare p g f s t
  have hpos : 0 < Real.exp (-a) * W.width p (g.conformal (s • f)) :=
    mul_pos (Real.exp_pos _) hs
  have ht := hpos.trans_le hlo
  have hl := Real.log_le_log hpos hlo
  have hu := Real.log_le_log ht hhi
  rw [Real.log_mul (Real.exp_pos (-a)).ne' hs.ne', Real.log_exp] at hl
  rw [Real.log_mul (Real.exp_pos a).ne' hs.ne', Real.log_exp] at hu
  exact abs_le.mpr ⟨by linarith, by linarith⟩

end MinMaxWidthModel
end Grassmannian
