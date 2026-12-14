module

public import GrassmannianYangyang.Frozen.Geometry.Liouville
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.FreeClass
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
public import TauCeti.Geometry.Manifold.Orientation.Cover.Smooth
import GrassmannianYangyang.Frozen.Paper.ExternalGRSpec
import GrassmannianYangyang.Frozen.Paper.LiouvilleAdmissible
import GrassmannianYangyang.Frozen.Paper.OrbitBlocks
import GrassmannianYangyang.Library.Dynamics.StableLeafRelation
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import Mathlib.Topology.UniformSpace.HeineCantor

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

private theorem abs_intervalIntegral_le {F : ℝ → ℝ} {B a b : ℝ}
    (hF : ∀ t, |F t| ≤ B) : |∫ t in a..b, F t| ≤ B * |b - a| := by
  simpa only [Real.norm_eq_abs] using
    intervalIntegral.norm_integral_le_of_norm_le_const
      (f := F) (a := a) (b := b) (fun t _ ↦ by simpa only [Real.norm_eq_abs] using hF t)

private theorem abs_integral_endpoint_sub {F : ℝ → ℝ} (hf : Continuous F) {B : ℝ}
    (hF : ∀ t, |F t| ≤ B) (a b c : ℝ) :
    |(∫ t in a..c, F t) - ∫ t in a..b, F t| ≤ B * |c - b| := by
  rw [intervalIntegral.integral_interval_sub_left (hf.intervalIntegrable a c)
    (hf.intervalIntegrable a b)]
  exact abs_intervalIntegral_le hF

private theorem abs_block_sub {F G : ℝ → ℝ} (hf : Continuous F) (hg : Continuous G)
    {L s η : ℝ} (hL : 0 < L) (ht : ∀ t ∈ Icc 0 L, |F (s + t) - G t| ≤ η) :
    |(∫ t in s..s+L, F t) - ∫ t in (0 : ℝ)..L, G t| ≤ η * L := by
  have hshift := intervalIntegral.integral_comp_add_right (f := F) (a := 0) (b := L) s
  rw [zero_add, add_comm L s] at hshift
  have hc : Continuous (fun t : ℝ ↦ F (t + s)) :=
    hf.comp (continuous_id.add continuous_const)
  rw [← hshift, ← intervalIntegral.integral_sub
    (hc.intervalIntegrable 0 L) (hg.intervalIntegrable 0 L)]
  have h := intervalIntegral.norm_integral_le_of_norm_le_const
    (f := fun t ↦ F (t + s) - G t) (a := 0) (b := L) (C := η) ?_
  · simpa [Real.norm_eq_abs, abs_of_pos hL] using h
  · intro t ht'
    rw [uIoc_of_le hL.le] at ht'
    simpa [Real.norm_eq_abs, add_comm] using ht t ⟨ht'.1.le, ht'.2⟩

/-- Compare the normalized full-period integral with the normalized list of traced blocks. -/
private theorem average_error_bound {F : ℝ → ℝ} {G : ℕ → ℝ → ℝ}
    (hf : Continuous F) (hg : ∀ j, Continuous (G j)) {B L η T δ τ : ℝ} {k : ℕ}
    (hB : 0 ≤ B) (hL : 0 < L) (hT : 0 ≤ T) (hτ : 0 < τ) (hk : 0 < k)
    (hF : ∀ t, |F t| ≤ B) (s : ℕ → ℝ) (hs₀ : s 0 = 0)
    (hgap : ∀ j < k, |s (j + 1) - (s j + L)| ≤ T + δ)
    (hend : |τ - s k| ≤ 2 * (k : ℝ) * δ)
    (hperiod : |τ - (k : ℝ) * L| ≤ (k : ℝ) * (T + δ))
    (htrace : ∀ j < k, ∀ t ∈ Icc 0 L, |F (s j + t) - G j t| ≤ η) :
    |(∫ t in (0 : ℝ)..τ, F t) / τ -
      (∑ j ∈ Finset.range k, ∫ t in (0 : ℝ)..L, G j t) / ((k : ℝ) * L)| ≤
      η + 4 * B * (T + δ) / L := by
  let I := ∫ t in (0 : ℝ)..τ, F t
  let A := ∑ j ∈ Finset.range k, ∫ t in (0 : ℝ)..L, G j t
  let E := ∫ t in (0 : ℝ)..s k, F t
  have hstep (j : ℕ) (hj : j < k) :
      |(∫ t in s j..s (j+1), F t) - ∫ t in (0 : ℝ)..L, G j t| ≤
        B * (T + δ) + η * L := by
    have h₁ := (abs_integral_endpoint_sub hf hF (s j) (s j + L) (s (j + 1))).trans
      (mul_le_mul_of_nonneg_left (hgap j hj) hB)
    have h₂ := abs_block_sub hf (hg j) hL (htrace j hj)
    exact (abs_sub_le _ _ _).trans (add_le_add h₁ h₂)
  have hsum : |E - A| ≤ (k : ℝ) * (B * (T + δ) + η * L) := by
    have he := intervalIntegral.sum_integral_adjacent_intervals
      (μ := volume) (f := F) (a := s) (n := k)
      (fun j _ ↦ hf.intervalIntegrable (s j) (s (j + 1)))
    rw [hs₀] at he
    rw [show E = _ from he.symm, show A = _ from rfl, ← Finset.sum_sub_distrib]
    calc
      _ ≤ ∑ j ∈ Finset.range k,
          |(∫ t in s j..s (j+1), F t) - ∫ t in (0 : ℝ)..L, G j t| :=
        Finset.abs_sum_le_sum_abs _ _
      _ ≤ ∑ _j ∈ Finset.range k, (B * (T + δ) + η * L) :=
        Finset.sum_le_sum fun j hj ↦ hstep j (Finset.mem_range.mp hj)
      _ = _ := by simp only [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
  have hdiff : |I - A| ≤ (k : ℝ) * (3 * B * (T + δ) + η * L) := by
    have htail : |I - E| ≤ B * (2 * (k : ℝ) * δ) :=
      (abs_integral_endpoint_sub hf hF 0 (s k) τ).trans (mul_le_mul_of_nonneg_left hend hB)
    have hraw := (abs_sub_le I E A).trans (add_le_add htail hsum)
    nlinarith [mul_nonneg (show 0 ≤ (k : ℝ) * B by positivity) hT]
  have hden : 0 < (k : ℝ) * L := mul_pos (by exact_mod_cast hk) hL
  have hnorm : |I / τ - I / ((k : ℝ) * L)| ≤ B * (T + δ) / L := by
    have hI : |I / τ| ≤ B := by
      rw [abs_div, abs_of_pos hτ, div_le_iff₀ hτ]
      simpa [I, abs_of_pos hτ] using abs_intervalIntegral_le hF (a := 0) (b := τ)
    have heq : I / τ - I / ((k : ℝ) * L) =
        (I / τ) * (((k : ℝ) * L - τ) / ((k : ℝ) * L)) := by
      field_simp [hτ.ne', hden.ne']
    rw [heq, abs_mul, abs_div (↑k * L - τ), abs_of_pos hden,
      abs_sub_comm ((k : ℝ) * L) τ]
    calc
      _ ≤ B * (((k : ℝ) * (T + δ)) / ((k : ℝ) * L)) :=
        mul_le_mul hI (div_le_div_of_nonneg_right hperiod hden.le)
          (div_nonneg (abs_nonneg _) hden.le) hB
      _ = _ := by field_simp [hden.ne']
  change |I / τ - A / ((k : ℝ) * L)| ≤ _
  have h₁ : |I / ((k : ℝ) * L) - A / ((k : ℝ) * L)| ≤
      3 * B * (T + δ) / L + η := by
    rw [← sub_div, abs_div, abs_of_pos hden, div_le_iff₀ hden]
    calc
      _ ≤ (k : ℝ) * (3 * B * (T + δ) + η * L) := hdiff
      _ = _ := by field_simp [hL.ne']
  have h₂ := (abs_sub_le (I / τ) (I / ((k : ℝ) * L)) (A / ((k : ℝ) * L))).trans
    (add_le_add hnorm h₁)
  exact h₂.trans_eq (by ring)

private theorem shifted_schedule_bounds {r : ℕ → ℝ} {k : ℕ} {L T δ τ : ℝ}
    (hT : 0 ≤ T) (hr₀ : r 0 = 0) (hshift : ∀ j < k, |r (j+1) - r j| < δ)
    (hτnear : |τ - (k : ℝ) * (L + T)| ≤ (k : ℝ) * δ) :
    let s (j : ℕ) := (j : ℝ) * (L + T) + r j
    s 0 = 0 ∧ (∀ j < k, |s (j+1) - (s j + L)| ≤ T + δ) ∧
      |τ - s k| ≤ 2 * (k : ℝ) * δ ∧ |τ - (k : ℝ) * L| ≤ (k : ℝ) * (T + δ) := by
  intro s
  have hr (j : ℕ) (hj : j ≤ k) : |r j| ≤ (j : ℝ) * δ := by
    induction j with
    | zero => simp [hr₀]
    | succ j ih =>
      calc
        _ ≤ |r (j+1) - r j| + |r j| := by
          simpa only [sub_zero] using abs_sub_le (r (j+1)) (r j) 0
        _ ≤ δ + (j : ℝ) * δ := add_le_add (hshift j (by omega)).le (ih (by omega))
        _ = _ := by push_cast; ring
  refine ⟨by simp [s, hr₀], ?_, ?_, ?_⟩
  · intro j hj
    have heq : s (j+1) - (s j + L) = T + (r (j+1) - r j) := by
      simp only [s, Nat.cast_add, Nat.cast_one]
      ring
    rw [heq]
    exact (abs_add_le _ _).trans (add_le_add (abs_of_nonneg hT).le (hshift j hj).le)
  · rw [show τ - s k = (τ - k * (L + T)) - r k by dsimp [s]; ring]
    have hb := (abs_sub_le (τ - (k : ℝ) * (L + T)) (0 : ℝ) (r k)).trans
      (by simpa [abs_neg] using add_le_add hτnear (hr k le_rfl))
    simpa only [sub_zero, two_mul, add_mul] using hb
  · calc
      _ ≤ |τ - (k : ℝ) * (L + T)| + |(k : ℝ) * (L + T) - (k : ℝ) * L| :=
        abs_sub_le _ _ _
      _ = |τ - (k : ℝ) * (L + T)| + (k : ℝ) * T := by
        rw [show (k : ℝ) * (L + T) - (k : ℝ) * L = (k : ℝ) * T by ring,
          abs_of_nonneg (mul_nonneg (Nat.cast_nonneg k) hT)]
      _ ≤ _ := by linarith [hτnear]

/-- Periodic specification and equal-weight orbit blocks approximate an invariant law. -/
private theorem approximation_of_specification {X : Type*} [MetricSpace X] [CompactSpace X]
    [MeasurableSpace X] [BorelSpace X] (ψ : Flow ℝ X) (ν : ProbabilityMeasure X)
    (hinv : ∀ t : ℝ, ν.map (ψ t) = ν)
    (hSpec : ∀ δ > (0 : ℝ), ∃ T₀ > (0 : ℝ), ∀ n : ℕ, 2 ≤ n →
      ∀ (x : ℕ → X) (t : ℕ → ℝ), (∀ k : ℕ, k ≤ n → T₀ ≤ t (k+1) - t k) →
      ∃ r : ℕ → ℝ, r 0 = 0 ∧ ∀ k : ℕ, k ≤ n → |r (k+1) - r k| < δ ∧
        ∃ (y : X) (τ : ℝ), 0 < τ ∧ ψ τ y = y ∧
          |τ - (t (k+1) - t 0)| ≤ ((k : ℝ) + 1) * δ ∧
          ∀ j : ℕ, j ≤ k → ∀ u ∈ Icc (t j) (t (j+1) - T₀),
            dist (ψ (u + r j) y) (ψ (u - t j) (x j)) < δ)
    {n : ℕ} (f : Fin n → C(X, ℝ)) (ε : ℝ) (he : 0 < ε) :
    ∃ y : X, ∃ τ > 0, ψ τ y = y ∧ ∀ i : Fin n,
      |(∫ t in (0 : ℝ)..τ, f i (ψ t y)) / τ - ∫ x, f i x ∂(ν : Measure X)| < ε := by
  let tests (x : X) (i : Fin n) := f i x
  have hc : Continuous tests := continuous_pi fun i ↦ (f i).continuous
  obtain ⟨δ, hδ, hδtest⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hc) (ε / 3) (by positivity)
  obtain ⟨T₀, hT₀, hsupply⟩ := hSpec δ hδ
  let T := max T₀ δ + 1
  have hT₀T : T₀ ≤ T := (le_max_left T₀ δ).trans (by dsimp [T]; linarith)
  have hT : 0 < T := hT₀.trans_le hT₀T
  let B : ℝ := 1 + ∑ i, ‖f i‖
  have hB : 0 < B := by positivity
  have hbound (i : Fin n) (x : X) : |f i x| ≤ B := by
    rw [← Real.norm_eq_abs]
    exact ((f i).norm_coe_le_norm x).trans
      ((Finset.single_le_sum (fun j _ ↦ norm_nonneg (f j)) (Finset.mem_univ i)).trans
        (by dsimp [B]; linarith))
  let L := 12 * B * (T + δ) / ε + 1
  have hL : 0 < L := by dsimp [L]; positivity
  have herr : 4 * B * (T + δ) / L < ε / 3 := by
    rw [div_lt_iff₀ hL]
    have hmul : ε * L = 12 * B * (T + δ) + ε := by dsimp [L]; field_simp
    linarith
  obtain ⟨k, hk, a, hblocks⟩ :=
    GrassmannianYangyang.orbitBlocks ψ ν hinv f L (ε / 3) hL (by positivity)
  let x (j : ℕ) := if h : j < k then a ⟨j, h⟩ else a ⟨0, by omega⟩
  let t (j : ℕ) : ℝ := j * (L + T)
  have ht₀ : t 0 = 0 := by simp [t]
  have ht (j : ℕ) : t (j + 1) - t j = L + T := by simp only [t, Nat.cast_add, Nat.cast_one]; ring
  obtain ⟨r, hr₀, hprefix⟩ := hsupply (k-1) (by omega) x t (fun j _ ↦ by rw [ht]; linarith)
  obtain ⟨_, y, τ, hτ, hper, hτnear, hshadow⟩ := hprefix (k-1) le_rfl
  have hk₁ : k - 1 + 1 = k := by omega
  have hk₁' : ((k - 1 : ℕ) : ℝ) + 1 = k := by exact_mod_cast hk₁
  have hτnear' : |τ - (k : ℝ) * (L + T)| ≤ (k : ℝ) * δ := by
    rw [ht₀, sub_zero, hk₁, hk₁'] at hτnear
    exact hτnear
  have hshift (j : ℕ) (hj : j < k) : |r (j+1) - r j| < δ :=
    (hprefix j (by omega)).1
  let s (j : ℕ) := t j + r j
  obtain ⟨hs₀, hgap, hend, hperiod⟩ := shifted_schedule_bounds hT.le hr₀ hshift hτnear'
  refine ⟨y, τ, hτ, hper, fun i ↦ ?_⟩
  have htrace (j : ℕ) (hj : j < k) (u : ℝ) (hu : u ∈ Icc 0 L) :
      |f i (ψ (s j + u) y) - f i (ψ u (x j))| ≤ ε / 3 := by
    have hcl := hshadow j (by omega) (t j + u)
      ⟨by linarith [hu.1], by linarith [ht j, hu.2]⟩
    have htime : t j + u + r j = s j + u := by dsimp [s]; ring
    rw [htime, add_sub_cancel_left] at hcl
    have hdist := hδtest hcl
    rw [dist_eq_norm] at hdist
    exact (norm_le_pi_norm (tests (ψ (s j + u) y) - tests (ψ u (x j))) i).trans hdist.le
  have herror := average_error_bound (F := fun u ↦ f i (ψ u y))
    (G := fun j u ↦ f i (ψ u (x j)))
    ((f i).continuous.comp (ψ.continuous continuous_id continuous_const))
    (fun j ↦ (f i).continuous.comp (ψ.continuous continuous_id continuous_const))
    hB.le hL hT.le hτ (by omega) (fun u ↦ hbound i (ψ u y)) s hs₀ hgap hend hperiod htrace
  have hblocks' : |(∑ j ∈ Finset.range k, ∫ u in (0 : ℝ)..L, f i (ψ u (x j))) /
      ((k : ℝ) * L) - ∫ z, f i z ∂(ν : Measure X)| < ε / 3 := by
    rw [← Fin.sum_univ_eq_sum_range]
    simp only [x, Fin.isLt, dite_eq_left, Fin.eta]
    convert hblocks i using 2
    rw [← Finset.sum_div, div_div, mul_comm L]
  exact (abs_sub_le _ _ _).trans_lt
    ((add_lt_add_of_le_of_lt herror hblocks').trans (by linarith only [herr]))

private theorem map_invariant_of_intertwines {Y X : Type*}
    [TopologicalSpace Y] [TopologicalSpace X] [MeasurableSpace Y] [BorelSpace Y]
    [MeasurableSpace X] [BorelSpace X] (φ : Flow ℝ Y) (ψ : Flow ℝ X) (q : C(Y, X))
    (hflow : ∀ t y, q (φ t y) = ψ t (q y)) (ν : ProbabilityMeasure Y)
    (hinv : ∀ t : ℝ, ν.map (φ t) = ν) (t : ℝ) : (ν.map q).map (ψ t) = ν.map q := by
  have h : Measure.map (φ t) (ν : Measure Y) = (ν : Measure Y) :=
    congrArg (fun v : ProbabilityMeasure Y ↦ (v : Measure Y)) (hinv t)
  have hcomp : ψ t ∘ q = q ∘ φ t := funext fun y ↦ (hflow t y).symm
  apply ProbabilityMeasure.toMeasure_injective
  simp only [ProbabilityMeasure.toMeasure_map]
  rw [Measure.map_map (ψ.continuous_toFun t).measurable q.continuous.measurable, hcomp,
    ← Measure.map_map q.continuous.measurable (φ.continuous_toFun t).measurable, h]

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti TauCeti.Manifold Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
open scoped TauCeti
local notation "𝔻" => (Metric.ball (0 : ℂ) 1)
variable (p : ℂ → M) (hp : IsCoveringMap (fun z : 𝔻 ↦ p z.val))
  (hs : SurjOn p 𝔻 univ)
variable {X : Type*} [MetricSpace X] [CompactSpace X] (ψ : Flow ℝ X)
local notation "m₀" => (liouville g : Measure (UnitSphere g))
include hp hs in

/-- Simultaneously approximate the quotient Liouville law by a periodic orbit. -/
theorem quotientSpecification
    (hχ : surfaceEuler B M < 0) (ho : Orientable IB M)
    (hf : (∀ (z : S) (j : ℝ → ℝ), ContDiff ℝ 2 j → j 0 = 0 → deriv j 0 ≠ 0 →
      (∀ t : ℝ, deriv (deriv j) t +
        g.scalarCurvature (baseProjection g (Φ t z)) / 2 * j t = 0) →
      ∀ t : ℝ, 0 < t → 0 < j t * deriv j t))
    (q : C(S,X)) :
    let d := fun x y : ℂ ↦
      (⨅ c : ℝ → ℂ, ⨅ (_ : Continuous c ∧ range c ⊆ 𝔻 ∧ c 0 = x ∧ c 1 = y ∧
        IsPiecewiseContMDiffOn IB 1 (p ∘ c) 0 1), g.loopLength (p ∘ c)).toReal
    let lifts := fun (v : S) (c : ℝ → ℂ) ↦ Continuous c ∧ range c ⊆ 𝔻 ∧
      ∀ t : ℝ, p (c t) = baseProjection g (Φ t v)
    let related := fun v w : S ↦ ∃ c b : ℝ → ℂ, lifts v c ∧ lifts w b ∧
      (∃ C : ℝ, ∀ t : ℝ, d (c t) (b t) ≤ C) ∧
      Tendsto (fun t ↦ d (b 0) (c t) - t) atTop (𝓝 0)
    (Function.Surjective q ∧ (∀ (t : ℝ) (z : S), q (Φ t z) = ψ t (q z)) ∧
      (∀ v w : S, q v = q w ↔ related v w)) →
    ∀ {n : ℕ} (f : Fin n → C(X, ℝ)) (ε : ℝ), 0 < ε →
      ∃ x : X, ∃ T > 0, ψ T x = x ∧ ∀ i : Fin n,
        |(∫ t in (0 : ℝ)..T, f i (ψ t x)) / T - ∫ z, f i (q z) ∂m₀| < ε := by
  intro d lifts related hq n f ε he
  let _ : MeasurableSpace X := borel X
  let _ : BorelSpace X := ⟨rfl⟩
  let ν : ProbabilityMeasure X := (liouville g).map q
  have hinv : ∀ t : ℝ, ν.map (ψ t) = ν :=
    map_invariant_of_intertwines Φ ψ q hq.2.1 (liouville g)
      (GrassmannianYangyang.liouvilleMemAdmissible g).flowInvariant
  have hrel := Library.Dynamics.grRelated_iff_related g p hp hs hχ ho hf
  have hSpec := GrassmannianYangyang.externalGRSpec g p hp hs hχ ho hf ψ q
    ⟨hq.1, hq.2.1, fun v w ↦ (hq.2.2 v w).trans (hrel v w).symm⟩
  obtain ⟨x, T, hT, hper, ha⟩ := approximation_of_specification ψ ν hinv hSpec f ε he
  refine ⟨x, T, hT, hper, fun i ↦ ?_⟩
  have hmap : (∫ y, f i y ∂(ν : Measure X)) = ∫ z, f i (q z) ∂m₀ := by
    rw [show (ν : Measure X) = Measure.map q m₀ from (liouville g).toMeasure_map,
      integral_map q.continuous.measurable.aemeasurable (f i).continuous.aestronglyMeasurable]
  simpa only [hmap] using ha i

end GrassmannianYangyang.Provider
