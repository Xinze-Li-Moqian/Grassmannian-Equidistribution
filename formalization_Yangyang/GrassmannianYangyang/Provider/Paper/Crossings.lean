module

public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.AnalyticMetric
public import GrassmannianEquidistribution.Dynamics.Flow.Saddle
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianYangyang.Provider.Paper.Crossings.Trapping
import GrassmannianYangyang.Provider.Paper.Crossings.SmoothBox

/-!
# Accumulating transverse returns (`GE-S3-transverse`)

Constructs an injective sequence `x n → 0` of nonzero stable-axis crossings carried by `C^1`
transverse unstable arcs through `(x n, 0)` for a hyperbolic periodic orbit with an off-orbit
transverse homoclinic (`paper/sections/03-conjugate-points.tex:186-192`).
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Metric TauCeti Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution (FlowCoordinates Approaches trappedStable StableBranch
  BranchCurve UnitTangent)
open GrassmannianYangyang.Provider.Crossings

section CrossingsHelpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "Plane" => ℝ × ℝ

/-- Transfer a trapped orbit from `P` to its linear conjugate `L.symm ∘ P ∘ L`. -/
private theorem trappedStable_conj_symm (L : Plane ≃L[ℝ] Plane) (P : Plane → Plane)
    {r r' : ℝ} (hr : ‖L.symm.toContinuousLinearMap‖ * r ≤ r') {y : Plane}
    (hy : y ∈ trappedStable P r) :
    L.symm y ∈ trappedStable (fun v ↦ L.symm (P (L v))) r' := by
  let G : Plane → Plane := fun v ↦ L.symm (P (L v))
  have hiter (n : ℕ) : G^[n] (L.symm y) = L.symm (P^[n] y) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
      simp [G]
  refine ⟨fun n ↦ ?_, ?_⟩
  · rw [hiter n]
    exact (L.symm.toContinuousLinearMap.le_opNorm _).trans
      ((mul_le_mul_of_nonneg_left (hy.1 n) (norm_nonneg _)).trans hr)
  · have h1 := (L.symm.continuous.tendsto 0).comp hy.2
    simp only [map_zero] at h1
    exact h1.congr fun n ↦ (hiter n).symm

/-- Transfer a trapped orbit from `L.symm ∘ P ∘ L` back to `P`. -/
private theorem trappedStable_conj (L : Plane ≃L[ℝ] Plane) (P : Plane → Plane)
    {r r' : ℝ} (hr : ‖L.toContinuousLinearMap‖ * r ≤ r') {u : Plane}
    (hu : u ∈ trappedStable (fun v ↦ L.symm (P (L v))) r) :
    L u ∈ trappedStable P r' := by
  let G : Plane → Plane := fun v ↦ L.symm (P (L v))
  have hiter (n : ℕ) : P^[n] (L u) = L (G^[n] u) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
      simp [G]
  refine ⟨fun n ↦ ?_, ?_⟩
  · rw [hiter n]
    exact (L.toContinuousLinearMap.le_opNorm _).trans
      ((mul_le_mul_of_nonneg_left (hu.1 n) (norm_nonneg _)).trans hr)
  · have h1 := (L.continuous.tendsto 0).comp hu.2
    simp only [map_zero] at h1
    exact h1.congr fun n ↦ (hiter n).symm

/-- Product rule for `HasDerivAt` into a product of normed spaces. -/
private theorem hasDerivAt_prodMk {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F] {f : ℝ → E} {g : ℝ → F} {a : E} {b : F} {x : ℝ}
    (hf : HasDerivAt f a x) (hg : HasDerivAt g b x) :
    HasDerivAt (fun t ↦ (f t, g t)) (a, b) x := by
  simpa using (hf.hasFDerivAt.prodMk hg.hasFDerivAt).hasDerivAt

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
/-- Two curves factoring through the same ambient map `Ψ` with equal first jet at `0` have the
same probe derivative along any differentiable scalar probe `Φ`. -/
private theorem hasDerivAt_probe_of_jet_eq {Ψ : ℝ × Plane → TM} {Φ : TM → ℝ}
    {γ₁ γ₂ : ℝ → ℝ × Plane} {f₁ f₂ : ℝ → TM} {v : ℝ}
    (hγ0 : γ₁ 0 = γ₂ 0)
    (hγ₁ : DifferentiableAt ℝ γ₁ 0) (hγ₂ : DifferentiableAt ℝ γ₂ 0)
    (hderiv : deriv γ₁ 0 = deriv γ₂ 0)
    (hΨ : MDifferentiableAt (𝓘(ℝ).prod 𝓘(ℝ, Plane)) (IB).tangent Ψ (γ₁ 0))
    (hΦ : MDifferentiableAt (IB).tangent 𝓘(ℝ) Φ (Ψ (γ₁ 0)))
    (hf₁ : f₁ =ᶠ[𝓝 0] Ψ ∘ γ₁) (hf₂ : f₂ =ᶠ[𝓝 0] Ψ ∘ γ₂)
    (hv : HasDerivAt (Φ ∘ f₁) v 0) :
    HasDerivAt (Φ ∘ f₂) v 0 := by
  have heq₁ : Φ ∘ f₁ =ᶠ[𝓝 0] (Φ ∘ Ψ) ∘ γ₁ := hf₁.mono fun u hu ↦ congrArg Φ hu
  have heq₂ : Φ ∘ f₂ =ᶠ[𝓝 0] (Φ ∘ Ψ) ∘ γ₂ := hf₂.mono fun u hu ↦ congrArg Φ hu
  have hid : MDifferentiableAt 𝓘(ℝ, ℝ × Plane) (𝓘(ℝ).prod 𝓘(ℝ, Plane))
      (fun p : ℝ × Plane ↦ (p.1, p.2)) (γ₁ 0) :=
    differentiableAt_fst.mdifferentiableAt.prodMk differentiableAt_snd.mdifferentiableAt
  have hG_diff : DifferentiableAt ℝ (Φ ∘ Ψ) (γ₁ 0) :=
    ((hΦ.comp (γ₁ 0) hΨ).comp (γ₁ 0) hid).differentiableAt
  have hG₂ : HasFDerivAt (Φ ∘ Ψ) (fderiv ℝ (Φ ∘ Ψ) (γ₁ 0)) (γ₂ 0) :=
    hγ0 ▸ hG_diff.hasFDerivAt
  have hd₁ : HasDerivAt ((Φ ∘ Ψ) ∘ γ₁) (fderiv ℝ (Φ ∘ Ψ) (γ₁ 0) (deriv γ₁ 0)) 0 :=
    hG_diff.hasFDerivAt.comp_hasDerivAt 0 hγ₁.hasDerivAt
  have hd₂ : HasDerivAt ((Φ ∘ Ψ) ∘ γ₂) (fderiv ℝ (Φ ∘ Ψ) (γ₁ 0) (deriv γ₁ 0)) 0 :=
    hderiv ▸ hG₂.comp_hasDerivAt 0 hγ₂.hasDerivAt
  have hval : fderiv ℝ (Φ ∘ Ψ) (γ₁ 0) (deriv γ₁ 0) = v :=
    hd₁.unique (hv.congr_of_eventuallyEq heq₁.symm)
  exact (hval ▸ hd₂).congr_of_eventuallyEq heq₂

/-- Step 2d(i): on the horizontal stable axis `{x.2 = 0}` given by `he`, the tangent vector
`(1, 0)` is an eigenvector of `DP(0)` with eigenvalue `lam` of modulus `< 1`. -/
private theorem stable_axis_eigenvalue (g : SmoothMetric B M) (a : MarkedOrbit g)
    (hh : g.HyperbolicReturn a.point a.period)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane)
    (hrc : g.ReturnChart a.period e)
    (hPan : AnalyticAt ℝ (e.poincare a.period) 0)
    {r_he : ℝ} (hr_he : 0 < r_he)
    (haxis : ∀ᶠ x in 𝓝 (0 : Plane), x ∈ trappedStable (e.poincare a.period) r_he ↔ x.2 = 0) :
    ∃ lam : ℝ, |lam| < 1 ∧ fderiv ℝ (e.poincare a.period) 0 (1, 0) = (lam, 0) := by
  obtain ⟨L, lam, mu, r₀, _, hlam_lt, hmu_gt, hr₀, hdiag, hgraph⟩ :=
    stable_graph_of_hyperbolic g a hh e hrc hPan
  let P : Plane → Plane := e.poincare a.period
  let F : Plane → Plane := fun v ↦ L.symm (P (L v))
  let r₁ : ℝ := min r₀ (r_he / (‖L.toContinuousLinearMap‖ + 1))
  have hr₁_pos : 0 < r₁ :=
    lt_min hr₀ (div_pos hr_he (add_pos_of_nonneg_of_pos (norm_nonneg _) zero_lt_one))
  obtain ⟨w, hw_sm, hw0, hw_iff⟩ := hgraph r₁ ⟨hr₁_pos, min_le_left _ _⟩
  have hw_diff : DifferentiableAt ℝ w 0 :=
    (hw_sm.contDiffAt (closedBall_mem_nhds 0 hr₁_pos)).differentiableAt (by norm_num)
  have hF_diff : DifferentiableAt ℝ F 0 :=
    L.symm.differentiableAt.comp 0
      (((show L 0 = 0 from map_zero L) ▸ hrc.2).comp 0 L.differentiableAt)
  have hF_fderiv : ∀ v : Plane, fderiv ℝ F 0 v = (lam * v.1, mu * v.2) := by
    have hL0 : L 0 = 0 := map_zero L
    have ha' : HasFDerivAt P (fderiv ℝ P 0) (L 0) := by rw [hL0]; exact hrc.2.hasFDerivAt
    have h2 := L.symm.hasFDerivAt.comp 0 (ha'.comp 0 L.hasFDerivAt)
    intro v; change fderiv ℝ (L.symm ∘ P ∘ L) 0 v = _; rw [h2.fderiv]; exact hdiag v
  have hcurve_tr : ∀ᶠ ξ in 𝓝 (0 : ℝ), (ξ, w ξ) ∈ trappedStable F r₁ := by
    filter_upwards [closedBall_mem_nhds (0 : ℝ) hr₁_pos] with ξ hξ
    exact (hw_iff (ξ, w ξ)).mp ⟨hξ, rfl⟩
  have hw'_zero : deriv w 0 = 0 := by
    have heq : ∀ᶠ ξ in 𝓝 (0 : ℝ), (F (ξ, w ξ)).2 = w ((F (ξ, w ξ)).1) := by
      filter_upwards [hcurve_tr] with ξ hξ
      exact ((hw_iff (F (ξ, w ξ))).mpr (trappedStable.mapsTo hξ)).2
    have hg : HasDerivAt (fun ξ : ℝ ↦ (ξ, w ξ)) (1, deriv w 0) 0 :=
      hasDerivAt_prodMk (hasDerivAt_id (0 : ℝ)) hw_diff.hasDerivAt
    have h0 : ((0 : ℝ), w 0) = 0 := Prod.ext rfl hw0
    have hFd : HasFDerivAt F (fderiv ℝ F 0) (0, w 0) := by rw [h0]; exact hF_diff.hasFDerivAt
    have hFg : HasDerivAt (fun ξ : ℝ ↦ F (ξ, w ξ)) (lam * 1, mu * deriv w 0) 0 := by
      have hd := hFd.comp_hasDerivAt 0 hg; rwa [hF_fderiv] at hd
    have hF0 : F (0, w 0) = 0 := by
      rw [h0]; simp [F, P, e.poincare_zero a.apply_period]
    have hw0' : HasDerivAt w (deriv w 0) (F (0, w 0)).1 := by
      rw [show (F (0, w 0)).1 = 0 by rw [hF0]; rfl]; exact hw_diff.hasDerivAt
    have hlhs : HasDerivAt (fun ξ : ℝ ↦ (F (ξ, w ξ)).2) (mu * deriv w 0) 0 := hFg.snd
    have hmul : mu * deriv w 0 = deriv w 0 * lam := by
      simpa [mul_one] using
        (hlhs.congr_of_eventuallyEq (heq.mono fun _ h ↦ h.symm)).unique (hw0'.comp 0 hFg.fst)
    have hne : mu - lam ≠ 0 := by
      intro h0'; have : mu = lam := sub_eq_zero.mp h0'; rw [this] at hmu_gt; linarith
    exact (mul_eq_zero.mp (show (mu - lam) * deriv w 0 = 0 by linarith)).resolve_left hne
  have hL10_snd : (L (1, 0)).2 = 0 := by
    have hL_norm : ‖L.toContinuousLinearMap‖ * r₁ ≤ r_he := by
      have hpos : 0 < ‖L.toContinuousLinearMap‖ + 1 :=
        add_pos_of_nonneg_of_pos (norm_nonneg _) zero_lt_one
      have h2 := (le_div_iff₀ hpos).mp (min_le_right r₀ (r_he / (‖L.toContinuousLinearMap‖ + 1)))
      nlinarith [norm_nonneg L.toContinuousLinearMap, hr₁_pos]
    have hcont : Tendsto (fun ξ : ℝ ↦ L (ξ, w ξ)) (𝓝 0) (𝓝 0) := by
      have hc : ContinuousAt (fun ξ : ℝ ↦ L (ξ, w ξ)) 0 :=
        L.continuous.continuousAt.comp (continuousAt_id.prodMk hw_diff.continuousAt)
      have hL0 : L (0, w 0) = 0 := by rw [hw0]; exact map_zero L
      simpa only [hL0] using hc.tendsto
    have heq : ∀ᶠ ξ in 𝓝 (0 : ℝ), (L (ξ, w ξ)).2 = 0 := by
      filter_upwards [hcurve_tr, hcont haxis] with ξ hξ hax
      exact hax.mp (trappedStable_conj L P hL_norm hξ)
    have hg : HasDerivAt (fun ξ : ℝ ↦ (ξ, w ξ)) (1, 0) 0 := by
      simpa [hw'_zero] using hasDerivAt_prodMk (hasDerivAt_id (0 : ℝ)) hw_diff.hasDerivAt
    have hderiv : HasDerivAt (fun ξ : ℝ ↦ (L (ξ, w ξ)).2) (L (1, 0)).2 0 :=
      (L.hasFDerivAt.comp_hasDerivAt 0 hg).snd
    exact hderiv.unique ((hasDerivAt_const (0 : ℝ) (0 : ℝ)).congr_of_eventuallyEq heq)
  refine ⟨lam, hlam_lt, ?_⟩
  have hne : L (1, 0) ≠ 0 := fun h0 ↦ by have := congrArg L.symm h0; simp at this
  have h1_ne : (L (1, 0)).1 ≠ 0 := fun h1 ↦ hne (Prod.ext h1 hL10_snd)
  have hvec : ((1 : ℝ), (0 : ℝ)) = ((L (1, 0)).1)⁻¹ • L (1, 0) :=
    Prod.ext (by simp [inv_mul_cancel₀ h1_ne]) (by simp [hL10_snd])
  have hLP : fderiv ℝ P 0 (L (1, 0)) = lam • L (1, 0) := by
    have h := congrArg L (hdiag (1, 0))
    simp only [ContinuousLinearEquiv.apply_symm_apply, mul_one, mul_zero] at h
    rw [h, ← map_smul]; congr 1; ext <;> simp
  rw [hvec, map_smul, hLP, smul_comm, ← hvec]; simp

/-- Step 2d(ii): on the horizontal stable axis `{x.2 = 0}` given by `he`, the Poincaré return map
preserves the axis and contracts uniformly by a factor `q < 1`. -/
private theorem stable_axis_contraction (g : SmoothMetric B M) (a : MarkedOrbit g)
    (hh : g.HyperbolicReturn a.point a.period)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane)
    (hrc : g.ReturnChart a.period e)
    (hPan : AnalyticAt ℝ (e.poincare a.period) 0)
    {r_he : ℝ} (hr_he : 0 < r_he)
    (haxis : ∀ᶠ x in 𝓝 (0 : Plane), x ∈ trappedStable (e.poincare a.period) r_he ↔ x.2 = 0) :
    ∃ (δ q : ℝ), 0 < δ ∧ 0 < q ∧ q < 1 ∧
      (∀ (k : ℕ) (s : ℝ), |s| ≤ δ →
        ((e.poincare a.period)^[k] (s, 0)).2 = 0 ∧
        |((e.poincare a.period)^[k] (s, 0)).1| ≤ q ^ k * |s|) ∧
      (∀ r ∈ Ioc 0 δ, ∀ s : ℝ, |s| ≤ r → (s, 0) ∈ trappedStable (e.poincare a.period) r) := by
  obtain ⟨lam, hlam_lt, hDP10⟩ := stable_axis_eigenvalue g a hh e hrc hPan hr_he haxis
  let P : Plane → Plane := e.poincare a.period
  have hP_ax : ∀ᶠ s in 𝓝 (0 : ℝ), (P (s, 0)).2 = 0 := by
    have hc : Tendsto (fun s : ℝ ↦ (s, (0 : ℝ))) (𝓝 0) (𝓝 0) := by
      have hc' : Continuous (fun s : ℝ ↦ (s, (0 : ℝ))) := continuous_id.prodMk continuous_const
      simpa only [show ((0 : ℝ), (0 : ℝ)) = 0 from rfl] using hc'.tendsto (0 : ℝ)
    filter_upwards [hc haxis, ((e.poincare_tendsto a.apply_period).comp hc) haxis] with s hs hPs
    exact hPs.mp (trappedStable.mapsTo (hs.mpr rfl))
  have hf1_deriv : HasDerivAt (fun s : ℝ ↦ (P (s, 0)).1) lam 0 := by
    let φ : ℝ → Plane := fun s ↦ (s, 0)
    have hg : HasDerivAt φ (1, 0) 0 :=
      hasDerivAt_prodMk (hasDerivAt_id (0 : ℝ)) (hasDerivAt_const (0 : ℝ) (0 : ℝ))
    have hP0' : HasFDerivAt P (fderiv ℝ P 0) (φ 0) := hrc.2.hasFDerivAt
    have h1 : HasDerivAt (P ∘ φ) (lam, 0) 0 := by
      simpa [φ, P, hDP10] using (hP0'.comp 0 hg.hasFDerivAt).hasDerivAt
    exact h1.fst
  let q : ℝ := (1 + |lam|) / 2
  have hq_pos : 0 < q := by dsimp only [q]; linarith [abs_nonneg lam]
  have hq_lt : q < 1 := by dsimp only [q]; linarith [hlam_lt]
  have hcontr : ∀ᶠ s in 𝓝 (0 : ℝ), |(P (s, 0)).1| ≤ q * |s| := by
    have hlo := (hasDerivAt_iff_isLittleO.mp hf1_deriv).bound (show 0 < (1 - |lam|) / 2 by linarith)
    have hP0 : (P (0, 0)).1 = 0 := congrArg Prod.fst (e.poincare_zero a.apply_period)
    filter_upwards [hlo] with s hs
    simp only [sub_zero, hP0, smul_eq_mul, Real.norm_eq_abs] at hs
    rw [mul_comm s lam] at hs
    have htri : |(P (s, 0)).1| ≤ |lam * s| + |(P (s, 0)).1 - lam * s| := by
      simpa [add_sub_cancel] using abs_add_le (lam * s) ((P (s, 0)).1 - lam * s)
    rw [abs_mul] at htri; dsimp only [q]; linarith [abs_nonneg s]
  obtain ⟨δ, hδ_pos, hδ⟩ := Metric.eventually_nhds_iff.mp (hP_ax.and hcontr)
  have hiter : ∀ (k : ℕ) (s : ℝ), |s| ≤ δ / 2 →
      (P^[k] (s, 0)).2 = 0 ∧ |(P^[k] (s, 0)).1| ≤ q ^ k * |s| := by
    have hstep : ∀ s : ℝ, |s| ≤ δ / 2 → (P (s, 0)).2 = 0 ∧ |(P (s, 0)).1| ≤ q * |s| :=
      fun s hs ↦ hδ (by rw [Real.dist_eq, sub_zero]; linarith)
    intro k; induction k with
    | zero => intro s _; simp
    | succ k ih =>
      intro s hs
      obtain ⟨h2, h1⟩ := ih s hs
      have hpow1 : q ^ k ≤ 1 := pow_le_one₀ hq_pos.le hq_lt.le
      have hle : |(P^[k] (s, 0)).1| ≤ δ / 2 :=
        h1.trans ((mul_le_of_le_one_left (abs_nonneg _) hpow1).trans hs)
      rw [Function.iterate_succ_apply', show P^[k] (s, 0) = ((P^[k] (s, 0)).1, 0) from
        Prod.ext rfl h2]
      obtain ⟨h2', h1'⟩ := hstep _ hle
      exact ⟨h2', h1'.trans (by rw [pow_succ']; nlinarith [hq_pos])⟩
  refine ⟨δ / 2, q, half_pos hδ_pos, hq_pos, hq_lt, hiter, fun r hr s hs ↦ ?_⟩
  have hsd : |s| ≤ δ / 2 := hs.trans hr.2
  refine ⟨fun k ↦ ?_, ?_⟩
  · have hk := hiter k s hsd
    rw [Prod.norm_def, hk.1, norm_zero, Real.norm_eq_abs, max_eq_left (abs_nonneg _)]
    exact hk.2.trans ((mul_le_of_le_one_left (abs_nonneg _)
      (pow_le_one₀ hq_pos.le hq_lt.le)).trans hs)
  · rw [Metric.tendsto_atTop]
    intro ε hε
    have hpow : Tendsto (fun k : ℕ ↦ q ^ k * |s|) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hq_pos.le hq_lt).mul_const |s|
    obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hpow ε hε
    refine ⟨N, fun k hk ↦ ?_⟩
    have hkn := hiter k s hsd
    rw [dist_zero_right, Prod.norm_def, hkn.1, norm_zero, Real.norm_eq_abs,
      max_eq_left (abs_nonneg _)]
    have h1 := hN k hk
    have hnn : 0 ≤ q ^ k * |s| := mul_nonneg (pow_nonneg hq_pos.le _) (abs_nonneg _)
    rw [Real.dist_eq, sub_zero, abs_of_nonneg hnn] at h1
    exact hkn.2.trans_lt h1

omit [Fact (finrank ℝ B = 2)] in
/-- A continuous curve flowing from the contracting stable axis `{x.2 = 0}` with bounded clock
defines a forward `StableBranch`. -/
private theorem stableBranch_of_axis_curve (g : SmoothMetric B M) (a : MarkedOrbit g)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane)
    {δ q : ℝ} (hδ : 0 < δ) (hq_pos : 0 < q) (hq_lt : q < 1)
    (hiter : ∀ (k : ℕ) (s : ℝ), |s| ≤ δ →
      ((e.poincare a.period)^[k] (s, 0)).2 = 0 ∧
      |((e.poincare a.period)^[k] (s, 0)).1| ≤ q ^ k * |s|)
    (htrap : ∀ r ∈ Ioc 0 δ, ∀ s : ℝ, |s| ≤ r → (s, 0) ∈ trappedStable (e.poincare a.period) r)
    (hbounds : ∀ y : Plane, ‖y‖ ≤ δ →
      e.slice (e.poincare a.period y) =
        geodesicFlow g (e.returnTime a.period y) (e.slice y) ∧
      a.period / 2 < e.returnTime a.period y ∧ e.returnTime a.period y < 2 * a.period)
    (happr : ∀ y ∈ trappedStable (e.poincare a.period) δ,
      Approaches (geodesicFlow g) a.point (e.slice y) atTop)
    {τ s : ℝ → ℝ} (hτ : ContinuousAt τ 0) (hs : ContinuousAt s 0) (hs0 : |s 0| < δ) :
    StableBranch (geodesicFlow g) a.point
      (fun u ↦ geodesicFlow g (τ u) (e.slice (s u, 0))) := by
  have hs_ev : ∀ᶠ u in 𝓝 (0 : ℝ), |s u| ≤ δ := by
    filter_upwards [(continuous_abs.continuousAt.comp hs).eventually (gt_mem_nhds hs0)] with u hu
    exact hu.le
  refine ⟨?_, ?_⟩
  · filter_upwards [hs_ev] with u hu
    have h1 := happr (s u, 0) (htrap δ ⟨hδ, le_rfl⟩ (s u) hu)
    have h2 : geodesicFlow g (-τ u) (geodesicFlow g (τ u) (e.slice (s u, 0))) =
        e.slice (s u, 0) := by
      rw [← (geodesicFlow g).map_add, neg_add_cancel, Flow.map_zero_apply]
    exact Approaches.unshift (s := -τ u) (h2.symm ▸ h1)
  · intro U hU
    have h1 : ∀ᶠ d in 𝓝[>] (0 : ℝ), d ∈ Ioc 0 δ := Ioc_mem_nhdsGT hδ
    have h2 : ∀ᶠ d in 𝓝[>] (0 : ℝ),
        ∀ y ∈ trappedStable (e.poincare a.period) d, ∀ t ≥ (0 : ℝ),
          geodesicFlow g t (e.slice y) ∈ U :=
      (tube_of_trapped a e hU).filter_mono nhdsWithin_le_nhds
    obtain ⟨d, ⟨hd_pos, hd_le⟩, htube⟩ := (h1.and h2).exists
    have hpow : Tendsto (fun k : ℕ ↦ q ^ k * δ) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one hq_pos.le hq_lt).mul_const δ
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hpow.eventually (gt_mem_nhds hd_pos))
    have hN_le : q ^ N * δ ≤ d := (hN N le_rfl).le
    have hret_time : ∀ (k : ℕ) (x : ℝ), |x| ≤ δ →
        ∃ t : ℝ, 0 ≤ t ∧ t ≤ k * (2 * a.period) ∧
          e.slice ((e.poincare a.period)^[k] (x, 0)) = geodesicFlow g t (e.slice (x, 0)) := by
      intro k; induction k with
      | zero => intro x _; exact ⟨0, le_rfl, by simp, (Flow.map_zero_apply _ _).symm⟩
      | succ k ih =>
        intro x hx
        obtain ⟨t, ht0, htle, hteq⟩ := ih x hx
        obtain ⟨h2, h1⟩ := hiter k x hx
        have hnorm : ‖(e.poincare a.period)^[k] (x, 0)‖ ≤ δ := by
          rw [Prod.norm_def, h2, norm_zero, Real.norm_eq_abs, max_eq_left (abs_nonneg _)]
          exact h1.trans ((mul_le_of_le_one_left (abs_nonneg _)
            (pow_le_one₀ hq_pos.le hq_lt.le)).trans hx)
        obtain ⟨hfl, hlo, hhi⟩ := hbounds _ hnorm
        refine ⟨e.returnTime a.period ((e.poincare a.period)^[k] (x, 0)) + t,
          by linarith [a.period_pos], by push_cast; linarith, ?_⟩
        rw [Function.iterate_succ_apply', hfl, hteq, (geodesicFlow g).map_add]
    refine ⟨N * (2 * a.period) - (τ 0 - 1), ?_⟩
    have hτ_ev : ∀ᶠ u in 𝓝 (0 : ℝ), τ 0 - 1 < τ u :=
      hτ.eventually (lt_mem_nhds (by linarith))
    filter_upwards [hs_ev, hτ_ev] with u hu hτu t ht
    obtain ⟨tN, _, htN_le, htN_eq⟩ := hret_time N (s u) hu
    obtain ⟨h2N, h1N⟩ := hiter N (s u) hu
    have hNd : |((e.poincare a.period)^[N] (s u, 0)).1| ≤ d :=
      h1N.trans ((mul_le_mul_of_nonneg_left hu (pow_nonneg hq_pos.le _)).trans hN_le)
    have hpair : (e.poincare a.period)^[N] (s u, 0) = (((e.poincare a.period)^[N] (s u, 0)).1, 0) :=
      Prod.ext rfl h2N
    have htrN : (e.poincare a.period)^[N] (s u, 0) ∈ trappedStable (e.poincare a.period) d := by
      rw [hpair]; exact htrap d ⟨hd_pos, hd_le⟩ _ hNd
    have hmem := htube _ htrN (t + τ u - tN) (by linarith)
    rw [htN_eq, ← (geodesicFlow g).map_add, sub_add_cancel, (geodesicFlow g).map_add] at hmem
    exact hmem

omit [Fact (finrank ℝ B = 2)] in
/-- Smoothness of the ambient flow-slice map `(t, y) ↦ sprayFlow t (e.slice y).val` at a point
where `e.slice` is `C^2`. -/
private theorem contMDiffAt_flow_slice (g : SmoothMetric B M) (p : UnitSphere g)
    (e : FlowCoordinates (geodesicFlow g) p Plane) {t₀ : ℝ} {y₀ : Plane}
    (hsl : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent 2 (fun x ↦ (e.slice x).val) y₀) :
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    ContMDiffAt (𝓘(ℝ).prod 𝓘(ℝ, Plane)) (IB).tangent 2
      (fun q : ℝ × Plane ↦ UnitTangent.sprayFlow IB M q.1 (e.slice q.2).val) (t₀, y₀) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  have hsnd : ContMDiffAt (𝓘(ℝ).prod 𝓘(ℝ, Plane)) 𝓘(ℝ, Plane) 2 Prod.snd (t₀, y₀) :=
    contMDiffAt_snd
  have hcomp : ContMDiffAt (𝓘(ℝ).prod 𝓘(ℝ, Plane)) (IB).tangent 2
      ((fun x ↦ (e.slice x).val) ∘ Prod.snd) (t₀, y₀) := hsl.comp (t₀, y₀) hsnd
  have hpair : ContMDiffAt (𝓘(ℝ).prod 𝓘(ℝ, Plane)) (𝓘(ℝ).prod (IB).tangent) 2
      (fun q : ℝ × Plane ↦ (q.1, (e.slice q.2).val)) (t₀, y₀) :=
    contMDiffAt_fst.prodMk hcomp
  exact ((UnitTangent.smooth_sprayFlow (I := IB) (M := M)).contMDiffAt.of_le (by simp)).comp
    (t₀, y₀) hpair

omit [Fact (finrank ℝ B = 2)] in
/-- If a late reverse visit `z = g.flow (-s₁) w` lies on the trapped unstable graph, then its
section projection is `L (w_u η, η)` and `w` is recovered by flowing forward by `s₁ + clock z`. -/
private theorem reverse_trapped_graph_eq (g : SmoothMetric B M) (a : MarkedOrbit g)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane) (L : Plane ≃L[ℝ] Plane)
    {C r_e L₁ s₁ : ℝ} {w_u : ℝ → ℝ} (hr_e_pos : 0 < r_e)
    (hCLs : ‖L.symm.toContinuousLinearMap‖ ≤ C)
    (hw_iff : ∀ u : Plane, (u.2 ∈ closedBall 0 (C * r_e) ∧ u.1 = w_u u.2) ↔
      u ∈ trappedStable (fun v ↦ L.symm (e.poincare (-a.period) (L v))) (C * r_e))
    (hs₁_ge : L₁ + 2 ≤ s₁) {x : UnitSphere g}
    (hLu : ∀ s ≥ L₁, ∀ y : Plane, ‖y‖ ≤ r_e → (reverseCoords e).slice y =
      (geodesicFlow g).reverse s x → y ∈ trappedStable ((reverseCoords e).poincare a.period) r_e)
    (hnorm : ‖e.project (geodesicFlow g (-s₁) x)‖ < r_e / 2)
    (hfs : geodesicFlow g (e.clock (geodesicFlow g (-s₁) x))
      (e.slice (e.project (geodesicFlow g (-s₁) x))) = geodesicFlow g (-s₁) x)
    (hclk : |e.clock (geodesicFlow g (-s₁) x)| < 1) :
    let η := (L.symm (e.project (geodesicFlow g (-s₁) x))).2
    L (w_u η, η) = e.project (geodesicFlow g (-s₁) x) ∧
      x = geodesicFlow g (s₁ + e.clock (geodesicFlow g (-s₁) x)) (e.slice (L (w_u η, η))) := by
  intro η
  have hslice_u : (reverseCoords e).slice (e.project (geodesicFlow g (-s₁) x)) =
      (geodesicFlow g).reverse (s₁ + e.clock (geodesicFlow g (-s₁) x)) x := by
    rw [reverseCoords_slice, Flow.reverse_apply]
    have h := congrArg (geodesicFlow g (-e.clock (geodesicFlow g (-s₁) x))) hfs
    rw [← (geodesicFlow g).map_add, neg_add_cancel, Flow.map_zero_apply,
      ← (geodesicFlow g).map_add] at h
    convert h using 2; ring
  have hge_L₁ : L₁ ≤ s₁ + e.clock (geodesicFlow g (-s₁) x) := by
    have := (abs_lt.mp hclk).1; linarith
  have hpoinc : (reverseCoords e).poincare a.period = e.poincare (-a.period) :=
    funext (reverseCoords_poincare e a.period)
  have htr_u : e.project (geodesicFlow g (-s₁) x) ∈ trappedStable (e.poincare (-a.period)) r_e :=
    hpoinc ▸ hLu (s₁ + e.clock (geodesicFlow g (-s₁) x)) hge_L₁
      (e.project (geodesicFlow g (-s₁) x)) (by linarith) hslice_u
  have hw_eq := ((hw_iff _).mpr (trappedStable_conj_symm L (e.poincare (-a.period))
    (mul_le_mul_of_nonneg_right hCLs hr_e_pos.le) htr_u)).2
  have hproj : L (w_u η, η) = e.project (geodesicFlow g (-s₁) x) := by
    rw [← L.apply_symm_apply (e.project (geodesicFlow g (-s₁) x))]
    congr 1; exact Prod.ext hw_eq.symm rfl
  refine ⟨hproj, ?_⟩
  rw [hproj, (geodesicFlow g).map_add, hfs, ← (geodesicFlow g).map_add, add_neg_cancel,
    Flow.map_zero_apply]

omit [Fact (finrank ℝ B = 2)] in
/-- Replace differentiable parameter functions `(τ, η)` on the unstable graph by their affine first
jets to obtain a `C^2` unstable arc `D` through `q` with unchanged probe derivative. -/
private theorem affine_jet_unstable_arc (g : SmoothMetric B M) (a : MarkedOrbit g)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane) (L : Plane ≃L[ℝ] Plane)
    {s₁ r_u : ℝ} {w τ η : ℝ → ℝ} {q : UnitSphere g} {Φ : TM → ℝ} {d : ℝ → UnitSphere g} {v₀ : ℝ}
    (hd0 : d 0 = q) (hτ_diff : DifferentiableAt ℝ τ 0) (hη_diff : DifferentiableAt ℝ η 0)
    (hη0_lt : |η 0| < r_u) (hw_at : ContDiffAt ℝ 2 w (η 0))
    (hsl : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent 2 (fun x ↦ (e.slice x).val) (L (w (η 0), η 0)))
    (hd_param : ∀ᶠ u in 𝓝 (0 : ℝ), d u = geodesicFlow g (s₁ + τ u) (e.slice (L (w (η u), η u))))
    (hΦ_diff : MDifferentiableAt (IB).tangent 𝓘(ℝ) Φ q.val)
    (hv₀ : HasDerivAt (Φ ∘ (fun w : UnitSphere g ↦ w.val) ∘ d) v₀ 0) :
    let η_aff : ℝ → ℝ := fun u ↦ η 0 + u * deriv η 0
    let D : ℝ → UnitSphere g :=
      fun u ↦ geodesicFlow g (s₁ + (τ 0 + u * deriv τ 0)) (e.slice (L (w (η_aff u), η_aff u)))
    D 0 = q ∧
      ContMDiffAt 𝓘(ℝ) (IB).tangent 2 (fun u ↦ (D u).val) 0 ∧
      HasDerivAt (Φ ∘ (fun w : UnitSphere g ↦ w.val) ∘ D) v₀ 0 ∧
      ∀ᶠ u in 𝓝 (0 : ℝ), |η_aff u| ≤ r_u := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro η_aff D
  let τ_aff : ℝ → ℝ := fun u ↦ τ 0 + u * deriv τ 0
  have hD0 : D 0 = q := by
    have h0 := hd_param.self_of_nhds; rw [hd0] at h0; simpa [D, η_aff] using h0.symm
  let Ψ : ℝ × Plane → TM := fun p ↦ UnitTangent.sprayFlow IB M p.1 (e.slice p.2).val
  have hΨ_sm : ContMDiffAt (𝓘(ℝ).prod 𝓘(ℝ, Plane)) (IB).tangent 2 Ψ
      (s₁ + τ 0, L (w (η 0), η 0)) := contMDiffAt_flow_slice g a.point e hsl
  let γ₁ : ℝ → ℝ × Plane := fun u ↦ (s₁ + τ u, L (w (η u), η u))
  let γ₂ : ℝ → ℝ × Plane := fun u ↦ (s₁ + τ_aff u, L (w (η_aff u), η_aff u))
  have hγ₂_fst : ContDiffAt ℝ 2 (fun u ↦ s₁ + τ_aff u) 0 := by fun_prop
  have hγ₂_snd : ContDiffAt ℝ 2 (fun u ↦ L (w (η_aff u), η_aff u)) 0 := by
    have hηa : ContDiffAt ℝ 2 η_aff 0 := by fun_prop
    have hwη : ContDiffAt ℝ 2 (fun u ↦ w (η_aff u)) 0 :=
      (by simpa [η_aff] using hw_at : ContDiffAt ℝ 2 w (η_aff 0)).comp 0 hηa
    exact L.contDiff.contDiffAt.comp _ (hwη.prodMk hηa)
  have hD_sm : ContMDiffAt 𝓘(ℝ) (IB).tangent 2 (fun u ↦ (D u).val) 0 := by
    have h0 : γ₂ 0 = (s₁ + τ 0, L (w (η 0), η 0)) := by simp [γ₂, τ_aff, η_aff]
    exact (h0 ▸ hΨ_sm).comp 0 (hγ₂_fst.contMDiffAt.prodMk hγ₂_snd.contMDiffAt)
  have hD_probe : HasDerivAt (Φ ∘ (fun w : UnitSphere g ↦ w.val) ∘ D) v₀ 0 := by
    have hγ0 : γ₁ 0 = γ₂ 0 := by simp [γ₁, γ₂, τ_aff, η_aff]
    have hτa_d : HasDerivAt (fun u ↦ s₁ + τ_aff u) (deriv τ 0) 0 := by
      have h1 : HasDerivAt (fun u : ℝ ↦ u * deriv τ 0) (deriv τ 0) 0 := by
        simpa using (hasDerivAt_id (0 : ℝ)).mul_const (deriv τ 0)
      simpa [τ_aff, add_assoc] using h1.const_add (s₁ + τ 0)
    have hηa_d : HasDerivAt η_aff (deriv η 0) 0 := by
      have h1 : HasDerivAt (fun u : ℝ ↦ u * deriv η 0) (deriv η 0) 0 := by
        simpa using (hasDerivAt_id (0 : ℝ)).mul_const (deriv η 0)
      simpa [η_aff] using h1.const_add (η 0)
    have hgw_diff : DifferentiableAt ℝ (fun t ↦ L (w t, t)) (η 0) :=
      L.differentiableAt.comp _ ((hw_at.differentiableAt (by norm_num)).prodMk differentiableAt_id)
    have hγ₁_d := hasDerivAt_prodMk (hτ_diff.hasDerivAt.const_add s₁)
      (hgw_diff.hasDerivAt.scomp 0 hη_diff.hasDerivAt)
    have hγ₂_d := hasDerivAt_prodMk hτa_d
      ((by simpa [η_aff] using hgw_diff.hasDerivAt :
        HasDerivAt (fun t ↦ L (w t, t)) (deriv (fun t ↦ L (w t, t)) (η 0)) (η_aff 0)).scomp 0 hηa_d)
    have hΨ0 : Ψ (γ₁ 0) = q.val := by
      have h0 := hd_param.self_of_nhds; rw [hd0] at h0; exact congrArg Subtype.val h0.symm
    exact hasDerivAt_probe_of_jet_eq hγ0 hγ₁_d.differentiableAt hγ₂_d.differentiableAt
      (hγ₁_d.deriv.trans hγ₂_d.deriv.symm)
      (hΨ_sm.mdifferentiableAt (by norm_num)) (hΨ0 ▸ hΦ_diff)
      (hd_param.mono fun u hu ↦ congrArg Subtype.val hu) EventuallyEq.rfl hv₀
  refine ⟨hD0, hD_sm, hD_probe, ?_⟩
  have hc : ContinuousAt (fun u ↦ |η_aff u|) 0 := by fun_prop
  filter_upwards [hc.eventually (by simpa [η_aff] using gt_mem_nhds hη0_lt)] with u hu
  exact hu.le

omit [Fact (finrank ℝ B = 2)] in
/-- Open neighborhood `V` of `p` where `e.slice`, `Ep`, `Ec` are `C^2`, `Ep`/`Ec` agree with
`e.project`/`e.clock`, `e.flow_slice` holds, `‖e.project z‖ < r_bd`, and `|e.clock z| < 1`. -/
private theorem smooth_box_nhds (g : SmoothMetric B M) (p : UnitSphere g)
    (e : FlowCoordinates (geodesicFlow g) p Plane)
    (hSlice : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ∞ (fun x ↦ (e.slice x).val) 0)
    {Ep : TM → Plane} {Ec : TM → ℝ}
    (hEp_sm : ContMDiffAt (IB).tangent 𝓘(ℝ, Plane) ∞ Ep p.val)
    (hEc_sm : ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Ec p.val)
    (hEp_eq : e.project =ᶠ[𝓝 p] fun w ↦ Ep w.val)
    (hEc_eq : e.clock =ᶠ[𝓝 p] fun w ↦ Ec w.val)
    {r_bd : ℝ} (hr_bd : 0 < r_bd) :
    ∃ V : Set (UnitSphere g), IsOpen V ∧ p ∈ V ∧
      ∀ z ∈ V, ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent 2 (fun x ↦ (e.slice x).val) (e.project z) ∧
        ‖e.project z‖ < r_bd ∧ ContinuousAt e.slice (e.project z) ∧
        ContMDiffAt (IB).tangent 𝓘(ℝ, Plane) 2 Ep z.val ∧
        ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) 2 Ec z.val ∧
        e.project z = Ep z.val ∧ e.clock z = Ec z.val ∧
        geodesicFlow g (e.clock z) (e.slice (e.project z)) = z ∧ |e.clock z| < 1 := by
  obtain ⟨U_sl, hU_sl_mem, _, hU_sl_sm⟩ := hSlice.contMDiffOn (m := 2) (by simp) (by simp)
  rw [insert_eq_of_mem (mem_univ _), nhdsWithin_univ] at hU_sl_mem
  obtain ⟨U_p, hU_p_mem, _, hU_p_sm⟩ := hEp_sm.contMDiffOn (m := 2) (by simp) (by simp)
  rw [insert_eq_of_mem (mem_univ _), nhdsWithin_univ] at hU_p_mem
  obtain ⟨U_c, hU_c_mem, _, hU_c_sm⟩ := hEc_sm.contMDiffOn (m := 2) (by simp) (by simp)
  rw [insert_eq_of_mem (mem_univ _), nhdsWithin_univ] at hU_c_mem
  have hpr0 : Tendsto e.project (𝓝 p) (𝓝 0) := by
    simpa [e.project_center] using e.continuousAt_project.tendsto
  have hsl_cont : ∀ᶠ x in 𝓝 (0 : Plane), ContinuousAt e.slice x := by
    filter_upwards [(continuous_const.prodMk continuous_id).continuousAt.preimage_mem_nhds
      (e.toOpenPartialHomeomorph.open_target.mem_nhds e.target_zero)] with x hx
    exact (e.toOpenPartialHomeomorph.continuousAt_symm hx).comp
      (continuousAt_const.prodMk continuousAt_id)
  have hmem : {z : UnitSphere g |
      ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent 2 (fun x ↦ (e.slice x).val) (e.project z) ∧
      ‖e.project z‖ < r_bd ∧ ContinuousAt e.slice (e.project z) ∧
      ContMDiffAt (IB).tangent 𝓘(ℝ, Plane) 2 Ep z.val ∧
      ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) 2 Ec z.val ∧
      e.project z = Ep z.val ∧ e.clock z = Ec z.val ∧
      geodesicFlow g (e.clock z) (e.slice (e.project z)) = z ∧ |e.clock z| < 1} ∈ 𝓝 p := by
    have h1 := hpr0 (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hU_sl_mem))
    have h2 : ∀ᶠ z in 𝓝 p, ‖e.project z‖ < r_bd :=
      (continuous_norm.continuousAt.comp e.continuousAt_project).eventually
        (by rw [Function.comp_apply, e.project_center, norm_zero]; exact gt_mem_nhds hr_bd)
    have h4 := continuous_subtypeVal.continuousAt.preimage_mem_nhds
      (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hU_p_mem))
    have h5 := continuous_subtypeVal.continuousAt.preimage_mem_nhds
      (isOpen_interior.mem_nhds (mem_interior_iff_mem_nhds.mpr hU_c_mem))
    have h6 : ∀ᶠ z in 𝓝 p, |e.clock z| < 1 :=
      (continuous_abs.continuousAt.comp e.continuousAt_clock).eventually
        (by simpa [e.clock_center] using gt_mem_nhds (zero_lt_one : (0 : ℝ) < 1))
    filter_upwards [h1, h2, hpr0.eventually hsl_cont, h4, h5, hEp_eq, hEc_eq, e.flow_slice, h6]
      with z a1 a2 a3 a4 a5 a6 a7 a8 a9
    exact ⟨hU_sl_sm.contMDiffAt (mem_of_superset (isOpen_interior.mem_nhds a1) interior_subset),
      a2, a3, hU_p_sm.contMDiffAt (mem_of_superset (isOpen_interior.mem_nhds a4) interior_subset),
      hU_c_sm.contMDiffAt (mem_of_superset (isOpen_interior.mem_nhds a5) interior_subset),
      a6, a7, a8, a9⟩
  obtain ⟨V, hV_sub, hV_open, hpV⟩ := _root_.mem_nhds_iff.mp hmem
  exact ⟨V, hV_open, hpV, fun z hz ↦ hV_sub hz⟩

/-- Step 4: recover a `C^2` unstable arc `D` through the homoclinic point `q` carrying the same
nonzero probe velocity as the reversed branch curve from `ht`. -/
private theorem smooth_unstable_arc (g : SmoothMetric B M) (a : MarkedOrbit g)
    (hh : g.HyperbolicReturn a.point a.period)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane)
    (hrc : g.ReturnChart a.period e) (hPan : AnalyticAt ℝ (e.poincare a.period) 0)
    (hSlice : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ∞ (fun x ↦ (e.slice x).val) 0)
    {Ep : TM → Plane} {Ec : TM → ℝ}
    (hEp_sm : ContMDiffAt (IB).tangent 𝓘(ℝ, Plane) ∞ Ep a.point.val)
    (hEc_sm : ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Ec a.point.val)
    (hEp_eq : e.project =ᶠ[𝓝 a.point] fun w ↦ Ep w.val)
    (hEc_eq : e.clock =ᶠ[𝓝 a.point] fun w ↦ Ec w.val)
    {q : UnitSphere g} (hq_bot : Approaches (geodesicFlow g) a.point q atBot)
    {Φ : TM → ℝ} (hΦ_diff : MDifferentiableAt (IB).tangent 𝓘(ℝ) Φ q.val) {d : ℝ → UnitSphere g}
    (hd : BranchCurve (IB).tangent (fun w : UnitSphere g ↦ w.val) (geodesicFlow g).reverse
      a.point q d)
    {v₀ : ℝ} (hv₀ : HasDerivAt (Φ ∘ (fun w : UnitSphere g ↦ w.val) ∘ d) v₀ 0) :
    ∃ D : ℝ → UnitSphere g, D 0 = q ∧
      ContMDiffAt 𝓘(ℝ) (IB).tangent 2 (fun u ↦ (D u).val) 0 ∧
      HasDerivAt (Φ ∘ (fun w : UnitSphere g ↦ w.val) ∘ D) v₀ 0 ∧
      ∀ᶠ u in 𝓝 (0 : ℝ), Approaches (geodesicFlow g) a.point (D u) atBot := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨L, r₀, hr₀, hgraph⟩ := unstable_graph_of_hyperbolic g a hh e hrc hPan
  let e_rev := reverseCoords e; let a_rev := reversePeriodic a
  let C : ℝ := max 1 (max ‖L.toContinuousLinearMap‖ ‖L.symm.toContinuousLinearMap‖)
  have hC_pos : 0 < C := lt_of_lt_of_le zero_lt_one (le_max_left _ _)
  have hCL : ‖L.toContinuousLinearMap‖ ≤ C := (le_max_left _ _).trans (le_max_right _ _)
  have hCLs : ‖L.symm.toContinuousLinearMap‖ ≤ C := (le_max_right _ _).trans (le_max_right _ _)
  have hrappr : ∀ᶠ r in 𝓝[>] (0 : ℝ),
      ∀ y ∈ trappedStable (e_rev.poincare a_rev.period) (C * (C * r)),
        Approaches (geodesicFlow g).reverse a_rev.point (e_rev.slice y) atTop := by
    have hc : Continuous (fun r : ℝ ↦ C * (C * r)) := by fun_prop
    exact (by simpa using (hc.tendsto 0).mono_left nhdsWithin_le_nhds :
      Tendsto (fun r : ℝ ↦ C * (C * r)) (𝓝[>] 0) (𝓝 0)).eventually
      (approaches_of_trapped a_rev e_rev)
  obtain ⟨r_e, ⟨hr_e_pos, hr_e_le⟩, ⟨L₁, hL₁⟩, hrappr_r⟩ :=
    (Filter.Eventually.and (Ioc_mem_nhdsGT (div_pos hr₀ hC_pos))
      ((trapped_of_stableBranch a_rev e_rev hd.2.2.2).and hrappr)).exists
  obtain ⟨w, hw_sm, _, hw_iff⟩ :=
    hgraph (C * r_e) ⟨mul_pos hC_pos hr_e_pos, (le_div_iff₀' hC_pos).mp hr_e_le⟩
  obtain ⟨V, hV_open, haV, hV_sub⟩ :=
    smooth_box_nhds g a.point e hSlice hEp_sm hEc_sm hEp_eq hEc_eq (half_pos hr_e_pos)
  obtain ⟨s₁, hs₁_ge, hs₁_V⟩ :=
    (approaches_reverse_iff.mpr hq_bot).visits a_rev rfl V (hV_open.mem_nhds haV) (L₁ + 2)
  rw [Flow.reverse_apply] at hs₁_V
  obtain ⟨hsl_q, hnorm_q, _, hEp_sm_q, hEc_sm_q, hEp_q, _, hfs_q, hclk_q⟩ := hV_sub _ hs₁_V
  let τ : ℝ → ℝ := fun u ↦ Ec (UnitTangent.sprayFlow IB M (-s₁) (d u).val)
  let η : ℝ → ℝ := fun u ↦ (L.symm (Ep (UnitTangent.sprayFlow IB M (-s₁) (d u).val))).2
  have hz₁_eq : UnitTangent.sprayFlow IB M (-s₁) (d 0).val = (geodesicFlow g (-s₁) q).val := by
    rw [hd.1]; rfl
  have hsp_mdiff : MDifferentiableAt 𝓘(ℝ) (IB).tangent
      (fun u ↦ UnitTangent.sprayFlow IB M (-s₁) (d u).val) 0 :=
    ((UnitTangent.smooth_sprayFlow (I := IB) (M := M)).contMDiffAt.mdifferentiableAt (by simp)).comp
      0 (mdifferentiableAt_const.prodMk hd.2.2.1)
  have hτ_diff : DifferentiableAt ℝ τ 0 :=
    ((hz₁_eq ▸ hEc_sm_q.mdifferentiableAt (by norm_num)).comp 0 hsp_mdiff).differentiableAt
  have hη_diff : DifferentiableAt ℝ η 0 :=
    (L.symm.differentiableAt.comp _
      ((hz₁_eq ▸ hEp_sm_q.mdifferentiableAt (by norm_num)).comp 0 hsp_mdiff).differentiableAt).snd
  have hd_param : ∀ᶠ u in 𝓝 (0 : ℝ),
      d u = geodesicFlow g (s₁ + τ u) (e.slice (L (w (η u), η u))) := by
    have hfc : ContinuousAt (fun u ↦ geodesicFlow g (-s₁) (d u)) 0 :=
      ((geodesicFlow g).cont'.comp (continuous_const.prodMk continuous_id)).continuousAt.comp hd.2.1
    filter_upwards [hfc.preimage_mem_nhds (hV_open.mem_nhds (hd.1.symm ▸ hs₁_V)), hL₁] with
      u hu hLu
    obtain ⟨_, hnorm, _, _, _, hEp_u, hEc_u, hfs_u, hclk_u⟩ := hV_sub _ hu
    have hη_u : η u = (L.symm (e.project (geodesicFlow g (-s₁) (d u)))).2 := by
      change (L.symm (Ep (geodesicFlow g (-s₁) (d u)).val)).2 = _; rw [← hEp_u]
    have hτ_u : τ u = e.clock (geodesicFlow g (-s₁) (d u)) := by
      change Ec (geodesicFlow g (-s₁) (d u)).val = _; exact hEc_u.symm
    rw [hτ_u, hη_u]
    exact (reverse_trapped_graph_eq g a e L hr_e_pos hCLs hw_iff hs₁_ge hLu hnorm hfs_u hclk_u).2
  have hη0_eq : η 0 = (L.symm (e.project (geodesicFlow g (-s₁) q))).2 := by
    change (L.symm (Ep (geodesicFlow g (-s₁) (d 0)).val)).2 = _; rw [hd.1, ← hEp_q]
  have hη0_lt : |η 0| < C * r_e := by
    have h1 : |η 0| ≤ ‖L.symm (e.project (geodesicFlow g (-s₁) q))‖ := hη0_eq ▸ le_max_right _ _
    have h2 : ‖L.symm (e.project (geodesicFlow g (-s₁) q))‖ ≤
        ‖L.symm.toContinuousLinearMap‖ * ‖e.project (geodesicFlow g (-s₁) q)‖ :=
      L.symm.toContinuousLinearMap.le_opNorm _
    nlinarith [norm_nonneg (e.project (geodesicFlow g (-s₁) q)), hCLs, hC_pos, hr_e_pos, hnorm_q]
  have hy0_eq : L (w (η 0), η 0) = e.project (geodesicFlow g (-s₁) q) := by
    rw [hη0_eq]
    exact (reverse_trapped_graph_eq g a e L hr_e_pos hCLs hw_iff hs₁_ge
      (hd.1 ▸ hL₁.self_of_nhds) hnorm_q hfs_q hclk_q).1
  obtain ⟨hD0, hD_sm, hD_probe, hηa_ev⟩ := affine_jet_unstable_arc g a e L hd.1 hτ_diff hη_diff
    hη0_lt (hw_sm.contDiffAt (closedBall_mem_nhds_of_mem
      (by simpa [mem_ball_zero_iff] using hη0_lt)))
    (hy0_eq.symm ▸ hsl_q) hd_param hΦ_diff hv₀
  refine ⟨_, hD0, hD_sm, hD_probe, ?_⟩
  have hpoinc : e_rev.poincare a_rev.period = e.poincare (-a.period) :=
    funext (reverseCoords_poincare e a.period)
  filter_upwards [hηa_ev] with u hu
  have htr_G := (hw_iff (w (η 0 + u * deriv η 0), η 0 + u * deriv η 0)).mp
    ⟨mem_closedBall_zero_iff.mpr (by simpa using hu), rfl⟩
  have htr_P : L (w (η 0 + u * deriv η 0), η 0 + u * deriv η 0) ∈
      trappedStable (e_rev.poincare a_rev.period) (C * (C * r_e)) :=
    hpoinc.symm ▸ trappedStable_conj L (e.poincare (-a.period))
      (mul_le_mul_of_nonneg_right hCL (mul_nonneg hC_pos.le hr_e_pos.le)) htr_G
  exact approaches_atBot_shift (approaches_reverse_iff.mp
    (by simpa [e_rev, a_rev, reversePeriodic] using hrappr_r _ htr_P))

omit [Fact (finrank ℝ B = 2)] in
/-- Step 5a: if the projected unstable arc `c` at a forward visit `(x, 0)` had `(deriv c 0).2 = 0`,
replacing `c` by `(c.1, 0)` would produce a forward `BranchCurve` through `q` with nonzero probe
derivative, contradicting `hΦ_stab`. -/
private theorem transverse_deriv_ne_zero (g : SmoothMetric B M) (a : MarkedOrbit g)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane) {t x : ℝ}
    {c : ℝ → Plane} {σ : ℝ → ℝ} {q : UnitSphere g} {Φ : TM → ℝ} {D : ℝ → UnitSphere g} {v₀ : ℝ}
    (hD0 : D 0 = q) (hc0 : c 0 = (x, 0))
    (hc_sm : ContDiffAt ℝ 2 c 0) (hσ_sm : ContDiffAt ℝ 2 σ 0)
    (hsl_cont : ContinuousAt e.slice (x, 0))
    (hsl_sm : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent 2 (fun y ↦ (e.slice y).val) (x, 0))
    (hD_eq : ∀ᶠ u in 𝓝 (0 : ℝ), D u = geodesicFlow g (σ u - t) (e.slice (c u)))
    (hD'_stab : StableBranch (geodesicFlow g) a.point
      (fun u ↦ geodesicFlow g (σ u - t) (e.slice ((c u).1, 0))))
    (hΦ_diff : MDifferentiableAt (IB).tangent 𝓘(ℝ) Φ q.val)
    (hΦ_stab : ∀ b, BranchCurve (IB).tangent (fun w : UnitSphere g ↦ w.val) (geodesicFlow g)
      a.point q b → HasDerivAt (Φ ∘ (fun w : UnitSphere g ↦ w.val) ∘ b) 0 0)
    (hv₀_ne : v₀ ≠ 0) (hD_probe : HasDerivAt (Φ ∘ (fun w : UnitSphere g ↦ w.val) ∘ D) v₀ 0) :
    (deriv c 0).2 ≠ 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  intro hzero
  let D' : ℝ → UnitSphere g := fun u ↦ geodesicFlow g (σ u - t) (e.slice ((c u).1, 0))
  have hD'0 : D' 0 = q := by
    have h0 := hD_eq.self_of_nhds; rw [hD0, hc0] at h0; simpa [D', hc0] using h0.symm
  have hD'_cont : ContinuousAt D' 0 := by
    have h1 : ContinuousAt (fun u ↦ ((c u).1, (0 : ℝ))) 0 :=
      hc_sm.continuousAt.fst.prodMk continuousAt_const
    have h2 : ContinuousAt (fun u ↦ e.slice ((c u).1, 0)) 0 :=
      ContinuousAt.comp (g := e.slice) (f := fun u ↦ ((c u).1, (0 : ℝ)))
        (by rw [hc0]; exact hsl_cont) h1
    exact ((geodesicFlow g).cont'.continuousAt).comp
      ((hσ_sm.continuousAt.sub continuousAt_const).prodMk h2)
  let Ψ : ℝ × Plane → TM := fun p ↦ UnitTangent.sprayFlow IB M p.1 (e.slice p.2).val
  let γ₁ : ℝ → ℝ × Plane := fun u ↦ (σ u - t, c u)
  let γ₂ : ℝ → ℝ × Plane := fun u ↦ (σ u - t, ((c u).1, 0))
  have hγ0 : γ₁ 0 = γ₂ 0 := by simp [γ₁, γ₂, hc0]
  have hΨ_mdiff : MDifferentiableAt (𝓘(ℝ).prod 𝓘(ℝ, Plane)) (IB).tangent Ψ (γ₁ 0) :=
    (contMDiffAt_flow_slice g a.point e (hc0.symm ▸ hsl_sm)).mdifferentiableAt (by norm_num)
  have hγ₁_d : HasDerivAt γ₁ (deriv σ 0, deriv c 0) 0 :=
    hasDerivAt_prodMk ((hσ_sm.differentiableAt (by norm_num)).hasDerivAt.sub_const t)
      (hc_sm.differentiableAt (by norm_num)).hasDerivAt
  have hγ₂_d : HasDerivAt γ₂ (deriv σ 0, deriv c 0) 0 := by
    have hcd : HasDerivAt (fun u ↦ ((c u).1, (0 : ℝ))) ((deriv c 0).1, 0) 0 :=
      hasDerivAt_prodMk ((hc_sm.differentiableAt (by norm_num)).hasDerivAt.fst)
        (hasDerivAt_const (0 : ℝ) (0 : ℝ))
    rw [show ((deriv c 0).1, (0 : ℝ)) = deriv c 0 from Prod.ext rfl hzero.symm] at hcd
    exact hasDerivAt_prodMk ((hσ_sm.differentiableAt (by norm_num)).hasDerivAt.sub_const t) hcd
  have hD'_mdiff : MDifferentiableAt 𝓘(ℝ) (IB).tangent (fun u ↦ (D' u).val) 0 :=
    (hγ0 ▸ hΨ_mdiff).comp 0
      ((hγ₂_d.differentiableAt.fst.mdifferentiableAt).prodMk
        hγ₂_d.differentiableAt.snd.mdifferentiableAt)
  have hΨ0 : Ψ (γ₁ 0) = q.val := by
    have h0 := hD_eq.self_of_nhds; rw [hD0] at h0; exact congrArg Subtype.val h0.symm
  have hprobe := hasDerivAt_probe_of_jet_eq hγ0 hγ₁_d.differentiableAt hγ₂_d.differentiableAt
    (hγ₁_d.deriv.trans hγ₂_d.deriv.symm) hΨ_mdiff (hΨ0 ▸ hΦ_diff)
    (hD_eq.mono fun u hu ↦ congrArg Subtype.val hu) EventuallyEq.rfl hD_probe
  exact hv₀_ne (hprobe.unique (hΦ_stab D' ⟨hD'0, hD'_cont, hD'_mdiff, hD'_stab⟩))

omit [Fact (finrank ℝ B = 2)] in
/-- Step 5b: for any `ε > 0`, project the `C^2` unstable arc `D` at a late forward visit to obtain
a nonzero crossing `(x, 0)` with `|x| < ε` and a `C^1` transverse unstable arc `c`. -/
private theorem exists_transverse_crossing_lt (g : SmoothMetric B M) (a : MarkedOrbit g)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane)
    {r_he δ q_contr : ℝ} (hr_he : 0 < r_he) (hδ : 0 < δ)
    (hq_pos : 0 < q_contr) (hq_lt : q_contr < 1)
    (haxis : ∀ᶠ x in 𝓝 (0 : Plane), x ∈ trappedStable (e.poincare a.period) r_he ↔ x.2 = 0)
    (hiter : ∀ (k : ℕ) (s : ℝ), |s| ≤ δ →
      ((e.poincare a.period)^[k] (s, 0)).2 = 0 ∧
      |((e.poincare a.period)^[k] (s, 0)).1| ≤ q_contr ^ k * |s|)
    (htrap : ∀ r ∈ Ioc 0 δ, ∀ s : ℝ, |s| ≤ r → (s, 0) ∈ trappedStable (e.poincare a.period) r)
    (hbounds : ∀ y : Plane, ‖y‖ ≤ δ →
      e.slice (e.poincare a.period y) =
        geodesicFlow g (e.returnTime a.period y) (e.slice y) ∧
      a.period / 2 < e.returnTime a.period y ∧ e.returnTime a.period y < 2 * a.period)
    (happr : ∀ y ∈ trappedStable (e.poincare a.period) δ,
      Approaches (geodesicFlow g) a.point (e.slice y) atTop)
    (hSlice : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ∞ (fun x ↦ (e.slice x).val) 0)
    {Ep : TM → Plane} {Ec : TM → ℝ}
    (hEp_sm : ContMDiffAt (IB).tangent 𝓘(ℝ, Plane) ∞ Ep a.point.val)
    (hEc_sm : ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Ec a.point.val)
    (hEp_eq : e.project =ᶠ[𝓝 a.point] fun w ↦ Ep w.val)
    (hEc_eq : e.clock =ᶠ[𝓝 a.point] fun w ↦ Ec w.val)
    {q : UnitSphere g} (hq_orb : q ∉ (geodesicFlow g).orbit a.point)
    (hq_top : Approaches (geodesicFlow g) a.point q atTop)
    {Φ : TM → ℝ} (hΦ_diff : MDifferentiableAt (IB).tangent 𝓘(ℝ) Φ q.val)
    (hΦ_stab : ∀ c, BranchCurve (IB).tangent (fun w : UnitSphere g ↦ w.val) (geodesicFlow g)
      a.point q c → HasDerivAt (Φ ∘ (fun w : UnitSphere g ↦ w.val) ∘ c) 0 0)
    {D : ℝ → UnitSphere g} (hD0 : D 0 = q)
    (hD_sm : ContMDiffAt 𝓘(ℝ) (IB).tangent 2 (fun u ↦ (D u).val) 0)
    {v₀ : ℝ} (hv₀_ne : v₀ ≠ 0) (hD_probe : HasDerivAt (Φ ∘ (fun w : UnitSphere g ↦ w.val) ∘ D) v₀ 0)
    (hD_bot : ∀ᶠ u in 𝓝 (0 : ℝ), Approaches (geodesicFlow g) a.point (D u) atBot)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ x : ℝ, x ≠ 0 ∧ |x| < ε ∧
      ∃ c : ℝ → Plane, ContDiffAt ℝ 1 c 0 ∧ c 0 = (x, 0) ∧ (deriv c 0).2 ≠ 0 ∧
        ∀ᶠ u in 𝓝 (0 : ℝ), Approaches (geodesicFlow g) a.point (e.slice (c u)) atBot := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨V₀, hV₀_open, haV₀, hV₀_sub⟩ :=
    smooth_box_nhds g a.point e hSlice hEp_sm hEc_sm hEp_eq hEc_eq (lt_min hδ hε)
  have hpr0 : Tendsto e.project (𝓝 a.point) (𝓝 0) := by
    simpa [e.project_center] using e.continuousAt_project.tendsto
  obtain ⟨V, hV_sub, hV_open, haV⟩ :=
    _root_.mem_nhds_iff.mp (inter_mem (hV₀_open.mem_nhds haV₀) (hpr0.eventually haxis))
  have hIoc_rv : ∀ᶠ r in 𝓝[>] (0 : ℝ), r ∈ Ioc 0 r_he := Ioc_mem_nhdsGT hr_he
  obtain ⟨r_v, ⟨_, hr_v_le⟩, hvis⟩ :=
    (hIoc_rv.and (exists_late_trapped_visit a e hq_top hq_orb)).exists
  obtain ⟨t, _, ht_V, _, _, ht_tr, ht_ne⟩ := hvis 0 V (hV_open.mem_nhds haV)
  obtain ⟨hsl_t, hnorm_t, hsl_cont_t, hEp_sm_t, hEc_sm_t, hEp_t, _, _, _⟩ :=
    hV₀_sub _ (hV_sub ht_V).1
  have hsnd_zero : (e.project (geodesicFlow g t q)).2 = 0 :=
    (hV_sub ht_V).2.mp ⟨fun n ↦ (ht_tr.1 n).trans hr_v_le, ht_tr.2⟩
  let x : ℝ := (e.project (geodesicFlow g t q)).1
  have hx_eq : e.project (geodesicFlow g t q) = (x, 0) := Prod.ext rfl hsnd_zero
  have hx_lt_min : |x| < min δ ε :=
    (le_max_left _ _ : |x| ≤ ‖e.project (geodesicFlow g t q)‖).trans_lt hnorm_t
  let c : ℝ → Plane := fun u ↦ Ep (UnitTangent.sprayFlow IB M t (D u).val)
  let σ : ℝ → ℝ := fun u ↦ Ec (UnitTangent.sprayFlow IB M t (D u).val)
  have hsp_sm : ContMDiffAt 𝓘(ℝ) (IB).tangent 2
      (fun u ↦ UnitTangent.sprayFlow IB M t (D u).val) 0 :=
    ((UnitTangent.smooth_sprayFlow (I := IB) (M := M)).contMDiffAt.of_le (by simp)).comp _
      (contMDiffAt_const.prodMk hD_sm)
  have hsp0 : UnitTangent.sprayFlow IB M t (D 0).val = (geodesicFlow g t q).val := by rw [hD0]; rfl
  have hc_sm : ContDiffAt ℝ 2 c 0 := ((hsp0.symm ▸ hEp_sm_t).comp 0 hsp_sm).contDiffAt
  have hσ_sm : ContDiffAt ℝ 2 σ 0 := ((hsp0.symm ▸ hEc_sm_t).comp 0 hsp_sm).contDiffAt
  have hc0 : c 0 = (x, 0) := by
    change Ep (geodesicFlow g t (D 0)).val = (x, 0); rw [hD0, ← hEp_t, hx_eq]
  have hD_cont : ContinuousAt D 0 :=
    ((Topology.IsInducing.induced (Subtype.val : UnitSphere g → TM)).continuousAt_iff (f := D)).mpr
      hD_sm.continuousAt
  have hflowD_ev : ∀ᶠ u in 𝓝 (0 : ℝ), geodesicFlow g t (D u) ∈ V := by
    have hc : ContinuousAt (fun u ↦ geodesicFlow g t (D u)) 0 :=
      ((geodesicFlow g).cont'.comp (continuous_const.prodMk continuous_id)).continuousAt.comp
        hD_cont
    exact hc.preimage_mem_nhds (hV_open.mem_nhds (hD0.symm ▸ ht_V))
  have hD_eq : ∀ᶠ u in 𝓝 (0 : ℝ), D u = geodesicFlow g (σ u - t) (e.slice (c u)) := by
    filter_upwards [hflowD_ev] with u hu
    obtain ⟨_, _, _, _, _, hEp_u, hEc_u, hfs_u, _⟩ := hV₀_sub _ (hV_sub hu).1
    have hc_u : c u = e.project (geodesicFlow g t (D u)) := by
      change Ep (geodesicFlow g t (D u)).val = _; exact hEp_u.symm
    have hσ_u : σ u = e.clock (geodesicFlow g t (D u)) := by
      change Ec (geodesicFlow g t (D u)).val = _; exact hEc_u.symm
    rw [hc_u, hσ_u, sub_eq_add_neg, add_comm, (geodesicFlow g).map_add, hfs_u,
      ← (geodesicFlow g).map_add, neg_add_cancel, Flow.map_zero_apply]
  have hD'_stab := stableBranch_of_axis_curve g a e hδ hq_pos hq_lt hiter htrap hbounds happr
    (τ := fun u ↦ σ u - t) (hσ_sm.continuousAt.sub continuousAt_const) hc_sm.continuousAt.fst
    (by rw [hc0]; exact hx_lt_min.trans_le (min_le_left _ _))
  have htrans := transverse_deriv_ne_zero g a e hD0 hc0 hc_sm hσ_sm
    (hx_eq ▸ hsl_cont_t) (hx_eq ▸ hsl_t) hD_eq hD'_stab hΦ_diff hΦ_stab hv₀_ne hD_probe
  refine ⟨x, fun h0 ↦ ht_ne (Prod.ext h0 hsnd_zero), hx_lt_min.trans_le (min_le_right _ _),
    c, hc_sm.of_le (by norm_num), hc0, htrans, ?_⟩
  filter_upwards [hD_eq, hD_bot] with u hu hbot
  have h1 : e.slice (c u) = geodesicFlow g (-(σ u - t)) (D u) := by
    have h := congrArg (geodesicFlow g (-(σ u - t))) hu
    simpa only [← (geodesicFlow g).map_add, neg_add_cancel, Flow.map_zero_apply] using h.symm
  rw [h1]
  exact approaches_atBot_shift hbot

end CrossingsHelpers

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ,B) ω M] (g : SmoothMetric B M)
open GrassmannianEquidistribution (FlowCoordinates Approaches trappedStable)
local notation "Plane" => ℝ × ℝ

/-- GE-S3-transverse. Punctured sequence with transverse unstable arcs. -/
public theorem crossings
    (ha : g.IsAnalytic) (a : MarkedOrbit g) (hh : g.HyperbolicReturn a.point a.period)
    (ht : g.HasTransverseHomoclinic a.point) (e : FlowCoordinates (geodesicFlow g) a.point Plane)
    (he : g.ReturnChart a.period e ∧ AnalyticAt ℝ (e.poincare a.period) 0 ∧
      ContMDiffAt 𝓘(ℝ,Plane) (𝓘(ℝ,B)).tangent ω (fun x ↦ (e.slice x).val) 0 ∧
      ∃ r : ℝ, 0 < r ∧ ∀ᶠ x in 𝓝 (0:Plane), x ∈ trappedStable (e.poincare a.period) r ↔ x.2 = 0) :
    ∃ x : ℕ → ℝ, Function.Injective x ∧ Tendsto x atTop (𝓝 0) ∧ ∀ n : ℕ, x n ≠ 0 ∧
      ∃ c : ℝ → Plane, ContDiffAt ℝ 1 c 0 ∧ c 0 = (x n,0) ∧ (deriv c 0).2 ≠ 0 ∧
        ∀ᶠ t in 𝓝 (0:ℝ), Approaches (geodesicFlow g) a.point (e.slice (c t)) atBot := by
  have _ := ha
  have _ := ‹SecondCountableTopology M›
  let _ := ‹MeasurableSpace M›
  have _ := ‹BorelSpace M›
  have _ := ‹ConnectedSpace M›
  obtain ⟨hrc, hPan, hSliceAn, r_he, hr_he, haxis⟩ := he
  have hSlice : ContMDiffAt 𝓘(ℝ, Plane) (𝓘(ℝ, B)).tangent ∞ (fun x ↦ (e.slice x).val) 0 :=
    hSliceAn.of_le (by simp)
  obtain ⟨Ep, Ec, hEp_sm, hEc_sm, hEp_eq, hEc_eq⟩ :=
    smooth_ambient_extensions g a.point e hrc.1 hSlice
  obtain ⟨δ₀, q_contr, hδ₀, hq_pos, hq_lt, hiter₀, htrap₀⟩ :=
    stable_axis_contraction g a hh e hrc hPan hr_he haxis
  have hIoc_δ : ∀ᶠ r in 𝓝[>] (0 : ℝ), r ∈ Ioc 0 δ₀ := Ioc_mem_nhdsGT hδ₀
  obtain ⟨δ, ⟨hδ_pos, hδ_le⟩, hbounds, happr⟩ :=
    (hIoc_δ.and
      (((eventually_closedBall_subset (bounds_near a e)).filter_mono nhdsWithin_le_nhds).and
        ((approaches_of_trapped a e).filter_mono nhdsWithin_le_nhds))).exists
  have hiter : ∀ (k : ℕ) (s : ℝ), |s| ≤ δ →
      ((e.poincare a.period)^[k] (s, 0)).2 = 0 ∧
      |((e.poincare a.period)^[k] (s, 0)).1| ≤ q_contr ^ k * |s| :=
    fun k s hs ↦ hiter₀ k s (hs.trans hδ_le)
  have htrap : ∀ r ∈ Ioc 0 δ, ∀ s : ℝ, |s| ≤ r → (s, 0) ∈ trappedStable (e.poincare a.period) r :=
    fun r hr ↦ htrap₀ r ⟨hr.1, hr.2.trans hδ_le⟩
  have hbounds' : ∀ y : Plane, ‖y‖ ≤ δ →
      e.slice (e.poincare a.period y) =
        geodesicFlow g (e.returnTime a.period y) (e.slice y) ∧
      a.period / 2 < e.returnTime a.period y ∧ e.returnTime a.period y < 2 * a.period :=
    fun y hy ↦ hbounds (mem_closedBall_zero_iff.mpr hy)
  obtain ⟨q, hq_orb, hq_top, hq_bot, Φ, hΦ_diff, hΦ_stab, d, hd, v₀, hv₀_ne, hv₀⟩ := ht
  obtain ⟨D, hD0, hD_sm, hD_probe, hD_bot⟩ :=
    smooth_unstable_arc g a hh e hrc hPan hSlice hEp_sm hEc_sm hEp_eq hEc_eq
      hq_bot hΦ_diff hd hv₀
  have hstep : ∀ ε : ℝ, 0 < ε → ∃ x : ℝ, x ≠ 0 ∧ |x| < ε ∧
      ∃ c : ℝ → Plane, ContDiffAt ℝ 1 c 0 ∧ c 0 = (x, 0) ∧ (deriv c 0).2 ≠ 0 ∧
        ∀ᶠ t in 𝓝 (0 : ℝ), Approaches (geodesicFlow g) a.point (e.slice (c t)) atBot :=
    fun _ hε ↦ exists_transverse_crossing_lt g a e hr_he hδ_pos hq_pos hq_lt haxis hiter htrap
      hbounds' happr hSlice hEp_sm hEc_sm hEp_eq hEc_eq hq_orb hq_top hΦ_diff hΦ_stab
      hD0 hD_sm hv₀_ne hD_probe hD_bot hε
  let P_arc (x : ℝ) : Prop :=
    x ≠ 0 ∧ ∃ c : ℝ → Plane, ContDiffAt ℝ 1 c 0 ∧ c 0 = (x, 0) ∧ (deriv c 0).2 ≠ 0 ∧
      ∀ᶠ t in 𝓝 (0 : ℝ), Approaches (geodesicFlow g) a.point (e.slice (c t)) atBot
  let seq : ℕ → {x : ℝ // P_arc x} := fun n ↦
    Nat.rec
      (⟨(hstep 1 zero_lt_one).choose,
        ⟨(hstep 1 zero_lt_one).choose_spec.1, (hstep 1 zero_lt_one).choose_spec.2.2⟩⟩)
      (fun k prev ↦
        let ε : ℝ := min (1 / ((k : ℝ) + 2)) (|prev.1| / 2)
        have hε : 0 < ε := lt_min (by positivity) (half_pos (abs_pos.mpr prev.2.1))
        ⟨(hstep ε hε).choose, ⟨(hstep ε hε).choose_spec.1, (hstep ε hε).choose_spec.2.2⟩⟩) n
  have hbd : ∀ n : ℕ, |(seq n).1| < 1 / ((n : ℝ) + 1) := by
    intro n; cases n with
    | zero => simpa [seq] using (hstep 1 zero_lt_one).choose_spec.2.1
    | succ k =>
      let ε : ℝ := min (1 / ((k : ℝ) + 2)) (|(seq k).1| / 2)
      have hε : 0 < ε := lt_min (by positivity) (half_pos (abs_pos.mpr (seq k).2.1))
      have hlt : |(seq (k + 1)).1| < ε := (hstep ε hε).choose_spec.2.1
      have hcast : ((k + 1 : ℕ) : ℝ) + 1 = (k : ℝ) + 2 := by push_cast; ring
      rw [hcast]
      exact lt_of_lt_of_le hlt (min_le_left _ _)
  have hdec : ∀ k : ℕ, |(seq (k + 1)).1| < |(seq k).1| := by
    intro k
    let ε : ℝ := min (1 / ((k : ℝ) + 2)) (|(seq k).1| / 2)
    have hε : 0 < ε := lt_min (by positivity) (half_pos (abs_pos.mpr (seq k).2.1))
    have hlt : |(seq (k + 1)).1| < ε := (hstep ε hε).choose_spec.2.1
    exact lt_trans hlt (lt_of_le_of_lt (min_le_right _ _) (half_lt_self (abs_pos.mpr (seq k).2.1)))
  refine ⟨fun n ↦ (seq n).1, ?_, ?_, fun n ↦ (seq n).2⟩
  · have hanti : StrictAnti (fun n ↦ |(seq n).1|) := strictAnti_nat_of_succ_lt hdec
    intro m n hmn
    exact hanti.injective (congrArg abs hmn)
  · rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
    refine ⟨N, fun n hn ↦ ?_⟩
    rw [Real.dist_eq, sub_zero]
    have h1 : 1 / ((n : ℝ) + 1) < ε := by
      rw [div_lt_iff₀ (by positivity)]
      have h2 : 1 / ε < (n : ℝ) + 1 := hN.trans_le (by exact_mod_cast (hn.trans (Nat.le_succ n)))
      have := (div_lt_iff₀ hε).mp h2
      linarith
    exact (hbd n).trans h1

end GrassmannianYangyang.Provider
