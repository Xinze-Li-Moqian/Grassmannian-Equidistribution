module

public import Grassmannian.Paper.Preliminaries.OrbitContinuation
import all Grassmannian.Paper.Preliminaries.Persistence
import all Grassmannian.Paper.Preliminaries.MarkedOrbits
import Grassmannian.Dynamics.Flow.NondegenerateContinuation
import Grassmannian.Dynamics.StableManifold.ParameterInverse
import TauCeti.Analysis.Calculus.ImplicitFunction.FixedPoint

/-! A fixed transverse disk gives existence and uniqueness of nearby
nondegenerate marks. Sequence interpolation transfers this property to
the metric topology, and the compact closed graph gives continuity. -/

@[expose] public noncomputable section

open Filter Set Topology
open scoped Manifold ContDiff Topology

namespace Grassmannian

variable {N : Type*} [TopologicalSpace N]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {H : Type*} [TopologicalSpace H]
  {Z : Type*} [TopologicalSpace Z] [ChartedSpace H Z]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

namespace EmbeddedFlow

local notation "P" => ℝ × ℝ
local notation "W" => ℝ × P

section FixedDisk

variable {B : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [CompleteSpace B]

private theorem fixed_section_of_disk (F : EmbeddedFlow I j φ) {p : N} (A : Z → B)
    (ha : ContMDiffAt I 𝓘(ℝ,B) 1 A (j p))
    {U : Set N} (hu : U ∈ 𝓝 p) (hi : InjOn (A ∘ j) U)
    (L : W ≃L[ℝ] B) (ht : HasDerivAt (fun t ↦ A (j (φ 0 t p))) (L (1,0)) (0 : ℝ))
    (S : P → N) (h0 : S 0 = p) (hs : ContMDiffAt 𝓘(ℝ,P) I 1 (j ∘ S) 0)
    (he : ∀ᶠ y in 𝓝 0, A (j (S y)) = A (j p) + L (0,y)) :
    ∃ D : SectionFamily (I := I) (j := j) (φ := φ) F,
      D.slice 0 0 = p ∧ (∀ s y, D.slice s y = S y) := by
  let K := fun s : ℝ ↦ fun w : W ↦ A (j (φ s w.1 (S w.2)))
  have hk0 : K 0 0 = A (j p) := by simp [K,h0]
  have hsl : Tendsto S (𝓝 0) (𝓝 p) := by
    rw [← h0]
    exact F.embedding.tendsto_nhds_iff.mpr hs.continuousAt.tendsto
  have hk : ContDiffAt ℝ 1 (Function.uncurry K) 0 := by
    have hf : ContMDiffAt 𝓘(ℝ,ℝ × W) 𝓘(ℝ) 1 Prod.fst 0 :=
      contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst
    have h := F.smooth_comp hf
      (contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd.fst) (x := fun v : ℝ × W ↦ S v.2.2)
      (hs.comp_of_eq (x := (0 : ℝ × W)) (contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd.snd) rfl)
    exact contMDiffAt_iff_contDiffAt.mp (ha.comp_of_eq h (by simp [h0]))
  have hd : HasFDerivAt (K 0) L.toContinuousLinearMap 0 := by
    have h : ContDiffAt ℝ 1 (K 0) 0 :=
      hk.comp (0 : W) (contDiffAt_const.prodMk contDiffAt_id)
    apply flowBox_derivative L (h.differentiableAt one_ne_zero)
    · simpa only [K,h0] using ht
    · rw [hk0]
      simpa only [K,Flow.map_zero,id_eq] using he
  obtain ⟨π,hπ,hc,hg⟩ := parameter_inverse hk hk0 hd
  have hae : Tendsto (A ∘ j) (𝓝 p) (𝓝 (A (j p))) :=
    ha.continuousAt.tendsto.comp F.embedding.continuous.continuousAt.tendsto
  let read : ℝ → Z → W := fun s z ↦ π (s,A z)
  have hr : ContMDiffAt (𝓘(ℝ).prod I) 𝓘(ℝ,W) 1 (Function.uncurry read) (0,j p) :=
    (contMDiffAt_iff_contDiffAt.mpr hc).comp_of_eq
      (contMDiffAt_fst.prodMk_space (ha.comp (0,j p) contMDiffAt_snd)) rfl
  have enc : ∀ᶠ v : ℝ × W in 𝓝 0, read v.1 (j (φ v.1 v.2.1 (S v.2.2))) = v.2 := by
    have hh : Tendsto (Function.uncurry K) (𝓝 0) (𝓝 (A (j p))) := by
      rw [← hk0]
      exact hk.continuousAt.tendsto
    have hh' := (continuousAt_fst.tendsto.prodMk_nhds hh).prodMk_nhds
      continuousAt_snd.tendsto
    exact (hh'.eventually hg).mono fun _ h ↦ h.mp rfl
  have dec : ∀ᶠ v : ℝ × N in 𝓝 (0,p),
      φ v.1 (read v.1 (j v.2)).1 (S (read v.1 (j v.2)).2) = v.2 := by
    have hh : Tendsto (fun v : ℝ × N ↦ (v.1,A (j v.2))) (𝓝 (0,p)) (𝓝 (0,A (j p))) :=
      continuousAt_fst.tendsto.prodMk_nhds (hae.comp continuousAt_snd.tendsto)
    have hpr : Tendsto (fun v : ℝ × N ↦ read v.1 (j v.2)) (𝓝 (0,p)) (𝓝 0) := by
      rw [← hπ]
      exact hc.continuousAt.tendsto.comp hh
    have ha' := F.tendsto_comp continuousAt_fst.tendsto (continuousAt_fst.tendsto.comp hpr)
      (hsl.comp (continuousAt_snd.tendsto.comp hpr))
    change Tendsto _ _ (𝓝 (φ 0 0 p)) at ha'
    rw [Flow.map_zero_apply] at ha'
    filter_upwards [(hh.prodMk_nhds hpr).eventually hg,ha' hu,
      continuousAt_snd.preimage_mem_nhds hu] with v hv hvu hu'
    exact hi hvu hu' (hv.mpr rfl)
  let D : SectionFamily F := {
    slice := fun _ ↦ S
    read := read
    smooth_slice := hs.comp_of_eq (x := (0 : W)) (contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd) rfl
    smooth_read := by rwa [h0]
    encode := enc
    decode := by rwa [h0] }
  exact ⟨D, h0, fun _ _ ↦ rfl⟩

end FixedDisk

private theorem fixed_section_of_flowCoordinates (F : EmbeddedFlow I j φ) {p : N}
    (e : FlowCoordinates (φ 0) p P) (A : Z → W)
    (ha : ContMDiffAt I 𝓘(ℝ,W) 1 A (j p))
    (he : e.toOpenPartialHomeomorph =ᶠ[𝓝 p] (A ∘ j))
    (hs : ContMDiffAt 𝓘(ℝ,P) I 1 (j ∘ e.slice) 0) :
    ∃ D : SectionFamily F, D.slice 0 0 = p ∧ (∀ s y, D.slice s y = e.slice y) := by
  let U := e.source ∩ {x | e.toOpenPartialHomeomorph x = A (j x)}
  have hu : U ∈ 𝓝 p := inter_mem (e.open_source.mem_nhds e.mem) he
  have hi : InjOn (A ∘ j) U := by
    intro x hx y hy h
    exact e.toOpenPartialHomeomorph.injOn hx.1 hy.1 (hx.2.trans (h.trans hy.2.symm))
  refine F.fixed_section_of_disk A ha hu hi (ContinuousLinearEquiv.refl ℝ W) ?_
    e.slice e.slice_zero hs ?_
  · have ht : Tendsto (fun t : ℝ ↦ (t,(0 : P))) (𝓝 0) (𝓝 0) :=
      tendsto_id.prodMk_nhds tendsto_const_nhds
    have hp : Tendsto (fun t : ℝ ↦ φ 0 t p) (𝓝 0) (𝓝 p) := by
      have hc : Continuous (fun t : ℝ ↦ φ 0 t p) := by fun_prop
      simpa only [Flow.map_zero_apply] using hc.tendsto 0
    have hd : HasDerivAt (fun t : ℝ ↦ (t,(0 : P))) (1,0) (0 : ℝ) :=
      (hasDerivAt_id' (0 : ℝ)).prodMk (hasDerivAt_const (0 : ℝ) (0 : P))
    apply hd.congr_of_eventuallyEq
    filter_upwards [ht.eventually e.time,
      ht (e.open_target.mem_nhds e.target_zero), hp.eventually he] with t ht' ht0 hp'
    change e.toOpenPartialHomeomorph.symm (t,0) = φ 0 t (e.slice 0) at ht'
    rw [e.slice_zero] at ht'
    exact hp'.symm.trans (by rw [← ht', e.toOpenPartialHomeomorph.right_inv ht0])
  · have ht : Tendsto (fun y : P ↦ ((0 : ℝ),y)) (𝓝 0) (𝓝 0) :=
      tendsto_const_nhds.prodMk_nhds tendsto_id
    have hA : A (j p) = 0 := he.self_of_nhds.symm.trans e.center_eq
    filter_upwards [ht (e.open_target.mem_nhds e.target_zero),
      e.slice_tendsto.eventually he] with y hy hy'
    rw [hA, zero_add]
    exact hy'.symm.trans (e.toOpenPartialHomeomorph.right_inv hy)

end EmbeddedFlow
end Grassmannian

namespace Grassmannian.Surfaces.Alternative

open Bundle Filter Set TauCeti TopologicalSpace EmbeddedFlow Bundle.ContMDiffRiemannianMetric Module
open scoped ContDiff Manifold Topology TauCeti.MetricCInfty

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "G" => SmoothMetric B M
local notation "TM" => TangentBundle IB M
local notation "P" => ℝ × ℝ
local notation "Q" => P × ℝ

set_option maxHeartbeats 1000000 in
private theorem fixed_path_return (g : G) {h : ℝ → G} (h0 : h 0 = g)
    (p : g.Sphere) (t : ℝ) (ht : 0 < t) (hf : g.flow t p = p)
    (hn : g.NondegenerateReturn p t) (e : FlowCoordinates (g.radialFlow (h 0)) p P)
    (A : TM → ℝ × P)
    (ha : ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ × P) 1 A p.val)
    (he : e.toOpenPartialHomeomorph =ᶠ[𝓝 p] (A ∘ Subtype.val))
    (hs : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 1 (Subtype.val ∘ e.slice) 0)
    (F : EmbeddedFlow (IB).tangent (fun z : g.Sphere ↦ (z.val : TM))
      (fun s : ℝ ↦ g.radialFlow (h s))) :
    ∃ q : ℝ → Q, Tendsto q (𝓝 0) (𝓝 (0, t)) ∧
      (∀ᶠ s in 𝓝 0, 0 < (q s).2 ∧
        (g.radialFlow (h s)) (q s).2 (e.slice (q s).1) = e.slice (q s).1 ∧
        (h s).NondegenerateReturn (g.radial (h s) (e.slice (q s).1)) (q s).2) ∧
      ∀ᶠ w : ℝ × Q in 𝓝 (0, 0, t),
        (g.radialFlow (h w.1)) w.2.2 (e.slice w.2.1) = e.slice w.2.1 → w.2 = q w.1 := by
  let φ := fun s : ℝ ↦ g.radialFlow (h s)
  have hbase : φ 0 = g.flow := by simpa only [φ, h0] using g.radialFlow_self
  obtain ⟨D, hD, hslice⟩ := F.fixed_section_of_flowCoordinates e A ha he hs
  have hclose : φ 0 t (D.slice 0 0) = D.slice 0 0 := by rw [hbase, hD, hf]
  have hspec : ∀ d : FlowCoordinates (φ 0) (D.slice 0 0) P,
      d.Regular (IB).tangent (fun z ↦ (z.val : TM)) →
      ¬ Planar.Multiplier (fderiv ℝ (d.poincare t) 0).toLinearMap 1 := by
    rw [hD, hbase]
    exact fun d hr hm ↦ hn ⟨d, returnChart_of_regular g hf hr, hm⟩
  obtain ⟨d, hreg, hds, hdr⟩ := D.fiber.self_of_nhds
  specialize hspec d hreg
  rw [D.poincare_eq hds hdr (fun _ ↦ t)] at hspec
  obtain ⟨C, T, hC, hT, hP, hnd⟩ := SectionFamily.continue_nondegenerate ht hclose hspec
  let z := fun s : ℝ ↦ C.slice s 0
  have hz : Tendsto z (𝓝 0) (𝓝 (D.slice 0 0)) := by
    rw [← hC]
    exact C.slice_tendsto.comp (tendsto_id.prodMk_nhds tendsto_const_nhds)
  have hzcoord : Tendsto (fun s ↦ D.coords s (z s)) (𝓝 0) (𝓝 0) :=
    D.coords_tendsto.comp (tendsto_id.prodMk_nhds hz)
  let q := fun s ↦ ((D.coords s (z s)).2, T s)
  have hq : Tendsto q (𝓝 0) (𝓝 (0, t)) :=
    hzcoord.snd_nhds.prodMk_nhds (hT ▸ hP.smooth.continuousAt.tendsto)
  have hdec : ∀ᶠ s in 𝓝 0, φ s (D.coords s (z s)).1 (e.slice (q s).1) = z s := by
    filter_upwards [(tendsto_id.prodMk_nhds hz).eventually D.decode] with s hs'
    simpa only [hslice, q, id_eq, SectionFamily.coords, φ] using hs'
  have hgood : ∀ᶠ s in 𝓝 0, 0 < (q s).2 ∧
      φ s (q s).2 (e.slice (q s).1) = e.slice (q s).1 ∧
      (h s).NondegenerateReturn (g.radial (h s) (e.slice (q s).1)) (q s).2 := by
    filter_upwards [hdec, hnd, hP.derivative, hP.closes, hP.eventually_pos, C.fiber]
      with s hdec' hn' hd hfix hp hsec
    obtain ⟨e', he', hsl, heq⟩ := hsec
    have hnz : (h s).NondegenerateReturn (g.radial (h s) (z s)) (T s) := by
      apply radial_nondegenerate g (h s) hfix
      refine ⟨e', he', ?_⟩
      rw [C.poincare_eq hsl heq T]
      exact ⟨hd.1, hn'⟩
    have hcomm (a : ℝ) :
        φ s a (φ s (T s) (e.slice (q s).1)) =
          φ s (T s) (φ s a (e.slice (q s).1)) := by
      rw [← (φ s).map_add, ← (φ s).map_add, add_comm a]
    have hfixq : φ s (T s) (e.slice (q s).1) = e.slice (q s).1 := by
      apply ((φ s).toHomeomorph (D.coords s (z s)).1).injective
      change φ s _ _ = φ s _ _
      rw [hcomm, hdec', hfix]
    have hshift : (h s).flow (D.coords s (z s)).1 (g.radial (h s) (e.slice (q s).1)) =
        g.radial (h s) (z s) := by
      rw [← g.radial_forward, hdec']
    have hnq := nondegenerateReturn_flow (h s) (-(D.coords s (z s)).1) hnz
    rw [← hshift, ← (h s).flow.map_add, neg_add_cancel, Flow.map_zero_apply] at hnq
    exact ⟨hp, hfixq, hnq⟩
  let R := D.returns (fun _ ↦ t)
  have hr : R 0 0 = 0 := by
    change (D.coords 0 (φ 0 t (D.slice 0 0))).2 = 0
    rw [hclose, D.coords_center]
    rfl
  have hR : ContDiffAt ℝ 1 (Function.uncurry R) 0 := D.smooth_returns contDiffAt_const hclose
  have hDer : HasFDerivAt (R 0)
      (fderiv ℝ (Function.uncurry R) 0 ∘L ContinuousLinearMap.inr ℝ ℝ P) 0 :=
    (hR.differentiableAt one_ne_zero).hasFDerivAt.comp
      (f := ContinuousLinearMap.inr ℝ ℝ P) (0 : P) (ContinuousLinearMap.hasFDerivAt _)
  have hi := (Planar.no_one_iff_invertible (fderiv ℝ (R 0) 0)).mp hspec
  rw [hDer.fderiv] at hi
  obtain ⟨c, -, -, hroot⟩ := hR.exists_contDiffAt_and_eventually_apply_eq_iff one_ne_zero hr hi
  have hperiod (w : ℝ × Q) (hw : φ w.1 w.2.2 (e.slice w.2.1) = e.slice w.2.1) :
      φ w.1 (t - w.2.2) (D.slice w.1 w.2.1) = φ w.1 t (D.slice w.1 w.2.1) := by
    calc
      _ = φ w.1 (t - w.2.2) (φ w.1 w.2.2 (D.slice w.1 w.2.1)) := by rw [hslice, hw]
      _ = _ := by rw [← (φ w.1).map_add, sub_add_cancel]
  have henc :
      ∀ᶠ w : ℝ × Q in 𝓝 (0, 0, t),
        φ w.1 w.2.2 (e.slice w.2.1) = e.slice w.2.1 →
          D.coords w.1 (φ w.1 t (D.slice w.1 w.2.1)) = (t - w.2.2, w.2.1) := by
    have he' : Tendsto (fun w : ℝ × Q ↦ (w.1, t - w.2.2, w.2.1)) (𝓝 (0, 0, t)) (𝓝 0) := by
      have hcon : Continuous (fun w : ℝ × Q ↦ (w.1, t - w.2.2, w.2.1)) := by fun_prop
      simpa only [sub_self, Prod.mk_zero_zero] using hcon.tendsto (0, 0, t)
    filter_upwards [he'.eventually D.encode] with w hw hfix'
    change D.coords w.1 (φ w.1 (t - w.2.2) (D.slice w.1 w.2.1)) = _ at hw
    rwa [hperiod w hfix'] at hw
  have hqT : Tendsto (fun s ↦ (s, q s)) (𝓝 0) (𝓝 (0, 0, t)) :=
    tendsto_id.prodMk_nhds hq
  have hrootw : Tendsto (fun w : ℝ × Q ↦ (w.1, w.2.1)) (𝓝 (0, 0, t)) (𝓝 0) :=
    (continuous_fst.prodMk (continuous_fst.comp continuous_snd)).tendsto (0, 0, t)
  have hrootq := hrootw.comp hqT
  refine ⟨q, hq, hgood, ?_⟩
  have hcentral :
      ∀ᶠ s in 𝓝 0, D.coords s (φ s t (D.slice s (q s).1)) = (t - (q s).2, (q s).1) := by
    filter_upwards [hqT.eventually henc, hgood] with s hs hg
    exact hs hg.2.1
  filter_upwards [henc, hrootw.eventually hroot, continuous_fst.tendsto (0, 0, t) |>.eventually hcentral,
    continuous_fst.tendsto (0, 0, t) |>.eventually (hrootq.eventually hroot)] with w hw hwroot hqc hqroot hfix'
  have hw' := hw hfix'
  have hwy : R w.1 w.2.1 = w.2.1 := by
    simpa only [R, SectionFamily.returns, φ] using congrArg Prod.snd hw'
  have hqy : R w.1 (q w.1).1 = (q w.1).1 := by
    simpa only [R, SectionFamily.returns, φ] using congrArg Prod.snd hqc
  have hy : w.2.1 = (q w.1).1 := (hwroot.mp hwy).symm.trans (hqroot.mp hqy)
  have ht' : t - w.2.2 = t - (q w.1).2 := by
    rw [hy, hqc] at hw'
    exact (congrArg Prod.fst hw').symm
  exact Prod.ext hy (by linarith)


variable [Fact (finrank ℝ B = 2)] [SecondCountableTopology M]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
private theorem marked_eq (g : G) (γ δ : g.flow.PeriodicTrajectory)
    (hp : γ.point = δ.point) (hT : γ.period = δ.period) : γ = δ := by
  cases γ
  cases δ
  cases hp
  cases hT
  rfl

set_option maxHeartbeats 600000 in
omit [Fact (finrank ℝ B = 2)] in
private theorem fixed_section_interpolates (g : G) (p : g.Sphere) (t : ℝ) (ht : 0 < t)
    (hf : g.flow t p = p) (hn : g.NondegenerateReturn p t)
    (e : FlowCoordinates g.flow p P) (A : TM → ℝ × P)
    (ha : ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ × P) 1 A p.val)
    (he : e.toOpenPartialHomeomorph =ᶠ[𝓝 p] (A ∘ Subtype.val))
    (hs : ContMDiffAt 𝓘(ℝ, P) (IB).tangent 1 (Subtype.val ∘ e.slice) 0)
    {u : ℕ → G} (hu : Tendsto u atTop (@nhds G (chartCkTopology 2) g)) :
    ∃ (k : ℕ → ℕ) (q : ℕ → Q), Tendsto k atTop atTop ∧ Tendsto q atTop (𝓝 (0, t)) ∧
      (∀ᶠ n in atTop, 0 < (q n).2 ∧
        (g.radialFlow (u (k n))) (q n).2 (e.slice (q n).1) = e.slice (q n).1 ∧
        (u (k n)).NondegenerateReturn (g.radial (u (k n)) (e.slice (q n).1)) (q n).2) ∧
      ∀ (v : ℕ → Q), Tendsto v atTop (𝓝 (0, t)) →
        ∀ᶠ n in atTop, (g.radialFlow (u (k n))) (v n).2 (e.slice (v n).1) = e.slice (v n).1 →
          v n = q n := by
  obtain ⟨k, s, H, hk, hs0, hH0, hH, hC2⟩ := interpolateMetrics hu
  have hbase : g.flow = g.radialFlow (H 0) := by rw [hH0, g.radialFlow_self]
  have hfam (φ : Flow ℝ g.Sphere) (heq : g.flow = φ) :
      ∃ e' : FlowCoordinates φ p P, e'.slice = e.slice ∧
        e'.toOpenPartialHomeomorph =ᶠ[𝓝 p] (A ∘ Subtype.val) := by
    subst φ
    exact ⟨e, rfl, he⟩
  obtain ⟨e', he', hA'⟩ := hfam _ hbase
  obtain ⟨q, hq, hgood, huniq⟩ := fixed_path_return g hH0 p t ht hf hn e' A ha hA'
    (by rw [he']; exact hs) (c1RadialEmbedding g hC2)
  refine ⟨k, q ∘ s, hk, hq.comp hs0, ?_, ?_⟩
  · filter_upwards [hs0.eventually hgood] with n h
    refine ⟨h.1, by simpa only [hH, he', Function.comp_apply] using h.2.1, ?_⟩
    have hn' : (H (s n)).NondegenerateReturn (g.radial (H (s n)) (e.slice (q (s n)).1))
        (q (s n)).2 := by simpa only [he'] using h.2.2
    exact hH n ▸ hn'
  · intro v hv
    filter_upwards [(hs0.prodMk_nhds hv).eventually huniq] with n h
    simpa only [hH, he', Function.comp_apply] using h

private theorem local_solution_windows {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [FirstCountableTopology X] [FirstCountableTopology Y] {x₀ : X} {q₀ : Y}
    {Ret Good : X → Y → Prop}
    (hI : ∀ u : ℕ → X, Tendsto u atTop (𝓝 x₀) →
      ∃ (k : ℕ → ℕ) (q : ℕ → Y), Tendsto k atTop atTop ∧ Tendsto q atTop (𝓝 q₀) ∧
        (∀ᶠ n in atTop, Good (u (k n)) (q n)) ∧
        ∀ v : ℕ → Y, Tendsto v atTop (𝓝 q₀) →
          ∀ᶠ n in atTop, Ret (u (k n)) (v n) → v n = q n) :
    (∀ O : Set Y, O ∈ 𝓝 q₀ → ∀ᶠ h in 𝓝 x₀, ∃ q ∈ O, Good h q) ∧
    ∀ᶠ x : X × Y × Y in 𝓝 (x₀, q₀, q₀),
      Ret x.1 x.2.1 → Ret x.1 x.2.2 → x.2.1 = x.2.2 := by
  have hex (O : Set Y) (hO : O ∈ 𝓝 q₀) : ∀ᶠ h in 𝓝 x₀, ∃ q ∈ O, Good h q := by
    by_contra! hh
    let S := {h : X | ¬ ∃ q ∈ O, Good h q}
    have hcl : x₀ ∈ closure S := mem_closure_iff_frequently.mpr (hh.mono fun h hh' ↦ by
      rintro ⟨q, hq, hgood⟩
      exact hh' q hq hgood)
    obtain ⟨u, hu, htend⟩ := mem_closure_iff_seq_limit.mp hcl
    obtain ⟨k, q, -, hq, hgood, -⟩ := hI u htend
    obtain ⟨i, hi, hg⟩ := ((hq.eventually hO).and hgood).exists
    exact hu (k i) ⟨q i, hi, hg⟩
  have hun : ∀ᶠ x : X × Y × Y in 𝓝 (x₀, q₀, q₀),
      Ret x.1 x.2.1 → Ret x.1 x.2.2 → x.2.1 = x.2.2 := by
    by_contra! h
    let S : Set (X × Y × Y) :=
      {x | Ret x.1 x.2.1 ∧ Ret x.1 x.2.2 ∧ x.2.1 ≠ x.2.2}
    have hc : (x₀, q₀, q₀) ∈ closure S := mem_closure_iff_frequently.mpr h
    obtain ⟨u, hu, htend⟩ := mem_closure_iff_seq_limit.mp hc
    obtain ⟨k, q, hk, -, -, huniq⟩ := hI (fun n ↦ (u n).1) htend.fst_nhds
    have f₁ := huniq (fun n ↦ (u (k n)).2.1) (htend.snd_nhds.fst_nhds.comp hk)
    have f₂ := huniq (fun n ↦ (u (k n)).2.2) (htend.snd_nhds.snd_nhds.comp hk)
    obtain ⟨n, hn₁, hn₂⟩ := (f₁.and f₂).exists
    exact (hu (k n)).2.2 ((hn₁ (hu (k n)).1).trans (hn₂ (hu (k n)).2.1).symm)
  exact ⟨hex, hun⟩

private theorem continuous_of_unique_closed_graph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {K : Set Y} (hK : IsCompact K) (R : X → Y → Prop)
    (q : X → Y) (hqK : ∀ x, q x ∈ K) (hq : ∀ x, R x (q x))
    (huniq : ∀ x v, v ∈ K → R x v → v = q x)
    (hR : IsClosed {p : X × K | R p.1 p.2.val}) : Continuous q := by
  apply continuous_iff_isClosed.mpr
  intro s hclosed
  let A := K ∩ s
  let _ : CompactSpace A := isCompact_iff_compactSpace.mp (hK.inter_right hclosed)
  let f : X × A → X × K := fun p ↦ (p.1, ⟨p.2.val, p.2.property.1⟩)
  have hf : Continuous f := continuous_fst.prodMk
    ((continuous_subtypeVal.comp continuous_snd).subtype_mk _)
  let S := {p : X × A | R p.1 p.2.val}
  have hS : IsClosed S := hR.preimage hf
  have hE : q ⁻¹' s = Prod.fst '' S := by
    ext x
    constructor
    · intro hx
      exact ⟨(x, ⟨q x, hqK x, hx⟩), hq x, rfl⟩
    · rintro ⟨⟨x, v⟩, hv, rfl⟩
      change q x ∈ s
      rw [← huniq x v v.property.1 hv]
      exact v.property.2
  rw [hE]
  exact isClosedMap_fst_of_compactSpace S hS

private theorem continuous_solution_near {X Y : Type*} [TopologicalSpace X] [MetricSpace Y]
    [ProperSpace Y] (x₀ : X) (q₀ : Y) (R Good : X → Y → Prop) (hgood : ∀ x q, Good x q → R x q)
    (hzero : R x₀ q₀) {D : Set Y} (hD : D ∈ 𝓝 q₀)
    (hclosed : ∀ K : Set Y, K ⊆ D → IsClosed {p : X × K | R p.1 p.2.val})
    (hex : ∀ O : Set Y, O ∈ 𝓝 q₀ → ∀ᶠ h in 𝓝 x₀, ∃ q ∈ O, Good h q)
    (hun : ∀ᶠ x : X × Y × Y in 𝓝 (x₀, q₀, q₀),
      R x.1 x.2.1 → R x.1 x.2.2 → x.2.1 = x.2.2) :
    ∃ (U : Set X) (_ : IsOpen U) (hx₀ : x₀ ∈ U) (q : U → Y),
      Continuous q ∧ q ⟨x₀, hx₀⟩ = q₀ ∧ ∀ h : U, q h ∈ D ∧ Good h.val (q h) := by
  classical
  obtain ⟨U₁, hU₁, OO, hOO, hsub⟩ := mem_nhds_prod_iff.mp hun
  obtain ⟨O₁, hO₁, O₂, hO₂, hsub'⟩ := mem_nhds_prod_iff.mp hOO
  obtain ⟨ε, hε, hεsub⟩ := Metric.mem_nhds_iff.mp (inter_mem (inter_mem hO₁ hO₂) hD)
  let K := Metric.closedBall q₀ (ε / 2)
  have hK : IsCompact K := isCompact_closedBall _ _
  have hkW : K ⊆ (O₁ ∩ O₂) ∩ D :=
    (Metric.closedBall_subset_ball (half_lt_self hε)).trans hεsub
  have hU : U₁ ∩ {h | ∃ q ∈ K, Good h q} ∈ 𝓝 x₀ :=
    inter_mem hU₁ (hex K (Metric.closedBall_mem_nhds _ (half_pos hε)))
  obtain ⟨U, hGU, hOpen, hg⟩ := mem_nhds_iff.mp hU
  have heach (h : U) : ∃ q ∈ K, Good h.val q := (hGU h.property).2
  choose q hqK hq using heach
  have hsingle (h : U) {v : Y} (hv : v ∈ K) (hret : R h.val v) : v = q h := by
    have hpair : (v, q h) ∈ OO := hsub' ⟨(hkW hv).1.1, (hkW (hqK h)).1.2⟩
    have htriple : (h.val, v, q h) ∈ U₁ ×ˢ OO := ⟨(hGU h.property).1, hpair⟩
    exact hsub htriple hret (hgood _ _ (hq h))
  have hq0 : q ⟨x₀, hg⟩ = q₀ :=
    (hsingle ⟨x₀, hg⟩ (Metric.mem_closedBall_self (half_pos hε).le) hzero).symm
  let val := fun p : U × K ↦ ((p.1.val : X), p.2)
  have hval : Continuous val := (continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd
  have hclosedR : IsClosed {p : U × K | R p.1.val p.2.val} :=
    (hclosed K (fun y hy ↦ (hkW hy).2)).preimage hval
  exact ⟨U, hOpen, hg, q, continuous_of_unique_closed_graph hK (fun h : U ↦ R h.val) q hqK
    (fun h ↦ hgood _ _ (hq h)) (fun h v hv hr ↦ hsingle h hv hr) hclosedR, hq0,
    fun h ↦ ⟨(hkW (hqK h)).2, hq h⟩⟩

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] in
private theorem refine_smooth_neighborhood (g : G) (γ : g.flow.PeriodicTrajectory)
    (hp : γ.period = γ.primitive.period)
    (U : Set G) (hOpen : @IsOpen G (chartCkTopology 2) U) (hg : g ∈ U)
    (δ : ∀ h : U, h.val.flow.PeriodicTrajectory) (hδ0 : δ ⟨g, hg⟩ = γ)
    (hnd : ∀ h : U, h.val.NondegenerateReturn (δ h).point (δ h).period)
    (hmarkcont : @Continuous U (g.Sphere × ℝ)
      (TopologicalSpace.induced Subtype.val (chartCkTopology 2)) _
      (fun h : U ↦ (h.val.radial g (δ h).point, (δ h).period))) :
    ∃ (U' : Set G) (_ : IsOpen U') (hg' : g ∈ U') (δ' : ∀ h : U', h.val.flow.PeriodicTrajectory),
      (∀ h, (δ' h).period = (δ' h).primitive.period ∧
        h.val.NondegenerateReturn (δ' h).point (δ' h).period) ∧
      δ' ⟨g, hg'⟩ = γ ∧
      Continuous (fun h : U' ↦ (h.val.radial g (δ' h).point, (δ' h).period)) := by
  have htop : chartCInftyTopology (I := IB) (M := M) ≤ chartCkTopology 2 :=
    antitone_chartCkTopology (by simp)
  obtain ⟨W, hW, hWg, hprim⟩ := primitive_return_window g g γ hp
  have hUtop : IsOpen U := htop U hOpen
  have hid : @Continuous U U (TopologicalSpace.induced Subtype.val
      (chartCInftyTopology (I := IB) (M := M)))
      (TopologicalSpace.induced Subtype.val (chartCkTopology 2)) id :=
    continuous_def.mpr fun S hS ↦ by
      simpa only [preimage_id] using induced_mono htop S hS
  have hmarkSmooth : Continuous (fun h : U ↦ (h.val.radial g (δ h).point, (δ h).period)) :=
    @Continuous.comp U U (g.Sphere × ℝ) _
      (TopologicalSpace.induced Subtype.val (chartCkTopology 2)) _ _ _ hmarkcont hid
  have hin : Continuous (fun h : U ↦
      (h.val, h.val.radial g (δ h).point, (δ h).period)) :=
    continuous_subtypeVal.prodMk hmarkSmooth
  have hpre : IsOpen {h : U | (h.val, h.val.radial g (δ h).point, (δ h).period) ∈ W} :=
    hW.preimage hin
  obtain ⟨V, hV, heq⟩ := isOpen_induced_iff.mp hpre
  have hgv : g ∈ V := by
    change (⟨g, hg⟩ : U) ∈ Subtype.val ⁻¹' V
    rw [heq]
    change (g, g.radial g (δ ⟨g, hg⟩).point, (δ ⟨g, hg⟩).period) ∈ W
    rw [hδ0]
    exact hWg
  let U' := U ∩ V
  let hg' : g ∈ U' := ⟨hg, hgv⟩
  let inc : U' → U := fun h ↦ ⟨h.val, h.property.1⟩
  let δ' : ∀ h : U', h.val.flow.PeriodicTrajectory := fun h ↦ δ (inc h)
  refine ⟨U', hUtop.inter hV, hg', δ', ?_, hδ0, ?_⟩
  · intro h
    have hw : (inc h) ∈ {k : U | (k.val, k.val.radial g (δ k).point, (δ k).period) ∈ W} := by
      rw [← heq]
      exact h.property.2
    exact ⟨hprim h.val (δ' h) hw, hnd (inc h)⟩
  · have hc : Continuous (fun h : U' ↦ (h.val : G)) := continuous_subtypeVal
    have hinc : Continuous inc := hc.subtype_mk (fun h : U' ↦ h.property.1)
    change Continuous ((fun h : U ↦ (h.val.radial g (δ h).point, (δ h).period)) ∘ inc)
    exact hmarkSmooth.comp hinc

set_option maxHeartbeats 1600000 in
/-- The continuous primitive continuation on a neighborhood of the metric,
in the radial phase space of the initial metric. -/
theorem exists_continuous_primitive_continuation (g : G) (γ : g.flow.PeriodicTrajectory)
    (hp : γ.period = γ.primitive.period) (hnd : g.NondegenerateReturn γ.point γ.period) :
    ∃ (U : Set G) (_ : IsOpen U) (hg : g ∈ U) (δ : ∀ h : U, h.val.flow.PeriodicTrajectory),
      (∀ h, (δ h).period = (δ h).primitive.period ∧
        h.val.NondegenerateReturn (δ h).point (δ h).period) ∧
      δ ⟨g, hg⟩ = γ ∧
      Continuous (fun h : U ↦ (h.val.radial g (δ h).point, (δ h).period)) := by
  classical
  let t := γ.period
  let _ : TopologicalSpace G := chartCkTopology 2
  let _ : FirstCountableTopology G := chartC2FirstCountable (B := B) (M := M)
  obtain ⟨e, Y, a, hsl, hY, heY, ha, hea⟩ := Dynamics.exists_smooth_surface_flowBox g γ.point
  let A : TM → ℝ × P := fun z ↦ (a z, Y z)
  have hA : ContMDiffAt (IB).tangent 𝓘(ℝ, ℝ × P) 1 A γ.point.val :=
    (ha.self_of_nhds.prodMk_space hY.self_of_nhds).of_le (by simp)
  have he : e.toOpenPartialHomeomorph =ᶠ[𝓝 γ.point] (A ∘ Subtype.val) := by
    filter_upwards [hea, heY] with z hz hz'
    exact Prod.ext hz hz'
  let Q₀ : Q := (0, t)
  let Ret := fun (h : G) (q : Q) ↦
    (g.radialFlow h) q.2 (e.slice q.1) = e.slice q.1
  let Good := fun (h : G) (q : Q) ↦ 0 < q.2 ∧ Ret h q ∧
    h.NondegenerateReturn (g.radial h (e.slice q.1)) q.2
  have hp0 : Ret g Q₀ := by
    change (g.radialFlow g) t (e.slice 0) = e.slice 0
    rw [e.slice_zero, g.radialFlow_self]
    exact γ.apply_period
  have hI (u : ℕ → G) (hu : Tendsto u atTop (𝓝 g)) :=
    fixed_section_interpolates g γ.point t γ.period_pos γ.apply_period hnd e A hA he
      (hsl.self_of_nhds.of_le (by simp)) hu
  obtain ⟨hex, hun⟩ := local_solution_windows (x₀ := g) (q₀ := Q₀)
    (Ret := Ret) (Good := Good) hI
  let D := {q : Q | ((0 : ℝ), q.1) ∈ e.target}
  have hD : D ∈ 𝓝 Q₀ := by
    apply (continuous_const.prodMk continuous_fst).continuousAt.preimage_mem_nhds
    exact e.open_target.mem_nhds e.target_zero
  have hsliceCont : ContinuousOn (fun q : Q ↦ e.slice q.1) D :=
    e.toOpenPartialHomeomorph.continuousOn_symm.comp
      (continuous_const.prodMk continuous_fst).continuousOn (fun _ hx ↦ hx)
  have hclosedR (K : Set Q) (hKD : K ⊆ D) : IsClosed {p : G × K | Ret p.1 p.2.val} := by
    have hSl : Continuous (fun p : G × K ↦ e.slice p.2.val.1) :=
      hsliceCont.comp_continuous (continuous_subtypeVal.comp continuous_snd)
        (fun p ↦ hKD p.2.property)
    let f := fun p : G × K ↦ (p.1, p.2.val.2, e.slice p.2.val.1)
    have hf : Continuous f := continuous_fst.prodMk
      (((continuous_snd.comp continuous_subtypeVal).comp continuous_snd).prodMk hSl)
    have hm : Continuous (fun p : G × K ↦ (g.radialFlow p.1) p.2.val.2 (e.slice p.2.val.1)) :=
      (g.continuous_radialFlow 2 (by simp)).comp hf
    exact isClosed_eq hm hSl
  obtain ⟨U, hOpen, hg, q, hqcont, hq0, hq'⟩ :=
    continuous_solution_near g Q₀ Ret Good (fun _ _ h ↦ h.2.1) hp0 hD hclosedR hex hun
  have hq (h : U) : Good h.val (q h) := (hq' h).2
  have hqD (h : U) : q h ∈ D := (hq' h).1
  -- The numerical solution in the common section gives the actual marked orbit.
  let δ : ∀ h : U, h.val.flow.PeriodicTrajectory := fun h ↦
    ⟨g.radial h.val (e.slice (q h).1), (q h).2, (hq h).1, by
      rw [← g.radial_forward, (hq h).2.1], h.val.exists_flow_ne _⟩
  have hmarks (h : U) : h.val.radial g (δ h).point = e.slice (q h).1 :=
    (g.radial h.val).symm_apply_apply _
  have hself : g.radial g γ.point = γ.point := g.radial_self γ.point
  have hδ0 : δ ⟨g, hg⟩ = γ := by
    apply marked_eq
    · change g.radial g (e.slice (q ⟨g, hg⟩).1) = γ.point
      rw [hq0, e.slice_zero, hself]
    · exact congrArg Prod.snd hq0
  have hmarkcont : Continuous (fun h : U ↦ (h.val.radial g (δ h).point, (δ h).period)) :=
    ((hsliceCont.comp_continuous hqcont hqD).prodMk hqcont.snd).congr
      fun h ↦ Prod.ext (hmarks h).symm rfl
  exact refine_smooth_neighborhood g γ hp U hOpen hg δ hδ0 (fun h ↦ (hq h).2.2) hmarkcont

end Grassmannian.Surfaces.Alternative
