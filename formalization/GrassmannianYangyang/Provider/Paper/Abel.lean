module

public import GrassmannianYangyang.Frozen.Paper.VerticalModes
public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Herglotz
public import GrassmannianEquidistribution.Paper.Definitions.Fourier.ModeDensity
import GrassmannianYangyang.Frozen.Paper.Disintegration
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import TauCeti.MeasureTheory.Integral.Bind

/-!
# Distributional Abel means on the unit sphere bundle

The circle formula follows by splitting the constant term from the integrated
geometric series. On the bundle, geometric domination exchanges each radial
series with the Liouville integral. The resulting coefficients are the dual
mode pairings, so Abel's theorem applies to the assumed partial-sum limit.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution Surface Real Bundle ProbabilityTheory

local notation "Θ" => AddCircle (2 * π)

private theorem integrateHerglotz (ν : Measure Θ) [IsProbabilityMeasure ν]
    (r : ℝ) (hr : 0 < r) (hr₁ : r < 1) (θ : Θ) :
    (∫ φ, radialHerglotz r (θ - φ) ∂ν) = 1 + 2 *
      ∑' k : ℕ, ((r : ℂ) * angularVector θ) ^ (k+1) * angularMoment ν (k+1) := by
  have hs := hasSum_herglotz ν r hr.le hr₁ θ
  have h := hs.tsum_eq
  rw [hs.summable.tsum_eq_zero_add] at h
  simp only [pow_zero, mul_one, Nat.cast_zero, angularMoment_zero, Nat.cast_add,
    Nat.cast_one, mul_assoc, tsum_mul_left] at h
  linear_combination -h

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable (g : GrassmannianYangyang.SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "S" => UnitSphere g
local notation "D" => (S → ℂ) → ℂ
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

private theorem pairingModeDensity (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    (k : ℤ) (f : S → ℂ) (hf : Continuous f) :
    letI : R := ⟨g.toRiemannianMetric⟩
    pairing μ (dualMode o k f) = ∫ z, g.modeDensity o μ k z * f z ∂(liouville g : Measure S) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let _ := g.sphere_compact
  obtain ⟨κ, hκ, hbind, _, hfiber⟩ := disintegrationAdmissible g h
  let _ := hκ
  change (g.areaProbability : Measure M).bind κ = (μ : Measure S) at hbind
  change ∀ᵐ x ∂(g.area : Measure M), _ ∧
    ∀ᵐ w ∂κ x, g.base w = x ∧ w ∈ (μ : Measure S).support at hfiber
  have hbase : Measurable g.base := g.base.continuous.measurable
  have hmarginal : (μ : Measure S).map g.base = (g.areaProbability : Measure M) :=
    congrArg ProbabilityMeasure.toMeasure h.areaProjection
  have hconcentrated : ∀ᵐ x ∂(g.areaProbability : Measure M), ∀ᵐ w ∂κ x, g.base w = x := by
    rw [g.areaProbability_ae]
    exact hfiber.mono fun _ hx ↦ hx.2.mono fun _ hw ↦ hw.1
  -- The joint law of the witness kernel is supported on the graph of the base projection.
  -- Its second marginal therefore determines the joint law and hence the conditional kernel.
  have hcanonical : fiberKernel g.base μ =ᵐ[(g.areaProbability : Measure M)] κ := by
    let _ := μ.nonempty
    rw [← hmarginal]
    apply condDistrib_ae_eq_of_measure_eq_compProd_of_measurable hbase measurable_id
    rw [hmarginal]
    let ρ := (g.areaProbability : Measure M) ⊗ₘ κ
    have hρ : ρ.snd = (μ : Measure S) := (Measure.snd_compProd ..).trans hbind
    have ha : ∀ᵐ p : M × S ∂ρ, g.base p.2 = p.1 :=
      Measure.ae_compProd_of_ae_ae
        (measurableSet_eq_fun (hbase.comp measurable_snd) measurable_fst) hconcentrated
    calc
      _ = ρ.map (fun p : M × S ↦ (g.base p.2, p.2)) := by
        rw [← hρ, Measure.snd, Measure.map_map (hbase.prodMk measurable_id) measurable_snd]
        rfl
      _ = ρ.map id := Measure.map_congr (ha.mono fun _ hp ↦ Prod.ext hp rfl)
      _ = ρ := Measure.map_id
  have hfd : Measurable (fun z ↦ g.modeDensity o μ k z * f z) :=
    (g.measurable_modeDensity o μ k).mul hf.measurable
  have hd : Integrable (fun z ↦ g.modeDensity o μ k z * f z) (liouville g : Measure S) := by
    refine (hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace f)).mono
      hfd.aestronglyMeasurable ?_
    filter_upwards with z
    rw [norm_mul]
    exact mul_le_of_le_one_left (norm_nonneg _) (g.modeDensity_bound o μ k z)
  have ht : Continuous (fun p : S × Θ ↦ AddCircle.fourier k p.2 * f (turn o p.2 p.1)) :=
    ((AddCircle.fourier k).continuous.comp continuous_snd).mul
      (hf.comp ((continuous_turn o).comp continuous_swap))
  have hdual : Integrable (dualMode o k f) ((g.areaProbability : Measure M).bind κ) := by
    rw [hbind]
    exact (ht.integrable_of_hasCompactSupport (μ := (μ : Measure S).prod 𝕙)
      (HasCompactSupport.of_compactSpace _)).integral_prod_left
  change Integrable _ ((g.areaProbability : Measure M).bind
    (fun x ↦ (g.angular x : Measure S))) at hd
  change (∫ z, dualMode o k f z ∂(μ : Measure S)) =
    ∫ z, g.modeDensity o μ k z * f z
      ∂((g.areaProbability : Measure M).bind (fun x ↦ (g.angular x : Measure S)))
  rw [← hbind, Measure.integral_bind κ.aemeasurable hdual,
    Measure.integral_bind (measurable_conditional_law g.angular).aemeasurable hd]
  apply integral_congr_ae
  filter_upwards [hconcentrated, hcanonical] with x hx hcx
  let z : S := UnitTangent.framedDirection (I := 𝓘(ℝ, B)) (M := M)
    ⟨x, UnitTangent.frameAtPoint x⟩ 0
  have hturn : Continuous (fun t ↦ turn o t z) :=
    UnitTangent.continuous_framedDirection_at ⟨z.val.proj, basedFrame o z⟩
  have hang : (g.angular x : Measure S) = (𝕙).map (fun t ↦ turn o t z) :=
    (map_turn_haar o z).symm
  rw [hang, integral_map hturn.measurable.aemeasurable hfd.aestronglyMeasurable]
  calc
    _ = g.modeDensity o μ k z * dualMode o k f z := by
      rw [SmoothMetric.modeDensity, show g.base z = x from rfl, hcx, ← integral_mul_const]
      apply integral_congr_ae
      filter_upwards [hx] with w hw
      obtain ⟨t, rfl⟩ := exists_turn o (z := z) (w := w) hw
      rw [dualMode_turn, angleCharacter_from_turn]
    _ = _ := by
      rw [dualMode, ← integral_const_mul]
      apply integral_congr_ae
      filter_upwards with t
      rw [g.modeDensity_turn]
      ring

private theorem radialPairing (μ : ProbabilityMeasure S) (h : μ ∈ admissible g)
    (f : S → ℂ) (hf : Continuous f) (r : ℝ) (hr : 0 ≤ r) (hr₁ : r < 1) :
    letI : R := ⟨g.toRiemannianMetric⟩
    functionPairing (liouville g)
        (fun z ↦ 1 + 2 * ∑' k : ℕ, (r : ℂ)^(k+1) * g.modeDensity o μ (k+1) z) f =
      pairing (liouville g) f +
        (∑' k : ℕ, (r : ℂ)^k * (2 * pairing μ.toMeasure (dualMode o ((k : ℤ)+1) f))) *
          (r : ℂ) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  let m : Measure S := (GrassmannianYangyang.liouville g).toMeasure
  let term (k : ℕ) (z : S) : ℂ := (r : ℂ)^(k+1) * g.modeDensity o μ (k+1) z
  let _ := g.sphere_compact
  have hfi : Integrable f m :=
    hf.integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace f)
  have hgeo : Summable (fun k : ℕ ↦ r^(k+1)) :=
    (summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one hr hr₁)
  have hterm (k : ℕ) (z : S) : ‖term k z‖ ≤ r^(k+1) := by
    dsimp only [term]
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg hr]
    exact mul_le_of_le_one_right (by positivity) (g.modeDensity_bound o μ _ z)
  have hs := hasSum_integral_of_dominated_convergence (μ := m)
    (F := fun k z ↦ term k z * f z) (f := fun z ↦ (∑' k, term k z) * f z)
    (fun k z ↦ r^(k+1) * ‖f z‖)
    (fun k ↦ ((measurable_const.mul (g.measurable_modeDensity o μ _)).mul
      hf.measurable).aestronglyMeasurable)
    (fun k ↦ Eventually.of_forall fun z ↦ by
      rw [norm_mul]
      exact mul_le_mul_of_nonneg_right (hterm k z) (norm_nonneg _))
    (Eventually.of_forall fun z ↦ hgeo.mul_right ‖f z‖)
    (by simpa only [tsum_mul_right] using hfi.norm.const_mul (∑' k : ℕ, r^(k+1)))
    (Eventually.of_forall fun z ↦
      (Summable.of_norm_bounded hgeo (fun k ↦ hterm k z)).hasSum.mul_right (f z))
  have hi : Integrable (fun z ↦ (∑' k, term k z) * f z) m := by
    refine (hfi.norm.const_mul (∑' k : ℕ, r^(k+1))).mono' ?_ ?_
    · exact (Measurable.tsum fun k ↦
        measurable_const.mul (g.measurable_modeDensity o μ _)).mul hf.measurable
        |>.aestronglyMeasurable
    · filter_upwards with z
      rw [norm_mul]
      have hnorm : Summable (fun k ↦ ‖term k z‖) :=
        hgeo.of_nonneg_of_le (fun _ ↦ norm_nonneg _) (fun k ↦ hterm k z)
      exact mul_le_mul_of_nonneg_right
        ((norm_tsum_le_tsum_norm hnorm).trans (hnorm.tsum_le_tsum (fun k ↦ hterm k z) hgeo))
        (norm_nonneg _)
  change (∫ z, (1 + 2 * ∑' k, term k z) * f z ∂m) = _
  simp_rw [add_mul, one_mul, mul_assoc]
  rw [integral_add hfi (hi.const_mul _), integral_const_mul, ← hs.tsum_eq, ← tsum_mul_left,
    ← tsum_mul_right]
  change (∫ z, f z ∂m) + _ = (∫ z, f z ∂m) + _
  congr 1
  apply tsum_congr
  intro k
  dsimp only [term]
  simp_rw [mul_assoc, integral_const_mul]
  rw [show m = (liouville g : Measure S) from rfl, ← pairingModeDensity g o μ h _ f hf]
  rw [pow_succ]
  ring

/-- Provider for GE-S2-abel, retaining the Liouville pairing as the constant mode. -/
theorem abel
    (μ : ProbabilityMeasure S) (h : μ ∈ admissible g) (F : D)
    : letI : R := ⟨g.toRiemannianMetric⟩
      let Series := fun (u F : D) ↦
        IsDistribution o F ∧ ∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun n : ℕ ↦ pairing (liouville g) f +
            2 * ∑ k ∈ Finset.range n, (verticalModes g o u).2.1 ((k : ℤ)+1) f) atTop (𝓝 (F f))
      let Abel := fun (μ : ProbabilityMeasure S) (F : D) ↦
        (∀ (ν : Measure Θ) [IsProbabilityMeasure ν] (r : ℝ), 0 < r → r < 1 → ∀ θ : Θ,
          (∫ φ, radialHerglotz r (θ - φ) ∂ν) = 1 + 2 *
            ∑' k : ℕ, ((r : ℂ) * angularVector θ) ^ (k+1) * angularMoment ν (k+1)) ∧
        ∀ f : S → ℂ, SmoothTest o f →
          Tendsto (fun r : ℝ ↦ functionPairing (liouville g)
            (fun z ↦ 1 + 2 * ∑' k : ℕ, (r : ℂ)^(k+1) * g.modeDensity o μ (k+1) z) f)
            (𝓝[<] 1) (𝓝 (F f))
      Series (pairing μ.toMeasure) F →
      Abel μ F := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  dsimp only
  intro hSeries
  refine ⟨integrateHerglotz, ?_⟩
  intro f hf
  let c := pairing (liouville g) f
  let a (k : ℕ) := 2 * pairing μ.toMeasure (dualMode o ((k : ℤ)+1) f)
  have hs : Tendsto (fun n : ℕ ↦ ∑ k ∈ Finset.range n, a k) atTop (𝓝 (F f - c)) := by
    convert (hSeries.2 f hf).sub_const c using 1
    funext n
    simp only [a, c, verticalModes, ← Finset.mul_sum]
    ring
  have ha := tendsto_map'_iff.mp (Complex.tendsto_tsum_powerSeries_nhdsWithin_lt hs)
  have hr : Tendsto (fun r : ℝ ↦ (r : ℂ)) (𝓝[<] 1) (𝓝 1) := by
    simpa using (Complex.continuous_ofReal.tendsto (1 : ℝ)).mono_left nhdsWithin_le_nhds
  have hab := (ha.mul hr).const_add c
  rw [mul_one, show c + (F f - c) = F f by ring] at hab
  refine hab.congr' ?_
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
    (Ioi_mem_nhds (zero_lt_one' ℝ))] with r hr₁ hr₀
  simpa only [a, c, Function.comp_apply, mul_comm] using
    (radialPairing g o μ h f hf.continuous r hr₀.le hr₁).symm

end GrassmannianYangyang.Provider
