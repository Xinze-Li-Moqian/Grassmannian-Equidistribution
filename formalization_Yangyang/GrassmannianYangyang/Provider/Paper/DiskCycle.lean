module

public import GrassmannianYangyang.Frozen.Paper.GenericJets
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianEquidistribution.Dynamics.Flow.HittingCycle
import GrassmannianEquidistribution.Dynamics.Iteration.AreaDerivative

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : SmoothMetric B M)
local notation "G" => SmoothMetric B M
open GrassmannianEquidistribution (FlowCoordinates)
local notation "Plane" => ℝ × ℝ

open GrassmannianEquidistribution
open scoped BigOperators

private theorem sumHittingTimes {Y : Type*} [TopologicalSpace Y] {φ : Flow ℝ Y} {F : ℂ → ℂ}
    {σ : ℂ → Y} {τ : ℂ → ℝ} {n : ℕ} {x : ℂ}
    (h : ∀ j < n, DifferentiableAt ℝ F (F^[j] x) ∧ ContinuousAt τ (F^[j] x) ∧
      ∀ᶠ y in 𝓝 (F^[j] x), σ (F y) = φ (τ y) (σ y)) :
    DifferentiableAt ℝ (F^[n]) x ∧
      ContinuousAt (fun y ↦ ∑ j ∈ Finset.range n, τ (F^[j] y)) x ∧
      ∀ᶠ y in 𝓝 x, σ (F^[n] y) = φ (∑ j ∈ Finset.range n, τ (F^[j] y)) (σ y) := by
  induction n with
  | zero =>
    exact ⟨differentiableAt_id, by simp [continuousAt_const], Eventually.of_forall fun _ ↦ by simp⟩
  | succ n ih =>
    obtain ⟨hd, ht, hhit⟩ := ih fun j hj ↦ h j (by omega)
    obtain ⟨hd', ht', hhit'⟩ := h n (by omega)
    simp only [Function.iterate_succ', Finset.sum_range_succ]
    refine ⟨hd'.comp x hd, ht.add (ht'.comp hd.continuousAt), ?_⟩
    filter_upwards [hd.continuousAt.eventually hhit', hhit] with y hy hy'
    rw [Function.comp_apply, hy, hy', add_comm, φ.map_add]

private theorem areaOneIterates {F : ℂ → ℂ} {n : ℕ} {x : ℂ}
    (h : ∀ j < n, DifferentiableAt ℝ F (F^[j] x) ∧
      LinearMap.det (fderiv ℝ F (F^[j] x)).toLinearMap = 1) :
    DifferentiableAt ℝ (F^[n]) x ∧ LinearMap.det (fderiv ℝ (F^[n]) x).toLinearMap = 1 := by
  induction n with
  | zero => exact ⟨differentiableAt_id, by simp [fderiv_id]⟩
  | succ n ih =>
    obtain ⟨hd, hdet⟩ := ih fun j hj ↦ h j (by omega)
    obtain ⟨hf, hdet'⟩ := h n (by omega)
    rw [Function.iterate_succ']
    refine ⟨hf.comp x hd, ?_⟩
    rw [((hf.hasFDerivAt).comp x hd.hasFDerivAt).fderiv, ContinuousLinearMap.toLinearMap_comp,
      LinearMap.det_comp, hdet', hdet, mul_one]

private theorem norm_ne_one_of_trace {A : Module.End ℝ (ℝ × ℝ)}
    (hd : LinearMap.det A = 1) (ht : 2 < |LinearMap.trace ℝ (ℝ × ℝ) A|)
    {z : ℂ} (hm : Planar.Multiplier A z) : ‖z‖ ≠ 1 := by
  intro hn
  let t := LinearMap.trace ℝ (ℝ × ℝ) A
  have he : z ^ 2 - (t : ℂ) * z + 1 = 0 := by
    simpa only [Planar.multiplier_iff, hd, Complex.ofReal_one, t] using hm
  have hreal : z.re * z.re - z.im * z.im - t * z.re + 1 = 0 := by
    simpa only [pow_two, Complex.add_re, Complex.sub_re, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, zero_mul, sub_zero, Complex.one_re, Complex.zero_re]
      using congrArg Complex.re he
  have himag : z.re * z.im + z.im * z.re - t * z.im = 0 := by
    simpa only [pow_two, Complex.add_im, Complex.sub_im, Complex.mul_im, Complex.ofReal_re,
      Complex.ofReal_im, zero_mul, add_zero, Complex.one_im, Complex.zero_im]
      using congrArg Complex.im he
  have hrbound : |z.re| ≤ 1 := hn ▸ Complex.abs_re_le_norm z
  by_cases hz : z.im = 0
  · have hsq := Complex.sq_norm_sub_sq_im z
    rw [hn, hz] at hsq
    have hprod : t * z.re = 2 := by nlinarith only [hreal, hz, hsq]
    have hzabs : |z.re| = 1 := by
      have h := sq_abs z.re
      nlinarith [abs_nonneg z.re]
    have hb := congrArg abs hprod
    rw [abs_mul, hzabs, mul_one, abs_of_nonneg (by norm_num : 0 ≤ (2 : ℝ))] at hb
    exact (not_lt_of_ge hb.le) ht
  · have hprod : (2 * z.re - t) * z.im = 0 := by linear_combination himag
    have heq : t = 2 * z.re := by
      exact (sub_eq_zero.mp ((mul_eq_zero.mp hprod).resolve_right hz)).symm
    have hbound : |t| ≤ 2 := by
      rw [heq, abs_mul, abs_of_nonneg (by norm_num : 0 ≤ (2 : ℝ))]
      linarith
    exact (not_lt_of_ge hbound) ht

/-- A closing disk cycle gives a marked flow return with the full sum of hitting times. -/
theorem diskCycle
    (hj : GenericJets g) (a : MarkedOrbit g)
    (_hp : a.period = (geodesicFlow g).minimalPeriod a.point)
    (e : FlowCoordinates (geodesicFlow g) a.point Plane) (F : ℂ → ℂ) (τ : ℂ → ℝ)
    (hd : g.SymplecticDiskReturn a e F τ) :
    ∃ D : Set ℂ, D ∈ 𝓝 (0 : ℂ) ∧ ∀ (n : ℕ) (x : ℂ),
      0 < n → F^[n] x = x → (∀ j : ℕ, j < n → F^[j] x ∈ D) →
      let z := e.slice (Complex.equivRealProdCLM x)
      let T := ∑ j ∈ Finset.range n, τ (F^[j] x)
      0 < T ∧ geodesicFlow g T z = z ∧ g.NondegenerateReturn z T ∧
      (∀ w : ℂ, HasMultiplier g z T w ↔ Module.End.HasEigenvalue
        ((fderiv ℝ (F^[n]) x).toLinearMap.baseChange ℂ) w) ∧
      (2 < |LinearMap.trace ℝ ℂ (fderiv ℝ (F^[n]) x).toLinearMap| → g.HyperbolicReturn z T) := by
  let L := Complex.equivRealProdCLM
  let σ := fun x : ℂ ↦ e.slice (L x)
  have hL : Tendsto L (𝓝 0) (𝓝 0) := by simpa only [map_zero] using L.continuous.tendsto 0
  have htime : ∀ᶠ x in 𝓝 (0 : ℂ), 0 < τ x := by
    have hpos : 0 < τ 0 := hd.2.2.1.symm ▸ a.period_pos
    exact hd.2.2.2.self_of_nhds.2.1.continuousAt.eventually (lt_mem_nhds hpos)
  let D := {x : ℂ | (∃ d : FlowCoordinates (geodesicFlow g) (σ x) Plane,
      d.Regular (𝓘(ℝ, B)).tangent (fun w ↦ w.val) ∧ ∀ y : Plane, d.slice y = e.slice (y + L x)) ∧
    DifferentiableAt ℝ F x ∧ ContinuousAt τ x ∧ 0 < τ x ∧
    LinearMap.det (fderiv ℝ F x).toLinearMap = 1 ∧
    ∀ᶠ y in 𝓝 x, σ (F y) = geodesicFlow g (τ y) (σ y)}
  have hD : D ∈ 𝓝 0 := by
    filter_upwards [hL.eventually (e.recenter hd.1), hd.2.2.2.eventually_nhds, htime]
      with x hchart hh ht
    have hx := hh.self_of_nhds
    have harea : Elliptic.PreservesAreaAt F x := by
      intro u v
      rw [Elliptic.area_apply, Elliptic.area_apply]
      simp only [Complex.mul_im, Complex.conj_re, Complex.conj_im]
      linarith [hx.2.2.2 u v]
    exact ⟨hchart, hx.1.differentiableAt (by simp), hx.2.1.continuousAt, ht, harea.det,
      hh.mono fun _ hy ↦ hy.2.2.1⟩
  refine ⟨D, hD, ?_⟩
  intro n x hn hx hdx
  let T := fun y : ℂ ↦ ∑ j ∈ Finset.range n, τ (F^[j] y)
  obtain ⟨d, hdr, hds⟩ := (hdx 0 hn).1
  have hslice (y : Plane) : d.slice y = σ (L.symm y + x) := by
    simpa only [σ, map_add, L.apply_symm_apply, Function.iterate_zero_apply] using hds y
  obtain ⟨hDiff, hT, hhit⟩ := sumHittingTimes (φ := geodesicFlow g) (σ := σ)
    (fun j hj ↦ ⟨(hdx j hj).2.1, (hdx j hj).2.2.1, (hdx j hj).2.2.2.2.2⟩)
  have hTpos : 0 < T x :=
    Finset.sum_pos (fun j hj ↦ (hdx j (Finset.mem_range.mp hj)).2.2.2.1)
      (Finset.nonempty_range_iff.mpr (Nat.ne_of_gt hn))
  have hperiod : geodesicFlow g (T x) (σ x) = σ x := by
    rw [← hhit.self_of_nhds, hx]
  let P := fun y : Plane ↦ L.symm y + x
  let R := fun y : Plane ↦ L (F^[n] (P y) - x)
  have hP0 : P 0 = x := by simp [P]
  have hP : HasFDerivAt P L.symm.toContinuousLinearMap 0 := L.symm.hasFDerivAt.add_const x
  have hPt : Tendsto P (𝓝 0) (𝓝 x) := hP0 ▸ hP.continuousAt.tendsto
  have hR := L.hasFDerivAt.comp 0
    ((((hP0.symm ▸ hDiff).hasFDerivAt).comp 0 hP).sub_const x)
  have hR0 : R 0 = 0 := by simp [R, hP0, hx]
  have hRt : Tendsto R (𝓝 0) (𝓝 0) := by
    simpa only [hR0] using (show Tendsto R (𝓝 0) (𝓝 (R 0)) from hR.continuousAt.tendsto)
  have hr : R =ᶠ[𝓝 0] d.poincare (T x) := by
    refine d.return_eq_of_hitting hperiod hRt (hT.tendsto.comp hPt) ?_
    filter_upwards [hPt.eventually hhit] with y hy
    rw [hslice, hslice]
    simp only [R, L.symm_apply_apply, sub_add_cancel, Function.comp_apply]
    exact hy
  let A := (fderiv ℝ (d.poincare (T x)) 0).toLinearMap
  have hconj : A = L.toLinearEquiv.conj (fderiv ℝ (F^[n]) x).toLinearMap := by
    dsimp only [A]
    rw [← hr.fderiv_eq, show fderiv ℝ R 0 = _ from hR.fderiv, hP0]
    rfl
  have hdet := (areaOneIterates (fun j hj ↦ ⟨(hdx j hj).2.1, (hdx j hj).2.2.2.2.1⟩)).2
  have hA : LinearMap.det A = 1 := by
    rw [hconj]
    exact (LinearMap.det_conj _ L.toLinearEquiv).trans hdet
  have hmult (w : ℂ) : HasMultiplier g (σ x) (T x) w ↔ Planar.Multiplier A w :=
    g.hasMultiplier_iff hperiod ⟨hdr, hR.differentiableAt.congr_of_eventuallyEq hr.symm⟩
  have hno : ¬ HasMultiplier g (σ x) (T x) 1 := by
    let c : MarkedOrbit g := ⟨σ x, T x, hTpos, hperiod, g.exists_flow_ne _⟩
    obtain ⟨u, v, hu, hv, huv⟩ := hj.1 c
    intro hone
    have hsame (w : ℂ) (hw : HasMultiplier g (σ x) (T x) w) : w = 1 := by
      by_contra hne
      exact hne (by simpa only [hA, Complex.ofReal_one, mul_one] using
        ((hmult w).mp hw).product ((hmult 1).mp hone) hne)
    exact huv ((hsame u hu).trans (hsame v hv).symm)
  refine ⟨hTpos, hperiod, hno, fun w ↦ (hmult w).trans ?_, ?_⟩
  · rw [Planar.Multiplier, Module.End.hasEigenvalue_iff_isRoot_charpoly,
      Module.End.hasEigenvalue_iff_isRoot_charpoly, LinearMap.charpoly_baseChange,
      LinearMap.charpoly_baseChange, hconj, LinearEquiv.charpoly_conj]
  · intro ht w hw
    have htt : 2 < |LinearMap.trace ℝ Plane A| := by
      rwa [hconj, LinearMap.trace_conj']
    exact norm_ne_one_of_trace hA htt ((hmult w).mp hw)

end GrassmannianYangyang.Provider
