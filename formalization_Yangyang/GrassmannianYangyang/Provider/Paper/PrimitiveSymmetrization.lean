module

public import GrassmannianYangyang.Frozen.Geometry.SymmetrizedOrbit
public import GrassmannianYangyang.Frozen.Geometry.MarkedOrbit
public import GrassmannianYangyang.Frozen.Geometry.BaseProjection
public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import GrassmannianYangyang.Frozen.Geometry.Reversal
public import GrassmannianYangyang.Frozen.Geometry.Liouville
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Null
import TauCeti.Geometry.Manifold.Measure.Differentiable
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import Mathlib.MeasureTheory.Group.Prod

/-!
# Symmetrization and primitive representatives (`GE-S5-primitive`)

Proves `GrassmannianYangyang.Provider.primitiveSymmetrization`:
1. Dividing a marked period into a positive integer multiple of its minimal period shows that
   `orbitProbability a = orbitProbability a.primitive`, hence the symmetrized orbit laws agree.
2. Comparing any marking `b` on the forward or reversed orbit of `a` reduces via Step 1, flow
   translation invariance (`flow_map_orbitProbability`), and velocity reversal (`flow_reverse`,
   `reverse_involutive`) to equality of symmetrized orbit probabilities.
3. The compact base trace of `a` is the smooth image of `ℝ × {0}` in a 2-manifold, hence
   chartwise null and of Riemannian area zero; its preimage under `baseProjection g` separates
   `symmetrizedOrbit (reversal g) a` from `liouville g`.
-/

@[expose] public noncomputable section

open MeasureTheory Filter TopologicalSpace Module Set
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology
open scoped GrassmannianEquidistribution.SmoothMetric

namespace GrassmannianYangyang.Provider

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [SecondCountableTopology M]
  [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]

open Bundle TauCeti Real ContMDiffRiemannianMetric
variable (g : SmoothMetric B M)
local notation "IB" => 𝓘(ℝ,B)
local notation "S" => UnitSphere g
local notation "Φ" => geodesicFlow g
local notation "m₀" => (liouville g : Measure (UnitSphere g))

/-- The integral of a `P`-periodic continuous function over `[0, n * P]` equals `n` times its
integral over `[0, P]`. -/
private lemma intervalIntegral_nat_mul_period {f : ℝ → ℝ} {P : ℝ}
    (hf : Continuous f) (hper : ∀ t : ℝ, f (t + P) = f t) (n : ℕ) :
    (∫ t in (0 : ℝ)..(n : ℝ) * P, f t) = (n : ℝ) * ∫ t in (0 : ℝ)..P, f t := by
  have hper_k : ∀ (k : ℕ) (t : ℝ), f (t + (k : ℝ) * P) = f t := by
    intro k
    induction k with
    | zero => intro t; simp
    | succ j ihj =>
      intro t
      have heq : t + ((j + 1 : ℕ) : ℝ) * P = (t + (j : ℝ) * P) + P := by push_cast; ring
      rw [heq, hper, ihj]
  induction n with
  | zero => simp
  | succ k ih =>
    have hsplit : (∫ t in (0 : ℝ)..((k + 1 : ℕ) : ℝ) * P, f t) =
        (∫ t in (0 : ℝ)..(k : ℝ) * P, f t) +
          ∫ t in (k : ℝ) * P..((k + 1 : ℕ) : ℝ) * P, f t :=
      (intervalIntegral.integral_add_adjacent_intervals
        (hf.intervalIntegrable _ _) (hf.intervalIntegrable _ _)).symm
    have hshift : (∫ t in (k : ℝ) * P..((k + 1 : ℕ) : ℝ) * P, f t) =
        ∫ t in (0 : ℝ)..P, f (t + (k : ℝ) * P) := by
      have hcomp := intervalIntegral.integral_comp_add_right (a := (0 : ℝ)) (b := P) f
        ((k : ℝ) * P)
      rw [zero_add] at hcomp
      have hhi : P + (k : ℝ) * P = ((k + 1 : ℕ) : ℝ) * P := by push_cast; ring
      rw [hhi] at hcomp
      exact hcomp.symm
    rw [hsplit, ih, hshift, intervalIntegral.integral_congr (fun t _ ↦ hper_k k t)]
    push_cast
    ring

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Step 1: the orbital probability of a marked periodic trajectory coincides with that of its
primitive representative. -/
private lemma orbitProbability_eq_primitive (a : MarkedOrbit g) :
    GrassmannianEquidistribution.orbitProbability a =
      GrassmannianEquidistribution.orbitProbability a.primitive := by
  let _ : CompactSpace S := g.sphere_compact
  let _ : MetrizableSpace S := g.sphereMetrizable
  let _ : MetricSpace S := TopologicalSpace.metrizableSpaceMetric S
  let P : ℝ := a.primitive.period
  have hP_pos : 0 < P := a.primitive.period_pos
  obtain ⟨k, hk⟩ := ((Φ).apply_eq_self_iff_exists_zsmul a.exists_apply_ne).1 a.apply_period
  have hk' : (k : ℝ) * P = a.period := by
    simpa [P, Flow.PeriodicTrajectory.period_primitive, zsmul_eq_mul] using hk
  have hk_pos : (0 : ℝ) < k := (pos_iff_pos_of_mul_pos (hk' ▸ a.period_pos)).2 hP_pos
  lift k to ℕ using (by exact_mod_cast hk_pos.le)
  have hk_ne : (k : ℝ) ≠ 0 := by exact_mod_cast (by exact_mod_cast hk_pos : 0 < k).ne'
  have hfin : (⟨(GrassmannianEquidistribution.orbitProbability a : Measure S), inferInstance⟩ :
        FiniteMeasure S) =
      ⟨(GrassmannianEquidistribution.orbitProbability a.primitive : Measure S),
        inferInstance⟩ := by
    apply FiniteMeasure.ext_of_forall_integral_eq
    intro fb
    let f : C(S, ℝ) := fb.toContinuousMap
    change (∫ z : S, f z ∂(GrassmannianEquidistribution.orbitProbability a : Measure S)) =
      ∫ z : S, f z ∂(GrassmannianEquidistribution.orbitProbability a.primitive : Measure S)
    rw [GrassmannianEquidistribution.integral_orbitProbability a f,
      GrassmannianEquidistribution.integral_orbitProbability a.primitive f]
    have : Fact (0 < a.period) := ⟨a.period_pos⟩
    have hcont : Continuous (fun t : ℝ ↦ f (Φ t a.point)) :=
      (f.continuous.comp (a.continuous_circleMap.comp (AddCircle.continuous_mk' a.period))).congr
        fun t ↦ by
          change f (a.circleMap (t : AddCircle a.period)) = f (Φ t a.point)
          rw [Flow.PeriodicTrajectory.circleMap_coe]
    have hP_app : Φ P a.point = a.point := by
      simp [P, Flow.PeriodicTrajectory.period_primitive]
    have hper : ∀ t : ℝ, f (Φ (t + P) a.point) = f (Φ t a.point) := fun t ↦ by
      rw [(Φ).map_add, hP_app]
    rw [Flow.PeriodicTrajectory.point_primitive, ← hk', Int.cast_natCast]
    change (∫ t in (0 : ℝ)..(k : ℝ) * P, f (Φ t a.point)) / ((k : ℝ) * P) =
      (∫ t in (0 : ℝ)..P, f (Φ t a.point)) / P
    rw [intervalIntegral_nat_mul_period hcont hper k, mul_div_mul_left _ _ hk_ne]
  exact ProbabilityMeasure.toMeasure_injective
    (congrArg (fun ν : FiniteMeasure S ↦ (ν : Measure S)) hfin)

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Translating a periodic trajectory along the flow leaves its orbital probability unchanged. -/
private lemma orbitProbability_vadd (s : ℝ) (a : MarkedOrbit g) :
    GrassmannianEquidistribution.orbitProbability (s +ᵥ a) =
      GrassmannianEquidistribution.orbitProbability a := by
  have hcomp : (s +ᵥ a).circleMap = (Φ s) ∘ a.circleMap := by
    funext θ
    induction θ using QuotientAddGroup.induction_on with
    | H t =>
      simp only [Function.comp_apply, Flow.PeriodicTrajectory.circleMap_coe,
        Flow.PeriodicTrajectory.point_vadd]
      rw [← (Φ).map_add, add_comm, (Φ).map_add]
  have hmap : GrassmannianEquidistribution.orbitProbability (s +ᵥ a) =
      (GrassmannianEquidistribution.orbitProbability a).map (Φ s) := by
    apply ProbabilityMeasure.toMeasure_injective
    change Measure.map (s +ᵥ a).circleMap (@AddCircle.haarAddCircle a.period ⟨a.period_pos⟩) =
      Measure.map (Φ s)
        (Measure.map a.circleMap (@AddCircle.haarAddCircle a.period ⟨a.period_pos⟩))
    rw [Measure.map_map ((Φ).continuous_toFun s).measurable a.continuous_circleMap.measurable,
      hcomp]
  rw [hmap, GrassmannianEquidistribution.flow_map_orbitProbability]

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Step 2a: any two marked periodic trajectories on the same forward orbit have the same
orbital probability. -/
private lemma orbitProbability_eq_of_mem_orbit (a b : MarkedOrbit g)
    (hb : b.point ∈ (Φ).orbit a.point) :
    GrassmannianEquidistribution.orbitProbability b =
      GrassmannianEquidistribution.orbitProbability a := by
  obtain ⟨s, hs⟩ := hb
  have hs' : Φ s a.point = b.point := hs
  have hprim : b.primitive = s +ᵥ a.primitive := by
    apply Flow.PeriodicTrajectory.ext
    · rw [Flow.PeriodicTrajectory.point_primitive, Flow.PeriodicTrajectory.point_vadd,
        Flow.PeriodicTrajectory.point_primitive]
      exact hs'.symm
    · rw [Flow.PeriodicTrajectory.period_primitive, Flow.PeriodicTrajectory.period_vadd,
        Flow.PeriodicTrajectory.period_primitive, ← hs']
      exact (Φ).minimalPeriod_apply s a.point
  rw [orbitProbability_eq_primitive g b, hprim, orbitProbability_vadd g s a.primitive,
    ← orbitProbability_eq_primitive g a]

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- Reversing the initial velocity of a marked periodic trajectory gives a periodic trajectory
with the same period whose orbital probability is the reversal pushforward. -/
private abbrev reverseMarkedOrbit (a : MarkedOrbit g) : MarkedOrbit g where
  point := reversal g a.point
  period := a.period
  period_pos := a.period_pos
  apply_period := by
    have hneg : Φ (-a.period) a.point = a.point := by
      have h := congrArg (Φ (-a.period)) a.apply_period
      simpa [← (Φ).map_add] using h.symm
    change Φ a.period (g.reverse a.point) = g.reverse a.point
    rw [g.flow_reverse, hneg]
  exists_apply_ne := g.exists_flow_ne _

omit [Fact (finrank ℝ B = 2)] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  [ConnectedSpace M] in
/-- The orbital probability of the velocity-reversed marked trajectory is the reversal pushforward
of the original orbital probability. -/
private lemma orbitProbability_reverseMarkedOrbit (a : MarkedOrbit g) :
    GrassmannianEquidistribution.orbitProbability (reverseMarkedOrbit g a) =
      (GrassmannianEquidistribution.orbitProbability a).map (reversal g) := by
  have : Fact (0 < a.period) := ⟨a.period_pos⟩
  have hcomp : ((reverseMarkedOrbit g a).circleMap : AddCircle a.period → S) =
      ((reversal g) ∘ a.circleMap) ∘ (Neg.neg : AddCircle a.period → AddCircle a.period) := by
    funext θ
    induction θ using QuotientAddGroup.induction_on with
    | H t =>
      change (reverseMarkedOrbit g a).circleMap (t : AddCircle a.period) =
        reversal g (a.circleMap (-(t : AddCircle a.period)))
      rw [← QuotientAddGroup.mk_neg, Flow.PeriodicTrajectory.circleMap_coe,
        Flow.PeriodicTrajectory.circleMap_coe]
      exact g.flow_reverse t a.point
  apply ProbabilityMeasure.toMeasure_injective
  change Measure.map ((reverseMarkedOrbit g a).circleMap : AddCircle a.period → S)
      AddCircle.haarAddCircle =
    Measure.map (reversal g) (Measure.map a.circleMap AddCircle.haarAddCircle)
  rw [hcomp, Measure.map_map (reversal g).continuous.measurable
      a.continuous_circleMap.measurable,
    ← Measure.map_map ((reversal g).continuous.comp a.continuous_circleMap).measurable
      continuous_neg.measurable,
    (Measure.measurePreserving_neg (AddCircle.haarAddCircle : Measure (AddCircle a.period))).map_eq]

omit [Fact (finrank ℝ B = 2)] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M] in
/-- Step 2b: symmetrized orbit probability is invariant under passing to any marking on the
forward or reversed orbit. -/
private lemma symmetrizedOrbit_eq_of_mem_orbit_or_reverse (a b : MarkedOrbit g)
    (hb : b.point ∈ (Φ).orbit a.point ∨ b.point ∈ (Φ).orbit (reversal g a.point)) :
    symmetrizedOrbit (reversal g) b = symmetrizedOrbit (reversal g) a := by
  rcases hb with hfwd | hrev
  · have horb := orbitProbability_eq_of_mem_orbit g a b hfwd
    simp only [symmetrizedOrbit, GrassmannianEquidistribution.symmetrizedOrbit, horb]
  · let aRev := reverseMarkedOrbit g a
    have horb : GrassmannianEquidistribution.orbitProbability b =
        (GrassmannianEquidistribution.orbitProbability a).map (reversal g) := by
      rw [orbitProbability_eq_of_mem_orbit g aRev b hrev,
        orbitProbability_reverseMarkedOrbit g a]
    simp only [symmetrizedOrbit, GrassmannianEquidistribution.symmetrizedOrbit, horb]
    rw [GrassmannianEquidistribution.map_probability_comp _ (reversal g).continuous.measurable
      (reversal g).continuous.measurable]
    have hcomp : (reversal g : S → S) ∘ (reversal g : S → S) = id :=
      funext g.reverse_involutive
    rw [hcomp, show (GrassmannianEquidistribution.orbitProbability a).map id =
        GrassmannianEquidistribution.orbitProbability a from
      ProbabilityMeasure.toMeasure_injective Measure.map_id,
      GrassmannianEquidistribution.midpointProbability_comm]

omit [ConnectedSpace M] in
/-- Step 3a: the base trace of a closed geodesic on a 2-manifold is compact and has zero
Riemannian area. -/
private lemma area_baseTrace_eq_zero (a : MarkedOrbit g) :
    IsClosed (range fun t : ℝ ↦ baseProjection g (Φ t a.point)) ∧
      (g.area : Measure M) (range fun t : ℝ ↦ baseProjection g (Φ t a.point)) = 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let _ := g.continuous_metric
  let _ : MeasurableSpace B := borel B
  have : BorelSpace B := ⟨rfl⟩
  have : Fact (0 < a.period) := ⟨a.period_pos⟩
  have hC_eq : (range fun t : ℝ ↦ baseProjection g (Φ t a.point)) =
      range (baseProjection g ∘ a.circleMap) := by
    ext x
    simp only [mem_range, Function.comp_apply]
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨(t : AddCircle a.period), by rw [Flow.PeriodicTrajectory.circleMap_coe]⟩
    · rintro ⟨θ, rfl⟩
      induction θ using QuotientAddGroup.induction_on with
      | H t => exact ⟨t, by rw [Flow.PeriodicTrajectory.circleMap_coe]⟩
  have hclosed : IsClosed (range fun t : ℝ ↦ baseProjection g (Φ t a.point)) := by
    rw [hC_eq]
    exact (isCompact_range ((baseProjection g).continuous.comp a.continuous_circleMap)).isClosed
  refine ⟨hclosed, ?_⟩
  let F : ℝ × ℝ → M := fun p ↦ baseProjection g (Φ p.1 a.point)
  have hF_smooth : ContMDiff 𝓘(ℝ, ℝ × ℝ) IB ∞ F := by
    have hspray : ContMDiff (𝓘(ℝ).prod (IB).tangent) (IB).tangent ∞
        (fun p : ℝ × TangentBundle IB M ↦
          GrassmannianEquidistribution.UnitTangent.sprayFlow IB M p.1 p.2) :=
      GrassmannianEquidistribution.UnitTangent.smooth_sprayFlow
    have hproj : ContMDiff (IB).tangent IB ∞
        (TotalSpace.proj : TangentBundle IB M → M) :=
      contMDiff_proj (TangentSpace IB)
    have hcurve : ContMDiff 𝓘(ℝ, ℝ) IB ∞
        (fun t : ℝ ↦ baseProjection g (Φ t a.point)) :=
      hproj.comp (hspray.comp (contMDiff_id.prodMk contMDiff_const))
    exact hcurve.comp contDiff_fst.contMDiff
  have hA₀_null : IsNullSet 𝓘(ℝ, ℝ × ℝ) ((univ : Set ℝ) ×ˢ ({0} : Set ℝ)) := by
    rw [isNullSet_modelWithCornersSelf_iff ((volume : Measure ℝ).prod (volume : Measure ℝ)),
      Measure.prod_prod, Real.volume_singleton, mul_zero]
  have hdim : finrank ℝ (ℝ × ℝ) ≤ finrank ℝ B := by
    rw [Module.finrank_prod, Module.finrank_self, (Fact.out : finrank ℝ B = 2)]
  have himg_null : IsNullSet IB (F '' ((univ : Set ℝ) ×ˢ ({0} : Set ℝ))) :=
    hA₀_null.image_of_mdifferentiableOn hdim
      (hF_smooth.mdifferentiable (by simp)).mdifferentiableOn
  have hF_img : F '' ((univ : Set ℝ) ×ˢ ({0} : Set ℝ)) =
      range (fun t : ℝ ↦ baseProjection g (Φ t a.point)) := by
    ext x
    constructor
    · rintro ⟨⟨t, _⟩, _, rfl⟩
      exact ⟨t, rfl⟩
    · rintro ⟨t, rfl⟩
      exact ⟨(t, 0), ⟨trivial, rfl⟩, rfl⟩
  rw [hF_img] at himg_null
  exact himg_null.riemannianVolume_eq_zero

/-- Step 3b: `symmetrizedOrbit (reversal g) a` and `liouville g` are mutually singular,
separated by the closed cylinder over the base trace of `a`. -/
private lemma mutuallySingular_symmetrizedOrbit_liouville (a : MarkedOrbit g) :
    Measure.MutuallySingular (symmetrizedOrbit (reversal g) a : Measure S) m₀ := by
  let C : Set M := range fun t : ℝ ↦ baseProjection g (Φ t a.point)
  obtain ⟨hC_closed, hC_area⟩ := area_baseTrace_eq_zero g a
  have hC_meas : MeasurableSet C := hC_closed.measurableSet
  have hpre_meas : MeasurableSet ((baseProjection g) ⁻¹' C) :=
    hC_meas.preimage (baseProjection g).continuous.measurable
  have h_liouv : m₀ ((baseProjection g) ⁻¹' C) = 0 := by
    have hmap : ((liouville g).map (baseProjection g) : Measure M) C =
        m₀ ((baseProjection g) ⁻¹' C) :=
      Measure.map_apply (baseProjection g).continuous.measurable hC_meas
    rw [← hmap, g.liouville_base, GrassmannianEquidistribution.SmoothMetric.areaProbability,
      FiniteMeasure.toMeasure_normalize_eq_of_ne_zero _ g.area_ne_zero, smul_apply, hC_area,
      smul_zero]
  have h_orbit :
      (symmetrizedOrbit (reversal g) a : Measure S) ((baseProjection g) ⁻¹' C)ᶜ = 0 := by
    have hcompl_eq : ((baseProjection g) ⁻¹' C)ᶜ = (baseProjection g) ⁻¹' Cᶜ := rfl
    rw [hcompl_eq]
    have hmap1 : ((symmetrizedOrbit (reversal g) a).map (baseProjection g) : Measure M) Cᶜ =
        (symmetrizedOrbit (reversal g) a : Measure S) ((baseProjection g) ⁻¹' Cᶜ) :=
      Measure.map_apply (baseProjection g).continuous.measurable hC_meas.compl
    rw [← hmap1, symmetrizedOrbit,
      GrassmannianEquidistribution.symmetrizedOrbit_map (reversal g) a (baseProjection g)
        g.base_reverse]
    have hmap2 : ((GrassmannianEquidistribution.orbitProbability a).map
          (baseProjection g) : Measure M) Cᶜ =
        (GrassmannianEquidistribution.orbitProbability a : Measure S)
          ((baseProjection g) ⁻¹' Cᶜ) :=
      Measure.map_apply (baseProjection g).continuous.measurable hC_meas.compl
    rw [hmap2]
    change Measure.map a.circleMap (@AddCircle.haarAddCircle a.period ⟨a.period_pos⟩)
        ((baseProjection g) ⁻¹' Cᶜ) = 0
    rw [Measure.map_apply a.continuous_circleMap.measurable
      (hC_meas.compl.preimage (baseProjection g).continuous.measurable)]
    have hempty : a.circleMap ⁻¹' ((baseProjection g) ⁻¹' Cᶜ) = ∅ := by
      ext θ
      simp only [mem_preimage, mem_compl_iff, mem_empty_iff_false, iff_false, not_not]
      induction θ using QuotientAddGroup.induction_on with
      | H t => exact ⟨t, by rw [Flow.PeriodicTrajectory.circleMap_coe]⟩
    rw [hempty, measure_empty]
  exact ⟨((baseProjection g) ⁻¹' C)ᶜ, hpre_meas.compl, h_orbit,
    by simpa [compl_compl] using h_liouv⟩

/-- GE-S5-primitive. Symmetrization forgets parametrization and iteration. -/
theorem primitiveSymmetrization
    (a : MarkedOrbit g) :
    symmetrizedOrbit (reversal g) a = symmetrizedOrbit (reversal g) a.primitive ∧
    Measure.MutuallySingular (symmetrizedOrbit (reversal g) a : Measure S) m₀ ∧
    ∀ b : MarkedOrbit g,
      b.point ∈ (Φ).orbit a.point ∨ b.point ∈ (Φ).orbit (reversal g a.point) →
      symmetrizedOrbit (reversal g) b = symmetrizedOrbit (reversal g) a := by
  refine ⟨?_, mutuallySingular_symmetrizedOrbit_liouville g a,
    symmetrizedOrbit_eq_of_mem_orbit_or_reverse g a⟩
  simp only [symmetrizedOrbit, GrassmannianEquidistribution.symmetrizedOrbit,
    orbitProbability_eq_primitive g a]

end GrassmannianYangyang.Provider
