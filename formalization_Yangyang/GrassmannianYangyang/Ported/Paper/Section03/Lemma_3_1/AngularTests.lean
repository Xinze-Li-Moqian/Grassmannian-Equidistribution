-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/AngularTests.lean (last changed 7f9e95840c, sha256 e11b136223f8c6eca1e12cb2407de50bce60743ef4865a5a7efa1394897a72be).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Section03.Lemma_3_1.StrongTransport

/-!
# Differentiating a test in the angular variable

The coordinate derivative uses the positive orientation, independently
of the angular branch.
-/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open UnitTangent Microlocal

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "Θ" => AddCircle (2 * π)
local notation "𝕙" => @AddCircle.haarAddCircle (2 * π) _

local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  {z : UnitTangent 𝓘(ℝ, B) M}
  {f g : UnitTangent 𝓘(ℝ, B) M → ℂ}

theorem SmoothAtDirection.verticalDerivative_in_chart
    (h : SmoothAtDirection o f z) {c : AngularFrame o ∞} (hz : z ∈ c.source) :
    verticalDerivative o f z = fderiv ℝ (f ∘ (c.chart ι).symm) (c.chart ι z) (ι (0,1)) :=
  (vertical_eq_in_chart hz ((h c hz).differentiableAt (by simp))).deriv

theorem SmoothAtDirection.hasDerivAt_rotate (h : SmoothAtDirection o f z) :
    HasDerivAt (fun t ↦ f (rotate o t z)) (verticalDerivative o f z) 0 := by
  obtain ⟨c,hz,_⟩ := AngularFrame.exists_centered_of_order (n := ∞) o z
  rw [h.verticalDerivative_in_chart hz]
  exact vertical_eq_in_chart hz ((h c hz).differentiableAt (by simp))

theorem smoothAt_verticalDerivative (h : ∀ᶠ y in 𝓝 z, SmoothAtDirection o f y) :
    SmoothAtDirection o (verticalDerivative o f) z := by
  intro c hz
  let p := c.chart ι
  have ht := p.map_source hz
  have hd := (h.self_of_nhds c hz).fderiv_right (m := ∞) (by simp)
  apply (hd.clm_apply (contDiffAt_const (c := ι (0,1)))).congr_of_eventuallyEq
  rw [← p.left_inv hz] at h
  filter_upwards [p.open_target.eventually_mem ht, (p.symm.continuousAt ht).eventually h]
    with w hw hy
  have he := hy.verticalDerivative_in_chart (c := c) (p.map_target hw)
  rw [(c.chart ι).right_inv hw] at he
  exact he

theorem SmoothTest.vertical (h : SmoothTest o f) : SmoothTest o (verticalDerivative o f) :=
  fun _ ↦ smoothAt_verticalDerivative (Eventually.of_forall h)

theorem verticalDerivative_support (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (f : SM → ℂ) :
    tsupport (verticalDerivative o f) ⊆ tsupport f := by
  apply closure_minimal _ (isClosed_tsupport _)
  intro z h
  by_contra hn
  have he : (fun t ↦ f (rotate o t z)) =ᶠ[𝓝 0] (fun _ ↦ 0) := by
    have hc : Continuous (fun t ↦ rotate o t z) :=
      (continuous_rotate o).comp (continuous_id.prodMk continuous_const)
    have ht := notMem_tsupport_iff_eventuallyEq.mp hn
    rw [← rotate_zero o z] at ht
    exact hc.continuousAt.eventually ht
  exact h (he.deriv_eq.trans (deriv_const _ _))

theorem SmoothTest.hasDerivAt_turn (hf : SmoothTest o f) (z : SM) (θ : Θ) :
    HasDerivAt (fun t : ℝ ↦ f (turn o (θ + (t : Θ)) z))
      (verticalDerivative o f (turn o θ z)) 0 := by
  apply (hf (turn o θ z)).hasDerivAt_rotate.congr_of_eventuallyEq
  filter_upwards with t
  rw [add_comm, turn_add, turn_coe]

theorem verticalDerivative_mul {U : Set SM} (h : ∀ y ∈ U, SmoothAtDirection o f y)
    (hg : SmoothTest o g) (hs : tsupport g ⊆ U) :
    verticalDerivative o (fun y ↦ f y * g y) =
      fun y ↦ verticalDerivative o f y * g y + f y * verticalDerivative o g y := by
  funext y
  by_cases hy : y ∈ tsupport g
  · have hd := ((h y (hs hy)).hasDerivAt_rotate.mul (hg y).hasDerivAt_rotate).deriv
    simp only [rotate_zero] at hd
    exact hd
  · have ha : verticalDerivative o (fun x ↦ f x * g x) y = 0 :=
      image_eq_zero_of_notMem_tsupport fun ht ↦ hy (tsupport_mul_subset_right
        (verticalDerivative_support o _ ht))
    have hb : verticalDerivative o g y = 0 :=
      image_eq_zero_of_notMem_tsupport fun ht ↦ hy (verticalDerivative_support o _ ht)
    rw [ha, hb, image_eq_zero_of_notMem_tsupport hy, mul_zero, mul_zero, add_zero]

end GrassmannianEquidistribution.Surface
