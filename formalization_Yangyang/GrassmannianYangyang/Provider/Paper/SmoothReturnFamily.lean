module

public import TauCeti.Geometry.Manifold.Orientation.Basic
public import GrassmannianYangyang.Frozen.Paper.HasMultiplier
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
import GrassmannianEquidistribution.Dynamics.StableManifold.Change
import GrassmannianEquidistribution.Dynamics.StableManifold.Variation
import GrassmannianEquidistribution.Dynamics.Flow.TransverseFrame
import GrassmannianEquidistribution.Dynamics.Flow.FlowBoxDerivative
import GrassmannianEquidistribution.Dynamics.Flow.LiftReturn
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.FamilyFlow
import TauCeti.Dynamics.Flow.Conjugacy
import TauCeti.Geometry.Manifold.ContMDiff.Sqrt
import TauCeti.Geometry.Manifold.VectorBundle.Scalar
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation
import Mathlib.Analysis.Calculus.ImplicitContDiff
import Mathlib.Topology.UniformSpace.LocallyUniformConvergence
import TauCeti.Analysis.Calculus.ImplicitFunction.FixedPoint
import TauCeti.Analysis.Normed.Operator.Banach

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric Filter MeasureTheory Module Set TopologicalSpace
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution GrassmannianEquidistribution.SmoothMetric TauCeti
open GrassmannianEquidistribution.EmbeddedFlow

local notation "Plane" => ℝ × ℝ
local notation "Box" => ℝ × Plane

private theorem smoothParameterInverse {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [CompleteSpace E] {K : ℝ → Box → E} {x : E}
    (ha : ContDiffAt ℝ ∞ (Function.uncurry K) 0) (h0 : K 0 0 = x)
    {A : Box ≃L[ℝ] E} (hd : HasFDerivAt (K 0) A.toContinuousLinearMap 0) :
    ∃ inverseRead : ℝ × E → Box, inverseRead (0, x) = 0 ∧ ContDiffAt ℝ ∞ inverseRead (0, x) ∧
      ∀ᶠ v : (ℝ × E) × Box in 𝓝 ((0, x), 0),
        K v.1.1 v.2 = v.1.2 ↔ inverseRead v.1 = v.2 := by
  let f := fun v : (ℝ × E) × Box ↦ K v.1.1 v.2 - v.1.2
  let u : (ℝ × E) × Box := ((0, x), 0)
  have hf : ContDiffAt ℝ ∞ f u :=
    (ha.comp (f := fun v : (ℝ × E) × Box ↦ (v.1.1, v.2)) u
      (contDiffAt_fst.fst.prodMk contDiffAt_snd)).sub contDiffAt_fst.snd
  have hn : (∞ : ℕ∞ω) ≠ 0 := by simp
  have hi : (fderiv ℝ f u ∘L ContinuousLinearMap.inr ℝ (ℝ × E) Box).IsInvertible := by
    have hp : HasFDerivAt (fun y : Box ↦ ((0, x), y))
        (ContinuousLinearMap.inr ℝ (ℝ × E) Box) 0 :=
      (hasFDerivAt_const ((0 : ℝ), x) (0 : Box)).prodMk (hasFDerivAt_id _)
    have hh : HasFDerivAt (fun y ↦ K 0 y - x)
        (fderiv ℝ f u ∘L ContinuousLinearMap.inr ℝ (ℝ × E) Box) 0 :=
      (hf.differentiableAt hn).hasFDerivAt.comp (0 : Box) hp
    rw [hh.unique (hd.sub_const x)]
    exact ContinuousLinearMap.isInvertible_equiv
  refine ⟨hf.implicitFunction hn hi, hf.implicitFunction_apply_self hn hi,
    hf.contDiffAt_implicitFunction hn hi, ?_⟩
  filter_upwards [hf.eventually_apply_eq_iff_implicitFunction hn hi] with v hv
  simpa only [f, u, h0, sub_self, sub_eq_zero] using hv

section FixedSection

variable {N E H Z V : Type*} [TopologicalSpace N] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [TopologicalSpace H] [TopologicalSpace Z] [ChartedSpace H Z]
  [NormedAddCommGroup V] [NormedSpace ℝ V] [CompleteSpace V]
  {I : ModelWithCorners ℝ E H} {j : N → Z} {φ : ℝ → Flow ℝ N}

private theorem smoothFixedSection (F : EmbeddedFlow I j φ) {p : N} (A : Z → V)
    (ha : ContMDiffAt I 𝓘(ℝ, V) ∞ A (j p))
    {U : Set N} (hu : U ∈ 𝓝 p) (hi : InjOn (A ∘ j) U)
    (smoothAct : ∀ (s t : ℝ) (z : N), ContMDiffAt (𝓘(ℝ).prod (𝓘(ℝ).prod I)) I ∞
      (fun w : ℝ × ℝ × Z ↦ (F.act w.1 w.2.1 w.2.2 : Z)) (s, t, j z))
    (L : Box ≃L[ℝ] V)
    (ht : HasDerivAt (fun t ↦ A (j (φ 0 t p))) (L (1, 0)) (0 : ℝ))
    (S : Plane → N) (h0 : S 0 = p)
    (hs : ContMDiffAt 𝓘(ℝ, Plane) I ∞ (j ∘ S) 0)
    (he : ∀ᶠ y in 𝓝 0, A (j (S y)) = A (j p) + L (0, y)) :
    ∃ D : SectionFamily (I := I) (j := j) (φ := φ) F, (∀ s : ℝ, D.slice s = S) ∧
      ContMDiffAt (𝓘(ℝ, ℝ).prod I) 𝓘(ℝ, Box) ∞ (fun w : ℝ × Z ↦ D.read w.1 w.2) (0, j p) := by
  let K := fun (s : ℝ) (w : Box) ↦ A (j (φ s w.1 (S w.2)))
  have hK0 : K 0 0 = A (j p) := by simp [K, h0]
  have hS : Tendsto S (𝓝 0) (𝓝 p) := by
    rw [← h0]
    exact F.embedding.tendsto_nhds_iff.mpr hs.continuousAt.tendsto
  have hK : ContDiffAt ℝ ∞ (Function.uncurry K) 0 := by
    have hcurve : ContMDiffAt 𝓘(ℝ, ℝ × Box) I ∞
        (fun v : ℝ × Box ↦ j (φ v.1 v.2.1 (S v.2.2))) 0 := by
      have hp : ContMDiffAt 𝓘(ℝ, ℝ × Box) 𝓘(ℝ, ℝ) ∞
          (fun v : ℝ × Box ↦ v.1) 0 := contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst
      have ht' : ContMDiffAt 𝓘(ℝ, ℝ × Box) 𝓘(ℝ, ℝ) ∞
          (fun v : ℝ × Box ↦ v.2.1) 0 := contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd.fst
      have hy : ContMDiffAt 𝓘(ℝ, ℝ × Box) 𝓘(ℝ, Plane) ∞
          (fun v : ℝ × Box ↦ v.2.2) 0 := contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd.snd
      have hv := (smoothAct 0 0 (S 0)).comp (0 : ℝ × Box)
        (hp.prodMk (ht'.prodMk (hs.comp_of_eq hy rfl)))
      simpa only [Function.comp_def, F.eq] using hv
    exact contMDiffAt_iff_contDiffAt.mp (ha.comp_of_eq hcurve (by simp [h0]))
  have hD : HasFDerivAt (K 0) L.toContinuousLinearMap 0 := by
    have h : ContDiffAt ℝ ∞ (K 0) 0 :=
      hK.comp (0 : Box) (contDiffAt_const.prodMk contDiffAt_id)
    apply flowBox_derivative L (h.differentiableAt (by simp))
    · simpa only [K, h0] using ht
    · rw [hK0]
      simpa only [K, Flow.map_zero, id_eq] using he
  obtain ⟨inverseRead, hπ, hπs, hπg⟩ := smoothParameterInverse hK hK0 hD
  let read : ℝ → Z → Box := fun s z ↦ inverseRead (s, A z)
  have hread : ContMDiffAt (𝓘(ℝ).prod I) 𝓘(ℝ, Box) ∞ (Function.uncurry read) (0, j p) :=
    (contMDiffAt_iff_contDiffAt.mpr hπs).comp_of_eq
      (contMDiffAt_fst.prodMk_space (ha.comp (0, j p) contMDiffAt_snd)) rfl
  have hAe : Tendsto (A ∘ j) (𝓝 p) (𝓝 (A (j p))) :=
    ha.continuousAt.tendsto.comp F.embedding.continuous.continuousAt.tendsto
  have henc : ∀ᶠ v : ℝ × Box in 𝓝 0, read v.1 (j (φ v.1 v.2.1 (S v.2.2))) = v.2 := by
    have h : Tendsto (Function.uncurry K) (𝓝 0) (𝓝 (A (j p))) :=
      hK0 ▸ hK.continuousAt.tendsto
    have harg := (continuousAt_fst.tendsto.prodMk_nhds h).prodMk_nhds continuousAt_snd.tendsto
    exact (harg.eventually hπg).mono fun _ hv ↦ hv.mp rfl
  have hdec : ∀ᶠ v : ℝ × N in 𝓝 (0, p),
      φ v.1 (read v.1 (j v.2)).1 (S (read v.1 (j v.2)).2) = v.2 := by
    have h : Tendsto (fun v : ℝ × N ↦ (v.1, A (j v.2))) (𝓝 (0, p)) (𝓝 (0, A (j p))) :=
      continuousAt_fst.tendsto.prodMk_nhds (hAe.comp continuousAt_snd.tendsto)
    have hread₀ : Tendsto (fun v : ℝ × N ↦ read v.1 (j v.2)) (𝓝 (0, p)) (𝓝 0) := by
      rw [← hπ]
      exact hπs.continuousAt.tendsto.comp h
    have hflow := F.tendsto_comp continuousAt_fst.tendsto
      (continuousAt_fst.tendsto.comp hread₀) (hS.comp (continuousAt_snd.tendsto.comp hread₀))
    change Tendsto _ _ (𝓝 (φ 0 0 p)) at hflow
    rw [Flow.map_zero_apply] at hflow
    filter_upwards [(h.prodMk_nhds hread₀).eventually hπg, hflow hu,
      continuousAt_snd.preimage_mem_nhds hu] with v hv hvu hu'
    exact hi hvu hu' (hv.mpr rfl)
  let D : SectionFamily F :=
    { slice := fun _ ↦ S
      read := read
      smooth_slice := (hs.of_le (by simp)).comp_of_eq
        (contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd) rfl
      smooth_read := by rw [h0]; exact hread.of_le (by simp)
      encode := henc
      decode := by rwa [h0] }
  exact ⟨D, fun _ ↦ rfl, hread⟩

end FixedSection

section MetricFamily

universe u v

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "TM" => TangentBundle IB M
local notation "G" => GrassmannianEquidistribution.SmoothMetric B M
local notation "SmoothFamily" => IsSmoothMetricFamilyOn (I := IB) (F := B)
  (V := fun x : M ↦ TangentSpace IB x)

-- The conjugated flow keeps the phase space fixed while the metric varies.
private def fixedSphereFlow (r h : G) : Flow ℝ r.Sphere :=
  (h.radial r).conjFlow h.flow

omit [Fact (finrank ℝ B = 2)] in
private theorem fixedSphereFlow_apply (r h : G) (t : ℝ) (z : r.Sphere) :
    fixedSphereFlow r h t z = h.radial r (h.flow t (r.radial h z)) :=
  Homeomorph.conjFlow_apply ..

private def radialMotion (r : G) (h : ℝ → G) (s t : ℝ) (z : TM) : TM :=
  r.normalizeVector (metricSprayFlow (h s) t ((h s).normalizeVector z))

omit [Fact (finrank ℝ B = 2)] in
private theorem radialMotion_apply (r : G) (h : ℝ → G) (s t : ℝ) (z : r.Sphere) :
    radialMotion r h s t z.val = (fixedSphereFlow r (h s) t z).val := by
  rw [fixedSphereFlow_apply]
  rfl

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
private theorem smoothNormalization {E H Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [TopologicalSpace H] {J : ModelWithCorners ℝ E H} [TopologicalSpace Y] [ChartedSpace H Y]
    {g : ℝ → G} {s : Y → ℝ} {f : Y → TM} {y : Y} (hg : IsSmoothMetricFamilyOn g univ)
    (hs : ContMDiffAt J 𝓘(ℝ) ∞ s y) (hf : ContMDiffAt J (IB).tangent ∞ f y)
    (hn : (f y).snd ≠ 0) :
    ContMDiffAt J (IB).tangent ∞ (fun q ↦ (g (s q)).normalizeVector (f q)) y := by
  have hc := hg.contMDiffAt_inner_comp (b := fun q ↦ (f q).proj)
    (v := fun q ↦ (f q).snd) (w := fun q ↦ (f q).snd) le_rfl hs
    (Eventually.of_forall fun _ ↦ mem_univ _) hf hf
  have hp := (g (s y)).pos _ _ hn
  exact ((hc.sqrt hp.ne').inv₀ (Real.sqrt_pos.mpr hp).ne').smul_totalSpace hf

omit [Fact (finrank ℝ B = 2)] in
private theorem radialForward (r h : G) (t : ℝ) (x : r.Sphere) :
    r.radial h (fixedSphereFlow r h t x) = h.flow t (r.radial h x) := by
  rw [fixedSphereFlow_apply]
  exact (h.radial r).symm_apply_apply _

omit [Fact (finrank ℝ B = 2)] in
private theorem radialBackward (r h : G) (t : ℝ) (x : h.Sphere) :
    h.radial r (h.flow t x) = fixedSphereFlow r h t (h.radial r x) := by
  rw [fixedSphereFlow_apply,show r.radial h (h.radial r x) = x from (h.radial r).symm_apply_apply _]

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
private theorem differentiableNormalization (r h : G) (x : h.Sphere) :
    MDifferentiableAt (IB).tangent (IB).tangent r.normalizeVector x.val :=
  (smoothNormalization (isSmoothMetricFamilyOn_const r univ)
    (contMDiffAt_const (c := (0 : ℝ))) contMDiffAt_id (h.unit_ne_zero x)).mdifferentiableAt
      (by simp)

omit [Fact (finrank ℝ B = 2)] in
private theorem hyperbolicRadialTransfer (r h : G) {x : r.Sphere} {T : ℝ}
    (hf : fixedSphereFlow r h T x = x)
    (he : ∃ e : FlowCoordinates (fixedSphereFlow r h) x Plane,
      e.Regular (IB).tangent (fun w : r.Sphere ↦ (w.val : TM)) ∧
      DifferentiableAt ℝ (e.poincare T) 0 ∧
      ∀ z, Planar.Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap z → ‖z‖ ≠ 1) :
    h.HyperbolicReturn (r.radial h x) T := by
  have ht : h.flow T (r.radial h x) = r.radial h x := by rw [← radialForward r h, hf]
  have hi (y : h.Sphere) : h.normalizeVector (r.normalizeVector y.val) = y.val :=
    congrArg Subtype.val ((h.radial r).symm_apply_apply y)
  have hq : h.radial r (r.radial h x) = x := (r.radial h).symm_apply_apply x
  have he' : ∃ e : FlowCoordinates (fixedSphereFlow r h) (h.radial r (r.radial h x)) Plane,
      e.Regular (IB).tangent (fun w : r.Sphere ↦ (w.val : TM)) ∧
      DifferentiableAt ℝ (e.poincare T) 0 ∧
      ∀ z, Planar.Multiplier (fderiv ℝ (e.poincare T) 0).toLinearMap z → ‖z‖ ≠ 1 := by rwa [hq]
  obtain ⟨e,hr,hd,hh⟩ := he'
  obtain ⟨D,hD,hg⟩ := FlowCoordinates.liftReturn
    (j := fun x : h.Sphere ↦ (x.val : TM)) (k := fun w : r.Sphere ↦ (w.val : TM))
    (h.radial r).isLocalHomeomorph
    (radialBackward r h) (differentiableNormalization r h (r.radial h x)) (fun _ ↦ rfl)
    (differentiableNormalization h r _) (Eventually.of_forall hi) e hr
  intro z hz
  have hm := (h.hasMultiplier_iff ht ⟨hD,hd.congr_of_eventuallyEq (hg T)⟩).mp hz
  rw [(hg T).fderiv_eq] at hm
  exact hh z hm

omit [Fact (finrank ℝ B = 2)] in
private theorem ambientRadialMotion (r : GrassmannianEquidistribution.SmoothMetric B M)
    {h : ℝ → GrassmannianEquidistribution.SmoothMetric B M}
    (hg : SmoothFamily h univ) (s t : ℝ) (z : UnitSphere r) :
    ContMDiffAt (𝓘(ℝ, ℝ).prod (𝓘(ℝ, ℝ).prod (IB).tangent)) (IB).tangent ∞
      (fun p : ℝ × ℝ × TM ↦
        radialMotion r h p.1 p.2.1 p.2.2) (s, t, z.val) := by
  let moving := fun p : ℝ × ℝ × TM ↦
    metricSprayFlow (h p.1) p.2.1 ((h p.1).normalizeVector p.2.2)
  have hm : ContMDiffAt (𝓘(ℝ).prod (𝓘(ℝ).prod (IB).tangent)) (IB).tangent ∞
      moving (s, t, z.val) :=
    (smooth_metricSprayFlow hg).contMDiffAt.comp (s, t, z.val)
      (contMDiffAt_fst.prodMk (contMDiffAt_snd.fst.prodMk
        (smoothNormalization hg contMDiffAt_fst contMDiffAt_snd.snd
          (r.unit_ne_zero z))))
  have hnonzero : (moving (s, t, z.val)).snd ≠ 0 :=
    (h s).unit_ne_zero ((h s).flow t (r.radial (h s) z))
  exact smoothNormalization (isSmoothMetricFamilyOn_const r univ)
    (contMDiffAt_const (c := (0 : ℝ))) hm hnonzero

private def radialEmbedded (r : GrassmannianEquidistribution.SmoothMetric B M)
    {h : ℝ → GrassmannianEquidistribution.SmoothMetric B M} (hg : SmoothFamily h univ) :
    EmbeddedFlow (IB).tangent (fun z : UnitSphere r ↦ (z.val : TM))
      (fun s ↦ fixedSphereFlow r (h s)) where
  embedding := Topology.IsEmbedding.subtypeVal
  act := radialMotion r h
  eq := radialMotion_apply r h
  smooth s t z := (ambientRadialMotion r hg s t z).of_le (by simp)

omit [Fact (finrank ℝ B = 2)] in
private theorem baseRadialFlow (r : GrassmannianEquidistribution.SmoothMetric B M)
    {h : ℝ → GrassmannianEquidistribution.SmoothMetric B M} (h0 : h 0 = r) :
    fixedSphereFlow r (h 0) = geodesicFlow r := by
  rw [h0]
  ext t z <;> rw [fixedSphereFlow_apply, r.radial_self, r.radial_self]

private theorem metricFixedSection (r : GrassmannianEquidistribution.SmoothMetric B M)
    {h : ℝ → GrassmannianEquidistribution.SmoothMetric B M}
    (hg : SmoothFamily h univ) (h0 : h 0 = r)
    (o : TauCeti.Manifold.Orientation IB M (Fin 2)) (p : UnitSphere r) :
    ∃ D : SectionFamily (I := (IB).tangent) (radialEmbedded r hg), D.slice 0 0 = p ∧
      (∀ s : ℝ, D.slice s = D.slice 0) ∧
      ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ∞
        (fun y : Plane ↦ (D.slice 0 y).val) 0 ∧
      ContMDiffAt (𝓘(ℝ).prod (IB).tangent) 𝓘(ℝ, Box) ∞
        (Function.uncurry D.read) (0, p.val) := by
  let : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨r.toRiemannianMetric⟩
  let e := ContinuousLinearEquiv.refl ℝ (B × ℝ)
  obtain ⟨a, ha, _⟩ := Surface.AngularFrame.exists_centered_of_order (n := ∞) o p
  have htarget := a.read_mem e ha
  have hdim : Module.finrank ℝ (B × ℝ) = 3 := by
    rw [Module.finrank_prod, (Fact.out : Module.finrank ℝ B = 2), Module.finrank_self]
  obtain ⟨L, hL⟩ := transverse_frame hdim (a.frame_equations_of_le e le_rfl htarget).frame_span
  let u := fun y : Plane ↦ a.read e p.val + L (0, y)
  let S := fun y : Plane ↦ (a.chart e).symm (u y)
  have hu : ContDiff ℝ ∞ u := by unfold u; fun_prop
  have hu0 : u 0 = a.read e p.val := by simp [u]
  have hS0 : S 0 = p := by
    change (a.chart e).symm (u 0) = p
    rw [hu0]
    exact (a.chart e).left_inv ha
  have hS : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ∞
      (fun y : Plane ↦ (S y).val) 0 := by
    have hd : ContMDiffAt 𝓘(ℝ, B × ℝ) (IB).tangent ∞
        (fun w : B × ℝ ↦ ((a.chart e).symm w).val) (a.read e p.val) := by
      apply (a.analytic_decode e htarget).congr_of_eventuallyEq
      filter_upwards [(a.chart e).open_target.mem_nhds htarget] with w hw
      exact a.chart_symm_val e hw
    exact hd.comp_of_eq (contMDiffAt_iff_contDiffAt.mpr hu.contDiffAt) hu0
  have hcoord : ∀ᶠ y in 𝓝 0, a.read e (S y).val = a.read e p.val + L (0, y) := by
    have huT : Tendsto u (𝓝 0) (𝓝 (a.read e p.val)) := hu0 ▸ hu.continuous.tendsto 0
    filter_upwards [huT ((a.chart e).open_target.mem_nhds htarget)] with y hy
    exact (a.chart e).right_inv hy
  have hvelocity : HasDerivAt
      (fun t ↦ a.read e (fixedSphereFlow r (h 0) t p).val) (L (1, 0)) 0 := by
    rw [baseRadialFlow r h0, hL]
    have hv := a.hasDerivAt_orbit_of_le e le_rfl (z := p) (t := 0)
      (by rw [Flow.map_zero_apply]; exact ha)
    rwa [Flow.map_zero_apply] at hv
  obtain ⟨D, hslice, hread⟩ := smoothFixedSection (radialEmbedded r hg) (a.read e)
    (a.analytic_read e ha) ((a.chart e).open_source.mem_nhds ha) (a.chart e).injOn
    (ambientRadialMotion r hg) L hvelocity S hS0 hS hcoord
  refine ⟨D, ?_, fun s ↦ (hslice s).trans (hslice 0).symm, ?_, hread⟩
  · rw [hslice, hS0]
  · rwa [hslice]

private theorem uniformOnCompactDisk {Q : Type*} [PseudoMetricSpace Q]
    {K : Set Plane} (hK : IsCompact K) {F : ℝ × Plane → Q}
    (hc : ∀ y ∈ K, ContinuousAt F (0, y)) :
    TendstoUniformlyOn (fun s y ↦ F (s, y)) (fun y ↦ F (0, y)) (𝓝 0) K := by
  rw [Metric.tendstoUniformlyOn_iff]
  intro ε hε
  apply hK.eventually_forall_of_forall_eventually
  intro y hy
  have h₂ : ContinuousAt (fun w : ℝ × Plane ↦ F (0, w.2)) (0, y) :=
    (hc y hy).comp_of_eq (continuousAt_const.prodMk continuousAt_snd) rfl
  exact (h₂.dist (hc y hy)).eventually (gt_mem_nhds (by simpa using hε))

private theorem smoothUniformReturn {F : ℝ × Plane → Plane} (hF : ContDiffAt ℝ ∞ F 0) :
    ∃ U : Set Plane, U ∈ 𝓝 0 ∧
      TendstoUniformlyOn (fun s y ↦ F (s, y)) (fun y ↦ F (0, y)) (𝓝 0) U ∧
      TendstoUniformlyOn (fun s ↦ fderiv ℝ (fun y ↦ F (s, y)))
        (fderiv ℝ (fun y ↦ F (0, y))) (𝓝 0) U := by
  have hover : ∀ᶠ w : ℝ × Plane in 𝓝 0, ContDiffAt ℝ 1 F w :=
    (hF.of_le (by simp)).eventually (by simp)
  have hderiv : ∀ᶠ w : ℝ × Plane in 𝓝 0,
      fderiv ℝ (fun y ↦ F (w.1, y)) w.2 =
        fderiv ℝ F w ∘L ContinuousLinearMap.inr ℝ ℝ Plane := by
    filter_upwards [hover] with w hw
    have hp : HasFDerivAt (fun y : Plane ↦ (w.1, y))
        (ContinuousLinearMap.inr ℝ ℝ Plane) w.2 :=
      (hasFDerivAt_const w.1 w.2).prodMk (hasFDerivAt_id _)
    exact ((hw.differentiableAt (by simp)).hasFDerivAt.comp w.2 hp).fderiv
  have hcontinuous : ∀ᶠ w : ℝ × Plane in 𝓝 0,
      ContinuousAt F w ∧ ContinuousAt
        (fun v : ℝ × Plane ↦ fderiv ℝ (fun y ↦ F (v.1, y)) v.2) w := by
    filter_upwards [hover, hderiv.eventually_nhds] with w hw hEq
    have hc := (hw.continuousAt_fderiv (by simp)).clm_comp
      (continuousAt_const (y := ContinuousLinearMap.inr ℝ ℝ Plane))
    exact ⟨hw.continuousAt, hc.congr (hEq.mono fun _ he ↦ he.symm)⟩
  obtain ⟨ε, hε, ball⟩ := Metric.eventually_nhds_iff_ball.mp hcontinuous
  let U : Set Plane := Metric.closedBall 0 (ε / 2)
  have hU : U ∈ 𝓝 0 := Metric.closedBall_mem_nhds _ (half_pos hε)
  have hsmall (y : Plane) (hy : y ∈ U) : (0, y) ∈ Metric.ball (0 : ℝ × Plane) ε := by
    rw [Metric.mem_ball, dist_zero_right, Prod.norm_def, norm_zero, max_eq_right (norm_nonneg _)]
    have hy' : ‖y‖ ≤ ε / 2 := by simpa only [U, Metric.mem_closedBall, dist_zero_right] using hy
    exact hy'.trans_lt (half_lt_self hε)
  refine ⟨U, hU,
    uniformOnCompactDisk (isCompact_closedBall ..) (fun y hy ↦ (ball _ (hsmall y hy)).1),
    uniformOnCompactDisk (isCompact_closedBall ..) (fun y hy ↦ (ball _ (hsmall y hy)).2)⟩

omit [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)] [CompactSpace M] [T2Space M] in
private theorem chartForBase (r : GrassmannianEquidistribution.SmoothMetric B M)
    {φ ψ : Flow ℝ (UnitSphere r)} {p q : UnitSphere r}
    (hφ : φ = ψ) (hp : p = q) (e : FlowCoordinates φ p Plane)
    (he : e.Regular (IB).tangent (fun w : UnitSphere r ↦ w.val)) :
    ∃ e' : FlowCoordinates ψ q Plane, e'.Regular (IB).tangent (fun w : UnitSphere r ↦ w.val) ∧
      e'.slice = e.slice ∧ ∀ T : ℝ, e'.poincare T = e.poincare T := by
  cases hφ
  cases hp
  exact ⟨e, he, rfl, fun _ ↦ rfl⟩

private theorem smoothSaddleContinuation {F : ℝ × Plane → Plane} (hF : ContDiffAt ℝ ∞ F 0)
    (hF0 : F 0 = 0)
    (hno : ¬ Planar.Multiplier (fderiv ℝ (fun y ↦ F (0, y)) 0).toLinearMap 1) :
    ∃ x : ℝ → Plane, x 0 = 0 ∧ ContDiffAt ℝ ∞ x 0 ∧ ∀ᶠ w : ℝ × Plane in 𝓝 0,
      F w = w.2 ↔ x w.1 = w.2 := by
  refine hF.exists_contDiffAt_and_eventually_apply_eq_iff (by simp) hF0 ?_
  let A := ContinuousLinearMap.id ℝ Plane -
    fderiv ℝ F 0 ∘L ContinuousLinearMap.inr ℝ ℝ Plane
  have hd : HasFDerivAt (fun y : Plane ↦ F (0, y))
      (fderiv ℝ F 0 ∘L ContinuousLinearMap.inr ℝ ℝ Plane) 0 :=
    (hF.differentiableAt (by simp)).hasFDerivAt.comp (0 : Plane)
      (ContinuousLinearMap.hasFDerivAt (ContinuousLinearMap.inr ℝ ℝ Plane))
  have hi : Function.Injective A := by
    intro y z heq
    by_contra hne
    have hh : A (y - z) = 0 := by rw [map_sub, heq, sub_self]
    have hvec : fderiv ℝ (fun y ↦ F (0, y)) 0 (y - z) = (1 : ℝ) • (y - z) := by
      rw [hd.fderiv, one_smul]
      exact (sub_eq_zero.mp hh).symm
    have hm := Module.End.hasEigenvalue_of_hasEigenvector
      (show Module.End.HasEigenvector (fderiv ℝ (fun y ↦ F (0, y)) 0).toLinearMap 1 (y - z) from
        ⟨Module.End.mem_eigenspace_iff.mpr hvec, sub_ne_zero.mpr hne⟩)
    exact hno (by simpa only [Complex.ofReal_one] using Planar.multiplier_ofReal.mpr hm)
  exact ContinuousLinearMap.isInvertible_iff_bijective.mpr
    ⟨hi, (LinearMap.injective_iff_surjective (f := A.toLinearMap)).mp hi⟩

omit [Fact (finrank ℝ B = 2)] in
private theorem smoothFlightRead (g : G) {h : ℝ → G} (hg : SmoothFamily h univ)
    (D : SectionFamily (radialEmbedded g hg)) (T : ℝ) (p : UnitSphere g)
    (hcenter : D.slice 0 0 = p) (hslice : ∀ s : ℝ, D.slice s = D.slice 0)
    (hsliceSmooth : ContMDiffAt 𝓘(ℝ, Plane) (IB).tangent ∞
      (fun y : Plane ↦ (D.slice 0 y).val) 0)
    (hread : ContMDiffAt (𝓘(ℝ).prod (IB).tangent) 𝓘(ℝ, Box) ∞
      (Function.uncurry D.read) (0, p.val))
    (hperiod : fixedSphereFlow g (h 0) T (D.slice 0 0) = p) :
    let hit : Box → UnitSphere g := fun w ↦ fixedSphereFlow g (h w.1) T (D.slice 0 w.2)
    let read := fun w : Box ↦ D.coords w.1 (hit w)
    ContDiffAt ℝ ∞ read 0 ∧ read 0 = 0 ∧
      ∀ᶠ w : Box in 𝓝 0, D.slice 0 (read w).2 =
        fixedSphereFlow g (h w.1) (T - (read w).1) (D.slice 0 w.2) := by
  dsimp only
  let hit : Box → UnitSphere g := fun w ↦ fixedSphereFlow g (h w.1) T (D.slice 0 w.2)
  let read := fun w : Box ↦ D.coords w.1 (hit w)
  have hhit : ContMDiffAt 𝓘(ℝ, Box) (IB).tangent ∞
      (fun w : Box ↦ (hit w).val) 0 := by
    have hy : ContMDiffAt 𝓘(ℝ, Box) 𝓘(ℝ, Plane) ∞
        (fun w : Box ↦ w.2) 0 := contMDiffAt_iff_contDiffAt.mpr contDiffAt_snd
    have hp : ContMDiffAt 𝓘(ℝ, Box) 𝓘(ℝ, ℝ) ∞
        (fun w : Box ↦ w.1) 0 := contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst
    have hs' := hsliceSmooth.comp_of_eq hy rfl
    have hc := (ambientRadialMotion g hg 0 T (D.slice 0 0)).comp (0 : Box)
      (hp.prodMk ((contMDiffAt_const (c := T)).prodMk hs'))
    simpa only [Function.comp_def, radialMotion_apply] using hc
  have hread' : ContDiffAt ℝ ∞ read 0 := by
    have hp : ContMDiffAt 𝓘(ℝ, Box) 𝓘(ℝ, ℝ) ∞
        (fun w : Box ↦ w.1) 0 := contMDiffAt_iff_contDiffAt.mpr contDiffAt_fst
    exact contMDiffAt_iff_contDiffAt.mp
      (hread.comp₂_of_eq hp hhit (Prod.ext rfl (congrArg Subtype.val hperiod)))
  have hhitT : Tendsto hit (𝓝 0) (𝓝 p) := by
    rw [← hperiod]
    exact (radialEmbedded g hg).embedding.tendsto_nhds_iff.mpr hhit.continuousAt.tendsto
  have hread₀ : read 0 = 0 := by
    change D.coords 0 (fixedSphereFlow g (h 0) T (D.slice 0 0)) = 0
    rw [hperiod, ← hcenter, D.coords_center]
  refine ⟨hread', hread₀, ?_⟩
  have hdecode := (continuousAt_fst.tendsto.prodMk_nhds hhitT).eventually (hcenter ▸ D.decode)
  filter_upwards [hdecode] with w hw
  let flow := fixedSphereFlow g (h w.1)
  change flow (read w).1 (D.slice w.1 (read w).2) = hit w at hw
  rw [hslice] at hw
  change _ = flow (T - (read w).1) (D.slice 0 w.2)
  rw [sub_eq_add_neg, add_comm, flow.map_add]
  change _ = flow (-(read w).1) (hit w)
  rw [← hw, ← flow.map_add, neg_add_cancel, Flow.map_zero_apply]

variable [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
local notation "Metric" => GrassmannianYangyang.SmoothMetric B M
local notation "radial" => GrassmannianYangyang.radial

/-- Smooth return and continuation on the fixed radially identified disk. -/
theorem smoothReturnFamily (g : Metric)
    (a : MarkedOrbit g) (ha : g.HyperbolicReturn a.point a.period)
    (ho : TauCeti.Orientable IB M) (h : ℝ → Metric) (h0 : h 0 = g)
    (hs : ContMDiff ((𝓘(ℝ)).prod IB) ((IB).prod 𝓘(ℝ,B →L[ℝ] B →L[ℝ] ℝ)) ∞
      (fun q : ℝ × M ↦ TotalSpace.mk'
        (E := fun x : M ↦ TangentSpace IB x →L[ℝ] TangentSpace IB x →L[ℝ] ℝ)
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((h q.1).inner q.2))) :
    ∃ (e : FlowCoordinates (geodesicFlow g) a.point Plane)
      (F : ℝ × Plane → Plane) (τ : ℝ × Plane → ℝ) (x : ℝ → Plane),
      g.ReturnChart a.period e ∧ x 0 = 0 ∧ τ (0,0) = a.period ∧ ContDiffAt ℝ ∞ x 0 ∧
      ContDiffAt ℝ ∞ F 0 ∧ ContDiffAt ℝ ∞ τ 0 ∧
      (∃ U : Set Plane, U ∈ 𝓝 0 ∧
        TendstoUniformlyOn (fun t y ↦ F (t,y)) (fun y ↦ F (0,y)) (𝓝 0) U ∧
        TendstoUniformlyOn (fun t ↦ fderiv ℝ (fun y ↦ F (t,y)))
          (fderiv ℝ (fun y ↦ F (0,y))) (𝓝 0) U) ∧
      (∀ᶠ p in 𝓝 (0 : ℝ × Plane), radial g (h p.1) (e.slice (F p)) =
        geodesicFlow (h p.1) (τ p) (radial g (h p.1) (e.slice p.2))) ∧
      ∀ᶠ t in 𝓝 (0:ℝ), F (t,x t) = x t ∧ 0 < τ (t,x t) ∧
        (h t).HyperbolicReturn (radial g (h t) (e.slice (x t))) (τ (t,x t)) := by
  classical
  have hg : SmoothFamily h univ := isSmoothMetricFamilyOn_iff.mpr hs.contMDiffOn
  obtain ⟨o⟩ : Nonempty (TauCeti.Manifold.Orientation IB M (Fin 2)) := by
    rw [← Fact.out (p := finrank ℝ B = 2)]
    exact ho.nonempty_orientation
  let φ := fun s : ℝ ↦ fixedSphereFlow g (h s)
  let T := a.period
  obtain ⟨D, hcenter, hslice, hsliceSmooth, hread⟩ := metricFixedSection g hg h0 o a.point
  have hbase : φ 0 = g.flow := baseRadialFlow g h0
  have hperiod : φ 0 T (D.slice 0 0) = a.point := by
    rw [hbase, hcenter]
    exact a.apply_period
  let hit : ℝ × Plane → g.Sphere := fun w ↦ φ w.1 T (D.slice 0 w.2)
  obtain ⟨hread', hread₀, hclose⟩ :=
    smoothFlightRead g hg D T a.point hcenter hslice hsliceSmooth hread hperiod
  let read := fun w : ℝ × Plane ↦ D.coords w.1 (hit w)
  change read 0 = 0 at hread₀
  let F := fun w : ℝ × Plane ↦ (read w).2
  let τ := fun w : ℝ × Plane ↦ T - (read w).1
  have hF : ContDiffAt ℝ ∞ F 0 := hread'.snd
  have hτ : ContDiffAt ℝ ∞ τ 0 := contDiffAt_const.sub hread'.fst
  have hF0 : F 0 = 0 := congrArg Prod.snd hread₀
  have hτ0 : τ 0 = T := by simp [τ, hread₀]
  change ∀ᶠ w : Box in 𝓝 0, D.slice 0 (F w) = φ w.1 (τ w) (D.slice 0 w.2) at hclose
  obtain ⟨d, hd, hdSlice, hdRead⟩ := D.fiber.self_of_nhds
  obtain ⟨e, he, heSlice, heReturn⟩ := chartForBase g hbase hcenter d hd
  have hreturn : e.poincare T = fun y ↦ F (0, y) :=
    (heReturn T).trans (D.poincare_eq hdSlice hdRead fun _ ↦ T)
  have heChart : g.ReturnChart T e := by
    refine ⟨he, ?_⟩
    rw [hreturn]
    exact ((hF.comp (0 : Plane) (contDiffAt_const.prodMk contDiffAt_id)).differentiableAt (by simp))
  have hno : ¬ Planar.Multiplier (fderiv ℝ (fun y ↦ F (0, y)) 0).toLinearMap 1 := by
    intro hm
    have hh := ha 1 ⟨e, heChart, by rwa [hreturn]⟩
    exact hh (by simp)
  obtain ⟨x, hx0, hx, hfix⟩ := smoothSaddleContinuation hF hF0 hno
  let C := D.change (ContinuousLinearEquiv.refl ℝ Plane) x (hx.of_le (by simp)) hx0
  have hgraph : Tendsto (fun s ↦ (s, x s)) (𝓝 0) (𝓝 0) := by
    simpa only [id_eq, hx0, Prod.mk_zero_zero] using
      ((continuousAt_id.prodMk hx.continuousAt).tendsto)
  let period := fun s : ℝ ↦ τ (s, x s)
  have hperiod0 : period 0 = T := by simpa only [period, hx0, Prod.mk_zero_zero] using hτ0
  have hperiodC : C.Periodic period := by
    have hds : ContDiffAt ℝ ∞ (fun s : ℝ ↦ (s, x s)) 0 := contDiffAt_id.prodMk hx
    have hτ' : ContDiffAt ℝ ∞ τ (0, x 0) := by simpa only [hx0, Prod.mk_zero_zero] using hτ
    have hdp : ContDiffAt ℝ ∞ period 0 := hτ'.comp (g := τ) 0 hds
    refine ⟨hdp.of_le (by simp), hperiod0 ▸ a.period_pos, ?_⟩
    filter_upwards [hgraph.eventually hclose, hgraph.eventually hfix] with s hc hfx
    have hf := hfx.mpr rfl
    change φ s (period s) (C.slice s 0) = C.slice s 0
    rw [show C.slice s 0 = D.slice s (x s) from D.change_center _ _ _ _ _,
      hslice, ← hc, hf]
  have hC₀ : C.returns period 0 = fun y ↦ F (0, y) := by
    funext y
    simp [SectionFamily.returns, SectionFamily.coords, C, SectionFamily.change,
      hx0, hperiod0, F, read, hit, φ]
  have hstart (z : ℂ) (hz : Planar.Multiplier (fderiv ℝ (C.returns period 0) 0).toLinearMap z) :
      ‖z‖ ≠ 1 := by
    rw [hC₀, ← hreturn] at hz
    exact ha z ⟨e, heChart, hz⟩
  have hhyp := hperiodC.tendsto_derivative.eventually (Planar.hyperbolic_near hstart)
  have hef : e.slice = D.slice 0 := heSlice.trans hdSlice
  refine ⟨e, F, τ, x, heChart, hx0, hτ0, hx, hF, hτ, smoothUniformReturn hF, ?_, ?_⟩
  · filter_upwards [hclose] with w hw
    rw [hef, hw]
    exact radialForward g (h w.1) _ _
  · filter_upwards [hgraph.eventually hfix, hperiodC.eventually_pos, hperiodC.closes,
      C.fiber, hperiodC.derivative, hhyp] with s hfx hpos hcl hsec hder hhy
    obtain ⟨d, hdr, hds, hdc⟩ := hsec
    refine ⟨hfx.mpr rfl, hpos, ?_⟩
    rw [hef, ← hslice s, ← D.change_center (ContinuousLinearEquiv.refl ℝ Plane)
      x (hx.of_le (by simp)) hx0]
    exact hyperbolicRadialTransfer g (h s) hcl
      ⟨d, hdr, by
        change DifferentiableAt ℝ (d.poincare (period s)) 0
        rw [C.poincare_eq hds hdc period]
        exact hder.1, by
        change ∀ z : ℂ, Planar.Multiplier (fderiv ℝ (d.poincare (period s)) 0).toLinearMap z →
          ‖z‖ ≠ 1
        rwa [C.poincare_eq hds hdc period]⟩

end MetricFamily

end GrassmannianYangyang.Provider
