module

public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Geometry.Surface.ChartFields
public import Grassmannian.Geometry.UnitTangentBundle.Surface
import Grassmannian.Geometry.Jacobi.CotangentTransport
import Grassmannian.Geometry.Surface.JointAction
import Grassmannian.Paper.Theorem_1_3.Lemma_3_1.PositiveSolutions
import Mathlib.Analysis.Calculus.LocalExtr.Basic

/-! # A negative vertical component along a conjugate orbit

For a nonzero covector annihilating the geodesic vector field, the
transported vertical component is a Jacobi solution with simple zeros.
If it were nonnegative for all times, it would be positive everywhere,
contradicting the conjugate direction hypothesis. The argument uses
smooth frames and does not invoke any wave front set theorem.
-/

@[expose] public noncomputable section

open Bundle Filter Module
open scoped ContDiff Manifold Topology RealInnerProductSpace

namespace Grassmannian.Surfaces.Alternative

open Grassmannian.Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]
  (g : SmoothMetric B M) (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))

local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "ε" => ContinuousLinearEquiv.refl ℝ (B × ℝ)

private theorem inverseTime_differentiable
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (e : (B × ℝ) ≃L[ℝ] V) (z : g.Sphere) (t : ℝ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (c d : AngularFrame o ∞), z ∈ c.source → g.flow t z ∈ d.source →
    DifferentiableAt ℝ (fun y ↦ c.chart e (g.flow (-t) ((d.chart e).symm y)))
      (d.chart e (g.flow t z)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro c d hc hd
  let y := d.chart e (g.flow t z)
  have h := d.joint_flow e c le_rfl (p := (-t, y)) ((d.chart e).map_source hd)
    (show g.flow (-t) ((d.chart e).symm (d.chart e (g.flow t z))) ∈ c.source by
      rwa [(d.chart e).left_inv hd, ← g.flow.map_add, neg_add_cancel, Flow.map_zero_apply])
  exact (h.comp y (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt (by simp)

/-- The Jacobi transport theorem uses product coordinates. Conjugating
the inverse time map by the Hilbert coordinate change transports its
vertical derivative by precisely the same linear map. -/
private theorem vertical_change (z : g.Sphere) (t : ℝ) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (c d : AngularFrame o ∞), z ∈ c.source → g.flow t z ∈ d.source →
    L (fderiv ℝ (fun y ↦ c.chart ε (g.flow (-t) ((d.chart ε).symm y)))
      (d.chart ε (g.flow t z)) (0, 1)) =
    fderiv ℝ (fun y ↦ c.chart L (g.flow (-t) ((d.chart L).symm y)))
      (d.chart L (g.flow t z)) (L (0, 1)) := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro c d hc hd
  let x := d.chart ε (g.flow t z)
  let F := fun y ↦ c.chart ε (g.flow (-t) ((d.chart ε).symm y))
  let G := fun y ↦ c.chart L (g.flow (-t) ((d.chart L).symm y))
  have hF : DifferentiableAt ℝ F x := inverseTime_differentiable g o ε z t c d hc hd
  have hG : DifferentiableAt ℝ G (L x) := inverseTime_differentiable g o L z t c d hc hd
  have hcomm : G ∘ L =ᶠ[𝓝 x] L ∘ F := by
    filter_upwards [(d.chart ε).open_target.mem_nhds ((d.chart ε).map_source hd)] with y hy
    have he : d.chart L ((d.chart ε).symm y) = L y :=
      congrArg L ((d.chart ε).right_inv hy)
    have hi : (d.chart L).symm (L y) = (d.chart ε).symm y := by
      rw [← he]
      exact (d.chart L).left_inv ((d.chart ε).map_target hy)
    simp only [Function.comp_apply, G, F, hi]
    rfl
  have he := (((L).hasFDerivAt.comp x hF.hasFDerivAt).congr_of_eventuallyEq hcomm).unique
    (hG.hasFDerivAt.comp x (L).hasFDerivAt)
  exact DFunLike.congr_fun he (0, 1)

variable [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [ConnectedSpace M]

/-- Every nonzero characteristic covector above a conjugate direction
leaves the closed positive vertical half-space at some finite time. -/
theorem exists_negative_vertical (z : g.Sphere) (hz : g.conjugateDirection z) :
    letI : R := ⟨g.toRiemannianMetric⟩
    ∀ (c : AngularFrame o ∞) (ξ : E), z ∈ c.source → ξ ≠ 0 →
      ⟪ξ, c.X L (c.chart L z)⟫ = 0 →
      ∃ (t : ℝ) (d : AngularFrame o ∞), g.flow t z ∈ d.source ∧
        ⟪ξ, fderiv ℝ (fun y ↦ c.chart L (g.flow (-t) ((d.chart L).symm y)))
          (d.chart L (g.flow t z)) (L (0, 1))⟫ < 0 := by
  let _ : R := ⟨g.toRiemannianMetric⟩
  intro c ξ hc hne hX
  choose d hd _ using fun t ↦ AngularFrame.exists_centered_of_order (n := ∞) o (g.flow t z)
  let η : (B × ℝ) →L[ℝ] ℝ := (innerSL ℝ ξ).comp (L).toContinuousLinearMap
  have hn : η ≠ 0 := by
    intro he
    have h := DFunLike.congr_fun he ((L).symm ξ)
    apply hne
    simpa [η] using h
  have hη : η (c.X ε (c.chart ε z)) = 0 := by
    have h₀ : g.flow 0 z ∈ c.source := by rwa [Flow.map_zero_apply]
    have h₁ := c.hasDerivAt_orbit_of_le ε le_rfl (z := z) (t := 0) h₀
    have h₂ := c.hasDerivAt_orbit_of_le L le_rfl (z := z) (t := 0) h₀
    have h := ((L).hasFDerivAt.comp_hasDerivAt 0 h₁).unique h₂
    change L (c.X ε (c.chart ε (g.flow 0 z))) = c.X L (c.chart L (g.flow 0 z)) at h
    rw [Flow.map_zero_apply] at h
    change ⟪ξ, L (c.X ε (c.chart ε z))⟫ = 0
    rwa [h]
  let j := fun t : ℝ ↦ η (fderiv ℝ
    (fun y ↦ c.chart ε (g.flow (-t) (((d t).chart ε).symm y)))
    ((d t).chart ε (g.flow t z)) (0, 1))
  obtain ⟨_, hs, heq, hsimple⟩ := (jacobiCotangentTransport g z o c d hc hd).1 η
  have hneg : ∃ t, j t < 0 := by
    by_contra! hnonneg
    have hpos (t : ℝ) : 0 < j t := by
      refine lt_of_le_of_ne (hnonneg t) fun ht ↦ ?_
      have hmin : IsLocalMin j t := Eventually.of_forall fun s ↦ ht ▸ hnonneg s
      exact hsimple hn hη t ht.symm hmin.deriv_eq_zero
    apply (positiveJacobiSolutions g z j hs hpos ?_).2 hz
    intro t
    rw [ContMDiffRiemannianMetric.scalarCurvature_def]
    exact heq t
  obtain ⟨t, ht⟩ := hneg
  refine ⟨t, d t, hd t, ?_⟩
  rw [← vertical_change g o z t c (d t) hc (hd t)]
  exact ht

end Grassmannian.Surfaces.Alternative
