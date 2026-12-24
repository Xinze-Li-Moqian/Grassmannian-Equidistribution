module

public import Grassmannian.Paper.Preliminaries.PrimitivePersistence
public import Grassmannian.MeasureTheory.OrbitalMeasures.ReferenceOrbit
public import Grassmannian.Geometry.Liouville.Probability
public import Grassmannian.Geometry.Liouville.RadialFlow
import Grassmannian.Geometry.Liouville.WeakContinuity
import Mathlib.MeasureTheory.Integral.DominatedConvergence

/-! Weak continuity of orbital probabilities, using a continuous
extension to marked segments on the reference sphere. -/

@[expose] public noncomputable section

open Filter MeasureTheory Set Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

local notation "G" => SmoothMetric B M

/-- Oriented uniform arclength probability of a marked segment on a fixed sphere. -/
def referenceSegment (r : G) (p : G × r.Sphere × ℝ) : ProbabilityMeasure r.Sphere :=
  let μ : ProbabilityMeasure ℝ := ⟨volume.restrict (Ioc 0 1), ⟨by simp [Real.volume_Ioc]⟩⟩
  μ.map (fun t : ℝ ↦ r.radialFlow p.1 (t * p.2.2) p.2.1)

private theorem referenceSegment_integral (r : G) (p : G × r.Sphere × ℝ)
    (F : C(r.Sphere, ℝ)) : ∫ z, F z ∂(referenceSegment r p : Measure r.Sphere) =
      ∫ t in (0 : ℝ)..1, F (r.radialFlow p.1 (t * p.2.2) p.2.1) := by
  rw [intervalIntegral.integral_of_le zero_le_one]
  let flow := fun t : ℝ ↦ r.radialFlow p.1 (t * p.2.2) p.2.1
  have hflow : Continuous flow :=
    (r.radialFlow p.1).continuous (continuous_id.mul continuous_const) continuous_const
  change (∫ z, F z ∂Measure.map flow (volume.restrict (Ioc 0 1))) =
    ∫ t, F (flow t) ∂volume.restrict (Ioc 0 1)
  exact integral_map hflow.measurable.aemeasurable F.continuous.aestronglyMeasurable

set_option maxHeartbeats 500000 in
theorem continuous_referenceSegment (r : G) : Continuous (referenceSegment r) := by
  let _ : CompactSpace r.Sphere := r.sphere_compact
  apply ProbabilityMeasure.continuous_iff_forall_continuousMap_continuous_integral.mpr
  intro F
  simp_rw [referenceSegment_integral]
  let q := fun p : (G × r.Sphere × ℝ) × ℝ ↦ (p.1.1, p.2 * p.1.2.2, p.1.2.1)
  have hq : Continuous q := by unfold q; fun_prop
  refine intervalIntegral.continuous_parametric_intervalIntegral_of_continuous'
    (f := fun (p : G × r.Sphere × ℝ) (t : ℝ) ↦ F (r.radialFlow p.1 (t * p.2.2) p.2.1))
    (F.continuous.comp ((r.continuous_radialFlow ⊤ le_top).comp hq)) _ _

variable [SecondCountableTopology M]

/-- On a periodic mark, segment arclength agrees with Haar arclength
on the marked period circle, with the original orientation. -/
theorem referenceSegment_eq_orbit (r g : G) (γ : g.flow.PeriodicTrajectory) :
    referenceSegment r (g, g.radial r γ.point, γ.period) =
      (orbitProbability γ).map (g.radial r) := by
  let _ : CompactSpace r.Sphere := r.sphere_compact
  let _ : SecondCountableTopology r.Sphere := r.sphereSecondCountable
  apply ProbabilityMeasure.toMeasure_injective
  apply ext_of_forall_integral_eq_of_IsFiniteMeasure
  intro F
  let R : C(g.Sphere, r.Sphere) := ⟨g.radial r, (g.radial r).continuous⟩
  change (∫ z, F.toContinuousMap z ∂(referenceSegment r (g, g.radial r γ.point, γ.period) :
      Measure r.Sphere)) = ∫ z, F.toContinuousMap z ∂((orbitProbability γ).map R : Measure r.Sphere)
  rw [referenceSegment_integral]
  rw [integral_map_probability _ R F.toContinuousMap,
    show (fun z ↦ F.toContinuousMap (R z)) = (F.toContinuousMap.comp R : g.Sphere → ℝ) from rfl,
    integral_orbitProbability]
  have hi : r.radial g (g.radial r γ.point) = γ.point := (g.radial r).symm_apply_apply γ.point
  simp only [SmoothMetric.radialFlow_apply, hi, ContinuousMap.comp_apply]
  simpa only [zero_mul, one_mul, smul_eq_mul, inv_mul_eq_div, R, ContinuousMap.coe_mk] using
    intervalIntegral.integral_comp_mul_right (a := (0 : ℝ)) (b := 1)
      (fun t ↦ F.toContinuousMap (g.radial r (g.flow t γ.point))) γ.period_pos.ne'

private def symmetricReferenceSegment (r : G) (p : G × r.Sphere × ℝ) :
    ProbabilityMeasure r.Sphere :=
  midpointProbability (referenceSegment r p) ((referenceSegment r p).map r.reverse)

omit [SecondCountableTopology M] in
private theorem continuous_symmetricReferenceSegment (r : G) :
    Continuous (symmetricReferenceSegment r) := by
  let _ : CompactSpace r.Sphere := r.sphere_compact
  apply ProbabilityMeasure.continuous_iff_forall_continuousMap_continuous_integral.mpr
  intro F
  simp only [symmetricReferenceSegment, integral_midpointProbability, integral_map_probability]
  exact (((ProbabilityMeasure.continuous_integral_continuousMap F).comp
    (continuous_referenceSegment r)).add
    ((ProbabilityMeasure.continuous_integral_continuousMap (F.comp r.reverse)).comp
      (continuous_referenceSegment r))).div_const _

private theorem symmetricReferenceSegment_eq (r g : G) (γ : g.flow.PeriodicTrajectory) :
    symmetricReferenceSegment r (g, g.radial r γ.point, γ.period) = r.referenceOrbit g γ := by
  rw [symmetricReferenceSegment, referenceSegment_eq_orbit, SmoothMetric.referenceOrbit,
    symmetrizedOrbit, map_midpointProbability _ _ (g.radial r).continuous.measurable]
  congr 1
  rw [map_probability_comp _ (g.radial r).continuous.measurable r.reverse.continuous.measurable,
    map_probability_comp _ g.reverse.continuous.measurable (g.radial r).continuous.measurable]
  congr 1
  exact funext (fun z ↦ (g.radial_reverse r z).symm)

/-- A continuously varying radially marked trajectory gives continuous
oriented and symmetrized orbital probabilities. -/
theorem continuous_orbital_probabilities_from_marks
    {X : Type*} [TopologicalSpace X] (r : G) (h : X → G)
    (γ : ∀ x, (h x).flow.PeriodicTrajectory)
    (hc : Continuous (fun x ↦ (h x, (h x).radial r (γ x).point, (γ x).period))) :
    Continuous (fun x ↦ (orbitProbability (γ x)).map ((h x).radial r)) ∧
      Continuous (fun x ↦ r.referenceOrbit (h x) (γ x)) := by
  constructor
  · exact ((continuous_referenceSegment r).comp hc).congr fun x ↦
      referenceSegment_eq_orbit r (h x) (γ x)
  · exact ((continuous_symmetricReferenceSegment r).comp hc).congr fun x ↦
      symmetricReferenceSegment_eq r (h x) (γ x)

variable [Fact (finrank ℝ B = 2)]

/-- Primitive nondegenerate witnesses persist in any prescribed weak
neighborhood of their symmetrized orbital probability. -/
theorem primitive_nondegenerate_reference_persists (r g : G)
    (γ : g.flow.PeriodicTrajectory) (hp : γ.period = γ.primitive.period)
    (hnd : g.NondegenerateReturn γ.point γ.period)
    (V : Set (ProbabilityMeasure r.Sphere)) (hV : V ∈ 𝓝 (r.referenceOrbit g γ)) :
    ∀ᶠ h in 𝓝 g, ∃ δ : h.flow.PeriodicTrajectory, δ.period = δ.primitive.period ∧
      h.NondegenerateReturn δ.point δ.period ∧ r.referenceOrbit h δ ∈ V := by
  apply (primitive_nondegenerate_persists g r γ hp hnd
    ((continuous_symmetricReferenceSegment r).continuousAt.preimage_mem_nhds
      (symmetricReferenceSegment_eq r g γ ▸ hV))).mono
  rintro h ⟨δ, hδ, hnδ, hv⟩
  exact ⟨δ, hδ, hnδ, symmetricReferenceSegment_eq r h δ ▸ hv⟩

/-- Finitely many primitive nondegenerate witnesses persist simultaneously
in any joint weak neighborhood of their orbital probabilities. -/
theorem finite_reference_weak_persists {ι : Type*} [Finite ι] (r g : G)
    (γ : ι → g.flow.PeriodicTrajectory) (hp : ∀ i, (γ i).period = (γ i).primitive.period)
    (hnd : ∀ i, g.NondegenerateReturn (γ i).point (γ i).period)
    {V : Set (G × (ι → ProbabilityMeasure r.Sphere))}
    (hV : V ∈ 𝓝 (g, fun i ↦ r.referenceOrbit g (γ i))) :
    ∀ᶠ h in 𝓝 g, ∃ δ : ι → h.flow.PeriodicTrajectory,
      (∀ i, (δ i).period = (δ i).primitive.period) ∧
      (∀ i, h.NondegenerateReturn (δ i).point (δ i).period) ∧
      (h, fun i ↦ r.referenceOrbit h (δ i)) ∈ V := by
  obtain ⟨U, hU, P, hP, hv⟩ := mem_nhds_prod_iff.mp hV
  rw [nhds_pi] at hP
  obtain ⟨I, -, W, hW, hw⟩ := Filter.mem_pi.mp hP
  have he := eventually_all.mpr fun i ↦
    primitive_nondegenerate_reference_persists r g (γ i) (hp i) (hnd i) (W i) (hW i)
  filter_upwards [hU, he] with h hh hδ
  choose δ hprim hreg hmem using hδ
  exact ⟨δ, hprim, hreg, hv ⟨hh, hw (fun i _ ↦ hmem i)⟩⟩

/-- A strict weak condition on a fixed finite orbital mixture and the
Liouville probability persists in a neighborhood of the metric. -/
theorem finite_mixture_weak_persists [MeasurableSpace M] [BorelSpace M] [Nonempty M]
    (r g : G) {n : ℕ} (γ : Fin (n + 1) → g.flow.PeriodicTrajectory)
    (hp : ∀ i, (γ i).period = (γ i).primitive.period)
    (hnd : ∀ i, g.NondegenerateReturn (γ i).point (γ i).period)
    (a : Fin (n + 1) → ℝ) (ha : ∀ i, 0 < a i)
    {W : Set (ProbabilityMeasure r.Sphere × ProbabilityMeasure r.Sphere)} (hW : IsOpen W) :
    let mix := fun (h : G) (δ : Fin (n + 1) → h.flow.PeriodicTrajectory) ↦
      weightedProbability Finset.univ a (fun i _ ↦ (ha i).le)
        (Finset.sum_pos (fun i _ ↦ ha i) Finset.univ_nonempty) (fun i ↦ r.referenceOrbit h (δ i))
    (mix g γ, g.liouville.map (g.radial r)) ∈ W →
      ∀ᶠ h in 𝓝 g, ∃ δ : Fin (n + 1) → h.flow.PeriodicTrajectory,
        (∀ i, (δ i).period = (δ i).primitive.period) ∧
        (∀ i, h.NondegenerateReturn (δ i).point (δ i).period) ∧
        (mix h δ, h.liouville.map (h.radial r)) ∈ W := by
  dsimp only
  intro hg
  let avg := fun p : Fin (n + 1) → ProbabilityMeasure r.Sphere ↦
    weightedProbability Finset.univ a (fun i _ ↦ (ha i).le)
      (Finset.sum_pos (fun i _ ↦ ha i) Finset.univ_nonempty) p
  have hc : Continuous avg := by
    apply ProbabilityMeasure.continuous_iff_forall_continuousMap_continuous_integral.mpr
    intro F
    simp only [avg, integral_weightedProbability]
    exact (continuous_finsetSum _ fun i _ ↦ continuous_const.mul
      ((ProbabilityMeasure.continuous_integral_continuousMap F).comp
        (continuous_apply i))).div_const _
  have hV := hW.preimage ((hc.comp continuous_snd).prodMk
    (r.continuous_liouville_reference.comp continuous_fst))
  exact finite_reference_weak_persists r g γ hp hnd (hV.mem_nhds hg)

end Grassmannian.Surfaces.Alternative
