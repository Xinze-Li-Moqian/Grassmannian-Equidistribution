module

public import Grassmannian.Geometry.Jacobi.Index
public import Grassmannian.Geometry.UnitTangentBundle.Surface
public import Grassmannian.Dynamics.Hyperbolicity.KupkaSmale
public import Grassmannian.MeasureTheory.InvariantMeasures.SurfaceLaws
public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Dynamics.Hyperbolicity.HasMultiplier
public import Grassmannian.Geometry.Riemannian.AnalyticMetric
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.PositivePart
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Saturation
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.StableChart
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Crossings
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.ZeroGerm
import Grassmannian.Paper.Theorem_1_3.Proposition_4_2.Continuation
import Grassmannian.Paper.Preliminaries.LiouvilleAdmissible
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Calculus.Deriv.Inverse
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.MeasureTheory.Group.Integral

/-! # Rigidity from a negative index test and a transverse homoclinic -/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set Bundle
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Distributions RealInnerProductSpace
open scoped Grassmannian.SmoothMetric
open Grassmannian Grassmannian.Surface
open Grassmannian.Microlocal

namespace Grassmannian.Surfaces

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

variable [IsManifold 𝓘(ℝ, B) ω M] (g : SmoothMetric B M)
  (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (ha : g.IsAnalytic)

local notation "S" => UnitSphere g
local notation "Plane" => ℝ × ℝ
local notation "Φ" => geodesicFlow g
local notation "E" => WithLp 2 (B × ℝ)
local notation "L" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)
local notation "IB" => 𝓘(ℝ, B)
local notation "R" => RiemannianBundle (fun x : M ↦ TangentSpace IB x)
local notation "RA" => IsContMDiffRiemannianBundle IB ω B (fun x : M ↦ TangentSpace IB x)
local notation "RS" => IsContMDiffRiemannianBundle IB ∞ B (fun x : M ↦ TangentSpace IB x)
local notation "D" => (S → ℂ) → ℂ

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
/-- Translating the test and the marked parameter together leaves the normal index unchanged. -/
private theorem negative_test_translate (z : S) (b : ℝ → ℝ) (t : ℝ)
    (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hn : Grassmannian.SmoothMetric.normalIndex g z b < 0) :
    ContDiff ℝ ∞ (fun s ↦ b (s+t)) ∧ HasCompactSupport (fun s ↦ b (s+t)) ∧
      Grassmannian.SmoothMetric.normalIndex g (Φ t z) (fun s ↦ b (s+t)) < 0 := by
  refine ⟨hs.comp (contDiff_id.add contDiff_const), hc.comp_homeomorph (Homeomorph.addRight t), ?_⟩
  have hindex : Grassmannian.SmoothMetric.normalIndex g (Φ t z) (fun s ↦ b (s+t)) = Grassmannian.SmoothMetric.normalIndex g z b := by
    simp only [Grassmannian.SmoothMetric.normalIndex, deriv_comp_add_const, ← (Φ).map_add]
    exact integral_add_right_eq_self
      (fun s ↦ (deriv b s)^2 - g.scalarCurvature (baseProjection g (Φ s z)) / 2 * b s^2) t
  exact hindex.trans_lt hn

private theorem regular_near_orbit {u : D} (p : S) (b : ℝ → ℝ)
    (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b) (hn : Grassmannian.SmoothMetric.normalIndex g p b < 0)
    (hdist : letI : R := ⟨g.toRiemannianMetric⟩; IsDistribution o u)
    (hloc : ∀ (z : S) (b : ℝ → ℝ), ContDiff ℝ ∞ b → HasCompactSupport b →
      Grassmannian.SmoothMetric.normalIndex g z b < 0 → ∃ (V : Set S) (f : S → ℂ), IsOpen V ∧ z ∈ V ∧
        AnalyticRep g o ha u V f) :
    ∃ (V : Set S) (f : S → ℂ), IsOpen V ∧ (Φ).orbit p ⊆ V ∧
      AnalyticRep g o ha u V f := by
  have hpatch (t : ℝ) := negative_test_translate g p b t hs hc hn
  choose V f hV hp hf using fun t : ℝ ↦
    hloc (Φ t p) (fun s ↦ b (s+t)) (hpatch t).1 (hpatch t).2.1 (hpatch t).2.2
  obtain ⟨F, hF⟩ := analyticRep_iUnion g o ha hdist hV hf
  refine ⟨⋃ t, V t, F, isOpen_iUnion hV, ?_, hF⟩
  rintro z ⟨t, rfl⟩
  exact mem_iUnion.mpr ⟨t, hp t⟩

private theorem analytic_on_slice {u : D} {W : Set S} {F : S → ℂ} {p : S}
    (hF : AnalyticRep g o ha u W F) (hp : p ∈ W) (e : FlowCoordinates (Φ) p Plane)
    (he : ContMDiffAt 𝓘(ℝ,Plane) (IB).tangent ω (fun y ↦ (e.slice y).val) 0) :
    AnalyticAt ℝ (F ∘ e.slice) 0 := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  let c : AngularFrame o ω := AngularFrame.atPoint o p
  have hpc : p ∈ c.source := AngularFrame.mem_atPoint o p
  have hread := c.analytic_read L hpc
  have hcoord : AnalyticAt ℝ (c.chart L ∘ e.slice) 0 := by
    have hcomp := (show ContMDiffAt (IB).tangent 𝓘(ℝ,E) ω (c.read L) (e.slice 0).val
      from by simpa only [e.slice_zero] using hread).comp 0 he
    exact (contMDiffAt_iff_contDiffAt.mp hcomp).analyticAt
  have hcomp := (hF.2 c p ⟨hp, hpc⟩).comp_of_eq hcoord
    (by simp only [Function.comp_apply, e.slice_zero])
  refine hcomp.congr ?_
  have hsource : ∀ᶠ y in 𝓝 (0 : Plane), e.slice y ∈ c.source :=
    e.continuousAt_slice.preimage_mem_nhds (c.open_source.mem_nhds (by simpa only [e.slice_zero]))
  filter_upwards [hsource] with y hy
  simp only [Function.comp_apply, (c.chart L).left_inv hy]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M]
  [BorelSpace M] [ConnectedSpace M] [IsManifold 𝓘(ℝ, B) ω M] in
private theorem slice_zero_from_crossings {p : S} {F : S → ℂ} {c : ℂ}
    (e : FlowCoordinates (Φ) p Plane) (hF : AnalyticAt ℝ (F ∘ e.slice) 0)
    (hc : ∀ z, Approaches (Φ) p z atBot → F z = c)
    {x : ℕ → ℝ} (hx : Tendsto x atTop (𝓝 0))
    (hcross : ∀ n, x n ≠ 0 ∧ ∃ d : ℝ → Plane, ContDiffAt ℝ 1 d 0 ∧
      d 0 = (x n, 0) ∧ (deriv d 0).2 ≠ 0 ∧
      ∀ᶠ t in 𝓝 (0 : ℝ), Approaches (Φ) p (e.slice (d t)) atBot) :
    ∀ᶠ y in 𝓝 (0 : Plane), F (e.slice y) = c := by
  let H : Plane → ℂ := fun y ↦ F (e.slice y) - c
  have hHan : AnalyticAt ℝ H 0 := hF.sub analyticAt_const
  have hx' : Tendsto x atTop (𝓝[≠] (0 : ℝ)) :=
    tendsto_nhdsWithin_iff.mpr ⟨hx, Eventually.of_forall (fun n ↦ (hcross n).1)⟩
  have harc (n : ℕ) : H (x n, 0) = 0 ∧
      (x n, 0) ∈ closure {w : Plane | w.2 ≠ 0 ∧ H w = 0} := by
    obtain ⟨_, d, hd, hd0, hdne, hdapp⟩ := hcross n
    have hdval : ∀ᶠ t in 𝓝 (0 : ℝ), H (d t) = 0 :=
      hdapp.mono fun t ht ↦ sub_eq_zero.mpr (hc _ ht)
    have hval0 := hdval.self_of_nhds
    rw [hd0] at hval0
    refine ⟨hval0, ?_⟩
    have hd' := hd.differentiableAt (by simp)
    have hd₂ : HasDerivAt (fun t ↦ (d t).2) (deriv d 0).2 0 :=
      (ContinuousLinearMap.snd ℝ ℝ ℝ).hasFDerivAt.comp_hasDerivAt 0 hd'.hasDerivAt
    have hne : ∀ᶠ t in 𝓝[≠] (0 : ℝ), (d t).2 ≠ 0 := hd₂.eventually_ne hdne
    have ht : Tendsto d (𝓝[≠] (0 : ℝ)) (𝓝 (d 0)) :=
      hd.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
    have hmem : ∀ᶠ t in 𝓝[≠] (0 : ℝ), d t ∈ {w : Plane | w.2 ≠ 0 ∧ H w = 0} :=
      hne.and (hdval.filter_mono nhdsWithin_le_nhds)
    have hp := mem_closure_of_tendsto ht hmem
    simpa only [hd0] using hp
  have hax : AnalyticAt ℝ (fun s : ℝ ↦ H (s,0)) 0 := by
    exact hHan.comp_of_eq (analyticAt_id.prod analyticAt_const) rfl
  have haxis : ∀ᶠ s in 𝓝 (0 : ℝ), H (s,0) = 0 :=
    hax.frequently_zero_iff_eventually_zero.mp
      (hx'.frequently ((Eventually.of_forall fun n ↦ (harc n).1).frequently))
  have hcl : ∃ᶠ s in 𝓝[≠] (0 : ℝ), (s,0) ∈ closure {w : Plane | w.2 ≠ 0 ∧ H w = 0} :=
    hx'.frequently ((Eventually.of_forall fun n ↦ (harc n).2).frequently)
  exact (zeroGerm H hHan haxis hcl).mono fun _ hy ↦ sub_eq_zero.mp hy

private theorem constant_rep_near_center {u : D} {W : Set S} {F : S → ℂ} {p : S} {c : ℂ}
    (hW : IsOpen W) (hp : p ∈ W) (hF : AnalyticRep g o ha u W F)
    (hinv : ∀ z ∈ W, ∀ t : ℝ, F (Φ t z) = F z) (e : FlowCoordinates (Φ) p Plane)
    (hslice : ∀ᶠ y in 𝓝 (0 : Plane), F (e.slice y) = c) :
    ∃ V : Set S, IsOpen V ∧ p ∈ V ∧ AnalyticRep g o ha u V (fun _ ↦ c) := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  have heW : ∀ᶠ y in 𝓝 (0 : Plane), e.slice y ∈ W :=
    e.continuousAt_slice.preimage_mem_nhds (hW.mem_nhds (by simpa only [e.slice_zero]))
  have hpr : Tendsto e.project (𝓝 p) (𝓝 0) := by
    simpa only [e.project_center] using e.continuousAt_project.tendsto
  have hconst : ∀ᶠ z in 𝓝 p, z ∈ W ∧ F z = c := by
    filter_upwards [hW.mem_nhds hp, e.flow_slice, hpr.eventually heW,
      hpr.eventually hslice] with z hz hflow hzW hzC
    exact ⟨hz, hflow ▸ (hinv _ hzW (e.clock z)).trans hzC⟩
  obtain ⟨V, hV, hVo, hpV⟩ := _root_.mem_nhds_iff.mp hconst
  refine ⟨V, hVo, hpV, ⟨fun z _ ↦ smoothTest_const c z, ?_⟩,
    fun _ _ _ ↦ analyticAt_const⟩
  intro ψ hψ hsupp
  rw [hF.1.2 ψ hψ (hsupp.trans fun _ h ↦ (hV h).1)]
  refine integral_congr_ae (Eventually.of_forall fun z ↦ ?_)
  change F z * ψ z = c * ψ z
  by_cases hz : z ∈ V
  · rw [(hV hz).2]
  · rw [image_eq_zero_of_notMem_tsupport (fun h ↦ hz (hsupp h)), mul_zero, mul_zero]

/-- Analytic rigidity from a marked saddle, a negative compact test, and a transverse homoclinic. -/
theorem analyticRigidity
    (ha : g.IsAnalytic) (o : TauCeti.Manifold.Orientation 𝓘(ℝ,B) M (Fin 2))
    (a : MarkedOrbit g) (b : ℝ → ℝ) (hs : ContDiff ℝ ∞ b) (hc : HasCompactSupport b)
    (hm : g.HyperbolicReturn a.point a.period ∧
        Grassmannian.SmoothMetric.normalIndex g a.point b < 0 ∧
        g.HasTransverseHomoclinic a.point) :
    admissible g = {liouville g} := by
  let : R := ⟨g.toRiemannianMetric⟩
  let : RA := ha.bundle
  refine subset_antisymm ?_ (singleton_subset_iff.mpr (liouvilleMemAdmissible g))
  intro μ hμ
  obtain ⟨u, hpart, hexp, hpos, hnear⟩ := positivePart g o ha μ hμ
  obtain ⟨V, f, hVo, horb, hf⟩ :=
    regular_near_orbit g o ha a.point b hs hc hm.2.1 hexp.1 hnear
  let W := ⋃ t : ℝ, Φ t '' V
  obtain ⟨F, hF, happroach⟩ := Grassmannian.Surfaces.saturation g o ha u a V f
    hexp.1 hexp.2.1 hVo horb hf
  let c := f a.point
  have hW : IsOpen W := isOpen_iUnion fun t ↦ ((Φ).toHomeomorph t).isOpenMap V hVo
  have hpV := horb (Flow.mem_orbit_self (Φ) a.point)
  have hp : a.point ∈ W := mem_iUnion.mpr ⟨0, a.point, hpV, Flow.map_zero_apply _ _⟩
  obtain ⟨e, he⟩ := stableChart g ha a hm.1
  obtain ⟨x, _, hx, hcross⟩ := crossings g ha a hm.1 hm.2.2 e he
  have han := analytic_on_slice g o ha hF hp e he.2.2.1
  have hzero := slice_zero_from_crossings g e han (fun z hz ↦ (happroach z (Or.inr hz)).2)
    hx hcross
  have hinv := saturation_flow_invariant g o ha hexp.1 hexp.2.1 hVo hF
  obtain ⟨U, hU, hpU, hUrep⟩ := constant_rep_near_center g o ha hW hp hF hinv e hzero
  exact mem_singleton_iff.mpr ((Grassmannian.Surfaces.continuation g o ha μ hμ u c U hpart
    (fun d v hl z ξ hz hw ↦ (hpos d v hl z ξ hz hw).2.1) hU ⟨a.point, hpU⟩ hUrep).2.1)

end Grassmannian.Surfaces
