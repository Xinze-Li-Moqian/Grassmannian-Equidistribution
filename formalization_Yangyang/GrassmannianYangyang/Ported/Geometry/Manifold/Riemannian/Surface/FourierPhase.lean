-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/FourierPhase.lean (last changed 7f9e95840c, sha256 ab335ce1d95ebe9d6500fb2f179f7d331b8c05affcbef8fd08936595ab2c1e42).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Jacobian
public import GrassmannianYangyang.Ported.Analysis.Fourier.Angular.LocalExpansion
public import TauCeti.Analysis.Distribution.ChangeOfVariables
import TauCeti.Geometry.Manifold.MFDeriv.ModelChart

/-!
# Positive angular frequencies under a change of oriented frame

If the first vector of c has angle α in d, then θ_d = θ_c + α
modulo 2π. The coefficient read in c acquires the unit factor exp(ikα)
at frequency k, without any choice of a continuous real argument.
-/

@[expose] public noncomputable section

open Bundle Real Set Filter MeasureTheory TopologicalSpace
open scoped ContDiff Manifold Topology Distributions

namespace GrassmannianEquidistribution.Surface.AngularFrame
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "IE" => 𝓘(ℝ, E)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  (c : AngularFrame o) (e : (B × ℝ) ≃L[ℝ] E)

variable (d : AngularFrame o)
local notation "τ" => OpenPartialHomeomorph.trans
  (OpenPartialHomeomorph.symm (chart c e)) (chart d e)
local notation "β" => OpenPartialHomeomorph.trans
  (OpenPartialHomeomorph.symm (chartAt B (center c))) (chartAt B (center d))

/-- The complex coordinate of the first axis of c in the frame d. -/
def phase (x : M) : ℂ :=
  (inner ℝ (d.s 0 x) (c.s 0 x) : ℂ) + (inner ℝ (d.s 1 x) (c.s 0 x) : ℂ) * Complex.I

theorem phase_eq {x : M} (hc : x ∈ c.U) (hd : x ∈ d.U) {θ σ : ℝ}
    (he : direction c.s x θ = direction d.s x σ) :
    c.phase d x = Complex.exp (((σ - θ : ℝ) : ℂ) * Complex.I) := by
  have h := direction_add_congr o (c.ortho _ hc) (c.pos _ hc) (d.ortho _ hd) (d.pos _ hd)
    he (-θ)
  rw [add_neg_cancel, ← sub_eq_add_neg] at h
  have h' := inner_direction (d.ortho _ hd) 0 (σ - θ)
  rw [← h, sub_zero] at h'
  simp only [direction, normal, cos_zero, sin_zero, zero_smul, one_smul,
    zero_add, add_zero, neg_zero] at h'
  rw [phase, h'.1, h'.2, Complex.exp_ofReal_mul_I]

theorem norm_phase {x : M} (hc : x ∈ c.U) (hd : x ∈ d.U) : ‖c.phase d x‖ = 1 := by
  obtain ⟨σ, hσ⟩ := exists_direction d.frame hd (d.ortho _ hd)
    (direction_inner (c.ortho _ hc) 0).1
  rw [c.phase_eq d hc hd hσ.symm, Complex.norm_exp_ofReal_mul_I]

theorem mode_change {x : M} (hc : x ∈ c.U) (hd : x ∈ d.U) {θ σ : ℝ}
    (he : direction c.s x θ = direction d.s x σ) (k : ℕ) :
    mode k σ = c.phase d x ^ (k+1) * mode k θ := by
  rw [c.phase_eq d hc hd he, ← Complex.exp_natCast_mul, mode, mode, ← Complex.exp_add]
  congr 1
  push_cast
  ring

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

theorem continuousOn_phase : ContinuousOn (c.phase d) (c.U ∩ d.U) := by
  intro x hx
  have h (j : Fin 2) : ContMDiffAt IB 𝓘(ℝ) ω
      (fun y ↦ inner ℝ (d.s j y) (c.s 0 y)) x := by
    exact ContMDiffAt.inner_bundle (E := fun y : M ↦ TangentSpace IB y)
      (b := id) (v := d.s j) (w := c.s 0)
      (d.frame.contMDiffAt d.isOpen hx.2 j) (c.frame.contMDiffAt c.isOpen hx.1 0)
  exact ((Complex.continuous_ofReal.continuousAt.comp (h 0).continuousAt).add
    ((Complex.continuous_ofReal.continuousAt.comp (h 1).continuousAt).mul
      continuousAt_const)).continuousWithinAt

theorem mode_chart {z : SM} (hc : z ∈ c.source) (hd : z ∈ d.source) (k : ℕ) :
    mode k (angleCoord e (d.chart e z)) =
      c.phase d z.val.proj ^ (k+1) * mode k (angleCoord e (c.chart e z)) := by
  apply c.mode_change d hc.1 hd.1
  rw [chart_apply, chart_apply, read, read, angleCoord_apply, angleCoord_apply,
    direction_polarAngle c.frame hc.1 (c.ortho _ hc.1) z.property hc.2,
    direction_polarAngle d.frame hd.1 (d.ortho _ hd.1) z.property hd.2]

/-- Coefficients in d become coefficients in c, as functions of the base alone. -/
def rephase (a : ℕ → B → ℂ) (k : ℕ) (y : B) : ℂ :=
  a k (β y) * c.phase d ((chartAt B c.center).symm y) ^ (k+1)

theorem change_term {w : E} (hw : w ∈ (τ).source) (a : ℕ → B → ℂ) (k : ℕ) :
    angularTerm e a k (τ w) = angularTerm e (c.rephase d a) k w := by
  have hm := c.mode_chart e d ((c.chart e).map_target hw.1) hw.2 k
  rw [(c.chart e).right_inv hw.1, c.chart_symm_val e hw.1] at hm
  rw [angularTerm, angularTerm, rephase, c.base_change e d hw, mul_assoc]
  exact congrArg (a k (β (baseCoord e w)) * ·) hm

variable [MeasurableSpace B] [BorelSpace B]

theorem rephase_bounds {a : ℕ → B → ℂ} (h : LocallyBoundedModes d.baseDomain a) :
    LocallyBoundedModes (c.baseOverlap d) (c.rephase d a) := by
  have hi : DifferentiableOn ℝ (β).symm (β).target := fun _ hy ↦
    ((TauCeti.contDiffAt_symm_trans_symm_of_mem_maximalAtlas
      (IsManifold.chart_mem_maximalAtlas (I := IB) (n := ω) _)
      (IsManifold.chart_mem_maximalAtlas _) hy).differentiableAt (by simp)).differentiableWithinAt
  exact h.rephase (c.isOpen_baseOverlap d) hi (c.baseOverlap_subset d)
    (c.mapsTo_baseOverlap d) (r := c.phase d ∘ (chartAt B c.center).symm)
    ((c.continuousOn_phase d).comp ((chartAt B c.center).symm.continuousOn.mono
      inter_subset_left) (fun _ hx ↦ hx.2)) (fun _ hx ↦ c.norm_phase d hx.2.1 hx.2.2)

variable [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
  {U Ω : Opens E}
  {hf : ContDiffOn ℝ ∞ ((c.chart e).symm.trans (d.chart e))
    ((c.chart e).symm.trans (d.chart e)).source}
  {hi : ContDiffOn ℝ ∞ ((c.chart e).symm.trans (d.chart e)).symm
    ((c.chart e).symm.trans (d.chart e)).target}
  {hs : (U : Set E) ⊆ ((c.chart e).symm.trans (d.chart e)).source}
  {hm : MapsTo ((c.chart e).symm.trans (d.chart e)) U Ω}

omit [MeasurableSpace B] [BorelSpace B] in
/-- The density pushforward absorbs the absolute Jacobian. The transformed
coefficient carries the phase alone. -/
theorem integral_change (φ : 𝓓(U, ℂ)) (a : ℕ → B → ℂ) (k : ℕ) :
    (∫ y, angularTerm e a k y * TestFunction.pushforwardCLM τ hf hi hs hm φ y) =
      ∫ w, angularTerm e (c.rephase d a) k w * φ w := by
  simp_rw [mul_comm (angularTerm e _ _ _), ← smul_eq_mul]
  rw [TestFunction.integral_pushforwardCLM_smul]
  apply integral_congr_ae
  filter_upwards with w
  by_cases hw : w ∈ U
  · rw [c.change_term e d (hs hw)]
  · simp [show φ w = 0 from image_eq_zero_of_notMem_tsupport (fun h ↦ hw (φ.tsupport_subset h))]

/-- A full distributional expansion in d gives the positive-frequency
expansion on an arbitrary overlap in c. -/
theorem change_expansion (he : MeasurePreserving e volume volume)
    {a : ℕ → B → ℂ} (ha : LocallyBoundedModes d.baseDomain a)
    {u : 𝓓'(Ω, ℂ)} (hu : ∀ φ : 𝓓(Ω, ℂ), HasSum (fun k ↦ ∫ y, angularTerm e a k y * φ y)
      (u.complexPairing φ)) :
    HasPositiveAngularExpansion (Distribution.compCLMOfOpenPartialHomeomorph τ hf hi hs hm u)
      e (fun k ↦ (c.baseOverlap d).indicator (c.rephase d a k)) := by
  refine (c.rephase_bounds d ha).expansion he (c.isOpen_baseOverlap d)
    (fun _ hy ↦ c.base_overlap e d (hs hy)) (fun φ ↦ ?_)
  rw [Distribution.complexPairing_compCLMOfOpenPartialHomeomorph]
  exact (hu _).congr_fun fun k ↦ (c.integral_change e d φ a k).symm

end GrassmannianEquidistribution.Surface.AngularFrame
