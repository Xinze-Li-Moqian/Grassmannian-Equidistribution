module

public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Paper.ClosedCurveCurrent
public import GrassmannianYangyang.Frozen.Paper.ConformalFamily
public import GrassmannianYangyang.Frozen.Paper.CurrentLength
public import GrassmannianYangyang.Frozen.Paper.Represents
public import Mathlib.Analysis.Calculus.Deriv.Basic
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
public import TauCeti.AlgebraicTopology.UniversalCover.Action
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Frozen.Paper.OrbitContinuation
import GrassmannianYangyang.Frozen.Paper.Crofton
import GrassmannianYangyang.Frozen.Paper.ClassMinimizer
import GrassmannianYangyang.Library.Measures.RadialFlow
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import TauCeti.Geometry.Manifold.Riemannian.ArcLength
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Length
import TauCeti.Geometry.Manifold.MFDeriv.Curve.Lift

/-!
# Conformal first variation of marked length (`GE-S5-variation`)

Proves `GrassmannianYangyang.Provider.conformalLengthVariation` from frozen
`GE-S5-continue` (`orbitContinuation`), `GE-S4-crofton` (`crofton`), and
`GE-S5-exist` (`classMinimizer`) via the two-sided conformal envelope squeeze.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Module Set TauCeti TauCeti.Manifold
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

universe u v

private lemma contMDiffMap_sum_apply_var
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    {ι : Type*} (s : Finset ι) (u : ι → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (x : M) :
    (∑ i ∈ s, u i) x = ∑ i ∈ s, u i x := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | insert a s ha ih => simp [Finset.sum_insert ha, ih]

private lemma conformalFamily_update_eq
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) {m : ℕ} [NeZero m]
    (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (t : Fin m → ℝ) (i : Fin m) (s : ℝ) :
    conformalFamily g f (Function.update t i (t i + s)) =
      (conformalFamily g f t).conformal (s • f i) := by
  rw [conformalFamily, conformalFamily, g.conformal_add]
  congr 1
  ext x
  rw [ContMDiffMap.coe_add, Pi.add_apply, contMDiffMap_sum_apply_var, contMDiffMap_sum_apply_var]
  simp only [ContMDiffMap.coe_smul, Pi.smul_apply, smul_eq_mul]
  have h1 : (∑ j : Fin m, Function.update t i (t i + s) j * f j x) =
      ∑ j : Fin m, (t j * f j x + if j = i then s * f i x else 0) := by
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    by_cases hj : j = i
    · subst hj; simp [add_mul]
    · simp [hj]
  rw [h1, Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ i]
  simp

private lemma conformal_neg_cancel
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (h : SmoothMetric B M) (u : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) :
    (h.conformal u).conformal (-u) = h := by
  rw [h.conformal_add, add_neg_cancel, h.conformal_zero]

private lemma markedOrbit_period_of_eq
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    {k₁ k₂ : SmoothMetric B M} (e : k₁ = k₂) (γ₁ : MarkedOrbit k₁) (γ₂ : MarkedOrbit k₂)
    (h : (e ▸ γ₁ : MarkedOrbit k₂) = γ₂) : γ₁.period = γ₂.period := by
  subst e; exact congrArg Flow.PeriodicTrajectory.period h

private lemma markedOrbit_traversal_of_eq
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    {k₁ k₂ : SmoothMetric B M} (e : k₁ = k₂) (γ₁ : MarkedOrbit k₁) (γ₂ : MarkedOrbit k₂)
    (h : (e ▸ γ₁ : MarkedOrbit k₂) = γ₂) (u : ℝ) : k₁.traversal γ₁ u = k₂.traversal γ₂ u := by
  subst e; exact congrArg (fun x ↦ k₁.traversal x u) h

private lemma radial_symm_cancel_var
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (k r : SmoothMetric B M) (z : UnitSphere k) :
    r.radial k (radial k r z) = z :=
  k.radialMap_inverse r z

private lemma traversal_contMDiff_var
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (h : SmoothMetric B M) (γ : MarkedOrbit h) :
    ContMDiff 𝓘(ℝ) 𝓘(ℝ, B) 1 (h.traversal γ) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨h.toRiemannianMetric⟩
  exact ((contMDiffOn_univ.mp
    (GrassmannianEquidistribution.UnitTangent.geodesic γ.point).isGeodesicCurveOn.contMDiffOn).comp
    (contDiff_id.mul contDiff_const).contMDiff).of_le (by norm_num)

private lemma conformal_traversal_length_eq
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    (h : SmoothMetric B M) (u : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (γ : MarkedOrbit h) :
    (h.conformal u).loopLength (h.traversal γ) =
      ENNReal.ofReal (γ.period * ∫ s in (0 : ℝ)..1, Real.exp (u (h.traversal γ s))) := by
  have hc : ContMDiff 𝓘(ℝ) 𝓘(ℝ, B) 1 (h.traversal γ) := traversal_contMDiff_var h γ
  have hspeed : ∀ s : ℝ,
      h.inner (h.traversal γ s) (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s)
        (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s) = γ.period ^ 2 := by
    intro s
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨h.toRiemannianMetric⟩
    let v := γ.period • γ.point.val.snd
    have ht : h.traversal γ = maximalGeodesic 𝓘(ℝ, B) M γ.point.val.proj v := by
      funext r
      rw [h.traversal_eq, mul_comm r]
      exact (h.geodesic_smul γ.point.val γ.period r).symm
    have hu := (isGeodesicallyCompleteAt_of_compactSpace (I := 𝓘(ℝ, B))
      γ.point.val.proj).geodesicInterval_eq_univ v
    change inner ℝ (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s)
      (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s) = _
    rw [real_inner_self_eq_norm_sq, ht, norm_curveVelocity_maximalGeodesic
      (p := γ.point.val.proj) (v := v) (hu.symm ▸ mem_univ _)]
    simp [v, norm_smul, γ.point.property, Real.norm_of_nonneg γ.period_pos.le]
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    ⟨(h.conformal u).toRiemannianMetric⟩
  have := (h.conformal u).continuous_metric
  change Manifold.pathELength 𝓘(ℝ, B) (h.traversal γ) 0 1 = _
  rw [hc.contMDiffOn.pathELength_eq_ofReal_integral_norm_curveVelocityWithin (subset_univ _),
    ← intervalIntegral.integral_const_mul]
  simp only [curveVelocityWithin_univ]
  congr 1
  refine intervalIntegral.integral_congr fun s _ ↦ ?_
  change Real.sqrt ((h.conformal u).inner (h.traversal γ s)
    (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s) (curveVelocity 𝓘(ℝ, B) (h.traversal γ) s)) = _
  rw [h.conformal_inner, hspeed, two_mul, Real.exp_add, ← sq,
    Real.sqrt_mul (by positivity), Real.sqrt_sq (Real.exp_pos _).le,
    Real.sqrt_sq γ.period_pos.le, mul_comm]

private lemma tendsto_intervalIntegral_at_zero {φ : ℝ → ℝ → ℝ}
    (hφ : ∀ u ∈ Icc (0 : ℝ) 1, ContinuousAt (Function.uncurry φ) (0, u))
    (hcs : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), Continuous (φ s)) :
    Tendsto (fun s : ℝ ↦ ∫ u in (0 : ℝ)..1, φ s u) (𝓝 0) (𝓝 (∫ u in (0 : ℝ)..1, φ 0 u)) := by
  classical
  rw [Metric.tendsto_nhds]
  intro ε hε
  have hcover : ∀ u ∈ Icc (0 : ℝ) 1, ∃ δ : ℝ, 0 < δ ∧
      ∀ s ∈ Metric.ball (0 : ℝ) δ, ∀ v ∈ Metric.ball u δ, |φ s v - φ 0 v| < ε / 2 := by
    intro u hu
    obtain ⟨δ, hδ, hball⟩ := Metric.continuousAt_iff.mp (hφ u hu) (ε / 4) (by positivity)
    refine ⟨δ, hδ, fun s hs v hv ↦ ?_⟩
    have h1 : |φ s v - φ 0 u| < ε / 4 := by
      have hd : dist ((s : ℝ), (v : ℝ)) ((0 : ℝ), (u : ℝ)) < δ := by
        rw [Prod.dist_eq]
        exact max_lt (by simpa [Metric.mem_ball] using hs) (by simpa [Metric.mem_ball] using hv)
      simpa [Real.dist_eq] using hball hd
    have h2 : |φ 0 v - φ 0 u| < ε / 4 := by
      have hd : dist ((0 : ℝ), (v : ℝ)) ((0 : ℝ), (u : ℝ)) < δ := by
        rw [Prod.dist_eq]
        exact max_lt (by simpa using hδ) (by simpa [Metric.mem_ball] using hv)
      simpa [Real.dist_eq] using hball hd
    have htri : |φ s v - φ 0 v| ≤ |φ s v - φ 0 u| + |φ 0 v - φ 0 u| := by
      calc |φ s v - φ 0 v| = |(φ s v - φ 0 u) - (φ 0 v - φ 0 u)| := by ring_nf
        _ ≤ |φ s v - φ 0 u| + |φ 0 v - φ 0 u| := abs_sub _ _
    linarith
  choose δ hδ_pos hδ_bd using hcover
  let rad : ℝ → ℝ := fun u ↦ if hu : u ∈ Icc (0 : ℝ) 1 then δ u hu else 1
  have hrad_eq : ∀ (u : ℝ) (hu : u ∈ Icc (0 : ℝ) 1), rad u = δ u hu := fun u hu ↦ by
    simp only [rad, hu, ↓reduceDIte]
  obtain ⟨S, hSK, hSfin, hScov⟩ := isCompact_Icc.elim_finite_subcover_image
    (fun (u : ℝ) (_ : u ∈ Icc (0 : ℝ) 1) ↦ Metric.isOpen_ball (x := u) (ε := rad u))
    (fun u hu ↦ mem_biUnion hu (by rw [hrad_eq u hu]; exact Metric.mem_ball_self (hδ_pos u hu)))
  let W : Set ℝ := ⋂ u ∈ S, Metric.ball (0 : ℝ) (rad u)
  have hWo : IsOpen W := hSfin.isOpen_biInter fun _ _ ↦ Metric.isOpen_ball
  have h0W : (0 : ℝ) ∈ W := mem_iInter₂.mpr fun u hu ↦ by
    rw [hrad_eq u (hSK hu)]; exact Metric.mem_ball_self (hδ_pos u (hSK hu))
  have hint0 : IntervalIntegrable (φ 0) volume 0 1 := hcs.self_of_nhds.intervalIntegrable 0 1
  filter_upwards [hWo.mem_nhds h0W, hcs] with s hsW hsc
  have hs_int : IntervalIntegrable (φ s) volume 0 1 := hsc.intervalIntegrable 0 1
  have hpt : ∀ u ∈ Icc (0 : ℝ) 1, |φ s u - φ 0 u| < ε / 2 := by
    intro u hu
    obtain ⟨w, hwS, huw⟩ := mem_iUnion₂.mp (hScov hu)
    have hsw : s ∈ Metric.ball (0 : ℝ) (δ w (hSK hwS)) := by
      rw [← hrad_eq w (hSK hwS)]; exact mem_iInter₂.mp hsW w hwS
    have huw' : u ∈ Metric.ball w (δ w (hSK hwS)) := by rwa [← hrad_eq w (hSK hwS)]
    exact hδ_bd w (hSK hwS) s hsw u huw'
  rw [Real.dist_eq, ← intervalIntegral.integral_sub hs_int hint0]
  have h1 : |∫ u in (0 : ℝ)..1, (φ s u - φ 0 u)| ≤ ∫ u in (0 : ℝ)..1, |φ s u - φ 0 u| :=
    intervalIntegral.abs_integral_le_integral_abs zero_le_one
  have h2 : ∫ u in (0 : ℝ)..1, |φ s u - φ 0 u| ≤ ∫ _ in (0 : ℝ)..1, (ε / 2) :=
    intervalIntegral.integral_mono_on zero_le_one (hs_int.sub hint0).abs intervalIntegrable_const
      fun u hu ↦ (hpt u hu).le
  have h3 : (∫ _ in (0 : ℝ)..1, (ε / 2)) = ε / 2 := by simp
  linarith

private lemma tendsto_exp_quotient_sub {ψ : ℝ → ℝ → ℝ} {C : ℝ} (hC : 0 ≤ C)
    (hcs : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), Continuous (ψ s))
    (hbdd : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), ∀ u ∈ Icc (0 : ℝ) 1, |ψ s u| ≤ C) :
    Tendsto (fun s : ℝ ↦ ((∫ u in (0 : ℝ)..1, Real.exp (s * ψ s u)) - 1) / s -
        ∫ u in (0 : ℝ)..1, ψ s u) (𝓝[≠] 0) (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  let δ : ℝ := min (1 / (C + 1)) (ε / (C ^ 2 + 1))
  have hδ : 0 < δ := lt_min (by positivity) (by positivity)
  have hmem : Metric.ball (0 : ℝ) δ ∈ 𝓝 (0 : ℝ) := Metric.ball_mem_nhds 0 hδ
  filter_upwards [nhdsWithin_le_nhds (Filter.inter_mem hmem (hcs.and hbdd)),
    self_mem_nhdsWithin] with s ⟨hsδ, hsc, hs_bdd⟩ hs_ne
  have hs0 : s ≠ 0 := hs_ne
  have hs_abs : |s| < δ := by simpa [Real.dist_eq] using hsδ
  have hs_int : IntervalIntegrable (ψ s) volume 0 1 := hsc.intervalIntegrable 0 1
  have hsE : IntervalIntegrable (fun u ↦ Real.exp (s * ψ s u)) volume 0 1 :=
    (Real.continuous_exp.comp (continuous_const.mul hsc)).intervalIntegrable 0 1
  have hsC : ∀ u ∈ Icc (0 : ℝ) 1, |s * ψ s u| ≤ 1 := fun u hu ↦ by
    rw [abs_mul]
    have h1 : |s| * (C + 1) < 1 := (lt_div_iff₀ (by positivity : (0 : ℝ) < C + 1)).mp
      (lt_of_lt_of_le hs_abs (min_le_left _ _))
    nlinarith [hs_bdd u hu, abs_nonneg s]
  have heq : ((∫ u in (0 : ℝ)..1, Real.exp (s * ψ s u)) - 1) / s - ∫ u in (0 : ℝ)..1, ψ s u =
      s⁻¹ * ∫ u in (0 : ℝ)..1, (Real.exp (s * ψ s u) - 1 - s * ψ s u) := by
    have h1 : (∫ u in (0 : ℝ)..1, (Real.exp (s * ψ s u) - 1 - s * ψ s u)) =
        (∫ u in (0 : ℝ)..1, Real.exp (s * ψ s u)) - 1 - s * ∫ u in (0 : ℝ)..1, ψ s u := by
      rw [intervalIntegral.integral_sub (hsE.sub intervalIntegrable_const) (hs_int.const_mul s),
        intervalIntegral.integral_sub hsE intervalIntegrable_const,
        intervalIntegral.integral_const_mul]
      simp
    rw [h1]; field_simp [hs0]
  rw [dist_zero_right, Real.norm_eq_abs, heq, abs_mul, abs_inv]
  have hint_rem : IntervalIntegrable (fun u ↦ |Real.exp (s * ψ s u) - 1 - s * ψ s u|) volume 0 1 :=
    ((hsE.sub intervalIntegrable_const).sub (hs_int.const_mul s)).abs
  have hbd := (intervalIntegral.abs_integral_le_integral_abs zero_le_one).trans
    (intervalIntegral.integral_mono_on zero_le_one hint_rem intervalIntegrable_const fun u hu ↦ by
      have h1 := Real.abs_exp_sub_one_sub_id_le (hsC u hu)
      have h2 : (s * ψ s u) ^ 2 ≤ C ^ 2 * s ^ 2 := by
        rw [mul_pow, mul_comm (s ^ 2)]
        have : (ψ s u) ^ 2 ≤ C ^ 2 := by
          rw [← sq_abs (ψ s u)]
          exact sq_le_sq' (by linarith [abs_nonneg (ψ s u), hs_bdd u hu]) (hs_bdd u hu)
        gcongr
      exact h1.trans h2)
  simp only [intervalIntegral.integral_const, sub_zero, smul_eq_mul, one_mul] at hbd
  have hprod : |s|⁻¹ * |∫ u in (0 : ℝ)..1, (Real.exp (s * ψ s u) - 1 - s * ψ s u)| ≤
      C ^ 2 * |s| := by
    calc _ ≤ |s|⁻¹ * (C ^ 2 * s ^ 2) :=
          mul_le_mul_of_nonneg_left hbd (inv_nonneg.mpr (abs_nonneg s))
      _ = C ^ 2 * |s| := by
          rw [← sq_abs s]; have habs : |s| ≠ 0 := abs_ne_zero.mpr hs0; field_simp [habs]
  have hlt : |s| * (C ^ 2 + 1) < ε := (lt_div_iff₀ (by positivity : (0 : ℝ) < C ^ 2 + 1)).mp
    (lt_of_lt_of_le hs_abs (min_le_right _ _))
  nlinarith [abs_nonneg s]

private lemma hasDerivAt_of_conformal_envelope {L : ℝ → ℝ} {φ : ℝ → ℝ → ℝ} {C : ℝ}
    (hC : 0 ≤ C) (hL_cont : ContinuousAt L 0)
    (hφ_cont : ∀ u ∈ Icc (0 : ℝ) 1, ContinuousAt (Function.uncurry φ) (0, u))
    (hφ_cs : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), Continuous (φ s))
    (hφ_bdd : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), ∀ u ∈ Icc (0 : ℝ) 1, |φ s u| ≤ C)
    (hup : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), L s ≤ L 0 * ∫ u in (0 : ℝ)..1, Real.exp (s * φ 0 u))
    (hlo : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), L 0 ≤ L s * ∫ u in (0 : ℝ)..1, Real.exp (-s * φ s u)) :
    HasDerivAt L (L 0 * ∫ u in (0 : ℝ)..1, φ 0 u) 0 := by
  let I0 : ℝ := ∫ u in (0 : ℝ)..1, φ 0 u
  have hφ_lim := tendsto_intervalIntegral_at_zero hφ_cont hφ_cs
  have hU : Tendsto (fun s : ℝ ↦ L 0 * ((∫ u in (0 : ℝ)..1, Real.exp (s * φ 0 u)) - 1) / s)
      (𝓝[≠] 0) (𝓝 (L 0 * I0)) := by
    have h0 := tendsto_exp_quotient_sub (ψ := fun _ u ↦ φ 0 u) hC
      (Eventually.of_forall fun _ ↦ hφ_cs.self_of_nhds)
      (Eventually.of_forall fun _ ↦ hφ_bdd.self_of_nhds)
    have hq : Tendsto (fun s : ℝ ↦ ((∫ u in (0 : ℝ)..1, Real.exp (s * φ 0 u)) - 1) / s)
        (𝓝[≠] 0) (𝓝 I0) := by
      have hadd := h0.add (tendsto_const_nhds (x := I0))
      rw [zero_add] at hadd
      exact hadd.congr fun s ↦ sub_add_cancel _ I0
    simpa only [mul_div_assoc] using hq.const_mul (L 0)
  have hD : Tendsto (fun s : ℝ ↦ L s * (1 - ∫ u in (0 : ℝ)..1, Real.exp (-s * φ s u)) / s)
      (𝓝[≠] 0) (𝓝 (L 0 * I0)) := by
    have h0 := tendsto_exp_quotient_sub (ψ := fun s u ↦ -(φ s u)) hC
      (hφ_cs.mono fun _ hc ↦ hc.neg)
      (hφ_bdd.mono fun _ hb u hu ↦ by simpa using hb u hu)
    have hneg : Tendsto (fun s : ℝ ↦ ((∫ u in (0 : ℝ)..1, Real.exp (-s * φ s u)) - 1) / s)
        (𝓝[≠] 0) (𝓝 (-I0)) := by
      have hsub := h0.add ((hφ_lim.neg).mono_left nhdsWithin_le_nhds)
      rw [zero_add] at hsub
      refine hsub.congr fun s ↦ ?_
      simp only [mul_neg, neg_mul, intervalIntegral.integral_neg, sub_add_cancel]
    have hq : Tendsto (fun s : ℝ ↦ (1 - ∫ u in (0 : ℝ)..1, Real.exp (-s * φ s u)) / s)
        (𝓝[≠] 0) (𝓝 I0) := by
      have hEq : (fun s : ℝ ↦ (1 - ∫ u in (0 : ℝ)..1, Real.exp (-s * φ s u)) / s) =
          fun s : ℝ ↦ -(((∫ u in (0 : ℝ)..1, Real.exp (-s * φ s u)) - 1) / s) := by
        funext s; ring
      rw [hEq]; simpa using hneg.neg
    simpa only [mul_div_assoc] using (hL_cont.tendsto.mono_left nhdsWithin_le_nhds).mul hq
  rw [hasDerivAt_iff_tendsto_slope_zero]
  have hslope_eq : (fun s : ℝ ↦ s⁻¹ • (L (0 + s) - L 0)) = fun s : ℝ ↦ (L s - L 0) / s := by
    funext s; simp [smul_eq_mul, div_eq_inv_mul]
  rw [hslope_eq, ← nhdsLT_sup_nhdsGT, tendsto_sup]
  refine ⟨?_, ?_⟩
  · refine tendsto_of_tendsto_of_tendsto_of_le_of_le'
      (hU.mono_left (nhdsWithin_mono 0 fun _ h ↦ ne_of_lt h))
      (hD.mono_left (nhdsWithin_mono 0 fun _ h ↦ ne_of_lt h)) ?_ ?_
    · filter_upwards [nhdsWithin_le_nhds hup, self_mem_nhdsWithin] with s hs hneg
      rw [div_eq_mul_inv, div_eq_mul_inv]
      exact mul_le_mul_of_nonpos_right (by linarith) (inv_nonpos.mpr (le_of_lt hneg))
    · filter_upwards [nhdsWithin_le_nhds hlo, self_mem_nhdsWithin] with s hs hneg
      rw [div_eq_mul_inv, div_eq_mul_inv]
      exact mul_le_mul_of_nonpos_right (by linarith) (inv_nonpos.mpr (le_of_lt hneg))
  · refine tendsto_of_tendsto_of_tendsto_of_le_of_le'
      (hD.mono_left (nhdsWithin_mono 0 fun _ h ↦ ne_of_gt h))
      (hU.mono_left (nhdsWithin_mono 0 fun _ h ↦ ne_of_gt h)) ?_ ?_
    · filter_upwards [nhdsWithin_le_nhds hlo, self_mem_nhdsWithin] with s hs hpos
      exact div_le_div_of_nonneg_right (by linarith) (le_of_lt hpos)
    · filter_upwards [nhdsWithin_le_nhds hup, self_mem_nhdsWithin] with s hs hpos
      exact div_le_div_of_nonneg_right (by linarith) (le_of_lt hpos)

private lemma continuousAt_phi_of_continuation
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (gt : SmoothMetric B M) (fi : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯)
    (gs : ℝ → SmoothMetric B M) (hgs_cont : Continuous gs) (hgs0 : gs 0 = gt)
    (U : Set (SmoothMetric B M)) (hUo : IsOpen U) (hgtU : gt ∈ U)
    (b : ∀ k : U, MarkedOrbit k.val)
    (hb_per : Continuous (fun k : U ↦ (b k).period))
    (hb_pt : Continuous (fun k : U ↦ radial k.val gt (b k).point))
    (γ : MarkedOrbit gt) (u : ℝ) :
    letI := Classical.decPred (fun s : ℝ ↦ gs s ∈ U)
    ContinuousAt (Function.uncurry fun s r ↦
      if hs : gs s ∈ U then fi ((gs s).traversal (b ⟨gs s, hs⟩) r) else fi (gt.traversal γ r))
      (0, u) := by
  classical
  have hflow := GrassmannianYangyang.Library.Measures.continuous_geodesic_from_reference gt ⊤ le_top
  let V0 : Set ℝ := gs ⁻¹' U
  have hV0o : IsOpen V0 := hUo.preimage hgs_cont
  have h0V0 : (0 : ℝ) ∈ V0 := by simpa [V0, hgs0] using hgtU
  let ψ : V0 × ℝ → M := fun p ↦ (gs p.1.val).traversal (b ⟨gs p.1.val, p.1.property⟩) p.2
  have hψ_cont : Continuous ψ := by
    have hsub : Continuous (fun s : V0 ↦ (⟨gs s.val, s.property⟩ : U)) :=
      Continuous.subtype_mk (hgs_cont.comp continuous_subtypeVal) _
    have hper' := hb_per.comp hsub
    have hpt' := hb_pt.comp hsub
    have hf :=
      (hgs_cont.comp (continuous_subtypeVal.comp continuous_fst)).prodMk
        ((continuous_snd.mul (hper'.comp continuous_fst)).prodMk (hpt'.comp continuous_fst))
    have hcomp := hflow.comp hf
    refine hcomp.congr fun p ↦ ?_
    dsimp only [ψ, Function.comp_apply, GrassmannianEquidistribution.SmoothMetric.traversal]
    congr 2
    exact radial_symm_cancel_var (gs p.1.val) gt (b ⟨gs p.1.val, p.1.property⟩).point
  have hsub_at : ContinuousAt (fun p : V0 × ℝ ↦ fi (ψ p)) (⟨0, h0V0⟩, u) :=
    (fi.property.continuous.comp hψ_cont).continuousAt
  rw [ContinuousAt, Metric.tendsto_nhds] at hsub_at ⊢
  intro ε hε
  have hmem : {p : V0 × ℝ | dist (fi (ψ p)) (fi (ψ (⟨0, h0V0⟩, u))) < ε} ∈ 𝓝 (⟨0, h0V0⟩, u) :=
    hsub_at ε hε
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hmem
  obtain ⟨A, hA, B', hB', hAB⟩ := hmem
  rw [nhds_subtype_eq_comap, Filter.mem_comap] at hA
  obtain ⟨A₀, hA₀, hA₀sub⟩ := hA
  rw [nhds_prod_eq]
  filter_upwards [Filter.prod_mem_prod (Filter.inter_mem (hV0o.mem_nhds h0V0) hA₀) hB']
    with q ⟨⟨hqV, hqA⟩, hqB⟩
  have hres := hAB (a := (⟨q.1, hqV⟩, q.2)) ⟨hA₀sub (a := ⟨q.1, hqV⟩) hqA, hqB⟩
  have hqU : gs q.1 ∈ U := hqV
  have h0U : gs 0 ∈ U := h0V0
  simpa [Function.uncurry, ψ, hqU, h0U] using hres

private lemma conformalLengthVariation_core
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (gt : SmoothMetric B M) (hgt : gt ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (fi : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (o : M) (δ : FundamentalGroup M o) (hδ : δ ≠ 1)
    (γ : MarkedOrbit gt) (hγ : Represents gt δ γ) (L : ℝ → ℝ)
    (hL_per : ∀ (U : Set (SmoothMetric B M))
      (_hUO : U ⊆ interior {k : SmoothMetric B M | NoConjugatePoints k})
      (b : ∀ k : U, MarkedOrbit k.val) (_hb_rep : ∀ k : U, Represents k.val δ (b k)),
      (∀ᶠ s : ℝ in 𝓝 (0 : ℝ), gt.conformal (s • fi) ∈ U) →
      (∀ᶠ s : ℝ in 𝓝 (0 : ℝ), ∃ hs : gt.conformal (s • fi) ∈ U,
        L s = (b ⟨gt.conformal (s • fi), hs⟩).period) ∧
      (∀ᶠ s : ℝ in 𝓝 (0 : ℝ), L s ≤ γ.period *
        ∫ u in (0 : ℝ)..1, Real.exp (s * fi (gt.traversal γ u))) ∧
      (∀ᶠ s : ℝ in 𝓝 (0 : ℝ), ∃ hs : gt.conformal (s • fi) ∈ U,
        L 0 ≤ (b ⟨gt.conformal (s • fi), hs⟩).period *
          ∫ u in (0 : ℝ)..1, Real.exp (-s *
            fi ((gt.conformal (s • fi)).traversal (b ⟨gt.conformal (s • fi), hs⟩) u)))) :
    HasDerivAt L
      (∫ u in (0 : ℝ)..γ.period, fi (baseProjection gt (geodesicFlow gt u γ.point))) 0 := by
  classical
  let gs : ℝ → SmoothMetric B M := fun s ↦ gt.conformal (s • fi)
  have hgs_cont : Continuous gs := gt.continuous_conformal_ray fi
  have hgs0 : gs 0 = gt := by simp [gs]
  obtain ⟨U, hUo, hgtU, hUO, b, hb_rep, hb_eq, _, hb_per, hb_pt, _⟩ :=
    GrassmannianYangyang.orbitContinuation gt hgt δ hδ γ hγ
  have hU_mem : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), gs s ∈ U :=
    hgs_cont.continuousAt (by rw [hgs0]; exact hUo.mem_nhds hgtU)
  obtain ⟨hL_eq, hup', hlo'⟩ := hL_per U hUO b hb_rep hU_mem
  have hL0 : L 0 = γ.period := by
    obtain ⟨h0U, h0eq⟩ := hL_eq.self_of_nhds
    exact h0eq.trans (markedOrbit_period_of_eq hgs0 (b ⟨gs 0, h0U⟩) γ (hb_eq ⟨gs 0, h0U⟩ hgs0))
  obtain ⟨Mfi, hMfi⟩ :=
    isCompact_univ.exists_bound_of_continuousOn fi.property.continuous.continuousOn
  let C : ℝ := max Mfi 0
  let φ : ℝ → ℝ → ℝ := fun s u ↦
    if hs : gs s ∈ U then fi ((gs s).traversal (b ⟨gs s, hs⟩) u) else fi (gt.traversal γ u)
  have hφ0 : ∀ u : ℝ, φ 0 u = fi (gt.traversal γ u) := fun u ↦ by
    have h0U : gs 0 ∈ U := by rwa [hgs0]
    simp only [φ, h0U, ↓reduceDIte]
    exact congrArg fi
      (markedOrbit_traversal_of_eq hgs0 (b ⟨gs 0, h0U⟩) γ (hb_eq ⟨gs 0, h0U⟩ hgs0) u)
  have hL_cont : ContinuousAt L 0 := by
    let V0 : Set ℝ := gs ⁻¹' U
    have h0V0 : (0 : ℝ) ∈ V0 := by simpa [V0, hgs0] using hgtU
    have hper_cont : Continuous (fun s : V0 ↦ (b ⟨gs s.val, s.property⟩).period) :=
      hb_per.comp (Continuous.subtype_mk (hgs_cont.comp continuous_subtypeVal) _)
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    have hsub := Metric.tendsto_nhds.mp (hper_cont.continuousAt (x := ⟨0, h0V0⟩)) ε hε
    change {s : V0 | _} ∈ 𝓝 (⟨0, h0V0⟩ : V0) at hsub
    rw [nhds_subtype_eq_comap, Filter.mem_comap] at hsub
    obtain ⟨A₀, hA₀, hA₀sub⟩ := hsub
    filter_upwards [hL_eq, hA₀] with s ⟨hsU, hs_eq⟩ hsA
    have h0eq : (b ⟨gs 0, h0V0⟩).period = L 0 :=
      (markedOrbit_period_of_eq hgs0 _ γ (hb_eq ⟨gs 0, h0V0⟩ hgs0)).trans hL0.symm
    simpa [hs_eq, h0eq] using hA₀sub (show (⟨s, hsU⟩ : V0).val ∈ A₀ from hsA)
  have hφ_cs : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), Continuous (φ s) := by
    filter_upwards [hU_mem] with s hsU
    have hc : Continuous (fun u ↦ fi ((gs s).traversal (b ⟨gs s, hsU⟩) u)) :=
      fi.property.continuous.comp (traversal_contMDiff_var (gs s) (b ⟨gs s, hsU⟩)).continuous
    have heq : φ s = fun u ↦ fi ((gs s).traversal (b ⟨gs s, hsU⟩) u) := by
      funext u; simp only [φ, hsU, ↓reduceDIte]
    rwa [heq]
  have hφ_bdd : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), ∀ u ∈ Icc (0 : ℝ) 1, |φ s u| ≤ C :=
    Eventually.of_forall fun s u _ ↦ by
      have hbd : ∀ x : M, |fi x| ≤ C := fun x ↦ by
        have h1 : |fi x| ≤ Mfi := hMfi x (mem_univ x)
        exact h1.trans (le_max_left _ _)
      dsimp only [φ]; split_ifs <;> exact hbd _
  have hD := hasDerivAt_of_conformal_envelope (le_max_right Mfi 0) hL_cont
    (fun u _ ↦
      continuousAt_phi_of_continuation gt fi gs hgs_cont hgs0 U hUo hgtU b hb_per hb_pt γ u)
    hφ_cs hφ_bdd
    (hup'.mono fun s hs ↦ by
      rw [hL0]
      refine hs.trans_eq ?_
      congr 1
      exact intervalIntegral.integral_congr fun u _ ↦
        congrArg (fun z ↦ Real.exp (s * z)) (hφ0 u).symm)
    (hlo'.and hL_eq |>.mono fun s ⟨⟨hsU, hs_lo⟩, ⟨_, hs_eq⟩⟩ ↦ by
      have hsU' : gs s ∈ U := hsU
      rw [hs_eq]
      refine hs_lo.trans_eq ?_
      congr 1
      exact intervalIntegral.integral_congr fun u _ ↦
        congrArg (fun z ↦ Real.exp (-s * z))
          (by change fi ((gs s).traversal (b ⟨gs s, hsU'⟩) u) = φ s u
              simp only [φ, hsU', ↓reduceDIte]))
  have hcov : L 0 * ∫ u in (0 : ℝ)..1, φ 0 u =
      ∫ τ in (0 : ℝ)..γ.period, fi (baseProjection gt (geodesicFlow gt τ γ.point)) := by
    simp_rw [hφ0, hL0, GrassmannianEquidistribution.SmoothMetric.traversal]
    have hc := intervalIntegral.integral_comp_mul_right (a := (0 : ℝ)) (b := (1 : ℝ))
      (fun τ ↦ fi (baseProjection gt (geodesicFlow gt τ γ.point))) γ.period_pos.ne'
    simp only [zero_mul, one_mul, smul_eq_mul] at hc
    rw [hc, mul_inv_cancel_left₀ γ.period_pos.ne']
  rwa [hcov] at hD

private lemma conformalLengthVariation_upper
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (gt : SmoothMetric B M) (fi : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (o : M) (δ : FundamentalGroup M o)
    (γ : MarkedOrbit gt) (hγ : Represents gt δ γ) (s : ℝ) (val : ℝ)
    (hmin : ∀ (ε : FundamentalGroup M o), (ε = δ ∨ ε = δ⁻¹) →
      ∀ (c : ℝ → M), IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1 ∧
        GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := o)) ε
          (fun r ↦ c r.val) →
      ENNReal.ofReal val ≤ (gt.conformal (s • fi)).loopLength c) :
    val ≤ γ.period * ∫ u in (0 : ℝ)..1, Real.exp (s * fi (gt.traversal γ u)) := by
  have hpc : IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 (gt.traversal γ) 0 1 :=
    IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one (traversal_contMDiff_var _ γ).contMDiffOn
  have hle : ENNReal.ofReal val ≤ (gt.conformal (s • fi)).loopLength (gt.traversal γ) := by
    rcases hγ with h1 | h2
    · exact hmin δ (Or.inl rfl) _ ⟨hpc, h1⟩
    · exact hmin δ⁻¹ (Or.inr rfl) _ ⟨hpc, h2⟩
  rw [conformal_traversal_length_eq] at hle
  have hnn : 0 ≤ γ.period * ∫ u in (0 : ℝ)..1, Real.exp ((s • fi) (gt.traversal γ u)) :=
    mul_nonneg γ.period_pos.le
      (intervalIntegral.integral_nonneg zero_le_one fun _ _ ↦ (Real.exp_pos _).le)
  simpa [ContMDiffMap.coe_smul] using (ENNReal.ofReal_le_ofReal_iff hnn).mp hle

private lemma conformalLengthVariation_lower
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (gt : SmoothMetric B M) (fi : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (o : M) (δ : FundamentalGroup M o)
    (s : ℝ) (γs : MarkedOrbit (gt.conformal (s • fi)))
    (hγs : Represents (gt.conformal (s • fi)) δ γs)
    (val : ℝ)
    (hmin : ∀ (ε : FundamentalGroup M o), (ε = δ ∨ ε = δ⁻¹) →
      ∀ (c : ℝ → M), IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1 ∧
        GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := o)) ε
          (fun r ↦ c r.val) →
      ENNReal.ofReal val ≤ (gt.conformal ((0 : ℝ) • fi)).loopLength c) :
    val ≤ γs.period *
      ∫ u in (0 : ℝ)..1, Real.exp (-s * fi ((gt.conformal (s • fi)).traversal γs u)) := by
  have hpc : IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 ((gt.conformal (s • fi)).traversal γs) 0 1 :=
    IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one (traversal_contMDiff_var _ γs).contMDiffOn
  have hle : ENNReal.ofReal val ≤
      (gt.conformal ((0 : ℝ) • fi)).loopLength ((gt.conformal (s • fi)).traversal γs) := by
    rcases hγs with h1 | h2
    · exact hmin δ (Or.inl rfl) _ ⟨hpc, h1⟩
    · exact hmin δ⁻¹ (Or.inr rfl) _ ⟨hpc, h2⟩
  have hinv : gt.conformal ((0 : ℝ) • fi) = (gt.conformal (s • fi)).conformal ((-s) • fi) := by
    rw [zero_smul, GrassmannianEquidistribution.SmoothMetric.conformal_zero, neg_smul,
      conformal_neg_cancel]
  have hlen : (gt.conformal ((0 : ℝ) • fi)).loopLength ((gt.conformal (s • fi)).traversal γs) =
      ((gt.conformal (s • fi)).conformal ((-s) • fi)).loopLength
        ((gt.conformal (s • fi)).traversal γs) :=
    congrArg (fun k : SmoothMetric B M ↦ k.loopLength _) hinv
  rw [hlen, conformal_traversal_length_eq] at hle
  have hnn : 0 ≤ γs.period *
      ∫ u in (0 : ℝ)..1, Real.exp (((-s) • fi) ((gt.conformal (s • fi)).traversal γs u)) :=
    mul_nonneg γs.period_pos.le
      (intervalIntegral.integral_nonneg zero_le_one fun _ _ ↦ (Real.exp_pos _).le)
  simpa [ContMDiffMap.coe_smul] using (ENNReal.ofReal_le_ofReal_iff hnn).mp hle

/-- Provider proof for `GE-S5-variation` (`GrassmannianYangyang.conformalLengthVariation`). -/
theorem conformalLengthVariation
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g hAux : SmoothMetric B M) (o : M)
    {m : ℕ} [NeZero m] (f : Fin m → C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) (t : Fin m → ℝ)
    (ht : conformalFamily g f t ∈ interior {k : SmoothMetric B M | NoConjugatePoints k})
    (i : Fin m) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(hAux.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let closedDisk : Set ℂ := Metric.closedBall 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let E : Type := {q : ℂ × ℂ // ∃ u w : ℂ, ‖u‖ = 1 ∧ ‖w‖ = 1 ∧ u ≠ w ∧ (u + w, u * w) = q}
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
          (deck δ ⟨z.val, Metric.sphere_subset_closedBall z.property⟩).val = (boundary δ z).val) →
        (∀ (δ : FundamentalGroup M o) (u w : circle) (q : E),
          q.val = (u.val + w.val, u.val * w.val) →
            (action δ q).val = ((boundary δ u).val + (boundary δ w).val,
              (boundary δ u).val * (boundary δ w).val)) →
        ∀ (D : {S : Set (E × E) // MeasurableSet S ∧ S ⊆ (currentIntersection action).1 ∧
          ∀ q : E × E, q ∈ (currentIntersection action).1 → ∃! z : E × E, z ∈ S ∧
            ∃ δ : FundamentalGroup M o, z = (action δ q.1, action δ q.2)})
          (δ : FundamentalGroup M o), δ ≠ 1 →
          ∀ (α : (geodesicCurrents action).1), (closedCurveCurrent g o boundary).1 δ α.val →
            ∀ (γ : MarkedOrbit (conformalFamily g f t)), Represents (conformalFamily g f t) δ γ →
              ∀ (L : ℝ → ℝ),
                (∀ᶠ s : ℝ in 𝓝 (0 : ℝ), ∀ (Cs : (geodesicCurrents action).1)
                  (hCs : liouvilleCurrent
                    (conformalFamily g f (Function.update t i (t i + s))) p hp Cs.val),
                  L s = currentLength (conformalFamily g f (Function.update t i (t i + s)))
                    p hp action D α Cs hCs) →
                (∀ᶠ s : ℝ in 𝓝 (0 : ℝ), ∃ Cs : (geodesicCurrents action).1, liouvilleCurrent
                  (conformalFamily g f (Function.update t i (t i + s))) p hp Cs.val) →
                HasDerivAt L (∫ u in (0 : ℝ)..γ.period,
                  f i (baseProjection (conformalFamily g f t)
                    (geodesicFlow (conformalFamily g f t) u γ.point))) 0 := by
  intro _ _ _ _ e p hp hpe hdist deck boundary action hdeckE hdeckB hact D δ hδ α hα γ hγ L hL hEx
  simp_rw [conformalFamily_update_eq g f t i] at hL hEx
  have hmin : ∀ (h : SmoothMetric B M) (hh : NoConjugatePoints h)
      (Ch : (geodesicCurrents action).1) (hCh : liouvilleCurrent h p hp Ch.val)
      (ε : FundamentalGroup M o), (ε = δ ∨ ε = δ⁻¹) →
      ∀ (c : ℝ → M), IsPiecewiseContMDiffOn 𝓘(ℝ, B) 1 c 0 1 ∧
        GrassmannianEquidistribution.HasMonodromy (UniversalCover.proj (x₀ := o)) ε
          (fun r ↦ c r.val) →
      ENNReal.ofReal (currentLength h p hp action D α Ch hCh) ≤ h.loopLength c := by
    intro h hh Ch hCh ε hε c hc
    have hε_ne : ε ≠ 1 := hε.elim (fun h' ↦ h' ▸ hδ) (fun h' ↦ h' ▸ inv_ne_one.mpr hδ)
    obtain ⟨β, hβ_rep, hβ_min⟩ := GrassmannianYangyang.classMinimizer h ε hε_ne
    have hRep : Represents h δ β := hε.elim (fun h' ↦ Or.inl (h' ▸ hβ_rep))
      (fun h' ↦ Or.inr (h' ▸ hβ_rep))
    rw [(GrassmannianYangyang.crofton h hAux hh o e p hp hpe hdist deck boundary action
      hdeckE hdeckB hact D Ch hCh).2.2 β α ⟨δ, hRep, hα⟩ |>.2]
    exact hβ_min c hc
  refine conformalLengthVariation_core (conformalFamily g f t) ht (f i) o δ hδ γ hγ L ?_
  intro U hUO b hb_rep hU_mem
  refine ⟨?_, ?_, ?_⟩
  · filter_upwards [hU_mem, hL, hEx] with s hsU hsL ⟨Cs, hCs⟩
    exact ⟨hsU, by rw [hsL Cs hCs]; exact ((GrassmannianYangyang.crofton _ hAux
      (interior_subset (hUO hsU)) o e p hp hpe hdist deck boundary action hdeckE hdeckB hact
      D Cs hCs).2.2 (b ⟨_, hsU⟩) α ⟨δ, hb_rep ⟨_, hsU⟩, hα⟩).2⟩
  · filter_upwards [hU_mem, hL, hEx] with s hsU hsL ⟨Cs, hCs⟩
    rw [hsL Cs hCs]
    exact conformalLengthVariation_upper _ (f i) o δ γ hγ s _
      (hmin _ (interior_subset (hUO hsU)) Cs hCs)
  · obtain ⟨C0, hC0⟩ := hEx.self_of_nhds
    have h0eq : (conformalFamily g f t).conformal ((0 : ℝ) • f i) = conformalFamily g f t := by simp
    filter_upwards [hU_mem] with s hsU
    refine ⟨hsU, ?_⟩; rw [hL.self_of_nhds C0 hC0]
    exact conformalLengthVariation_lower _ (f i) o δ s (b ⟨_, hsU⟩) (hb_rep ⟨_, hsU⟩) _
      (hmin _ (h0eq.symm ▸ interior_subset ht) C0 hC0)

end GrassmannianYangyang.Provider
