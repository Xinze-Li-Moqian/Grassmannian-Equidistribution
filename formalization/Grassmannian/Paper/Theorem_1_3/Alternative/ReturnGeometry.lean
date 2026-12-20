module

public import Grassmannian.Dynamics.Flow.PeriodicRigidity
public import Grassmannian.Dynamics.Hyperbolicity.HasMultiplier
import Grassmannian.Dynamics.Flow.RecenterDerivative
import Grassmannian.Dynamics.Flow.LiftReturn
import Grassmannian.Dynamics.PoincareMap.SelectJetsFlowBox

/-! # Nondegenerate returns in a fixed smooth flow box

The multiplier predicate uses charts centered at a periodic point.
For the density argument the disk has to stay fixed while the periodic
point varies. Recentring gives the same derivative on that disk.
-/

@[expose] public noncomputable section

open Bundle Filter Module TauCeti
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "P" => ℝ × ℝ

/-- All positive periods are tested, including repetitions. -/
def NondegeneratePeriods (g : SmoothMetric B M) : Prop :=
  ∀ (p : g.Sphere) (T : ℝ), 0 < T → g.flow T p = p → g.NondegenerateReturn p T

/-- Only one nondegenerate positive return is needed at a point. -/
def NondegenerateVectors (g : SmoothMetric B M) : Set g.Sphere :=
  {p | ∃ T : ℝ, 0 < T ∧ g.flow T p = p ∧ g.NondegenerateReturn p T}

/-- The period chosen for a periodic point need not work for any nearby point. -/
def SomeNondegeneratePeriod (g : SmoothMetric B M) : Prop :=
  ∀ p : g.Sphere, (∃ T : ℝ, 0 < T ∧ g.flow T p = p) → p ∈ NondegenerateVectors g

theorem NondegeneratePeriods.somePeriod {g : SmoothMetric B M} (h : NondegeneratePeriods g) :
    SomeNondegeneratePeriod g := by
  rintro p ⟨T, hT, hfix⟩
  exact ⟨T, hT, hfix, h p T hT hfix⟩

/-- On the unit sphere the geodesic flow is the restriction of the smooth
spray flow. This gives differentiability of a return in every regular chart. -/
theorem returnChart_of_regular (g : SmoothMetric B M) {p : g.Sphere} {T : ℝ}
    (hT : g.flow T p = p) {d : FlowCoordinates g.flow p P}
    (hr : d.Regular (IB).tangent (fun w ↦ (w.val : TM))) :
    g.ReturnChart T d := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  refine ⟨hr, ?_⟩
  obtain ⟨F, hF, he⟩ := hr.2
  have hact : MDifferentiableAt 𝓘(ℝ, P) (IB).tangent
      (fun y ↦ (g.flow T (d.slice y)).val) 0 := by
    have hpair : MDifferentiableAt 𝓘(ℝ, P) (𝓘(ℝ).prod (IB).tangent)
        (fun y ↦ (T, (d.slice y).val)) 0 :=
      mdifferentiableAt_const.prodMk hr.1
    exact ((UnitTangent.smooth_sprayFlow (I := IB) (M := M) _).mdifferentiableAt
      (by simp)).comp 0 hpair
  have hcomp := hF.comp_of_eq (0 : P) hact (by rw [d.slice_zero, hT])
  exact mdifferentiableAt_iff_differentiableAt.mp
    (hcomp.congr_of_eventuallyEq ((d.end_tendsto hT).eventually he))

/-- A fixed real vector would give the complex multiplier 1. -/
private theorem no_fixed_vector (g : SmoothMetric B M) {p : g.Sphere} {T : ℝ}
    {d : FlowCoordinates g.flow p P} (hd : g.ReturnChart T d)
    (hnd : g.NondegenerateReturn p T) (v : P)
    (hv : fderiv ℝ (d.poincare T) 0 v = v) : v = 0 := by
  by_contra hn
  apply hnd
  refine ⟨d, hd, ?_⟩
  rw [← Complex.ofReal_one, Planar.multiplier_ofReal]
  exact Module.End.hasEigenvalue_of_hasEigenvector
    ⟨Module.End.mem_eigenspace_iff.mpr (by rw [one_smul]; exact hv), hn⟩

/-- Moving the mark along its orbit preserves each chosen return time and
its nondegeneracy. Transport the chart by the corresponding time map. -/
theorem nondegenerateReturn_flow (g : SmoothMetric B M) (s : ℝ)
    {p : g.Sphere} {T : ℝ} (hnd : g.NondegenerateReturn p T) :
    g.NondegenerateReturn (g.flow s p) T := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let F := UnitTangent.sprayFlow IB M
  have hF (t : ℝ) (x : TM) : MDifferentiableAt (IB).tangent (IB).tangent (F t) x := by
    have hpair : MDifferentiableAt (IB).tangent (𝓘(ℝ).prod (IB).tangent)
        (fun y : TM ↦ (t, y)) x := mdifferentiableAt_const.prodMk mdifferentiableAt_id
    exact ((UnitTangent.smooth_sprayFlow (I := IB) (M := M) _).mdifferentiableAt
      (by simp)).comp x hpair
  have hcomm (t : ℝ) (x : g.Sphere) : g.flow s (g.flow t x) = g.flow t (g.flow s x) := by
    rw [← g.flow.map_add, add_comm, g.flow.map_add]
  have hinv (x : g.Sphere) : F (-s) (F s x.val) = x.val := by
    rw [← F.map_add, neg_add_cancel, F.map_zero_apply]
  rintro ⟨e, he, hm⟩
  obtain ⟨d, hd, hret⟩ := FlowCoordinates.liftReturn («π» := g.flow s) (p := p)
    (j := fun x : g.Sphere ↦ x.val) (k := fun x : g.Sphere ↦ x.val)
    (g.flow.toHomeomorph s).isLocalHomeomorph hcomm (hF s p.val) (fun _ ↦ rfl)
    (hF (-s) (g.flow s p).val) (Eventually.of_forall hinv) e he.1
  refine hnd ⟨d, ⟨hd, he.2.congr_of_eventuallyEq (hret T)⟩, ?_⟩
  rwa [(hret T).fderiv_eq]

theorem nondegenerateVectors_flow (g : SmoothMetric B M) (s : ℝ)
    {p : g.Sphere} (hp : p ∈ NondegenerateVectors g) :
    g.flow s p ∈ NondegenerateVectors g := by
  obtain ⟨T, hT, hfix, hnd⟩ := hp
  refine ⟨T, hT, ?_, nondegenerateReturn_flow g s hnd⟩
  rw [← g.flow.map_add, add_comm, g.flow.map_add, hfix]

variable [Fact (finrank ℝ B = 2)]

/-- A smooth disk at an arbitrary center works simultaneously for all
nearby periodic points and each of their nondegenerate return times. -/
theorem regularReturnBoxesAt (g : SmoothMetric B M) (p : g.Sphere) :
    ∃ e : FlowCoordinates g.flow p P,
      ContMDiffAt 𝓘(ℝ, P) (IB).tangent 1 (fun x ↦ (e.slice x).val) 0 ∧
      ∀ᶠ x in 𝓝 (0 : P), ∀ T : ℝ, 0 < T → g.flow T (e.slice x) = e.slice x →
        g.NondegenerateReturn (e.slice x) T →
        DifferentiableAt ℝ (e.poincare T) x ∧
          ∀ v, fderiv ℝ (e.poincare T) x v = v → v = 0 := by
  obtain ⟨e, F, _, hs, hF, he, _⟩ := Dynamics.exists_smooth_surface_flowBox g p
  have hreg : e.RegularDisk (IB).tangent (fun w ↦ (w.val : TM)) := by
    have ht : Tendsto (fun x ↦ (e.slice x).val) (𝓝 0) (𝓝 p.val) :=
      (continuous_subtypeVal.tendsto p).comp e.slice_tendsto
    filter_upwards [hs, ht.eventually hF, e.slice_tendsto.eventually he.eventually_nhds]
      with y hsy hFy hey
    exact ⟨hsy.mdifferentiableAt (by simp), F, hFy.mdifferentiableAt (by simp), hey⟩
  refine ⟨e, hs.self_of_nhds.of_le (by simp), ?_⟩
  filter_upwards [e.recenter_derivative hreg] with x hx T _ hT hnd
  obtain ⟨d, hr, htranslate⟩ := hx
  have hd := returnChart_of_regular g hT hr
  have hP := htranslate T hT hd.2
  refine ⟨hP.differentiableAt, ?_⟩
  rw [hP.fderiv]
  exact no_fixed_vector g hd hnd

/-- If each periodic point admits a suitable period, the disk satisfies
the hypothesis of `PeriodicRigidity.local_constancy`. -/
theorem regularReturnBoxes (g : SmoothMetric B M) (h : SomeNondegeneratePeriod g)
    (p : g.Sphere) :
    ∃ e : FlowCoordinates g.flow p P,
      ContMDiffAt 𝓘(ℝ, P) (IB).tangent 1 (fun x ↦ (e.slice x).val) 0 ∧
      PeriodicRigidity.RegularReturns e := by
  obtain ⟨e, hs, hnear⟩ := regularReturnBoxesAt g p
  refine ⟨e, hs, ?_⟩
  filter_upwards [hnear] with x hx hp
  obtain ⟨T, hT, hfix, hnd⟩ := h (e.slice x) hp
  exact ⟨T, hT, hfix, hx T hT hfix hnd⟩

end Grassmannian.Surfaces.Alternative
