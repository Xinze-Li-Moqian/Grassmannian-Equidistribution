module

public import Grassmannian.Paper.Theorem_1_3.Alternative.GenericCriterion
public import Grassmannian.Paper.Theorem_1_3.Alternative.OpenReturns
public import Grassmannian.Paper.Theorem_1_3.Alternative.ExceptionalParameters
import Grassmannian.Geometry.Surface.ImmersedZero
import Grassmannian.Topology.ResidualHits
import Grassmannian.Paper.Preliminaries.ClosedGeodesics
import Grassmannian.MeasureTheory.Probability.Borel

/-!
# Approximating periodic vectors by nondegenerate ones

First perturb the metric and preserve the chosen marked curve. At
continuity points of the open hitting conditions, the approximation
can be made in phase space alone. This gives the generic property
needed for rigidity without a generic jet theorem.
-/

@[expose] public noncomputable section

open Bundle TauCeti TauCeti.Manifold Filter Set Module
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.Surfaces.Alternative

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] (g : SmoothMetric B M)

local notation "IB" => 𝓘(ℝ, B)
local notation "Tests" => C^∞⟮IB, M; 𝓘(ℝ), ℝ⟯
local notation "G" => SmoothMetric B M

/-- Each marked positive return persists as the identical parametrized
curve for arbitrarily close metrics at which this return is nondegenerate. -/
theorem perturb_period (z : g.Sphere) {T : ℝ} (hT : 0 < T)
    (hfix : g.flow T z = z) {U : Set G} (hU : U ∈ 𝓝 g) :
    ∃ h ∈ U, ∃ w : h.Sphere, w.val = z.val ∧ h.flow T w = w ∧ h.NondegenerateReturn w T := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace IB x) := ⟨g.toRiemannianMetric⟩
  let γ := fun t : ℝ ↦ g.base (g.flow t z)
  have hper : Function.Periodic γ T := by
    intro t
    simp only [γ, g.flow.map_add, hfix]
  have hv (t : ℝ) : mfderiv 𝓘(ℝ) IB γ t (1 : ℝ) ≠ 0 := by
    rw [← curveVelocity_apply]
    have h := g.unit_ne_zero (g.flow t z)
    rw [g.flow_is_velocity] at h
    exact h
  obtain ⟨f,hf,hr⟩ := exists_regular_zero_on_periodic_curve hT hper (g.smooth_base_orbit z) hv
  exact square_return_near g z hT hfix f hf hr hU

variable [SecondCountableTopology M]

/-- On a residual set of smooth metrics every periodic vector lies in the
closure of the vectors admitting at least one nondegenerate positive return. -/
theorem genericPeriodicApproximation :
    ∀ᶠ g : G in residual G, PeriodicApproximation g := by
  by_cases hG : Nonempty G
  case neg => exact Eventually.of_forall fun g ↦ (hG ⟨g⟩).elim
  obtain ⟨r⟩ := hG
  let _ : SecondCountableTopology r.Sphere := r.sphereSecondCountable
  let A := fun g : G ↦ g.radial r '' {z | ∃ T : ℝ, 0 < T ∧ g.flow T z = z}
  let D := fun g : G ↦ g.radial r '' NondegenerateVectors g
  have ho : ∀ W : Set r.Sphere, IsOpen W → IsOpen {g | ∃ y ∈ D g, y ∈ W} := by
    intro W hW
    simpa only [D, exists_mem_image] using isOpen_nondegenerateVectors r hW
  have hpert : ∀ g, ∀ y ∈ A g, g ∈ closure {h | y ∈ D h} := by
    rintro g _ ⟨z,⟨T,hT,hfix⟩,rfl⟩
    rw [mem_closure_iff]
    intro U hU hg
    obtain ⟨h,hh,w,hw,ht,hn⟩ := perturb_period g z hT hfix (hU.mem_nhds hg)
    refine ⟨h,hh,w,⟨T,hT,ht,hn⟩,?_⟩
    exact Subtype.ext (congrArg r.normalizeVector hw)
  filter_upwards [residual_of_open_hits A D ho hpert] with g hg
  intro p hp
  have h : g.radial r p ∈ closure (g.radial r '' NondegenerateVectors g) :=
    hg ⟨p,hp,rfl⟩
  rw [← (g.radial r).image_closure] at h
  exact (g.radial r).injective.mem_set_image.mp h

end Grassmannian.Surfaces.Alternative
