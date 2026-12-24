module

public import Grassmannian.MeasureTheory.OrbitalMeasures.ReferenceOrbit
public import Grassmannian.Paper.NoConjugate.MarkedLengths.Orbit
public import Grassmannian.Geometry.Liouville.RadialFlow
import TauCeti.Geometry.Manifold.Topology
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Periodic

/-!
# Continuity of minimizing orbital measures

For a fixed nontrivial free class, a bounded period and an initial direction
range over a compact space after radial identification. Closedness of the
monodromy condition preserves the class at a limit and rules out zero period.
Uniqueness of the trace on the interior of the no-conjugate-points region
then determines the symmetrized probability. This argument allows arbitrary
choices of initial point and does not require smooth continuation.
-/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set MeasureTheory
open Grassmannian
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped Grassmannian.SmoothMetric

namespace Grassmannian

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "N" => Set.ofPred (fun g : SmoothMetric B M ↦ g.noConjugatePoints)

section Symmetry

variable {Y : Type*} [TopologicalSpace Y] {φ : Flow ℝ Y} {R : C(Y, Y)}

private theorem shift_integral (a : φ.PeriodicTrajectory) (f : Y → ℝ) (s : ℝ) :
    (∫ t in (0:ℝ)..a.period, f (φ (t+s) a.point)) =
      ∫ t in (0:ℝ)..a.period, f (φ t a.point) := by
  rw [intervalIntegral.integral_comp_add_right (fun t ↦ f (φ t a.point)) s, zero_add,
    add_comm a.period]
  simpa only [Function.comp_apply, zero_add] using (a.periodic.comp f).intervalIntegral_add_eq s 0

private theorem reverse_integral (a : φ.PeriodicTrajectory) (f : Y → ℝ) (s : ℝ) :
    (∫ t in (0:ℝ)..a.period, f (φ (s-t) a.point)) =
      ∫ t in (0:ℝ)..a.period, f (φ t a.point) := by
  rw [intervalIntegral.integral_comp_sub_left (fun t ↦ f (φ t a.point)) s, sub_zero]
  simpa only [Function.comp_apply, sub_add_cancel, zero_add] using
    (a.periodic.comp f).intervalIntegral_add_eq (s - a.period) 0

variable [MeasurableSpace Y] [BorelSpace Y] [CompactSpace Y]

/-- A time shift and optional reversal preserve the symmetrized law, including
for a marked period that is a multiple of the least period. -/
theorem symmetrizedOrbit_eq_of_shift [HasOuterApproxClosed Y]
    (hi : Function.Involutive R) (hr : ∀ t z, φ t (R z) = R (φ (-t) z))
    {a b : φ.PeriodicTrajectory} (hT : a.period = b.period)
    (hs : ∃ s, φ s b.point = a.point ∨ φ s b.point = R a.point) :
    symmetrizedOrbit R a = symmetrizedOrbit R b := by
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro f
  change (∫ z, f.toContinuousMap z ∂(symmetrizedOrbit R a : Measure Y)) =
    ∫ z, f.toContinuousMap z ∂(symmetrizedOrbit R b : Measure Y)
  rw [integral_symmetrizedOrbit, integral_symmetrizedOrbit, hT]
  obtain ⟨s,hs|hs⟩ := hs
  · simp_rw [← hs, ← φ.map_add, shift_integral b f.toContinuousMap s,
      shift_integral b (fun z ↦ f.toContinuousMap (R z)) s]
  · have ha : a.point = R (φ s b.point) := by rw [hs,hi]
    have he (t : ℝ) : φ t a.point = R (φ (s-t) b.point) := by
      rw [ha,hr,← φ.map_add,sub_eq_add_neg,add_comm s]
    simp_rw [he,hi _,reverse_integral b f.toContinuousMap s,
      reverse_integral b (fun z ↦ f.toContinuousMap (R z)) s]
    rw [add_comm]

end Symmetry

/-- Pair a continuous test with the orbital probability on a reference sphere.
The fixed integration interval accommodates varying periods. -/
theorem integral_referenceOrbit (r g : SmoothMetric B M) (a : g.flow.PeriodicTrajectory)
    (F : C(r.Sphere, ℝ)) :
    (∫ z, F z ∂(r.referenceOrbit g a : Measure r.Sphere)) =
      ((∫ s in (0:ℝ)..1, F (r.radialFlow g (s*a.period) (g.radial r a.point))) +
       ∫ s in (0:ℝ)..1, F (r.reverse (r.radialFlow g (s*a.period) (g.radial r a.point)))) / 2 := by
  have hr (t : ℝ) : r.radialFlow g t (g.radial r a.point) =
      g.radial r (g.flow t a.point) := by
    rw [SmoothMetric.radialFlow_apply, show r.radial g (g.radial r a.point) = a.point from
      g.radialMap_inverse r a.point]
  have hscale (f : ℝ → ℝ) : (∫ s in (0:ℝ)..1, f (s*a.period)) =
      a.period⁻¹ * ∫ t in (0:ℝ)..a.period, f t := by
    simpa only [zero_mul,one_mul,smul_eq_mul] using
      intervalIntegral.integral_comp_mul_right (a := (0:ℝ)) (b := 1) f a.period_pos.ne'
  have hm := integral_map_probability (symmetrizedOrbit g.reverse a) (g.radial r).toContinuousMap F
  refine hm.trans ?_
  have h := integral_symmetrizedOrbit g.reverse a (F.comp (g.radial r).toContinuousMap)
  simp only [ContinuousMap.comp_apply, Homeomorph.coe_toContinuousMap, g.radial_reverse] at h
  simp only [Homeomorph.coe_toContinuousMap,hr]
  rw [h, hscale (fun t ↦ F (g.radial r (g.flow t a.point))),
    hscale (fun t ↦ F (r.reverse (g.radial r (g.flow t a.point)))),
    ← mul_add, inv_mul_eq_div, div_div, mul_comm a.period]

variable {ι : Type*} {l : Filter ι} {k : ι → SmoothMetric B M} {g : SmoothMetric B M}

/-- Weak continuity at a converging marked period and radial initial direction. -/
theorem tendsto_referenceOrbit (r : SmoothMetric B M)
    {a : g.flow.PeriodicTrajectory} {b : ∀ i, (k i).flow.PeriodicTrajectory}
    (hk : Tendsto k l (𝓝 g)) (ht : Tendsto (fun i ↦ (b i).period) l (𝓝 a.period))
    (hz : Tendsto (fun i ↦ (k i).radial r (b i).point) l (𝓝 (g.radial r a.point))) :
    Tendsto (fun i ↦ r.referenceOrbit (k i) (b i)) l (𝓝 (r.referenceOrbit g a)) := by
  have hc (f : C(r.Sphere, ℝ)) :
      Continuous (fun p : SmoothMetric B M × ℝ × r.Sphere ↦
        ∫ s in (0:ℝ)..1, f (r.radialFlow p.1 (s*p.2.1) p.2.2)) := by
    apply intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    exact f.continuous.comp ((r.continuous_radialFlow ⊤ le_top).comp
      ((continuous_fst.comp continuous_fst).prodMk
        ((continuous_snd.mul (continuous_fst.comp (continuous_snd.comp continuous_fst))).prodMk
          (continuous_snd.comp (continuous_snd.comp continuous_fst)))))
  apply ProbabilityMeasure.tendsto_iff_forall_integral_tendsto.mpr
  intro F
  change Tendsto (fun i ↦ ∫ z, F.toContinuousMap z ∂(r.referenceOrbit (k i) (b i) : Measure r.Sphere))
    l (𝓝 (∫ z, F.toContinuousMap z ∂(r.referenceOrbit g a : Measure r.Sphere)))
  simp_rw [integral_referenceOrbit]
  have h := ((((hc F.toContinuousMap).add (hc (F.toContinuousMap.comp r.reverse))).div_const 2).tendsto
    (g,a.period,g.radial r a.point)).comp (hk.prodMk_nhds (ht.prodMk_nhds hz))
  simpa only [Function.comp_def, Pi.add_apply, ContinuousMap.comp_apply] using h

variable [ConnectedSpace M] {o : M} {δ : FundamentalGroup M o}

omit [FiniteDimensional ℝ B] [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] in
include B in
private theorem universalCover_regular (x : M) :
    IsQuotientCoveringMap (UniversalCover.proj (x₀ := x)) (FundamentalGroup M x) := by
  have : LocallyPathConnectedSpace M := (IB).locallyPathConnectedSpace_of_chartedSpace M
  have : SemilocallySimplyConnectedSpace M := (IB).semilocallySimplyConnectedSpace M
  have : PathConnectedSpace M := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  exact UniversalCover.isQuotientCoveringMap

/-- A positive period cannot minimize in the trivial class because the
constant loop is then a competitor. -/
theorem nontrivial_class (hg : g.noConjugatePoints) (a : g.flow.PeriodicTrajectory) :
    ∃ d : FundamentalGroup M a.point.val.proj, d ≠ 1 ∧ g.represents d a := by
  have hq := universalCover_regular (B := B) a.point.val.proj
  have hc : Continuous (fun t : unitInterval ↦ g.traversal a t.val) :=
    (g.traversal_smooth a).continuous.comp continuous_subtypeVal
  obtain ⟨d,hd⟩ := HasMonodromy.exists_of_loop hq hc
    (by simp [SmoothMetric.traversal,a.apply_period])
  refine ⟨d,?_,hd⟩
  rintro rfl
  obtain ⟨x,hx⟩ := hq.surjective a.point.val.proj
  have hm : HasMonodromy (UniversalCover.proj (x₀ := a.point.val.proj))
      (1 : FundamentalGroup M a.point.val.proj) (fun _ ↦ a.point.val.proj) :=
    ⟨.const _ x,funext fun _ ↦ hx,(one_smul _ _).symm⟩
  have hle := lemma51 (g := g) (γ := a) (c := fun _ ↦ a.point.val.proj) hg hd
    (IsPiecewiseContMDiffOn.of_contMDiffOn zero_lt_one contMDiff_const.contMDiffOn) hm
  have h0 : g.loopLength (fun _ ↦ a.point.val.proj) = 0 := by
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
    change Manifold.pathELength IB (fun _ : ℝ ↦ a.point.val.proj) 0 1 = 0
    rw [Manifold.pathELength_eq_lintegral_mfderiv_Icc]
    simp
  rw [h0] at hle
  exact (ENNReal.ofReal_pos.mpr a.period_pos).not_ge hle

/-- A limit of marked representatives of one nontrivial class is again a
marked representative. Closed monodromy excludes collapse to a point. -/
theorem limit_representative (r : SmoothMetric B M) [l.NeBot] (hd : δ ≠ 1)
    {b : ∀ i, (k i).flow.PeriodicTrajectory} (hb : ∀ i, (k i).represents δ (b i))
    {T : ℝ} {z : r.Sphere} (hk : Tendsto k l (𝓝 g))
    (ht : Tendsto (fun i ↦ (b i).period) l (𝓝 T))
    (hz : Tendsto (fun i ↦ (k i).radial r (b i).point) l (𝓝 z)) :
    ∃ a : g.flow.PeriodicTrajectory, g.represents δ a ∧ a.period = T ∧ g.radial r a.point = z := by
  have hq := universalCover_regular (B := B) o
  let f : unitInterval → SmoothMetric B M × ℝ × r.Sphere → M :=
    fun s p ↦ p.1.base (p.1.flow (s.val*p.2.1) (r.radial p.1 p.2.2))
  have hc : Continuous (Function.uncurry f) := by
    exact (r.continuous_geodesic_from_reference ⊤ le_top).comp
      ((continuous_fst.comp continuous_snd).prodMk
        (((continuous_subtypeVal.comp continuous_fst).mul
          (continuous_fst.comp (continuous_snd.comp continuous_snd))).prodMk
            (continuous_snd.comp (continuous_snd.comp continuous_snd))))
  have hlim := hk.prodMk_nhds (ht.prodMk_nhds hz)
  have hpt (i) : r.radial (k i) ((k i).radial r (b i).point) = (b i).point :=
    (k i).radialMap_inverse r _
  have hm : HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦ f t (g,T,z)) := by
    refine (HasMonodromy.isClosed hq hc δ).mem_of_tendsto hlim (Eventually.of_forall ?_)
    intro i
    change HasMonodromy (UniversalCover.proj (x₀ := o)) δ (fun t ↦
      (k i).base ((k i).flow (t.val*(b i).period) (r.radial (k i) ((k i).radial r (b i).point))))
    simp_rw [hpt]
    exact hb i
  have hT : 0 < T := by
    refine (le_of_tendsto_of_tendsto tendsto_const_nhds ht
      (Eventually.of_forall fun i ↦ (b i).period_pos.le)).lt_of_ne ?_
    rintro rfl
    apply HasMonodromy.ne_const hq (a := g.base (r.radial g z)) hd
    simpa only [f,mul_zero,Flow.map_zero_apply] using hm
  have hfix : r.radialFlow g T z = z := by
    apply tendsto_nhds_unique (((r.continuous_radialFlow ⊤ le_top).tendsto _).comp hlim)
    refine hz.congr (fun i ↦ ?_)
    change _ = r.radialFlow (k i) (b i).period ((k i).radial r (b i).point)
    rw [SmoothMetric.radialFlow_apply,hpt,(b i).apply_period]
  have hret : g.flow T (r.radial g z) = r.radial g z := by
    apply (g.radial r).injective
    rw [← SmoothMetric.radialFlow_apply, hfix]
    exact (r.radialMap_inverse g z).symm
  exact ⟨⟨r.radial g z,T,hT,hret,g.exists_flow_ne _⟩,hm,rfl,r.radialMap_inverse g z⟩

/-- Compare all nearby geodesics in the class to the single fixed traversal
at the limiting metric. No local family of geodesics needs to be chosen. -/
theorem eventually_bounded_period (hg : g ∈ interior N) (hk : Tendsto k l (𝓝 g))
    {a : g.flow.PeriodicTrajectory} (ha : g.represents δ a)
    {b : ∀ i, (k i).flow.PeriodicTrajectory} (hb : ∀ i, (k i).represents δ (b i)) :
    ∀ᶠ i in l, (b i).period ∈ Icc 0 (a.period + 1) := by
  have hc := SmoothMetric.continuous_loopLength ((g.traversal_smooth a).of_le (by norm_num))
  have hlt : g.loopLength (g.traversal a) < ENNReal.ofReal (a.period + 1) := by
    rw [g.traversal_length]
    exact (ENNReal.ofReal_lt_ofReal_iff (by linarith [a.period_pos])).mpr (by linarith)
  filter_upwards [hk.eventually (mem_interior_iff_mem_nhds.mp hg),
    ((hc.tendsto g).comp hk).eventually (gt_mem_nhds hlt)] with i hi hi'
  have hle := lemma51 hi (hb i) (g.traversal_competitor a) ha
  exact ⟨(b i).period_pos.le,
    (ENNReal.ofReal_le_ofReal_iff (by linarith [a.period_pos])).mp (hle.trans (le_of_lt hi'))⟩

variable [SecondCountableTopology M]

/-- The full period and the symmetrized law are independent of the chosen
representative of a marked free class on the interior region. -/
theorem representatives_eq (r : SmoothMetric B M) (hg : g ∈ interior N)
    {a b : g.flow.PeriodicTrajectory} (ha : g.represents δ a) (hb : g.represents δ b) :
    a.period = b.period ∧ r.referenceOrbit g a = r.referenceOrbit g b := by
  have hT := SmoothMetric.same_period (interior_subset hg) ha hb
  have hs := SmoothMetric.orbit_of_trace_subset a.point b (SmoothMetric.trace_subset hg ha hb)
  have he := symmetrizedOrbit_eq_of_shift g.reverse_involutive g.flow_reverse hT hs
  exact ⟨hT,congrArg (fun μ : ProbabilityMeasure g.Sphere ↦ μ.map (g.radial r)) he⟩

/-- In a fixed nontrivial class, the period and the symmetrized law vary
continuously at every interior metric. The chosen marks may be discontinuous.
We apply compactness along each ultrafilter refining the given limit, so the
result works equally for sequences and neighborhood filters. -/
theorem tendsto_representatives (r : SmoothMetric B M) (hd : δ ≠ 1) (hg : g ∈ interior N)
    (hk : Tendsto k l (𝓝 g)) {γ : g.flow.PeriodicTrajectory} (ha : g.represents δ γ)
    {β : ∀ i, (k i).flow.PeriodicTrajectory} (hb : ∀ i, (k i).represents δ (β i)) :
    Tendsto (fun i ↦ (β i).period) l (𝓝 γ.period) ∧
    Tendsto (fun i ↦ r.referenceOrbit (k i) (β i)) l (𝓝 (r.referenceOrbit g γ)) := by
  let p : ι → ℝ × r.Sphere := fun i ↦ ((β i).period, (k i).radial r (β i).point)
  have hc := (isCompact_Icc (a := (0:ℝ)) (b := γ.period+1)).prod
    (isCompact_univ (X := r.Sphere))
  have hp : ∀ᶠ i in l, p i ∈ Icc (0:ℝ) (γ.period+1) ×ˢ (univ : Set r.Sphere) :=
    (eventually_bounded_period hg hk ha hb).mono fun _ hi ↦ ⟨hi,mem_univ _⟩
  suffices h : Tendsto (fun i ↦ ((β i).period,r.referenceOrbit (k i) (β i))) l
      (𝓝 (γ.period,r.referenceOrbit g γ)) by
    rw [nhds_prod_eq] at h
    exact ⟨h.fst,h.snd⟩
  rw [tendsto_iff_ultrafilter]
  intro u hu
  obtain ⟨⟨T,z⟩,_,htz⟩ := hc.ultrafilter_le_nhds' (u.map p) (hu hp)
  have hp' : Tendsto p (u : Filter ι) (𝓝 (T,z)) := htz
  rw [nhds_prod_eq] at hp'
  have ht : Tendsto (fun i ↦ (β i).period) (u : Filter ι) (𝓝 T) := hp'.fst
  have hz : Tendsto (fun i ↦ (k i).radial r (β i).point) (u : Filter ι) (𝓝 z) := hp'.snd
  obtain ⟨a,ha',rfl,rfl⟩ := limit_representative r hd hb (hk.mono_left hu) ht hz
  obtain ⟨hT,hμ⟩ := representatives_eq r hg ha ha'
  rw [hT,hμ]
  exact ht.prodMk_nhds (tendsto_referenceOrbit r (a := a) (b := β) (hk.mono_left hu) ht hz)

/-- Weak persistence in the exact form needed by `theorem14_of_selection`. -/
theorem orbitPersistence (r : SmoothMetric B M) (g : interior N)
    (a : g.val.flow.PeriodicTrajectory) (U : Set (ProbabilityMeasure r.Sphere))
    (hU : U ∈ 𝓝 (r.referenceOrbit g.val a)) :
    ∀ᶠ h in 𝓝 g, ∃ b : h.val.flow.PeriodicTrajectory, r.referenceOrbit h.val b ∈ U := by
  obtain ⟨d,hd,ha⟩ := nontrivial_class (interior_subset g.property) a
  choose b hb using fun h : interior N ↦ h.val.exists_representative hd
  have ht := (tendsto_representatives r hd g.property (continuous_subtypeVal.tendsto g) ha hb).2
  exact (ht.eventually hU).mono fun h hh ↦ ⟨b h,hh⟩

end Grassmannian
