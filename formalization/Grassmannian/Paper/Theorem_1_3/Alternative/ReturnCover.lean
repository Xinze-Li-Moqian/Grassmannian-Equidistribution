module

public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnGeometry
public import Grassmannian.Geometry.OrientationCover.LiftedDirections
import Grassmannian.Geometry.OrientationCover.Equivariance
import Grassmannian.Dynamics.Flow.LiftReturn
import Grassmannian.Dynamics.PoincareMap.SelectJetsFlowBox

/-! # Return germs and local sections of the orientation cover

An upstairs period is a downstairs period, possibly a multiple of the
least one. The proof uses nondegeneracy downstairs at exactly that time.
For the argument with a dense set of marked returns we also give the
local sections needed to work entirely with the downstairs periods.
-/

@[expose] public noncomputable section

open Bundle Filter Module TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace Grassmannian.Surfaces.Alternative

open Grassmannian.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "Mc" => OrientationCover IB M
local notation "P" => ℝ × ℝ

/-- A marked return that already closes upstairs has the same germ in
the lifted coordinates, with no change of period. -/
theorem nondegenerateReturn_lift [Fact (finrank ℝ B = 2)] (g : SmoothMetric B M)
    {p : (metric g).Sphere} {T : ℝ} (hfix : (metric g).flow T p = p)
    (h : g.NondegenerateReturn (sphereProjection g p) T) :
    (metric g).NondegenerateReturn p T := by
  have hdown : g.flow T (sphereProjection g p) = sphereProjection g p := by
    rw [← sphereProjection_flow, hfix]
  obtain ⟨e, F, _, hs, hF, he, _⟩ := Dynamics.exists_smooth_surface_flowBox g (sphereProjection g p)
  have hr : e.Regular (IB).tangent (fun x ↦ (x.val : TM)) :=
    ⟨hs.self_of_nhds.mdifferentiableAt (by simp), F,
      hF.self_of_nhds.mdifferentiableAt (by simp), he⟩
  obtain ⟨Q, hQ, hinv⟩ := Dynamics.ambient_inverse g p
  obtain ⟨d, hd, hret⟩ := FlowCoordinates.liftReturn
    (j := fun x : (metric g).Sphere ↦ x.val) (k := fun x : g.Sphere ↦ x.val)
    (Dynamics.local_sphereProjection g) (sphereProjection_flow g)
    (Dynamics.tangent_projection B M p.val) (fun _ ↦ rfl) hQ hinv e hr
  intro hm
  have hem := ((metric g).hasMultiplier_iff hfix (returnChart_of_regular _ hfix hd)).mp hm
  rw [(hret T).fderiv_eq] at hem
  exact h ⟨e, returnChart_of_regular g hdown hr, hem⟩

theorem NondegeneratePeriods.lift [Fact (finrank ℝ B = 2)] {g : SmoothMetric B M}
    (h : NondegeneratePeriods g) : NondegeneratePeriods (metric g) := by
  intro p T hT hfix
  apply nondegenerateReturn_lift g hfix
  apply h _ _ hT
  rw [← sphereProjection_flow, hfix]

omit [CompactSpace M] [T2Space M] in
/-- The inverse branch through a prescribed lift is the restriction of a
smooth ambient tangent map. -/
private theorem branch_inverse (g : SmoothMetric B M) (p : (metric g).Sphere) :
    ∃ Q : TM → TangentBundle IB Mc,
      ContMDiffAt (IB).tangent (IB).tangent 1 Q (sphereProjection g p).val ∧
      ∀ᶠ z in 𝓝 p, Q (sphereProjection g z).val = z.val := by
  have hf : IsLocalDiffeomorph IB IB ∞ (projection B M) := OrientationCover.isLocalDiffeomorph_proj
  have h := hf p.val.proj
  let a := h.localInverse
  refine ⟨tangentMap IB IB a, h.contMDiffAt_localInverse.contMDiffAt_tangentMap
    (X := tangentMap IB IB (projection B M) p.val) (m := 1) (by simp), ?_⟩
  have ht : Tendsto (fun z : (metric g).Sphere ↦ z.val.proj) (𝓝 p) (𝓝 p.val.proj) :=
    ((FiberBundle.continuous_proj B (TangentSpace IB)).comp continuous_subtypeVal).tendsto p
  have ht' := ((hf.contMDiff _).continuousAt.tendsto.comp ht)
  filter_upwards [ht.eventually (a.open_target.mem_nhds h.localInverse_mem_target),
    ht'.eventually (a.open_source.mem_nhds h.localInverse_mem_source)] with z hz hz'
  have h₁ : MDifferentiableAt IB IB a (projection B M z.val.proj) :=
    (a.contMDiffOn_toFun.contMDiffAt (a.open_source.mem_nhds hz')).mdifferentiableAt
    (by simp)
  have h₂ := (hf.contMDiff z.val.proj).mdifferentiableAt (by simp)
  change tangentMap IB IB a (tangentMap IB IB (projection B M) z.val) = z.val
  rw [← tangentMap_comp_at z.val h₁ h₂]
  have hu : UniqueMDiffWithinAt IB a.target z.val.proj := a.open_target.uniqueMDiffOn _ hz
  exact (tangentMapWithin_eq_tangentMap hu (h₁.comp _ h₂)).symm.trans
    ((tangentMapWithin_congr (fun _ h' ↦ h.localInverse_eqOn_left h') z.val hz).trans
      ((tangentMapWithin_eq_tangentMap hu mdifferentiableAt_id).trans
        (congrFun tangentMap_id z.val)))

/-- Local inverse at either prescribed lift. Smoothness is stated on the
ambient tangent bundle, so it composes with a downstairs transverse disk. -/
theorem localLift (g : SmoothMetric B M) (w : (metric g).Sphere) :
    ∃ σ : g.Sphere → (metric g).Sphere,
      σ (sphereProjection g w) = w ∧ Tendsto σ (𝓝 (sphereProjection g w)) (𝓝 w) ∧
      (∀ᶠ y in 𝓝 (sphereProjection g w), sphereProjection g (σ y) = y) ∧
      (∀ᶠ z in 𝓝 w, σ (sphereProjection g z) = z) ∧
      ∀ e : FlowCoordinates g.flow (sphereProjection g w) P,
        ContMDiffAt 𝓘(ℝ, P) (IB).tangent 1 (fun x ↦ (e.slice x).val) 0 →
        ContMDiffAt 𝓘(ℝ, P) (IB).tangent 1 (fun x ↦ (σ (e.slice x)).val) 0 := by
  obtain ⟨a, ha, hproj⟩ := Dynamics.local_sphereProjection g w
  have he : a.symm (sphereProjection g w) = w := by rw [hproj, a.left_inv ha]
  have ht : Tendsto a.symm (𝓝 (sphereProjection g w)) (𝓝 w) := by
    rw [hproj]
    simpa only [a.left_inv ha] using (a.symm.continuousAt (a.map_source ha)).tendsto
  have hright : ∀ᶠ y in 𝓝 (sphereProjection g w), sphereProjection g (a.symm y) = y := by
    rw [hproj]
    filter_upwards [a.open_target.mem_nhds (a.map_source ha)] with y hy
    exact a.right_inv hy
  refine ⟨a.symm, he, ht, hright, ?_, ?_⟩
  · rw [hproj]
    filter_upwards [a.open_source.mem_nhds ha] with z hz
    exact a.left_inv hz
  intro e hs
  obtain ⟨Q, hQ, hinv⟩ := branch_inverse g w
  apply (hQ.comp_of_eq hs (by rw [e.slice_zero])).congr_of_eventuallyEq
  filter_upwards [e.slice_tendsto.eventually hright,
    (ht.comp e.slice_tendsto).eventually hinv] with x hx hx'
  change Q (sphereProjection g (a.symm (e.slice x))).val = (a.symm (e.slice x)).val at hx'
  rw [hx] at hx'
  exact hx'.symm

end Grassmannian.Surfaces.Alternative
