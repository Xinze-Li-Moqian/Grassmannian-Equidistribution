module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FlowEquation
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Vertical
public import GrassmannianEquidistribution.Geometry.Manifold.VectorField.Chart

/-!
# The intrinsic canonical fields on the unit tangent bundle
-/

@[expose] public noncomputable section

open Bundle Real Set Filter TauCeti.Manifold VectorField
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface
open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "IE" => 𝓘(ℝ, E)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable {o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)}
  (c : AngularFrame o) (e : (B × ℝ) ≃L[ℝ] E)

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "CS" => AngularFrame.chartedSpace o e

variable (o) in
/-- The infinitesimal generator of positive fiber rotation. -/
def verticalVector (z : SM) : letI := CS; TangentSpace IE z :=
  letI := CS
  tangentSpaceCast IE (rotate o 0 z) z (curveVelocity IE (fun t ↦ rotate o t z) 0)

theorem AngularFrame.verticalVector_chart {z : SM} (hz : z ∈ c.source) :
    letI := CS
    mfderiv IE IE (c.chart e) z (verticalVector o e z) = e (0, 1) := by
  let := CS
  have := AngularFrame.isManifold o e
  have hc : c.chart e ∈ atlas E SM := ⟨c, rfl⟩
  exact chart_velocity hc (γ := fun t ↦ rotate o t z) (rotate_zero o z)
    ((c.eventually_rotate e hz).mono fun _ ht ↦ ht.1) (c.hasDerivAt_rotate e hz)

variable [T2Space M] [CompactSpace M]

local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

variable (o) in
/-- The generator of the complete unit geodesic flow. -/
def geodesicVector (z : SM) : letI := CS; TangentSpace IE z :=
  letI := CS
  tangentSpaceCast IE (Φ 0 z) z (curveVelocity IE (fun t ↦ Φ t z) 0)

theorem AngularFrame.geodesicVector_chart {z : SM} (hz : z ∈ c.source) :
    letI := CS
    mfderiv IE IE (c.chart e) z (geodesicVector o e z) = c.X e (c.chart e z) := by
  let := CS
  have := AngularFrame.isManifold o e
  have hc : c.chart e ∈ atlas E SM := ⟨c, rfl⟩
  have h : Continuous (fun t ↦ Φ t z) := (Φ).continuous continuous_id continuous_const
  have h₀ : Φ 0 z ∈ c.source := by rwa [Flow.map_zero_apply]
  refine chart_velocity hc (γ := fun t ↦ Φ t z) ((Φ).map_zero_apply z)
    (h.continuousAt.eventually (c.open_source.eventually_mem h₀)) ?_
  simpa only [Flow.map_zero_apply, Function.comp_def] using c.hasDerivAt_orbit e h₀

/-- The intrinsic bracket [V,X] reads as the horizontal lift of the
positive unit normal in every oriented frame. -/
theorem AngularFrame.horizontalNormal_chart {z : SM} (hz : z ∈ c.source) :
    letI := CS
    letI := AngularFrame.isManifold o e
    mfderiv IE IE (c.chart e) z
        (mlieBracket IE (verticalVector o e) (geodesicVector o e) z) =
      c.H e (c.chart e z) := by
  let := CS
  let := AngularFrame.isManifold o e
  have : FiniteDimensional ℝ E := .of_injective e.symm.toLinearMap e.symm.injective
  have hc : c.chart e ∈ atlas E SM := ⟨c, rfl⟩
  have hw : c.chart e z ∈ c.target e := c.read_mem e hz
  exact (chart_bracket hc hz (V := verticalVector o e) (W := geodesicVector o e)
    (A := fun _ ↦ e (0, 1)) (B := c.X e)
    (fun _ h ↦ c.verticalVector_chart e h) (fun _ h ↦ c.geodesicVector_chart e h)
    (differentiableAt_const _) (c.analytic_XH e hw).1.differentiableAt).trans
      (c.bracket_VX e hw)

end GrassmannianEquidistribution.Surface
