module

public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnCover
public import Grassmannian.Geometry.Jacobi.Index
import Grassmannian.Geometry.OrientationCover.Equivariance
import Grassmannian.Paper.Preliminaries.NegativeIndex

/-! # Periods and density on the orientation cover

A marked downstairs period need not close a lifted orbit. If it exchanges
the sheets, the doubled period closes the orbit and nondegeneracy must be
checked at the doubled period. The density assertion follows from openness
of the projection and needs no genericity hypothesis on the lifted metric.
-/

@[expose] public noncomputable section

open Module Set Bundle Filter TauCeti TauCeti.Manifold MeasureTheory
open scoped ContDiff Manifold Grassmannian.OrientationLift

namespace Grassmannian.Surfaces.Alternative

open Grassmannian.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]
  (g : SmoothMetric B M)

local notation "gu" => metric g

/-- At the given return time a lift is either fixed or exchanged with
its deck image. In the latter case the second return fixes the lift. -/
theorem periodic_lift_alternative {w : (gu).Sphere} {T : ℝ}
    (h : g.flow T (sphereProjection g w) = sphereProjection g w) :
    (gu).flow T w = w ∨
      ((gu).flow T w ≠ w ∧ (gu).flow T w = sphereDeck g w ∧ (gu).flow (2 * T) w = w) := by
  rcases ((sphereTwoSheeted g).fiber w _).mp ((sphereProjection_flow g T w).trans h)
    with hfix | hswap
  · exact .inl hfix
  · refine .inr ⟨hswap.symm ▸ (sphereTwoSheeted g).free w, hswap, ?_⟩
    rw [two_mul, (gu).flow.map_add, hswap, ← sphereDeck_flow, hswap,
      (sphereTwoSheeted g).involutive]

/-- For every lift, existence of a positive period is equivalent to
periodicity of its projection. Neither period is assumed primitive. -/
theorem periodic_lift_iff (w : (gu).Sphere) :
    (∃ T : ℝ, 0 < T ∧ g.flow T (sphereProjection g w) = sphereProjection g w) ↔
      ∃ S : ℝ, 0 < S ∧ (gu).flow S w = w := by
  constructor
  · rintro ⟨T, hT, h⟩
    rcases periodic_lift_alternative g h with hfix | ⟨_, _, hd⟩
    · exact ⟨T, hT, hfix⟩
    · exact ⟨2 * T, mul_pos two_pos hT, hd⟩
  · rintro ⟨S, hS, h⟩
    exact ⟨S, hS, by rw [← sphereProjection_flow, h]⟩

/-- Density lifts through the projection since the latter is open. -/
theorem lift_periodic_dense {K : Set g.Sphere}
    (hd : K ⊆ closure {p | ∃ T : ℝ, 0 < T ∧ g.flow T p = p}) :
    sphereProjection g ⁻¹' K ⊆ closure {w | ∃ S : ℝ, 0 < S ∧ (gu).flow S w = w} := by
  have ho := (Dynamics.local_sphereProjection g).isOpenMap
  exact ((preimage_mono hd).trans ho.preimage_closure_subset_closure_preimage).trans
    (closure_mono (fun w hw ↦ (periodic_lift_iff g w).mp hw))

/-- For open K the approximating periodic directions can be chosen
inside the lifted set itself. -/
theorem lift_periodic_dense_relative {K : Set g.Sphere} (ho : IsOpen K)
    (hd : K ⊆ closure {p | ∃ T : ℝ, 0 < T ∧ g.flow T p = p}) :
    sphereProjection g ⁻¹' K ⊆
      closure (sphereProjection g ⁻¹' K ∩ {w | ∃ S : ℝ, 0 < S ∧ (gu).flow S w = w}) :=
  fun _ hw ↦ (ho.preimage (sphereProjection g).continuous).inter_closure
    ⟨hw, lift_periodic_dense g hd hw⟩

variable [Fact (finrank ℝ B = 2)]

/-- At a chosen nondegenerate period, a second nondegeneracy check is
needed only when the given lift does not close at that time. -/
theorem nondegenerateVector_lift_of_period {w : (gu).Sphere} {T : ℝ}
    (hT : 0 < T) (h : g.flow T (sphereProjection g w) = sphereProjection g w)
    (hnd : g.NondegenerateReturn (sphereProjection g w) T)
    (hd : (gu).flow T w ≠ w → g.NondegenerateReturn (sphereProjection g w) (2 * T)) :
    w ∈ NondegenerateVectors (gu) := by
  rcases periodic_lift_alternative g h with hfix | ⟨hne, _, hfix⟩
  · exact ⟨T, hT, hfix, nondegenerateReturn_lift g hfix hnd⟩
  · exact ⟨2 * T, mul_pos two_pos hT, hfix, nondegenerateReturn_lift g hfix (hd hne)⟩

/-- All-iterate nondegeneracy downstairs supplies the appropriate
nondegenerate period at every lift. -/
theorem nondegenerateVector_lift (hn : NondegeneratePeriods g) {w : (gu).Sphere}
    (h : ∃ T : ℝ, 0 < T ∧ g.flow T (sphereProjection g w) = sphereProjection g w) :
    w ∈ NondegenerateVectors (gu) :=
  hn.lift.somePeriod w ((periodic_lift_iff g w).mp h)

theorem lift_nondegenerate_dense (hn : NondegeneratePeriods g) {K : Set g.Sphere}
    (hd : K ⊆ closure {p | ∃ T : ℝ, 0 < T ∧ g.flow T p = p}) :
    sphereProjection g ⁻¹' K ⊆ closure (NondegenerateVectors (gu)) :=
  (lift_periodic_dense g hd).trans (closure_mono (fun w hw ↦ hn.lift.somePeriod w hw))

theorem lift_nondegenerate_dense_relative (hn : NondegeneratePeriods g)
    {K : Set g.Sphere} (ho : IsOpen K)
    (hd : K ⊆ closure {p | ∃ T : ℝ, 0 < T ∧ g.flow T p = p}) :
    sphereProjection g ⁻¹' K ⊆ closure (sphereProjection g ⁻¹' K ∩ NondegenerateVectors (gu)) :=
  fun _ hw ↦ (ho.preimage (sphereProjection g).continuous).inter_closure
    ⟨hw, lift_nondegenerate_dense g hn hd hw⟩

local notation "IB" => 𝓘(ℝ, B)

omit [Fact (finrank ℝ B = 2)] in
theorem normalIndex_lift (w : (metric g).Sphere) (b : ℝ → ℝ) :
    (metric g).normalIndex w b = g.normalIndex (sphereProjection g w) b := by
  have hsc (x : OrientationCover IB M) :
      (metric g).scalarCurvature x = g.scalarCurvature (projection B M x) :=
    g.scalarCurvature_pullback_of_isInvertible OrientationCover.contMDiff_proj (invertible B M) x
  unfold SmoothMetric.normalIndex
  apply integral_congr_ae
  filter_upwards with t
  rw [← sphereProjection_flow, hsc]
  rfl

theorem conjugateDirection_lift_iff
    [SecondCountableTopology M] [ConnectedSpace M] (hn : ¬ Orientable IB M)
    (w : (metric g).Sphere) :
    (metric g).conjugateDirection w ↔ g.conjugateDirection (sphereProjection g w) := by
  have _ : ConnectedSpace (OrientationCover IB M) := OrientationLift.connected hn
  have hc : (metric g).negativeIndex w ↔ g.negativeIndex (sphereProjection g w) := by
    simp only [SmoothMetric.negativeIndex, normalIndex_lift]
  exact (conjugateDirection_iff_negativeIndex (metric g) w).trans
    (hc.trans (conjugateDirection_iff_negativeIndex g (sphereProjection g w)).symm)

end Grassmannian.Surfaces.Alternative
