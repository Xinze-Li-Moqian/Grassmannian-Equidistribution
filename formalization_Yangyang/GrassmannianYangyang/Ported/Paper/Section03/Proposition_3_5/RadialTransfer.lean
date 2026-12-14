-- Ported from formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/RadialTransfer.lean (last changed 7f9e95840, sha256 4e3b9cc9d2d7dcb9dcd6dcd5cab0a1d287b8500ac87f288dcdda9e1bb821fc5f).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Paper.Section03.Proposition_3_5.TransverseDisk
public import GrassmannianYangyang.Ported.Paper.Definitions.Dynamics.Homoclinic
public import GrassmannianYangyang.Ported.Paper.Definitions.Dynamics.Multipliers
import GrassmannianYangyang.Ported.Dynamics.Flow.LiftReturn
import GrassmannianYangyang.Ported.Dynamics.Flow.LiftTransversality

/-! # Transfer to the actual unit tangent bundles in `prop:density` -/

@[expose] public section

open Bundle Set TauCeti TauCeti.Manifold Filter
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianEquidistribution.SmoothMetric

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ,B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)
local notation "TM" => TangentBundle IB M
variable (r h : SmoothMetric B M)

local notation "P" => ℝ × ℝ
local notation "inclR" => (fun z : r.Sphere ↦ (z.val : TM))

theorem radial_forward (t : ℝ) (x : r.Sphere) :
    r.radial h (r.radialFlow h t x) = h.flow t (r.radial h x) := by
  rw [radialFlow_apply]
  exact (h.radial r).symm_apply_apply _

theorem radial_backward (t : ℝ) (x : h.Sphere) :
    h.radial r (h.flow t x) = r.radialFlow h t (h.radial r x) := by
  rw [radialFlow_apply,show r.radial h (h.radial r x) = x from (h.radial r).symm_apply_apply _]

omit [FiniteDimensional ℝ B] [CompactSpace M] [T2Space M] in
theorem differentiable_normalize (x : h.Sphere) :
    MDifferentiableAt (IB).tangent (IB).tangent r.normalizeVector x.val :=
  (normalizeVector_smooth (isSmoothMetricFamilyOn_const r univ)
    (contMDiffAt_const (c := (0 : ℝ))) contMDiffAt_id (h.unit_ne_zero x)).mdifferentiableAt
      (by simp)

theorem radial_hyperbolic {x : r.Sphere} {T : ℝ}
    (hf : r.radialFlow h T x = x)
    (he : ∃ e : FlowCoordinates (r.radialFlow h) x P, e.Regular (IB).tangent inclR ∧
      DifferentiableAt ℝ (e.poincare T) 0 ∧
      ∀ z, Planar.Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap z → ‖z‖ ≠ 1) :
    h.HyperbolicReturn (r.radial h x) T := by
  have ht : h.flow T (r.radial h x) = r.radial h x := by rw [← r.radial_forward,hf]
  have hi (y : h.Sphere) : h.normalizeVector (r.normalizeVector y.val) = y.val :=
    congrArg Subtype.val ((h.radial r).symm_apply_apply y)
  have hq : h.radial r (r.radial h x) = x := (r.radial h).symm_apply_apply x
  have he' : ∃ e : FlowCoordinates (r.radialFlow h) (h.radial r (r.radial h x)) P,
      e.Regular (IB).tangent inclR ∧ DifferentiableAt ℝ (e.poincare T) 0 ∧
      ∀ z, Planar.Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap z → ‖z‖ ≠ 1 := by rwa [hq]
  obtain ⟨e,hr,hd,hh⟩ := he'
  obtain ⟨D,hD,hg⟩ := FlowCoordinates.liftReturn
    (j := fun x : h.Sphere ↦ (x.val : TM)) (k := inclR) (h.radial r).isLocalHomeomorph
    (r.radial_backward h) (r.differentiable_normalize h (r.radial h x)) (fun _ ↦ rfl)
    (h.differentiable_normalize r _) (Eventually.of_forall hi) e hr
  intro z hz
  have hm := (h.hasMultiplier_iff ht ⟨hD,hd.congr_of_eventuallyEq (hg T)⟩).mp hz
  rw [(hg T).fderiv_eq] at hm
  exact hh z hm

theorem radial_homoclinic {x y : r.Sphere}
    (ho : y ∉ (r.radialFlow h).orbit x) (hs : Approaches (r.radialFlow h) x y atTop)
    (hu : Approaches (r.radialFlow h) x y atBot)
    (ht : TransverseBranches (IB).tangent inclR (r.radialFlow h) x x y) :
    h.HasTransverseHomoclinic (r.radial h x) := by
  refine ⟨r.radial h y,?_,hs.project (r.radial h).continuous (r.radial_forward h),
    hu.project (r.radial h).continuous (r.radial_forward h),?_⟩
  · rintro ⟨t,ht⟩
    exact ho ⟨t,(r.radial h).injective ((r.radial_forward h t x).trans ht)⟩
  obtain ⟨f,hf,hkill,c,hc,d,hd,hfd⟩ := ht
  have hback (u : r.Sphere) : h.radial r (r.radial h u) = u :=
    (r.radial h).symm_apply_apply u
  have hp (u : h.Sphere) : r.normalizeVector u.val = inclR (h.radial r u) := rfl
  refine ⟨f ∘ r.normalizeVector,
    hf.comp_of_eq _ (r.differentiable_normalize h (r.radial h y))
      (by rw [hp,hback]),?_,r.radial h ∘ c,?_,d,hd,?_⟩
  · intro a ha
    have hh := ha.project (j := fun u : h.Sphere ↦ u.val) (k := inclR)
      (h.radial r).continuous (r.radial_backward h)
      (r.differentiable_normalize h (r.radial h y)) hp
    rw [hback,hback] at hh
    exact hkill _ hh
  · exact hc.project (k := fun u : h.Sphere ↦ u.val) (r.radial h).continuous
      (fun t u ↦ r.radial_forward h (-t) u) (h.differentiable_normalize r y) (fun _ ↦ rfl)
  · exact hfd.congr_of_eventuallyEq (Eventually.of_forall fun a ↦
      congrArg (f ∘ inclR) (hback (c a)))

end GrassmannianEquidistribution.SmoothMetric
