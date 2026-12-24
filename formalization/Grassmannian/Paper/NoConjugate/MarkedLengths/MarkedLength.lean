module

public import Grassmannian.Paper.NoConjugate.MarkedLengths.Proof
public import Grassmannian.Geometry.Minimizers.Length
public import Grassmannian.Geometry.Minimizers.Existence
public import Mathlib.Analysis.Calculus.Deriv.Basic
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds

/-!
# First variation of marked length by weak continuity

Only the scalar averages of one base function enter the two competitor
inequalities. Arbitrary initial points are allowed, even on iterated
orbits. The same period and base average occur in both limiting slopes.
-/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set MeasureTheory
open Grassmannian
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian

private theorem derivative_between_slopes {L a b : ℝ → ℝ} {d : ℝ}
    (ha : Tendsto a (𝓝 0) (𝓝 d)) (hb : Tendsto b (𝓝 0) (𝓝 d))
    (h : ∀ᶠ s in 𝓝 0, s * a s ≤ L s - L 0 ∧ L s - L 0 ≤ s * b s) :
    HasDerivAt L d 0 := by
  rw [hasDerivAt_iff_tendsto_slope_zero]
  have h₁ := (ha.min hb).mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
  have h₂ := (ha.max hb).mono_left (nhdsWithin_le_nhds (s := {0}ᶜ))
  rw [min_self] at h₁
  rw [max_self] at h₂
  have hboth : ∀ᶠ s in 𝓝[≠] (0:ℝ),
      min (a s) (b s) ≤ s⁻¹ • (L (0 + s) - L 0) ∧
      s⁻¹ • (L (0 + s) - L 0) ≤ max (a s) (b s) := by
    filter_upwards [h.filter_mono nhdsWithin_le_nhds, eventually_mem_nhdsWithin]
      with s hs hne
    rw [zero_add, smul_eq_mul, ← div_eq_inv_mul]
    rcases lt_or_gt_of_ne (show s ≠ 0 from hne) with hneg|hpos
    · exact ⟨(min_le_right _ _).trans ((le_div_iff_of_neg hneg).mpr
        (by rw [mul_comm]; exact hs.2)),
        ((div_le_iff_of_neg hneg).mpr (by rw [mul_comm]; exact hs.1)).trans (le_max_left _ _)⟩
    · exact ⟨(min_le_left _ _).trans ((le_div_iff₀ hpos).mpr
        (by rw [mul_comm]; exact hs.1)),
        ((div_le_iff₀ hpos).mpr (by rw [mul_comm]; exact hs.2)).trans (le_max_right _ _)⟩
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le' h₁ h₂ (hboth.mono fun _ h ↦ h.1)
    (hboth.mono fun _ h ↦ h.2)

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

private theorem base_average (r g : SmoothMetric B M) (γ : g.flow.PeriodicTrajectory)
    (f : C(M, ℝ)) [MeasurableSpace M] [BorelSpace M] :
    (∫ z, (f.comp r.base) z ∂(r.referenceOrbit g γ : Measure r.Sphere)) =
      ∫ t in (0:ℝ)..1, f (g.traversal γ t) := by
  have h := period_mul_integral_projection g.reverse γ g.base g.base_reverse f
  rw [integral_map_probability] at h
  rw [SmoothMetric.referenceOrbit]
  have hr := integral_map_probability (symmetrizedOrbit g.reverse γ)
    (g.radial r).toContinuousMap (f.comp r.base)
  refine hr.trans ?_
  change (∫ z, f (g.base z) ∂(symmetrizedOrbit g.reverse γ : Measure g.Sphere)) = _
  have hc := intervalIntegral.integral_comp_mul_right (a := (0 : ℝ)) (b := 1)
    (fun s ↦ f (g.base (g.flow s γ.point))) γ.period_pos.ne'
  simp only [zero_mul, one_mul, smul_eq_mul] at hc
  rw [← h, inv_mul_cancel_left₀ γ.period_pos.ne'] at hc
  exact hc.symm

variable [ConnectedSpace M] {g : SmoothMetric B M} {o : M} {δ : FundamentalGroup M o}
  {γ : g.flow.PeriodicTrajectory}

/-- The pointwise exponential bound is integrated on a fixed traversal,
with a remainder depending only on the uniform norm of the test. -/
private theorem period_competitor (f : Tests) {C s : ℝ}
    (hb : ∀ x, |f x| ≤ C) (hs : |s| * C ≤ 1)
    (hγ : g.represents δ γ)
    {k : SmoothMetric B M} (hk : k.noConjugatePoints) (he : k = g.conformal (s • f))
    {β : k.flow.PeriodicTrajectory} (hβ : k.represents δ β) :
    β.period ≤ γ.period + s * (γ.period * (∫ t in (0:ℝ)..1, f (g.traversal γ t)) +
      s * (γ.period * C ^ 2)) := by
  have hpc := IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one
    ((g.traversal_smooth γ).of_le (show (1:WithTop ℕ∞) ≤ 2 by norm_num)).contMDiffOn
  have hle := lemma51 hk hβ hpc hγ
  have hlen := congrArg (fun h : SmoothMetric B M ↦ h.loopLength (g.traversal γ)) he
  rw [hlen, g.conformal_traversal_length] at hle
  simp only [ContMDiffMap.coe_smul, Pi.smul_apply, smul_eq_mul] at hle
  have hnn : 0 ≤ γ.period * ∫ t in (0:ℝ)..1, Real.exp (s * f (g.traversal γ t)) :=
    mul_nonneg γ.period_pos.le
      (intervalIntegral.integral_nonneg zero_le_one fun _ _ ↦ (Real.exp_pos _).le)
  refine ((ENNReal.ofReal_le_ofReal_iff hnn).mp hle).trans ?_
  let φ := fun t ↦ f (g.traversal γ t)
  have hc : Continuous φ := f.property.continuous.comp (g.traversal_smooth γ).continuous
  have h₁ : Continuous (fun t ↦ Real.exp (s * φ t)) := by fun_prop
  have h₂ : Continuous (fun t ↦ 1 + s * φ t + (s * C)^2) := by fun_prop
  have hpt (t : ℝ) : Real.exp (s * φ t) ≤ 1 + s * φ t + (s * C)^2 := by
    have ha : |s * φ t| ≤ |s| * C := by
      rw [abs_mul]; exact mul_le_mul_of_nonneg_left (hb _) (abs_nonneg _)
    have hs' := (abs_le.mp (Real.abs_exp_sub_one_sub_id_le (ha.trans hs))).2
    have hsq : (s * φ t)^2 ≤ (s * C)^2 := by
      rw [← sq_abs (s * φ t), mul_pow s C, ← sq_abs s, ← mul_pow]
      exact pow_le_pow_left₀ (abs_nonneg _) ha _
    linarith
  have hi := intervalIntegral.integral_mono_on zero_le_one (h₁.intervalIntegrable _ _ (μ := volume))
    (h₂.intervalIntegrable _ _) (fun t _ ↦ hpt t)
  have hsφ := (hc.intervalIntegrable (0:ℝ) 1 (μ := volume)).const_mul s
  rw [intervalIntegral.integral_add (intervalIntegrable_const.add hsφ) intervalIntegrable_const,
    intervalIntegral.integral_add intervalIntegrable_const hsφ,
    intervalIntegral.integral_const_mul] at hi
  simp only [intervalIntegral.integral_const, sub_zero, smul_eq_mul, one_mul] at hi
  refine (mul_le_mul_of_nonneg_left hi γ.period_pos.le).trans_eq ?_
  unfold φ
  ring

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]

/-- Differentiate the full period in a nontrivial marked class by comparing
the old and the new minimizer. The choices of representatives may depend
arbitrarily on the parameter. -/
theorem hasDerivAt_markedPeriod (hg : g ∈ interior N)
    (hd : δ ≠ 1) (hγ : g.represents δ γ) (f : Tests)
    (β : ∀ s : ℝ, (g.conformal (s • f)).flow.PeriodicTrajectory)
    (hβ : ∀ s, (g.conformal (s • f)).represents δ (β s)) :
    HasDerivAt (fun s ↦ (β s).period)
      (∫ u in (0:ℝ)..γ.period, f (g.base (g.flow u γ.point))) 0 := by
  let k := fun s : ℝ ↦ g.conformal (s • f)
  have hk : Tendsto k (𝓝 0) (𝓝 g) := by simpa [k] using (g.continuous_conformal_ray f).tendsto 0
  obtain ⟨hT, hμ⟩ := tendsto_representatives g hd hg hk hγ hβ
  let H : C(M, ℝ) := ⟨f, f.property.continuous⟩
  let I := fun s ↦ ∫ t in (0:ℝ)..1, f ((k s).traversal (β s) t)
  let I₀ := ∫ t in (0:ℝ)..1, f (g.traversal γ t)
  have hI : Tendsto I (𝓝 0) (𝓝 I₀) := by
    have h := ((ProbabilityMeasure.continuous_integral_continuousMap (H.comp g.base)).tendsto
      (g.referenceOrbit g γ)).comp hμ
    simp only [Function.comp_def, base_average] at h
    exact h
  have hcov : γ.period * I₀ = ∫ u in (0:ℝ)..γ.period, f (g.base (g.flow u γ.point)) := by
    have h := intervalIntegral.integral_comp_mul_right (a := (0:ℝ)) (b := 1)
      (fun u ↦ f (g.base (g.flow u γ.point))) γ.period_pos.ne'
    simp only [zero_mul, one_mul, smul_eq_mul] at h
    unfold I₀ SmoothMetric.traversal
    rw [h, mul_inv_cancel_left₀ γ.period_pos.ne']
  obtain ⟨C, hC⟩ := isCompact_univ.exists_bound_of_continuousOn f.property.continuous.continuousOn
  have hb : ∀ x, |f x| ≤ C := fun x ↦ hC x (mem_univ x)
  have hs : ∀ᶠ s : ℝ in 𝓝 0, |s| * C < 1 :=
    ((continuous_abs.mul continuous_const).tendsto (0:ℝ)).eventually_lt_const (by simp)
  let a := fun s : ℝ ↦ (β s).period * I s - s * ((β s).period * C ^ 2)
  let b := fun s : ℝ ↦ γ.period * I₀ + s * (γ.period * C ^ 2)
  have ha : Tendsto a (𝓝 0) (𝓝 (γ.period * I₀)) := by
    simpa only [a, id_eq, zero_mul, sub_zero] using (hT.mul hI).sub
      (tendsto_id.mul (hT.mul_const (C ^ 2)))
  have hb' : Tendsto b (𝓝 0) (𝓝 (γ.period * I₀)) := by
    have hc : Continuous b := by unfold b; fun_prop
    simpa [b] using hc.tendsto 0
  rw [← hcov]
  apply derivative_between_slopes ha hb'
  filter_upwards [hs, hk.eventually (isOpen_interior.eventually_mem hg)] with s hs hk'
  have hup := period_competitor f hb hs.le hγ (interior_subset hk') rfl (hβ s)
  have he : g = (k s).conformal ((-s) • f) := by
    unfold k
    rw [neg_smul, g.conformal_add, add_neg_cancel, g.conformal_zero]
  have hlo := period_competitor f hb (s := -s) (by simpa using hs.le) (hβ s)
    (interior_subset hg) he hγ
  rw [eq_of_tendsto_nhds hT]
  refine ⟨?_, by exact sub_le_iff_le_add'.mpr hup⟩
  change γ.period ≤ (β s).period + -s * ((β s).period * I s + -s * ((β s).period * C ^ 2)) at hlo
  unfold a
  linarith only [hlo]

/-- A scalar marked length may be specified by its value on any representative
near the reference metric. This version handles either orientation of the
deck transformation and retains the traversal multiplicity. -/
theorem hasDerivAt_markedLength (hg : g ∈ interior N) (hd : δ ≠ 1)
    (hγ : g.represents δ γ ∨ g.represents δ⁻¹ γ) (f : Tests) {L : ℝ → ℝ}
    (hL : ∀ᶠ s : ℝ in 𝓝 0, ∀ β : (g.conformal (s • f)).flow.PeriodicTrajectory,
      ((g.conformal (s • f)).represents δ β ∨ (g.conformal (s • f)).represents δ⁻¹ β) →
      L s = β.period) :
    HasDerivAt L (∫ u in (0:ℝ)..γ.period, f (g.base (g.flow u γ.point))) 0 := by
  obtain ⟨σ, hσ, ha, he⟩ : ∃ σ : FundamentalGroup M o, σ ≠ 1 ∧ g.represents σ γ ∧
      (σ = δ ∨ σ = δ⁻¹) := hγ.elim (fun ha ↦ ⟨δ, hd, ha, Or.inl rfl⟩)
        (fun ha ↦ ⟨δ⁻¹, inv_ne_one.mpr hd, ha, Or.inr rfl⟩)
  choose β hβ using fun s : ℝ ↦ (g.conformal (s • f)).exists_representative hσ
  apply (hasDerivAt_markedPeriod hg hσ ha f β hβ).congr_of_eventuallyEq
  filter_upwards [hL] with s hs
  apply hs (β s)
  exact he.elim (fun h ↦ Or.inl (h ▸ hβ s)) (fun h ↦ Or.inr (h ▸ hβ s))

end Grassmannian
