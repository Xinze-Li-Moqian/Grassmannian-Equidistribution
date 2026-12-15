module

public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Analysis.Fourier.VerticalModes
public import Grassmannian.MeasureTheory.Probability.Borel
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.ArcBridge
import Grassmannian.Paper.Theorem_1_3.Representatives
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Saturation
import Grassmannian.Paper.Preliminaries.PositiveModes
import Grassmannian.Geometry.Surface.RelativeAngle
import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Compact
import Mathlib.MeasureTheory.Group.Integral

/-! # Propagation by turns and geodesic segments

A constant patch spreads around its base fiber by one-dimensional continuation
on rotated tests. A flow translation then reaches every base point, where
one more turn reaches any specified direction.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric
open Grassmannian Grassmannian.Surface

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (ha : g.IsAnalytic)

local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
local notation "IB" => 𝓘(ℝ, B)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)
local notation "RA" => IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)
local notation "RS" => IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x)
local notation "D" => (S → ℂ) → ℂ

open TauCeti TauCeti.Manifold
local notation "Θ" => AddCircle (2 * Real.pi)
local notation "m" => (liouville g : Measure S)
include ha

private theorem integral_turn {f : S → ℂ} (θ : Θ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    SmoothTest o f → pairing m (fun z ↦ f (turn o θ z)) = pairing m f := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : RS := IsContMDiffRiemannianBundle.of_le (n := ω) (n' := ∞) (by simp)
  intro hf
  have h₀ := ((positiveModes g o).2 _ (liouvilleMemAdmissible g)).2.2.2.1
  rw [← h₀ _ (hf.turn_test θ), ← h₀ f hf]
  congr 1
  funext z
  rw [dualMode_zero, dualMode_zero]
  simp_rw [← turn_add]
  exact integral_add_left_eq_self (fun s : Θ ↦ f (turn o s z)) θ

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
private theorem connected_via_turn (P : S → Prop) (z : S) (hz : P z)
    (hf : ∀ w, P w → ∀ t, P (Φ t w)) :
    letI : R := ⟨g.toRiemannianMetric⟩
    (∀ w, P w → ∀ θ, P (turn o θ w)) → ∀ w, P w := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : RS := IsContMDiffRiemannianBundle.of_le (n := ω) (n' := ∞) (by simp)
  intro hr w
  have rot {a b : S} (h : b.val.proj = a.val.proj) (hP : P a) : P b := by
    obtain ⟨θ,rfl⟩ := exists_turn o h
    exact hr a hP θ
  obtain ⟨v, hv⟩ := surjective_riemannianExp_of_compactSpace (I := IB) z.val.proj w.val.proj
  by_cases h : v = 0
  · rw [h, riemannianExp_zero] at hv
    exact rot hv.symm hz
  let y : S := ⟨TotalSpace.mk' B z.val.proj (‖v‖⁻¹ • v), by
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.mpr h)]⟩
  refine rot ?_ (hf y (rot (a := z) rfl hz) ‖v‖)
  change w.val.proj = (Grassmannian.UnitTangent.flow IB M ‖v‖ y).val.proj
  rw [Grassmannian.UnitTangent.velocity_lift]
  change w.val.proj = maximalGeodesic IB M z.val.proj (‖v‖⁻¹ • v) ‖v‖
  rw [← riemannianExp_smul, smul_smul, mul_inv_cancel₀ (norm_ne_zero_iff.mpr h), one_smul, hv]

/-- Angular continuation of each test propagates local constancy, first to a
whole fiber, then via a geodesic and a second turn to any point. -/
theorem propagate (u : D) (a : ℂ) (V : Set S) :
    letI : R := ⟨g.toRiemannianMetric⟩
    IsDistribution o u → WeakFirstIntegral o u → IsOpen V → V.Nonempty →
    RepresentsOn o m u (fun _ ↦ a) V →
    (∀ f : S → ℂ, SmoothTest o f →
      (∀ᶠ t : Θ in 𝓝 0, u (fun z ↦ f (turn o t z)) = a * pairing m f) →
      ∀ θ : Θ, u (fun z ↦ f (turn o θ z)) = a * pairing m f) →
    ∀ f : S → ℂ, SmoothTest o f → u f = a * pairing m f := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let : RS := IsContMDiffRiemannianBundle.of_le (n := ω) (n' := ∞) (by simp)
  intro hd hw hV hne hrep hrot
  obtain ⟨z, hz⟩ := hne
  let P := fun w : S ↦ ∃ W : Set S, IsOpen W ∧ w ∈ W ∧ RepresentsOn o m u (fun _ ↦ a) W
  have hflow : ∀ w, P w → ∀ t, P (Φ t w) := by
    rintro w ⟨W,hW,hwW,hf⟩ t
    exact ⟨Φ t '' W, ((Φ).toHomeomorph t).isOpenMap W hW, mem_image_of_mem _ hwW,
      (analyticRep_translate g o ha hd hw
        (f := fun _ ↦ a) ⟨hf, fun _ _ _ ↦ analyticAt_const⟩ t).1⟩
  have hturn : ∀ w, P w → ∀ θ, P (turn o θ w) := by
    rintro w ⟨W,hW,hwW,hf⟩ θ
    have hc : Continuous (fun p : Θ × S ↦ turn o (-(θ+p.1)) p.2) :=
      (continuous_turn o).comp ((continuous_const.add continuous_fst).neg.prodMk continuous_snd)
    have hmem : turn o (-(θ+0)) (turn o θ w) ∈ W := by
      simpa only [← turn_add, add_zero, neg_add_cancel, turn_zero] using hwW
    obtain ⟨A,hA,B',hB,hsub⟩ := mem_nhds_prod_iff.mp (hc.continuousAt.preimage_mem_nhds
      (x := (0,turn o θ w)) (hW.mem_nhds hmem))
    obtain ⟨U,hUB,hU,hu⟩ := _root_.mem_nhds_iff.mp hB
    refine ⟨U,hU,hu,fun y _ ↦ smoothTest_const a y, ?_⟩
    intro f htest hs
    let ψ := fun y ↦ f (turn o θ y)
    have hψ : SmoothTest o ψ := htest.turn_test θ
    have he : ∀ᶠ t : Θ in 𝓝 0, u (fun y ↦ ψ (turn o t y)) = a * pairing m ψ := by
      filter_upwards [hA] with t ht
      let e : S ≃ₜ S := {
        toFun := turn o (θ+t)
        invFun := turn o (-(θ+t))
        left_inv := fun y ↦ by simp [← turn_add]
        right_inv := fun y ↦ by simp [← turn_add]
        continuous_toFun := (continuous_turn o).comp (continuous_const.prodMk continuous_id)
        continuous_invFun := (continuous_turn o).comp (continuous_const.prodMk continuous_id) }
      have hts : tsupport (fun y ↦ ψ (turn o t y)) ⊆ W := by
        simp only [ψ, ← turn_add]
        rw [show (fun y ↦ f (turn o (θ+t) y)) = f ∘ e from rfl,
          tsupport_comp_eq_preimage f e]
        intro y hy
        have h1 : e.symm (e y) ∈ W := hsub (a := (t,e y)) ⟨ht, hUB (hs hy)⟩
        rwa [e.symm_apply_apply] at h1
      rw [hf.2 _ (hψ.turn_test t) hts, functionPairing, integral_const_mul]
      exact congrArg (a * ·) (integral_turn g o ha t hψ)
    have hval := hrot ψ hψ he (-θ)
    rw [show pairing m ψ = pairing m f from integral_turn g o ha θ htest] at hval
    simpa only [ψ, ← turn_add, add_neg_cancel, turn_zero, functionPairing,
      integral_const_mul, pairing] using hval
  have hall := connected_via_turn g o ha P z ⟨V,hV,hz,hrep⟩ hflow hturn
  have hre := regular_glue g o u (fun _ ↦ a) univ hd (fun y _ ↦ hall y)
  intro f hf
  rw [hre.2 f hf (subset_univ _), functionPairing, integral_const_mul]
  rfl

end Grassmannian.Surfaces
