module

public import GrassmannianYangyang.Library.Dynamics.SelectJetsFlowBox
public import GrassmannianYangyang.Frozen.Paper.KupkaSmale
import GrassmannianYangyang.Library.Dynamics.SymplecticFlowBox
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MetricDependence
import GrassmannianEquidistribution.Dynamics.StableManifold.BranchExistence
import GrassmannianEquidistribution.Dynamics.StableManifold.Diagonalize
import GrassmannianEquidistribution.Dynamics.StableManifold.Arc
import GrassmannianEquidistribution.Dynamics.StableManifold.Transport
import GrassmannianEquidistribution.Dynamics.Flow.AsymptoticPhase
import GrassmannianEquidistribution.LinearAlgebra.Planar.Area
import GrassmannianEquidistribution.LinearAlgebra.Planar.Diagonalization
import Mathlib.Topology.Separation.Regular

/-!
# Transverse intersections bridge for `GE-S3-selectJets`

Internal helper module translating the registered `GE-T2.11` tangent-branch spanning data into
`SmoothMetric.TransverseIntersections` via `EmbeddedFlow.BranchCoordinates` (handling both
off-orbit and on-orbit intersection points, as well as identical periodic orbits).
-/

@[expose] public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold TopologicalSpace
open scoped ContDiff Manifold Topology RealInnerProductSpace
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Library.Dynamics

universe u v

section TransverseIntersectionsBridge

open GrassmannianEquidistribution

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "P" => ℝ × ℝ

/-- Constant `EmbeddedFlow` for the geodesic flow `g.flow` on `g.Sphere ⊆ TM`. -/
private def geodesicEmbeddedFlow (g : SmoothMetric B M) :
    EmbeddedFlow (IB).tangent (fun w : g.Sphere ↦ (w.val : TM)) (fun _ ↦ g.flow) where
  embedding := Topology.IsEmbedding.subtypeVal
  act := fun _ t z ↦
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    UnitTangent.sprayFlow IB M t z
  eq := fun _ _ _ ↦ rfl
  smooth := fun s t x ↦ by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    have hfl : ContMDiffAt (𝓘(ℝ).prod (IB).tangent) (IB).tangent 1
        (fun q : ℝ × TM ↦ UnitTangent.sprayFlow IB M q.1 q.2) (t, x.val) :=
      (UnitTangent.smooth_sprayFlow (I := IB) (M := M) (t, x.val)).of_le (by norm_num)
    exact hfl.comp (s, t, x.val) (contMDiffAt_snd (I := 𝓘(ℝ)))

private def constant_sectionFamily_of_flowBox (g : SmoothMetric B M) (p : g.Sphere)
    (e₀ : FlowCoordinates g.flow p P) (Fp₀ : TM → P) (Fc₀ : TM → ℝ) (L₂ : P ≃L[ℝ] P)
    (hsl₀ : ∀ᶠ y in 𝓝 (0 : P), ContMDiffAt 𝓘(ℝ, P) (IB).tangent ∞ (fun w ↦ (e₀.slice w).val) y)
    (hFp₀ : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, P) ∞ Fp₀ z)
    (hFp₀_ev : e₀.project =ᶠ[𝓝 p] fun w ↦ Fp₀ w.val)
    (hFc₀ : ∀ᶠ z in 𝓝 p.val, ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ) ∞ Fc₀ z)
    (hFc₀_ev : e₀.clock =ᶠ[𝓝 p] fun w ↦ Fc₀ w.val) :
    EmbeddedFlow.SectionFamily (geodesicEmbeddedFlow g) where
  slice := fun _ y ↦ e₀.slice (L₂ y)
  read := fun _ z ↦ (Fc₀ z, L₂.symm (Fp₀ z))
  smooth_slice := by
    have h1 : ContMDiffAt 𝓘(ℝ, ℝ × P) 𝓘(ℝ, P) 1 (fun v : ℝ × P ↦ L₂ v.2) 0 :=
      contMDiffAt_iff_contDiffAt.mpr (L₂.contDiff.contDiffAt.comp 0 contDiffAt_snd)
    have h0 : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 1 (fun y ↦ (e₀.slice y).val) (L₂ 0) := by
      simpa [map_zero] using hsl₀.self_of_nhds.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)
    exact ContMDiffAt.comp (g := fun y ↦ (e₀.slice y).val) (f := fun v : ℝ × P ↦ L₂ v.2)
      (0 : ℝ × P) h0 h1
  smooth_read := by
    have hFc0 : ContMDiffAt (IB).tangent 𝓘(ℝ) 1 Fc₀ (e₀.slice (L₂ 0)).val := by
      simpa [map_zero, e₀.slice_zero] using
        hFc₀.self_of_nhds.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)
    have hFp0 : ContMDiffAt (IB).tangent 𝓘(ℝ, P) 1 Fp₀ (e₀.slice (L₂ 0)).val := by
      simpa [map_zero, e₀.slice_zero] using
        hFp₀.self_of_nhds.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)
    have h1 : ContMDiffAt (𝓘(ℝ).prod (IB).tangent) 𝓘(ℝ) 1 (fun v : ℝ × TM ↦ Fc₀ v.2)
        (0, (e₀.slice (L₂ 0)).val) :=
      hFc0.comp (0, (e₀.slice (L₂ 0)).val) (contMDiffAt_snd (I := 𝓘(ℝ)))
    have h2 : ContMDiffAt (𝓘(ℝ).prod (IB).tangent) 𝓘(ℝ, P) 1
        (fun v : ℝ × TM ↦ L₂.symm (Fp₀ v.2)) (0, (e₀.slice (L₂ 0)).val) :=
      (contMDiffAt_iff_contDiffAt.mpr L₂.symm.contDiff.contDiffAt).comp
        (0, (e₀.slice (L₂ 0)).val)
        (hFp0.comp (0, (e₀.slice (L₂ 0)).val) (contMDiffAt_snd (I := 𝓘(ℝ))))
    exact h1.prodMk_space h2
  encode := by
    have hpair_cont : Continuous (fun v : ℝ × ℝ × P ↦ (v.2.1, L₂ v.2.2)) := by fun_prop
    have hpair : Tendsto (fun v : ℝ × ℝ × P ↦ (v.2.1, L₂ v.2.2)) (𝓝 0) (𝓝 (0 : ℝ × P)) := by
      simpa [Prod.mk_zero_zero, map_zero] using
        hpair_cont.continuousAt.tendsto (x := (0 : ℝ × ℝ × P))
    have hfl :
        Tendsto (fun v : ℝ × ℝ × P ↦ g.flow v.2.1 (e₀.slice (L₂ v.2.2))) (𝓝 0) (𝓝 p) := by
      have h1 : ContinuousAt (fun x : P ↦ e₀.slice (L₂ x)) 0 := by
        have hs : ContinuousAt e₀.slice (L₂ 0) := by
          simpa only [map_zero] using e₀.continuousAt_slice
        exact hs.comp L₂.continuous.continuousAt
      have h2 : Continuous (fun v : ℝ × ℝ × P ↦ v.2.2) := by fun_prop
      have h3 : ContinuousAt (fun v : ℝ × ℝ × P ↦ (v.2.1, e₀.slice (L₂ v.2.2))) 0 :=
        (continuous_fst.comp continuous_snd).continuousAt.prodMk
          (ContinuousAt.comp (g := fun x : P ↦ e₀.slice (L₂ x))
            (f := fun v : ℝ × ℝ × P ↦ v.2.2) (x := (0 : ℝ × ℝ × P)) h1 h2.continuousAt)
      have hc : ContinuousAt (fun v : ℝ × ℝ × P ↦ g.flow v.2.1 (e₀.slice (L₂ v.2.2))) 0 :=
        g.flow.cont'.continuousAt.comp h3
      simpa [map_zero, e₀.slice_zero, (g.flow).map_zero'] using hc.tendsto
    filter_upwards [hfl.eventually hFc₀_ev, hfl.eventually hFp₀_ev,
      hpair.eventually e₀.time,
      hpair.eventually (e₀.toOpenPartialHomeomorph.open_target.mem_nhds e₀.target_zero)] with
      v hcv hpv htv hmemv
    rw [← hcv, ← hpv]
    change (e₀.clock (g.flow v.2.1 (e₀.invFun (0, L₂ v.2.2))),
      L₂.symm (e₀.project (g.flow v.2.1 (e₀.invFun (0, L₂ v.2.2))))) = v.2
    rw [← htv]
    have hinv : e₀.toOpenPartialHomeomorph (e₀.toOpenPartialHomeomorph.symm (v.2.1, L₂ v.2.2)) =
        (v.2.1, L₂ v.2.2) := e₀.toOpenPartialHomeomorph.right_inv hmemv
    have h1 : e₀.clock (e₀.invFun (v.2.1, L₂ v.2.2)) = v.2.1 := by
      simpa [FlowCoordinates.clock] using congrArg Prod.fst hinv
    have h2 : e₀.project (e₀.invFun (v.2.1, L₂ v.2.2)) = L₂ v.2.2 := by
      simpa [FlowCoordinates.project] using congrArg Prod.snd hinv
    rw [h1, h2, L₂.symm_apply_apply]
  decode := by
    have hsnd : Tendsto (fun v : ℝ × g.Sphere ↦ v.2) (𝓝 (0, e₀.slice (L₂ 0))) (𝓝 p) := by
      simpa [map_zero, e₀.slice_zero] using continuousAt_snd.tendsto
    filter_upwards [hsnd.eventually hFc₀_ev, hsnd.eventually hFp₀_ev,
      hsnd.eventually e₀.flow_slice] with v hcv hpv hfv
    change g.flow (Fc₀ v.2.val) (e₀.slice (L₂ (L₂.symm (Fp₀ v.2.val)))) = v.2
    rw [← hcv, ← hpv, L₂.apply_symm_apply, hfv]

/-- Build `BranchCoordinates` at any `q` approaching a hyperbolic periodic orbit `γ` (both
off-orbit via `Periodic.coordinates` and on-orbit via `local_branch.self_of_nhds` +
`transport`). -/
private theorem exists_branchCoordinates_of_hyperbolic (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) (hhyp : g.HyperbolicReturn γ.point γ.period)
    (q : g.Sphere) (hq : Approaches g.flow γ.point q atTop) :
    Nonempty (EmbeddedFlow.BranchCoordinates (geodesicEmbeddedFlow g) (fun _ ↦ γ.point) q) := by
  have _ : CompactSpace g.Sphere := g.sphere_compact
  have hper_pt : g.flow γ.period γ.point = γ.point := by
    simpa [zero_add, (g.flow).map_zero'] using γ.periodic 0
  obtain ⟨d, Pmap, τmap, hd_reg, hP0, hPdiff, hτ0, hτdiff, hhit, Ω, hΩ_ne, hΩ_pres⟩ :=
    Library.Dynamics.symplecticReturn_of_external B M g γ
  have hPmap_eq : Pmap =ᶠ[𝓝 (0 : P)] d.poincare γ.period := by
    have hfl_P : Tendsto (fun y : P ↦ (γ.period - τmap y, Pmap y)) (𝓝 0) (𝓝 (0 : ℝ × P)) := by
      have hc : ContinuousAt (fun y : P ↦ (γ.period - τmap y, Pmap y)) 0 :=
        (continuousAt_const.sub hτdiff.continuousAt).prodMk hPdiff.continuousAt
      simpa [hτ0, hP0, Prod.mk_zero_zero] using hc.tendsto
    filter_upwards [hhit, hfl_P.eventually d.time,
      hfl_P.eventually (d.toOpenPartialHomeomorph.open_target.mem_nhds d.target_zero)] with
      y hy hty hmemy
    have hflow : g.flow γ.period (d.slice y) =
        d.toOpenPartialHomeomorph.symm (γ.period - τmap y, Pmap y) := by
      change g.flow γ.period (d.slice y) = d.invFun (γ.period - τmap y, Pmap y)
      rw [hty]
      change g.flow γ.period (d.slice y) = g.flow (γ.period - τmap y) (d.slice (Pmap y))
      rw [hy, ← (g.flow).map_add', sub_add_cancel]
    have hproj : d.project (g.flow γ.period (d.slice y)) = Pmap y := by
      rw [hflow]; exact congrArg Prod.snd (d.toOpenPartialHomeomorph.right_inv hmemy)
    exact hproj.symm
  have hPdiff_d : DifferentiableAt ℝ (d.poincare γ.period) 0 :=
    hPdiff.congr_of_eventuallyEq hPmap_eq.symm
  have hdet_d : LinearMap.det (fderiv ℝ (d.poincare γ.period) 0).toLinearMap = 1 := by
    rw [hPmap_eq.symm.fderiv_eq]
    exact Planar.det_eq_one_of_alternating Ω hΩ_ne (by simpa using hΩ_pres)
  have hhyp_d :
      ∀ z : ℂ, Planar.Multiplier (fderiv ℝ (d.poincare γ.period) 0).toLinearMap z → ‖z‖ ≠ 1 :=
    fun z hz ↦ hhyp z ((g.hasMultiplier_iff hper_pt ⟨hd_reg, hPdiff_d⟩).mpr hz)
  obtain ⟨a, b, ha0, ha1, hb1, ha_eig, hb_eig⟩ := Planar.real_saddle_pair hdet_d hhyp_d
  have hab : a ≠ b := fun h ↦ by rw [h] at ha1; linarith
  obtain ⟨L₁, hL₁⟩ := Planar.eigenbasis hab ha_eig hb_eig
  have hd1_reg : (d.linearChange L₁).Regular (IB).tangent (fun w : g.Sphere ↦ (w.val : TM)) :=
    hd_reg.linearChange L₁
  have hdiag1 : DiagonalSaddle ((d.linearChange L₁).poincare γ.period) := by
    refine ⟨a, b, ha0, ha1, hb1, fun v ↦ ?_⟩
    rw [d.linearChange_deriv L₁ hPdiff_d]
    change L₁.symm ((fderiv ℝ (d.poincare γ.period) 0) (L₁ v)) = (a * v.1, b * v.2)
    have h1 := hL₁ v
    change (fderiv ℝ (d.poincare γ.period) 0) (L₁ v) = L₁ (a * v.1, b * v.2) at h1
    rw [h1, L₁.symm_apply_apply]
  obtain ⟨e₀, Fp₀, Fc₀, hsl₀, hFp₀, hFp₀_ev, hFc₀, hFc₀_ev⟩ :=
    exists_smooth_surface_flowBox g γ.point
  have he₀_reg : e₀.Regular (IB).tangent (fun w : g.Sphere ↦ (w.val : TM)) :=
    ⟨hsl₀.self_of_nhds.mdifferentiableAt (by simp), Fp₀,
      hFp₀.self_of_nhds.mdifferentiableAt (by simp), hFp₀_ev⟩
  obtain ⟨hpoinc₀_nhds, _⟩ :=
    contDiffAt_poincare_of_smooth_flowBox g hper_pt e₀ hsl₀ hFp₀ hFp₀_ev hFc₀ hFc₀_ev
  obtain ⟨L₂, hdiag2⟩ := hd1_reg.diagonalize he₀_reg hper_pt hdiag1
    (hpoinc₀_nhds.self_of_nhds.differentiableAt (by simp))
  let D := constant_sectionFamily_of_flowBox g γ.point e₀ Fp₀ Fc₀ L₂ hsl₀ hFp₀ hFp₀_ev hFc₀ hFc₀_ev
  have hD_slice0 : ∀ s : ℝ, D.slice s 0 = γ.point := fun _ ↦ by
    change e₀.slice (L₂ 0) = γ.point; rw [map_zero, e₀.slice_zero]
  have hD_per : D.Periodic (fun _ ↦ γ.period) :=
    ⟨contDiffAt_const, γ.period_pos,
      Eventually.of_forall fun s ↦ by rw [hD_slice0 s]; exact hper_pt⟩
  have hD_ret :
      D.returns (fun _ ↦ γ.period) 0 =ᶠ[𝓝 (0 : P)] (e₀.linearChange L₂).poincare γ.period := by
    have hL₂_t : Tendsto (fun y : P ↦ L₂ y) (𝓝 0) (𝓝 0) := by
      simpa only [map_zero] using (L₂.continuous.continuousAt (x := (0 : P))).tendsto
    have hfl : Tendsto (fun y : P ↦ g.flow γ.period (e₀.slice (L₂ y))) (𝓝 (0 : P)) (𝓝 γ.point) :=
      (e₀.end_tendsto hper_pt).comp hL₂_t
    filter_upwards [hfl.eventually hFp₀_ev] with y hy
    change L₂.symm (Fp₀ (g.flow γ.period (e₀.slice (L₂ y))).val) =
      L₂.symm (e₀.project (g.flow γ.period (e₀.slice (L₂ y))))
    rw [hy]
  have hD_diag : DiagonalSaddle (D.returns (fun _ ↦ γ.period) 0) := by
    obtain ⟨a', b', ha'0, ha'1, hb'1, hder⟩ := hdiag2
    exact ⟨a', b', ha'0, ha'1, hb'1, fun v ↦ by rw [hD_ret.fderiv_eq]; exact hder v⟩
  by_cases ho : q ∈ g.flow.orbit γ.point
  · obtain ⟨t, ht⟩ := ho; change g.flow t γ.point = q at ht
    obtain ⟨w, h0, hc, _, hgerm⟩ := hD_per.branch_graph hD_diag
    obtain ⟨hloc⟩ := (D.local_branch w h0 hc hgerm).self_of_nhds
      (congrArg (fun u : ℝ × ℝ × ℝ ↦ u.2.2) (D.sheetRead_center w h0))
    have hloc' :
        EmbeddedFlow.BranchCoordinates (geodesicEmbeddedFlow g) (fun _ ↦ γ.point) γ.point := by
      simpa only [hD_slice0] using hloc
    have hback : g.flow (-t) q = γ.point := by
      rw [← ht, ← (g.flow).map_add', neg_add_cancel, (g.flow).map_zero']
    exact hloc'.transport (x := q) (t := -t) hback
  · have hcoord := hD_per.coordinates hD_diag (by rwa [hD_slice0 0]) (by rwa [hD_slice0 0])
    simpa only [hD_slice0] using hcoord

omit [Fact (finrank ℝ B = 2)] in
private theorem stableGerm_of_diag_nhds (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) (q : g.Sphere) (rev : Bool)
    (h_app_q : Approaches (if rev then g.flow.reverse else g.flow) γ.point q atTop)
    {a : ℝ → ℝ → M} {b : ℝ → g.Sphere}
    (hb_flow : ∀ᶠ s in 𝓝 (0 : ℝ), ∀ t : ℝ, liftedCurve (B := B) (a s) t = (g.flow t (b s)).val)
    (ha_diag : ∀ U : Set (TM × TM), IsOpen U → (∀ z : TM, (z, z) ∈ U) →
      ∀ᶠ s in 𝓝 (0 : ℝ), ∀ t : ℝ,
        ((if rev then (atBot : Filter ℝ) else atTop) = atTop ∧ 0 ≤ t ∨
         (if rev then (atBot : Filter ℝ) else atTop) = atBot ∧ t ≤ 0) →
        (liftedCurve (B := B) (a s) t,
          liftedCurve (B := B) (fun t ↦ g.base (g.flow t q)) t) ∈ U) :
    StableGerm (if rev then g.flow.reverse else g.flow) γ.point b := by
  have _ : CompactSpace g.Sphere := g.sphere_compact
  let φ : Flow ℝ g.Sphere := if rev then g.flow.reverse else g.flow
  intro U hU
  rw [mem_nhdsSet_iff_exists] at hU
  obtain ⟨U₀, hU₀_open, hU₀_sub, hU₀_le⟩ := hU
  have hK_compact : IsCompact (φ.orbit γ.point) := by
    have h1 : IsCompact (g.flow.orbit γ.point) := compact_periodic_orbit γ
    have h2 : φ.orbit γ.point = g.flow.orbit γ.point := by
      cases rev
      · rfl
      · ext x; constructor
        · rintro ⟨t, ht⟩; change g.flow (-t) γ.point = x at ht; exact ⟨-t, ht⟩
        · rintro ⟨t, ht⟩; change g.flow t γ.point = x at ht
          exact ⟨-t, show g.flow (-(-t)) γ.point = x by rw [neg_neg, ht]⟩
    rwa [h2]
  obtain ⟨W_S, Z_S, hW_S_open, hZ_S_open, hK_sub_WS, hU₀c_sub_ZS, hdisj⟩ :=
    normal_separation hK_compact.isClosed hU₀_open.isClosed_compl
      (Set.disjoint_compl_right_iff_subset.mpr hU₀_sub)
  obtain ⟨V, hV_open, hVU⟩ := isOpen_induced_iff.mp hU₀_open
  obtain ⟨VZ, hVZ_open, hVZU⟩ := isOpen_induced_iff.mp hZ_S_open
  let S_cl : Set TM := range (Subtype.val : g.Sphere → TM)
  have hS_closed : IsClosed S_cl := (isCompact_range continuous_subtypeVal).isClosed
  let U_diag : Set (TM × TM) := (V ×ˢ V) ∪ (VZ ×ˢ VZ) ∪ (S_clᶜ ×ˢ S_clᶜ)
  have hU_diag_open : IsOpen U_diag :=
    ((hV_open.prod hV_open).union (hVZ_open.prod hVZ_open)).union
      (hS_closed.isOpen_compl.prod hS_closed.isOpen_compl)
  have hU_diag_refl : ∀ z : TM, (z, z) ∈ U_diag := fun z ↦ by
    by_cases hz : z ∈ S_cl
    · obtain ⟨x, rfl⟩ := hz
      by_cases hx : x ∈ U₀
      · have hxV : x.val ∈ V := by rwa [← Set.mem_preimage, hVU]
        exact Or.inl (Or.inl ⟨hxV, hxV⟩)
      · have hxZ : x ∈ Z_S := hU₀c_sub_ZS hx
        have hxVZ : x.val ∈ VZ := by rwa [← Set.mem_preimage, hVZU]
        exact Or.inl (Or.inr ⟨hxVZ, hxVZ⟩)
    · exact Or.inr ⟨hz, hz⟩
  have hdiag_s := ha_diag U_diag hU_diag_open hU_diag_refl
  obtain ⟨T₀, hT₀⟩ := Filter.eventually_atTop.mp (h_app_q (hW_S_open.mem_nhdsSet.mpr hK_sub_WS))
  refine ⟨max T₀ 0, ?_⟩
  obtain ⟨_, hlift_q⟩ := unitLine_of_flow g q
  filter_upwards [hdiag_s, hb_flow] with s hs hfl
  intro t ht
  have ht_0 : 0 ≤ t := (le_max_right _ _).trans ht
  have hqt : φ t q ∈ W_S := hT₀ t ((le_max_left _ _).trans ht)
  have hpair : ((φ t (b s)).val, (φ t q).val) ∈ U_diag := by
    cases rev
    · have h1 := hs t (Or.inl ⟨rfl, ht_0⟩)
      simpa only [φ, Bool.false_eq_true, ↓reduceIte, hfl t, hlift_q t] using h1
    · have h1 := hs (-t) (Or.inr ⟨rfl, neg_nonpos.mpr ht_0⟩)
      simpa only [φ, ↓reduceIte, Flow.reverse, hfl (-t), hlift_q (-t)] using h1
  rcases hpair with (⟨hV1, _⟩ | ⟨_, hVZ2⟩) | ⟨_, hnotS⟩
  · exact hU₀_le (hVU ▸ hV1)
  · exact absurd (show φ t q ∈ Z_S from hVZU ▸ hVZ2) (Set.disjoint_left.mp hdisj hqt)
  · exact absurd ⟨φ t q, rfl⟩ hnotS

omit [Fact (finrank ℝ B = 2)] in
/-- Lift a `tangentBranch` curve `a : ℝ → ℝ → M` (for either `atTop` or `atBot`) into a
`BranchCurve` on `g.Sphere` for `g.flow` (when `atTop`) or `g.flow.reverse` (when `atBot`). -/
private theorem branchCurve_of_tangentBranch (g : SmoothMetric B M)
    (γ : g.flow.PeriodicTrajectory) (q : g.Sphere) (rev : Bool)
    (h_app_q : Approaches (if rev then g.flow.reverse else g.flow) γ.point q atTop)
    (v : B × B) (a : ℝ → ℝ → M) (ha0 : a 0 = fun t ↦ g.base (g.flow t q))
    (ha_cd : ContDiffAt ℝ 1 (velCoord (B := B) (g.base (g.flow 0 q)) ∘ a) 0)
    (ha_deriv : deriv (velCoord (B := B) (g.base (g.flow 0 q)) ∘ a) 0 = v)
    (ha_ev : ∀ᶠ s in 𝓝 (0 : ℝ), UnitLine g (a s) ∧
      Tendsto (liftedCurve (B := B) (a s)) (if rev then atBot else atTop)
        (𝓝ˢ (range (liftedCurve (B := B) (fun t ↦ g.base (g.flow t γ.point))))) ∧
      a s 0 ∈ (chartAt B (g.base (g.flow 0 q))).source)
    (ha_diag : ∀ U : Set (TM × TM), IsOpen U → (∀ z : TM, (z, z) ∈ U) →
      ∀ᶠ s in 𝓝 (0 : ℝ), ∀ t : ℝ,
        ((if rev then (atBot : Filter ℝ) else atTop) = atTop ∧ 0 ≤ t ∨
         (if rev then (atBot : Filter ℝ) else atTop) = atBot ∧ t ≤ 0) →
        (liftedCurve (B := B) (a s) t,
          liftedCurve (B := B) (fun t ↦ g.base (g.flow t q)) t) ∈ U) :
    ∃ b : ℝ → g.Sphere,
      BranchCurve (IB).tangent (fun w : g.Sphere ↦ (w.val : TM))
        (if rev then g.flow.reverse else g.flow) γ.point q b ∧
      deriv (extChartAt (IB).tangent ⟨q.val.proj, 0⟩ ∘ fun s ↦ (b s).val) 0 = v := by
  classical
  let φ : Flow ℝ g.Sphere := if rev then g.flow.reverse else g.flow
  let b : ℝ → g.Sphere := fun s ↦
    if h : UnitLine g (a s) then (flow_of_unitLine g h).choose else q
  have hb_flow :
      ∀ᶠ s in 𝓝 (0 : ℝ), ∀ t : ℝ, liftedCurve (B := B) (a s) t = (g.flow t (b s)).val := by
    filter_upwards [ha_ev] with s hs t
    simp only [b, hs.1, ↓reduceDIte]; exact ((flow_of_unitLine g hs.1).choose_spec t).1
  have hb0 : b 0 = q := by
    have h0 := hb_flow.self_of_nhds 0; rw [ha0] at h0
    have hq0 := (unitLine_of_flow g q).2 0; rw [(g.flow).map_zero'] at h0 hq0
    exact Subtype.ext (h0.symm.trans hq0)
  have hbase0 : g.base (g.flow 0 q) = q.val.proj := by rw [(g.flow).map_zero']; rfl
  have hb_chart_ev : (extChartAt (IB).tangent ⟨q.val.proj, 0⟩ ∘ fun s ↦ (b s).val) =ᶠ[𝓝 (0 : ℝ)]
      (velCoord (B := B) (g.base (g.flow 0 q)) ∘ a) := by
    filter_upwards [ha_ev, hb_flow] with s hs hfl
    have h0 := hfl 0; rw [(g.flow).map_zero'] at h0
    have h1 := extChartAt_tangent_liftedCurve (B := B) (c := a s) (t := 0)
      (a := (⟨q.val.proj, 0⟩ : TM)) rfl
      ((hs.1.1 0).mdifferentiableAt (by simp)) (by rw [← hbase0]; exact hs.2.2)
    simp only [Function.comp_apply, ← h0, h1, velCoord, hbase0]
  have hb_md : MDifferentiableAt 𝓘(ℝ) (IB).tangent (fun s ↦ (b s).val) 0 := by
    let a₀ : TM := ⟨q.val.proj, 0⟩
    have hsymm : ContMDiffAt 𝓘(ℝ, B × B) (IB).tangent ∞ (extChartAt (IB).tangent a₀).symm
        (extChartAt (IB).tangent a₀ q.val) :=
      (contMDiffOn_extChartAt_symm (I := (IB).tangent) (x := a₀)).contMDiffAt
        ((isOpen_extChartAt_target (I := (IB).tangent) a₀).mem_nhds
          ((extChartAt (IB).tangent a₀).map_source (by
            rw [extChartAt_source]
            exact (TangentBundle.mem_chart_source_iff a₀ q.val).2 (mem_chart_source B _))))
    have hcomp : ContMDiffAt 𝓘(ℝ) (IB).tangent 1
        (fun s ↦ (extChartAt (IB).tangent a₀).symm (extChartAt (IB).tangent a₀ (b s).val)) 0 :=
      (hsymm.of_le (by norm_num : (1 : WithTop ℕ∞) ≤ ∞)).comp_of_eq
        (contMDiffAt_iff_contDiffAt.mpr (ha_cd.congr_of_eventuallyEq hb_chart_ev)) (by rw [hb0])
    have hev : (fun s ↦ (b s).val) =ᶠ[𝓝 (0 : ℝ)]
        (fun s ↦ (extChartAt (IB).tangent a₀).symm (extChartAt (IB).tangent a₀ (b s).val)) := by
      filter_upwards [ha_ev, hb_flow] with s hs hfl
      have h0 := hfl 0; rw [(g.flow).map_zero'] at h0
      have hmem : (b s).val ∈ (extChartAt (IB).tangent a₀).source := by
        rw [extChartAt_source]; refine (TangentBundle.mem_chart_source_iff _ _).2 ?_
        rw [(congrArg TotalSpace.proj h0.symm : (b s).val.proj = a s 0), ← hbase0]; exact hs.2.2
      exact ((extChartAt (IB).tangent a₀).left_inv hmem).symm
    exact (hcomp.congr_of_eventuallyEq hev).mdifferentiableAt one_ne_zero
  have hb_cont : ContinuousAt b 0 :=
    (show Topology.IsInducing (Subtype.val : g.Sphere → TM) from ⟨rfl⟩).continuousAt_iff.mpr
      hb_md.continuousAt
  have horb_img : range (liftedCurve (B := B) (fun t ↦ g.base (g.flow t γ.point))) =
      Subtype.val '' φ.orbit γ.point := by
    obtain ⟨_, hlift_γ⟩ := unitLine_of_flow g γ.point
    ext z; simp only [mem_range, mem_image, Flow.orbit]; constructor
    · rintro ⟨t, rfl⟩; rw [hlift_γ t]; cases rev
      · exact ⟨g.flow t γ.point, ⟨t, rfl⟩, rfl⟩
      · exact ⟨g.flow t γ.point,
          ⟨-t, show g.flow (-(-t)) γ.point = g.flow t γ.point by rw [neg_neg]⟩, rfl⟩
    · rintro ⟨w, ⟨t, ht⟩, rfl⟩; cases rev
      · change g.flow t γ.point = w at ht; exact ⟨t, by rw [hlift_γ t, ht]⟩
      · change g.flow (-t) γ.point = w at ht; exact ⟨-t, by rw [hlift_γ (-t), ht]⟩
  have hb_app : ∀ᶠ s in 𝓝 (0 : ℝ), Approaches φ γ.point (b s) atTop := by
    filter_upwards [ha_ev, hb_flow] with s hs hfl
    have hweak : Tendsto (fun t ↦ (g.flow t (b s)).val) (if rev then atBot else atTop)
        (𝓝ˢ (Subtype.val '' φ.orbit γ.point)) := by
      have heq : (fun t ↦ (g.flow t (b s)).val) = liftedCurve (B := B) (a s) :=
        funext fun t ↦ (hfl t).symm
      rw [heq, ← horb_img]; exact hs.2.1
    have hweak_φ :
        Tendsto (fun t ↦ (φ t (b s)).val) atTop (𝓝ˢ (Subtype.val '' φ.orbit γ.point)) := by
      cases rev
      · exact hweak
      · exact hweak.comp tendsto_neg_atTop_atBot
    rw [Approaches, Filter.tendsto_iff_forall_eventually_mem]; intro U hU
    rw [mem_nhdsSet_iff_exists] at hU; obtain ⟨U₀, hU₀_open, hU₀_sub, hU₀_le⟩ := hU
    obtain ⟨V, hV_open, hVU⟩ := isOpen_induced_iff.mp hU₀_open
    have hV_sub : Subtype.val '' φ.orbit γ.point ⊆ V := by
      rintro _ ⟨w, hw, rfl⟩; exact show w ∈ Subtype.val ⁻¹' V by rw [hVU]; exact hU₀_sub hw
    filter_upwards [hweak_φ (hV_open.mem_nhdsSet.mpr hV_sub)] with t ht
    exact hU₀_le (hVU ▸ ht)
  exact ⟨b, ⟨hb0, hb_cont, hb_md, hb_app,
    stableGerm_of_diag_nhds g γ q rev h_app_q hb_flow ha_diag⟩,
    by rw [hb_chart_ev.deriv_eq, ha_deriv]⟩

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] in
private theorem sphere_curve_velocity_mem_ker (g : SmoothMetric B M) (q : g.Sphere)
    (α : ℝ → g.Sphere) (hα0 : α 0 = q)
    (hα_cd : ContMDiffAt 𝓘(ℝ) (IB).tangent 1 (fun t : ℝ ↦ (α t).val) 0) :
    let a₀ : TM := ⟨q.val.proj, 0⟩
    let ch := extChartAt (IB).tangent a₀
    fderiv ℝ (fun w : B × B ↦ chartComponents g q.val.proj w.1 w.2 w.2) (ch q.val)
      (deriv (ch ∘ fun t : ℝ ↦ (α t).val) 0) = 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ : NormedAddCommGroup (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let _ : NormedAddCommGroup (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedAddCommGroup
  let _ : NormedSpace ℝ (B →L[ℝ] B →L[ℝ] ℝ) := ContinuousLinearMap.toNormedSpace
  let a₀ : TM := ⟨q.val.proj, 0⟩
  let ch := extChartAt (IB).tangent a₀
  let N : B × B → ℝ := fun w ↦ chartComponents g q.val.proj w.1 w.2 w.2
  have hα_ch : ContDiffAt ℝ 1 (ch ∘ fun t : ℝ ↦ (α t).val) 0 := by
    have h1 : ContMDiffAt (IB).tangent 𝓘(ℝ, B × B) 1 ch (α 0).val :=
      contMDiffAt_extChartAt' (I := (IB).tangent) (x := a₀) (n := 1)
        (by rw [hα0]; exact (TangentBundle.mem_chart_source_iff _ _).2 (mem_chart_source B _))
    exact contMDiffAt_iff_contDiffAt.mp (h1.comp (0 : ℝ) hα_cd)
  have hN_diff : DifferentiableAt ℝ N (ch q.val) := by
    have hG_cd : ContDiffAt ℝ 1 (chartComponents g q.val.proj) (ch q.val).1 := by
      have hmem : (ch q.val).1 ∈ (extChartAt IB q.val.proj).target := by
        rw [extChartAt_target]
        exact ⟨(chartAt B q.val.proj).map_source (mem_chart_source B q.val.proj), mem_range_self _⟩
      exact ((g.toNondegenerateMetric.contDiffOn_chartMetric q.val.proj).contDiffAt
        ((isOpen_extChartAt_target (I := IB) q.val.proj).mem_nhds hmem)).of_le (by simp)
    exact (((hG_cd.comp (ch q.val) contDiffAt_fst).clm_apply contDiffAt_snd).clm_apply
      contDiffAt_snd).differentiableAt one_ne_zero
  have hα_const : (fun t : ℝ ↦ N (ch (α t).val)) =ᶠ[𝓝 (0 : ℝ)] fun _ ↦ (1 : ℝ) := by
    have hmem : ∀ᶠ t : ℝ in 𝓝 (0 : ℝ), (α t).val.proj ∈ (chartAt B q.val.proj).source :=
      ((FiberBundle.continuous_proj B (TangentSpace IB)).continuousAt.comp
        hα_cd.continuousAt).preimage_mem_nhds
          ((chartAt B q.val.proj).open_source.mem_nhds
            (show (α 0).val.proj ∈ (chartAt B q.val.proj).source by
              rw [hα0]; exact mem_chart_source B q.val.proj))
    filter_upwards [hmem] with t ht
    have hcm := g.toNondegenerateMetric.chartMetric_extChartAt_apply (x₀ := q.val.proj)
      (show (α t).val.proj ∈ (extChartAt IB q.val.proj).source by rw [extChartAt_source]; exact ht)
    have hbase : (α t).val.proj ∈ (trivializationAt B (TangentSpace IB) q.val.proj).baseSet := by
      rw [TangentBundle.trivializationAt_baseSet]; exact ht
    have hsymm :=
      (trivializationAt B (TangentSpace IB) q.val.proj).symm_apply_apply_mk hbase (α t).val.snd
    change chartComponents g q.val.proj (chartAt B q.val.proj (α t).val.proj)
      ((trivializationAt B (TangentSpace IB) q.val.proj (α t).val).2)
      ((trivializationAt B (TangentSpace IB) q.val.proj (α t).val).2) = 1
    change g.toNondegenerateMetric.chartMetric q.val.proj
      (extChartAt IB q.val.proj (α t).val.proj) _ _ = 1
    rw [hcm, hsymm, g.toNondegenerateMetric_apply]
    change inner ℝ (α t).val.snd (α t).val.snd = 1
    rw [real_inner_self_eq_norm_sq, (α t).2, one_pow]
  have hcomp := (hα0.symm ▸ hN_diff.hasFDerivAt).comp_hasDerivAt 0
    (hα_ch.differentiableAt one_ne_zero).hasDerivAt
  have hzero :=
    (hcomp.congr_of_eventuallyEq hα_const.symm).unique (hasDerivAt_const (0 : ℝ) (1 : ℝ))
  simpa [hα0, N, ch, a₀] using hzero

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
private theorem approaches_liftedCurve_orbit (g : SmoothMetric B M) (p q : g.Sphere)
    {l : Filter ℝ} (hq : Approaches g.flow p q l) :
    Tendsto (liftedCurve (B := B) (fun t ↦ g.base (g.flow t q))) l
      (𝓝ˢ (range (liftedCurve (B := B) (fun t ↦ g.base (g.flow t p))))) := by
  obtain ⟨_, hlift_p⟩ := unitLine_of_flow g p
  obtain ⟨_, hlift_q⟩ := unitLine_of_flow g q
  have h1 : liftedCurve (B := B) (fun t ↦ g.base (g.flow t q)) = fun t ↦ (g.flow t q).val :=
    funext hlift_q
  have h2 : range (liftedCurve (B := B) (fun t ↦ g.base (g.flow t p))) =
      Subtype.val '' g.flow.orbit p := by
    ext z; simp only [mem_range, mem_image, Flow.orbit]; constructor
    · rintro ⟨t, ht⟩; exact ⟨g.flow t p, ⟨t, rfl⟩, by rw [← hlift_p t, ht]⟩
    · rintro ⟨w, ⟨t, ht⟩, rfl⟩; change g.flow t p = w at ht; exact ⟨t, by rw [hlift_p t, ht]⟩
  rw [h1, h2, Filter.tendsto_iff_forall_eventually_mem]; intro U hU
  rw [mem_nhdsSet_iff_exists] at hU; obtain ⟨U₀, hU₀_open, hU₀_sub, hU₀_le⟩ := hU
  have hpre : Subtype.val ⁻¹' U₀ ∈ 𝓝ˢ (g.flow.orbit p) :=
    (hU₀_open.preimage continuous_subtypeVal).mem_nhdsSet.mpr fun w hw ↦ hU₀_sub ⟨w, hw, rfl⟩
  exact Filter.Eventually.mono (hq hpre) fun t ht ↦ hU₀_le ht

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M]
  [SecondCountableTopology M] in
private theorem hasDerivAt_normal_along_sphere_curve (g : SmoothMetric B M) (q : g.Sphere)
    (F : TM → ℝ) (hF_md : MDifferentiableAt (IB).tangent 𝓘(ℝ) F q.val)
    (η : ℝ → g.Sphere) (vel : B × B) (hη0 : η 0 = q)
    (hη_md : MDifferentiableAt 𝓘(ℝ) (IB).tangent (fun s ↦ (η s).val) 0)
    (hη_der : deriv (extChartAt (IB).tangent (⟨q.val.proj, 0⟩ : TM) ∘ fun s ↦ (η s).val) 0 = vel) :
    let a₀ : TM := ⟨q.val.proj, 0⟩
    let ch := extChartAt (IB).tangent a₀
    HasDerivAt (F ∘ (fun x : g.Sphere ↦ (x.val : TM)) ∘ η)
      (fderiv ℝ (F ∘ ch.symm) (ch q.val) vel) 0 := by
  let a₀ : TM := ⟨q.val.proj, 0⟩
  let ch := extChartAt (IB).tangent a₀
  let Fch : B × B → ℝ := F ∘ ch.symm
  have hq_mem : q.val ∈ ch.source := by
    rw [extChartAt_source]
    exact (TangentBundle.mem_chart_source_iff _ _).2 (mem_chart_source B q.val.proj)
  have hFch_diff : DifferentiableAt ℝ Fch (ch q.val) := by
    have hsymm : MDifferentiableAt 𝓘(ℝ, B × B) (IB).tangent ch.symm (ch q.val) :=
      ((contMDiffOn_extChartAt_symm (I := (IB).tangent) (x := a₀) (n := ∞)).contMDiffAt
        ((isOpen_extChartAt_target (I := (IB).tangent) a₀).mem_nhds
          (ch.map_source hq_mem))).mdifferentiableAt (by simp)
    have hF_md' : MDifferentiableAt (IB).tangent 𝓘(ℝ) F (ch.symm (ch q.val)) := by
      simpa [ch.left_inv hq_mem] using hF_md
    exact mdifferentiableAt_iff_differentiableAt.mp (hF_md'.comp (ch q.val) hsymm)
  have hch_md : MDifferentiableAt (IB).tangent 𝓘(ℝ, B × B) ch (η 0).val := by
    have hmem0 : (η 0).val ∈ (chartAt (ModelProd B B) a₀).source := by
      rw [hη0]; exact (TangentBundle.mem_chart_source_iff _ _).2 (mem_chart_source B q.val.proj)
    exact (contMDiffAt_extChartAt' (I := (IB).tangent) (x := a₀) (n := 1) hmem0).mdifferentiableAt
      one_ne_zero
  have hch_diff : DifferentiableAt ℝ (ch ∘ fun s ↦ (η s).val) 0 :=
    mdifferentiableAt_iff_differentiableAt.mp (hch_md.comp (0 : ℝ) hη_md)
  have hcomp : HasDerivAt (Fch ∘ ch ∘ fun s ↦ (η s).val) (fderiv ℝ Fch (ch q.val) vel) 0 := by
    have h1 := (show HasFDerivAt Fch (fderiv ℝ Fch (ch q.val)) (ch (η 0).val) by
      rw [hη0]; exact hFch_diff.hasFDerivAt).comp_hasDerivAt 0 hch_diff.hasDerivAt
    rwa [hη_der] at h1
  have hev : (F ∘ (fun x : g.Sphere ↦ (x.val : TM)) ∘ η) =ᶠ[𝓝 (0 : ℝ)]
      (Fch ∘ ch ∘ fun s ↦ (η s).val) := by
    have hmem : ∀ᶠ s : ℝ in 𝓝 (0 : ℝ), (η s).val ∈ ch.source :=
      hη_md.continuousAt.preimage_mem_nhds
        ((isOpen_extChartAt_source (I := (IB).tangent) a₀).mem_nhds (by rwa [hη0]))
    filter_upwards [hmem] with s hs
    simp only [Function.comp_apply, Fch, ch.left_inv hs]
  exact hcomp.congr_of_eventuallyEq hev

private theorem hyperbolic_external_data (g : SmoothMetric B M)
    (hret : ∀ c : ℝ → M, UnitLine g c → ∀ T : ℝ, 0 < T → Function.Periodic c T →
      ∃ (s : (Fin 2 → ℝ) → ℝ → M) (F : (Fin 2 → ℝ) → (Fin 2 → ℝ)), SectionReturn g c T s F)
    (η : g.flow.PeriodicTrajectory) (hhyp_η : g.HyperbolicReturn η.point η.period) :
    let cη : ℝ → M := fun t ↦ g.base (g.flow t η.point)
    UnitLine g cη ∧ ∃ T : ℝ, 0 < T ∧ Function.Periodic cη T ∧
      ∃ (s : (Fin 2 → ℝ) → ℝ → M) (F : (Fin 2 → ℝ) → (Fin 2 → ℝ)),
        SectionReturn g cη T s F ∧ ∀ z : ℂ, EigenVec F z → ‖z‖ ≠ 1 := by
  intro cη
  obtain ⟨hul_η, _⟩ := unitLine_of_flow g η.point
  have hper_η : Function.Periodic cη η.period := fun t ↦
    congrArg (fun x : g.Sphere ↦ x.val.proj) (η.periodic t)
  obtain ⟨s, Fη, hsr_η⟩ := hret cη hul_η η.period η.period_pos hper_η
  obtain ⟨e₀, Fp₀, Fc₀, hsl₀, hFp₀, hFp₀_ev, hFc₀, hFc₀_ev⟩ :=
    exists_smooth_surface_flowBox g η.point
  have hper_pt : g.flow η.period η.point = η.point := by
    simpa [zero_add, (g.flow).map_zero'] using η.periodic 0
  obtain ⟨_, _, _, _, _, _, _, _, _, _, _, hspec⟩ :=
    sectionReturn_conjugacy g hper_pt hsr_η e₀ hsl₀ hFp₀ hFp₀_ev hFc₀ hFc₀_ev
  exact ⟨hul_η, η.period, η.period_pos, hper_η, s, Fη, hsr_η,
    fun z hz ↦ hhyp_η z ((hspec z).mp hz)⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
private theorem branchCoordinates_normal_arc_deriv (g : SmoothMetric B M)
    {p q : g.Sphere}
    (D : EmbeddedFlow.BranchCoordinates (geodesicEmbeddedFlow g) (fun _ ↦ p) q) :
    HasDerivAt (D.normal 0 ∘ (fun w : g.Sphere ↦ (w.val : TM)) ∘ D.arc (0, (0, 1)) 0) 1 0 := by
  have hc : Continuous (fun t : ℝ ↦ ((0 : ℝ), D.origin + t • ((0 : ℝ), ((0 : ℝ), (1 : ℝ))))) :=
    by fun_prop
  have ht : Tendsto (fun t : ℝ ↦ ((0 : ℝ), D.origin + t • ((0 : ℝ), ((0 : ℝ), (1 : ℝ)))))
      (𝓝 (0 : ℝ)) (𝓝 (0, D.origin)) := by simpa using hc.continuousAt.tendsto (x := (0 : ℝ))
  have hev : (D.normal 0 ∘ (fun w : g.Sphere ↦ (w.val : TM)) ∘ D.arc (0, (0, 1)) 0) =ᶠ[𝓝 (0 : ℝ)]
      id := by
    filter_upwards [ht.eventually D.encode] with t ht_enc
    change (D.read 0 (D.back 0 (D.origin + t • (0, (0, 1)))).val).2.2 = t
    rw [ht_enc]; change (D.read 0 q.val).2.2 + t * 1 = t; rw [D.zero]; ring
  exact (hasDerivAt_id (0 : ℝ)).congr_of_eventuallyEq hev

/-- Main Step 4 bridge: from `externalGenericJets` return & transversality data at `n = 1`,
`g.TransverseIntersections` holds (including identical periodic orbits and on-orbit `q`). -/
theorem transverseIntersections_of_external (g : SmoothMetric B M)
    (hret : ∀ c : ℝ → M, UnitLine g c → ∀ T : ℝ, 0 < T → Function.Periodic c T →
      ∃ (s : (Fin 2 → ℝ) → ℝ → M) (F : (Fin 2 → ℝ) → (Fin 2 → ℝ)), SectionReturn g c T s F)
    (htrans : ∀ c b d : ℝ → M,
      (UnitLine g c ∧ ∃ T : ℝ, 0 < T ∧ Function.Periodic c T ∧
        ∃ (s : (Fin 2 → ℝ) → ℝ → M) (F : (Fin 2 → ℝ) → (Fin 2 → ℝ)),
          SectionReturn g c T s F ∧ ∀ z : ℂ, EigenVec F z → ‖z‖ ≠ 1) →
      (UnitLine g b ∧ ∃ T : ℝ, 0 < T ∧ Function.Periodic b T ∧
        ∃ (s : (Fin 2 → ℝ) → ℝ → M) (F : (Fin 2 → ℝ) → (Fin 2 → ℝ)),
          SectionReturn g b T s F ∧ ∀ z : ℂ, EigenVec F z → ‖z‖ ≠ 1) →
      UnitLine g d →
      Tendsto (liftedCurve (B := B) d) atTop (𝓝ˢ (range (liftedCurve (B := B) c))) →
      Tendsto (liftedCurve (B := B) d) atBot (𝓝ˢ (range (liftedCurve (B := B) b))) →
      ∀ v : B × B,
        fderiv ℝ (fun w : B × B ↦ chartComponents g (d 0) w.1 w.2 w.2)
          (velCoord (B := B) (d 0) d) v = 0 →
        ∃ u w : B × B,
          (∃ a : ℝ → ℝ → M, a 0 = d ∧ ContDiffAt ℝ 1 (velCoord (B := B) (d 0) ∘ a) 0 ∧
            deriv (velCoord (B := B) (d 0) ∘ a) 0 = u ∧
            (∀ᶠ s in 𝓝 0, UnitLine g (a s) ∧
              Tendsto (liftedCurve (B := B) (a s)) atTop (𝓝ˢ (range (liftedCurve (B := B) c))) ∧
              a s 0 ∈ (chartAt B (d 0)).source) ∧
            ∀ U : Set (TM × TM), IsOpen U → (∀ z : TM, (z, z) ∈ U) →
              ∀ᶠ s in 𝓝 0, ∀ t : ℝ,
                ((atTop : Filter ℝ) = atTop ∧ 0 ≤ t ∨ (atTop : Filter ℝ) = atBot ∧ t ≤ 0) →
                (liftedCurve (B := B) (a s) t, liftedCurve (B := B) d t) ∈ U) ∧
          (∃ a : ℝ → ℝ → M, a 0 = d ∧ ContDiffAt ℝ 1 (velCoord (B := B) (d 0) ∘ a) 0 ∧
            deriv (velCoord (B := B) (d 0) ∘ a) 0 = w ∧
            (∀ᶠ s in 𝓝 0, UnitLine g (a s) ∧
              Tendsto (liftedCurve (B := B) (a s)) atBot (𝓝ˢ (range (liftedCurve (B := B) b))) ∧
              a s 0 ∈ (chartAt B (d 0)).source) ∧
            ∀ U : Set (TM × TM), IsOpen U → (∀ z : TM, (z, z) ∈ U) →
              ∀ᶠ s in 𝓝 0, ∀ t : ℝ,
                ((atBot : Filter ℝ) = atTop ∧ 0 ≤ t ∨ (atBot : Filter ℝ) = atBot ∧ t ≤ 0) →
                (liftedCurve (B := B) (a s) t, liftedCurve (B := B) d t) ∈ U) ∧
          v = u + w) :
    g.TransverseIntersections := by
  intro γ δ hhyp_γ hhyp_δ q hq_top hq_bot
  obtain ⟨D⟩ := exists_branchCoordinates_of_hyperbolic g γ hhyp_γ q hq_top
  let F : TM → ℝ := D.normal 0
  obtain ⟨hF_md, hann⟩ := D.annihilates.self_of_nhds D.zero
  let α : ℝ → g.Sphere := D.arc (0, (0, 1)) 0
  have hα0 : α 0 = q := D.arc_zero (0, (0, 1))
  have hα_cd : ContMDiffAt 𝓘(ℝ) (IB).tangent 1 (fun t : ℝ ↦ (α t).val) 0 :=
    (D.smooth_arc (0, (0, 1))).comp (0 : ℝ)
      (contMDiffAt_iff_contDiffAt.mpr (contDiffAt_const.prodMk contDiffAt_id))
  have hF_α := branchCoordinates_normal_arc_deriv g D
  let a₀ : TM := ⟨q.val.proj, 0⟩; let ch := extChartAt (IB).tangent a₀
  let c : ℝ → M := fun t ↦ g.base (g.flow t γ.point)
  let b : ℝ → M := fun t ↦ g.base (g.flow t δ.point)
  let d : ℝ → M := fun t ↦ g.base (g.flow t q)
  have hd0 : d 0 = q.val.proj := by dsimp [d]; rw [(g.flow).map_zero']; rfl
  obtain ⟨hul_d, hlift_d⟩ := unitLine_of_flow g q
  have hvel_d : velCoord (B := B) (d 0) d = ch q.val := by
    have h0 := hlift_d 0; rw [(g.flow).map_zero'] at h0
    have h1 := extChartAt_tangent_liftedCurve (B := B) (c := d) (t := 0) (a := a₀) rfl
      ((hul_d.1 0).mdifferentiableAt (by simp)) (by rw [hd0]; exact mem_chart_source B q.val.proj)
    rw [h0] at h1; simpa [velCoord, hd0, ch, a₀] using h1.symm
  let v₀ : B × B := deriv (ch ∘ fun t : ℝ ↦ (α t).val) 0
  have hv₀_ker : fderiv ℝ (fun w : B × B ↦ chartComponents g (d 0) w.1 w.2 w.2)
      (velCoord (B := B) (d 0) d) v₀ = 0 := by
    rw [hvel_d, hd0]; exact sphere_curve_velocity_mem_ker g q α hα0 hα_cd
  obtain ⟨u, w, ⟨a_u, hau0, hau_cd, hau_der, hau_ev, hau_diag⟩,
    ⟨a_w, haw0, haw_cd, haw_der, haw_ev, haw_diag⟩, hv₀_eq⟩ :=
    htrans c b d (hyperbolic_external_data g hret γ hhyp_γ)
      (hyperbolic_external_data g hret δ hhyp_δ) hul_d
      (approaches_liftedCurve_orbit g γ.point q hq_top)
      (approaches_liftedCurve_orbit g δ.point q hq_bot) v₀ hv₀_ker
  obtain ⟨c_u, hc_u, hcu_der⟩ :=
    branchCurve_of_tangentBranch g γ q false hq_top u a_u hau0 hau_cd hau_der hau_ev hau_diag
  have hq_rev : Approaches g.flow.reverse δ.point q atTop := by
    have horb : g.flow.reverse.orbit δ.point = g.flow.orbit δ.point := by
      ext x; constructor
      · rintro ⟨t, ht⟩; change g.flow (-t) δ.point = x at ht; exact ⟨-t, ht⟩
      · rintro ⟨t, ht⟩; change g.flow t δ.point = x at ht
        exact ⟨-t, show g.flow (-(-t)) δ.point = x by rw [neg_neg, ht]⟩
    rw [Approaches, horb]; exact hq_bot.comp tendsto_neg_atTop_atBot
  obtain ⟨c_w, hc_w, hcw_der⟩ :=
    branchCurve_of_tangentBranch g δ q true hq_rev w a_w haw0 haw_cd haw_der haw_ev haw_diag
  let Fch : B × B → ℝ := F ∘ ch.symm
  have hLF_v0 : fderiv ℝ Fch (ch q.val) v₀ = 1 :=
    (hasDerivAt_normal_along_sphere_curve g q F hF_md α v₀ hα0
      (hα_cd.mdifferentiableAt one_ne_zero) rfl).unique hF_α
  have hLF_u : fderiv ℝ Fch (ch q.val) u = 0 :=
    (hasDerivAt_normal_along_sphere_curve g q F hF_md c_u u hc_u.1 hc_u.2.2.1
      hcu_der).unique (hann c_u hc_u)
  have hLF_w : fderiv ℝ Fch (ch q.val) w = 1 := by
    have hadd : fderiv ℝ Fch (ch q.val) v₀ =
        fderiv ℝ Fch (ch q.val) u + fderiv ℝ Fch (ch q.val) w := by rw [hv₀_eq, map_add]
    linarith
  have hFw : HasDerivAt (F ∘ (fun x : g.Sphere ↦ (x.val : TM)) ∘ c_w) 1 0 := by
    have h := hasDerivAt_normal_along_sphere_curve g q F hF_md c_w w hc_w.1 hc_w.2.2.1 hcw_der
    change HasDerivAt (F ∘ (fun x : g.Sphere ↦ (x.val : TM)) ∘ c_w)
      (fderiv ℝ Fch (ch q.val) w) 0 at h
    rwa [hLF_w] at h
  exact ⟨F, hF_md, hann, c_w, hc_w, 1, one_ne_zero, hFw⟩

end TransverseIntersectionsBridge

end GrassmannianYangyang.Library.Dynamics
