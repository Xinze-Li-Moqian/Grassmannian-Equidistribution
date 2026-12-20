module

public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnGeometry
import Grassmannian.Dynamics.PoincareMap.SelectJetsFlowBox
import Grassmannian.Dynamics.Planar.Nondegenerate
import Grassmannian.Dynamics.Flow.ReturnGerm

/-! # Testing the marked return in a single section

At a closed time, the multiplier predicate can be tested in any regular
flow box. A smooth return germ exists on every closed smooth surface.
The hitting time need not be the least positive return time.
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

variable (g : SmoothMetric B M) {p : g.Sphere} {T : ℝ} {e : FlowCoordinates g.flow p P}

/-- Invertibility of the linearized fixed point equation in any one chart. -/
theorem nondegenerateReturn_iff_invertible (hfix : g.flow T p = p) (he : g.ReturnChart T e) :
    g.NondegenerateReturn p T ↔
      (ContinuousLinearMap.id ℝ P - fderiv ℝ (e.poincare T) 0).IsInvertible :=
  (not_congr (g.hasMultiplier_iff hfix he)).trans (Planar.no_one_iff_invertible _)

/-- The multiplier is defined over ℂ, but a fixed vector can be taken over ℝ. -/
theorem nondegenerateReturn_iff_no_fixed (hfix : g.flow T p = p) (he : g.ReturnChart T e) :
    g.NondegenerateReturn p T ↔ ∀ v, fderiv ℝ (e.poincare T) 0 v = v → v = 0 := by
  rw [SmoothMetric.NondegenerateReturn, g.hasMultiplier_iff hfix he,
    ← Complex.ofReal_one, Planar.multiplier_ofReal]
  constructor
  · intro h v hv
    by_contra hn
    exact h (Module.End.hasEigenvalue_of_hasEigenvector
      ⟨Module.End.mem_eigenspace_iff.mpr (by rw [one_smul]; exact hv), hn⟩)
  · intro h heig
    obtain ⟨v, hv, hn⟩ := heig.exists_hasEigenvector
    rw [Module.End.mem_eigenspace_iff, one_smul] at hv
    exact hn (h v hv)

/-- The determinant test uses only the two transverse variables. -/
theorem nondegenerateReturn_iff_det (hfix : g.flow T p = p) (he : g.ReturnChart T e) :
    g.NondegenerateReturn p T ↔
      LinearMap.det ((fderiv ℝ (e.poincare T) 0).toLinearMap - LinearMap.id) ≠ 0 := by
  rw [nondegenerateReturn_iff_no_fixed g hfix he, ne_eq,
    LinearMap.det_eq_zero_iff_ker_ne_bot, not_ne_iff, LinearMap.ker_eq_bot']
  simp only [LinearMap.sub_apply, LinearMap.id_apply, sub_eq_zero,
    ContinuousLinearMap.coe_coe]

/-- It suffices to test a hitting germ on the chosen section. Continuity
at the center selects the branch through the specified time. -/
theorem nondegenerateReturn_iff_det_of_hitting (hfix : g.flow T p = p)
    (hr : e.Regular (IB).tangent (fun w ↦ (w.val : TM))) {G : P → P} {τ : P → ℝ}
    (hG : Tendsto G (𝓝 0) (𝓝 0)) (hτ : Tendsto τ (𝓝 0) (𝓝 T))
    (hh : ∀ᶠ y in 𝓝 (0 : P), e.slice (G y) = g.flow (τ y) (e.slice y)) :
    g.NondegenerateReturn p T ↔
      LinearMap.det ((fderiv ℝ G 0).toLinearMap - LinearMap.id) ≠ 0 := by
  rw [(e.return_eq_of_hitting hfix hG hτ hh).fderiv_eq]
  exact nondegenerateReturn_iff_det g hfix (returnChart_of_regular g hfix hr)

variable [Fact (finrank ℝ B = 2)]

/-- The existential quantifier in `HasMultiplier` ranges over a nonempty
family at every marked period, even when the surface is nonorientable. -/
theorem exists_smooth_returnChart (hfix : g.flow T p = p) :
    ∃ d : FlowCoordinates g.flow p P, g.ReturnChart T d ∧
      ∀ᶠ x in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun y ↦ (d.slice y).val) x ∧
        ContDiffAt ℝ ∞ (d.poincare T) x ∧ ContDiffAt ℝ ∞ (d.returnTime T) x := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  obtain ⟨d, F, C, hs, hF, hp, hC, hc⟩ := Dynamics.exists_smooth_surface_flowBox g p
  have hr : d.Regular (IB).tangent (fun w ↦ (w.val : TM)) :=
    ⟨hs.self_of_nhds.mdifferentiableAt (by simp), F,
      hF.self_of_nhds.mdifferentiableAt (by simp), hp⟩
  refine ⟨d, returnChart_of_regular g hfix hr, ?_⟩
  have ht := d.end_tendsto hfix
  have ht' := (continuous_subtypeVal.tendsto p).comp ht
  filter_upwards [hs, ht'.eventually hF, ht'.eventually hC, (ht.eventually hp).eventually_nhds,
    (ht.eventually hc).eventually_nhds] with x hx hFx hCx hpx hcx
  have hact : ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞
      (fun y ↦ (g.flow T (d.slice y)).val) x := by
    have hpair : ContMDiffAt 𝓘(ℝ, P) (𝓘(ℝ).prod (IB).tangent) ∞
        (fun y ↦ (T, (d.slice y).val)) x := contMDiffAt_const.prodMk hx
    exact (UnitTangent.smooth_sprayFlow (I := IB) (M := M) _).comp x hpair
  exact ⟨hx, (hFx.comp x hact).contDiffAt.congr_of_eventuallyEq hpx,
    contDiffAt_const.sub ((hCx.comp x hact).contDiffAt.congr_of_eventuallyEq hcx)⟩

/-- At a positive marked period the project predicate is precisely the
existence of one smooth nondegenerate Poincaré germ through that time. -/
theorem nondegenerateReturn_iff_exists_smooth_return (hT : 0 < T) (hfix : g.flow T p = p) :
    g.NondegenerateReturn p T ↔
      ∃ d : FlowCoordinates g.flow p P, d.Regular (IB).tangent (fun w ↦ (w.val : TM)) ∧
        ∃ (G : P → P) (τ : P → ℝ), G 0 = 0 ∧ τ 0 = T ∧
          (∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun x ↦ (d.slice x).val) y ∧
            ContDiffAt ℝ ∞ G y ∧ ContDiffAt ℝ ∞ τ y ∧
            0 < τ y ∧ d.slice (G y) = g.flow (τ y) (d.slice y)) ∧
          LinearMap.det ((fderiv ℝ G 0).toLinearMap - LinearMap.id) ≠ 0 := by
  constructor
  · intro hnd
    obtain ⟨d, hd, hs⟩ := exists_smooth_returnChart g hfix
    refine ⟨d, hd.1, d.poincare T, d.returnTime T, d.poincare_zero hfix,
      d.returnTime_zero hfix, ?_, (nondegenerateReturn_iff_det g hfix hd).mp hnd⟩
    filter_upwards [hs, (d.returnTime_tendsto hfix).eventually (lt_mem_nhds hT),
      d.poincare_flow hfix] with y hsy ht hy
    exact ⟨hsy.1, hsy.2.1, hsy.2.2, ht, hy⟩
  · rintro ⟨d, hr, G, τ, hG0, hτ0, hh, hdet⟩
    obtain ⟨_, hG, hτ, _⟩ := hh.self_of_nhds
    apply (nondegenerateReturn_iff_det_of_hitting g hfix hr (G := G) (τ := τ)
      (by simpa only [hG0] using hG.continuousAt.tendsto)
      (by simpa only [hτ0] using hτ.continuousAt.tendsto)
      (hh.mono fun _ hy ↦ hy.2.2.2.2)).mpr
    exact hdet

end Grassmannian.Surfaces.Alternative
