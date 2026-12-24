module

public import Grassmannian.Paper.Selection.ExceptionalParameters
public import Grassmannian.Paper.Preliminaries.PrimitivePersistence
public import Grassmannian.MeasureTheory.OrbitalMeasures.ReferenceOrbit
public import Grassmannian.Paper.Selection.DefiningFunction
import Grassmannian.Geometry.Surface.ImmersedZero
import Grassmannian.Paper.Preliminaries.ClosedGeodesics

/-! Applying the countable-exception argument to primitive marked curves. -/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Set Module TauCeti TauCeti.Manifold
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology Grassmannian.SmoothMetric

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "G" => SmoothMetric B M
local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯

omit [Fact (finrank ℝ B = 2)] in
/-- The primitivity of a marked orbit depends only on its parametrized
tangent curve. In a common tangent bundle the entire curve can be fixed. -/
theorem primitive_of_same_trajectory (g h : G) (γ : g.flow.PeriodicTrajectory)
    (δ : h.flow.PeriodicTrajectory) (hp : γ.period = γ.primitive.period)
    (hT : δ.period = γ.period)
    (hcurve : ∀ t, (h.flow t δ.point).val = (g.flow t γ.point).val) :
    δ.period = δ.primitive.period := by
  refine (period_eq_primitive_iff h δ).mpr fun t ht hlt he ↦ ?_
  have hzero : δ.point.val = γ.point.val := by simpa using hcurve 0
  have hret : g.flow t γ.point = γ.point := Subtype.ext <|
    (hcurve t).symm.trans ((congrArg Subtype.val he).trans hzero)
  exact (period_eq_primitive_iff g γ).mp hp t ht (hT ▸ hlt) hret

/-- The simultaneous square perturbation for a common defining function
preserves every primitive parametrized tangent orbit. -/
theorem simultaneous_primitive_square_perturbation {ι : Type*} [Countable ι]
    (g : G) (γ : ι → g.flow.PeriodicTrajectory)
    (hp : ∀ i, (γ i).period = (γ i).primitive.period) (f : Tests)
    (hf : ∀ i t, f (g.base (g.flow t (γ i).point)) = 0)
    (hreg : ∀ i, ∃ t ∈ Ioo 0 (γ i).period,
      mfderiv IB 𝓘(ℝ) f (g.base (g.flow t (γ i).point)) ≠ 0)
    {U : Set G} (hU : U ∈ 𝓝 g) :
    ∃ s : ℝ, let h := g.conformal (s • (f * f))
      h ∈ U ∧ ∀ i, ∃ δ : h.flow.PeriodicTrajectory, δ.period = (γ i).period ∧
        δ.period = δ.primitive.period ∧ h.NondegenerateReturn δ.point δ.period ∧
        ∀ t, (h.flow t δ.point).val = (g.flow t (γ i).point).val := by
  obtain ⟨s, hs, hfamily⟩ := simultaneous_square_perturbation g
    (fun i ↦ (γ i).point) (fun i ↦ (γ i).period) (fun i ↦ (γ i).period_pos)
    (fun i ↦ (γ i).apply_period) f hf hreg hU
  let h := g.conformal (s • (f * f))
  refine ⟨s, hs, fun i ↦ ?_⟩
  obtain ⟨z, hcurve, hnd⟩ := hfamily i
  have hz : z.val = (γ i).point.val := by simpa using hcurve 0
  have ht : h.flow (γ i).period z = z := Subtype.ext <|
    (hcurve _).trans ((congrArg Subtype.val (γ i).apply_period).trans hz.symm)
  let δ : h.flow.PeriodicTrajectory := ⟨z, (γ i).period, (γ i).period_pos, ht, h.exists_flow_ne z⟩
  exact ⟨δ, rfl, primitive_of_same_trajectory g h (γ i) δ (hp i) rfl hcurve, hnd, hcurve⟩

/-- The one-orbit perturbation, used in the single-test density argument. -/
theorem conformal_perturb_primitive (g : G) (γ : g.flow.PeriodicTrajectory)
    (hp : γ.period = γ.primitive.period) {U : Set G} (hU : U ∈ 𝓝 g) :
    ∃ h ∈ U, h ∈ g.conformalClass ∧ ∃ δ : h.flow.PeriodicTrajectory,
      δ.period = γ.period ∧ δ.period = δ.primitive.period ∧
      h.NondegenerateReturn δ.point δ.period ∧
      ∀ t, (h.flow t δ.point).val = (g.flow t γ.point).val := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let β := fun t : ℝ ↦ g.base (g.flow t γ.point)
  have hper : Function.Periodic β γ.period := by
    intro t
    simp only [β, g.flow.map_add, γ.apply_period]
  have hv (t : ℝ) : mfderiv 𝓘(ℝ) IB β t (1 : ℝ) ≠ 0 := by
    rw [← curveVelocity_apply]
    have h := g.unit_ne_zero (g.flow t γ.point)
    rw [g.flow_is_velocity] at h
    exact h
  obtain ⟨f, hf, hreg⟩ := exists_regular_zero_on_periodic_curve γ.period_pos hper
    (g.smooth_base_orbit γ.point) hv
  obtain ⟨s, hs, hδ⟩ := simultaneous_primitive_square_perturbation g (fun _ : Unit ↦ γ)
    (fun _ ↦ hp) f (fun _ ↦ hf) (fun _ ↦ hreg) hU
  exact ⟨_, hs, ⟨s • (f * f), rfl⟩, hδ ()⟩

omit [Fact (finrank ℝ B = 2)] in
/-- Fixing the marked period and the parametrized tangent orbit fixes both
probabilities after transportation to any reference sphere. -/
theorem reference_orbital_probabilities_of_same_trajectory [SecondCountableTopology M]
    (r g h : G) (γ : g.flow.PeriodicTrajectory) (δ : h.flow.PeriodicTrajectory)
    (hT : δ.period = γ.period)
    (hcurve : ∀ t, (h.flow t δ.point).val = (g.flow t γ.point).val) :
    (orbitProbability δ).map (h.radial r) = (orbitProbability γ).map (g.radial r) ∧
      r.referenceOrbit h δ = r.referenceOrbit g γ := by
  let _ : CompactSpace r.Sphere := r.sphere_compact
  let _ : SecondCountableTopology r.Sphere := r.sphereSecondCountable
  have he (t : ℝ) : h.radial r (h.flow t δ.point) = g.radial r (g.flow t γ.point) :=
    Subtype.ext (congrArg r.normalizeVector (hcurve t))
  have ho : (orbitProbability δ).map (h.radial r) = (orbitProbability γ).map (g.radial r) := by
    apply ProbabilityMeasure.toMeasure_injective
    apply ext_of_forall_integral_eq_of_IsFiniteMeasure
    intro F
    let Rg : C(g.Sphere, r.Sphere) := ⟨g.radial r, (g.radial r).continuous⟩
    let Rh : C(h.Sphere, r.Sphere) := ⟨h.radial r, (h.radial r).continuous⟩
    change (∫ z, F.toContinuousMap z ∂((orbitProbability δ).map Rh : Measure r.Sphere)) =
      ∫ z, F.toContinuousMap z ∂((orbitProbability γ).map Rg : Measure r.Sphere)
    rw [integral_map_probability _ Rh F.toContinuousMap,
      integral_map_probability _ Rg F.toContinuousMap]
    change (∫ z, (F.toContinuousMap.comp Rh) z ∂(orbitProbability δ : Measure h.Sphere)) =
      ∫ z, (F.toContinuousMap.comp Rg) z ∂(orbitProbability γ : Measure g.Sphere)
    rw [integral_orbitProbability δ (F.toContinuousMap.comp Rh),
      integral_orbitProbability γ (F.toContinuousMap.comp Rg)]
    simp only [ContinuousMap.comp_apply, Rh, Rg, ContinuousMap.coe_mk, hT, he]
  have href (k : G) (η : k.flow.PeriodicTrajectory) :
      r.referenceOrbit k η =
        midpointProbability ((orbitProbability η).map (k.radial r))
          (((orbitProbability η).map (k.radial r)).map r.reverse) := by
    rw [SmoothMetric.referenceOrbit, symmetrizedOrbit,
      map_midpointProbability _ _ (k.radial r).continuous.measurable]
    congr 1
    rw [map_probability_comp _ k.reverse.continuous.measurable (k.radial r).continuous.measurable,
      map_probability_comp _ (k.radial r).continuous.measurable r.reverse.continuous.measurable]
    congr 1
    exact funext (k.radial_reverse r)
  exact ⟨ho, by rw [href, href, ho]⟩

/-- Lemma 3.1 for a finite family. A single conformal change preserves all
the original arclength parametrizations and makes each prime return nondegenerate. -/
theorem simultaneous_conformal_perturbation {ι : Type*} [Fintype ι] (g : G)
    (γ : ι → g.flow.PeriodicTrajectory) (hp : ∀ i, (γ i).period = (γ i).primitive.period)
    (hdistinct : Function.Injective fun i ↦ baseOrbitTrace g (γ i).point)
    {U : Set G} (hU : U ∈ 𝓝 g) :
    ∃ h ∈ U, h ∈ g.conformalClass ∧ ∀ i, ∃ δ : h.flow.PeriodicTrajectory,
      δ.period = (γ i).period ∧ δ.period = δ.primitive.period ∧
      h.NondegenerateReturn δ.point δ.period ∧
      ∀ t, (h.flow t δ.point).val = (g.flow t (γ i).point).val := by
  obtain ⟨ψ, hf, hreg⟩ := exists_common_defining_function g γ hp hdistinct
  obtain ⟨s, hs, hδ⟩ := simultaneous_primitive_square_perturbation g γ hp ψ hf hreg hU
  exact ⟨_, hs, ⟨s • (ψ * ψ), rfl⟩, hδ⟩

end Grassmannian.Surfaces.Alternative
