module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Distribution
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Orbit
public import GrassmannianEquidistribution.Paper.ConjugatePoints.AnalyticAtlas

/-!
# The motion atlas of an oriented analytic Riemannian surface

At time t use the preferred angular chart at the actual geodesic
velocity. The equality of the two pullbacks at a common time follows
from the distribution on the unit bundle, before transport is used.
-/

@[expose] public noncomputable section

open Bundle Filter MeasureTheory Set
open scoped ContDiff Manifold Topology Distributions RealInnerProductSpace

namespace GrassmannianEquidistribution.Surface
open Microlocal AngularFrame

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [T2Space M]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  (e : (B × ℝ) ≃L[ℝ] E) (he : MeasurePreserving e volume volume)

local notation "CS" => AngularFrame.chartedSpace o e
local notation "IM" => AngularFrame.isManifold o e

include he in
/-- A distribution with positive spectrum supplies the marked chart at
each unit vector. Its spanning property comes from the moving frame. -/
def angularDataAt :
    letI := CS
    letI := IM
    ∀ u : ScalarDistribution E SM, PositiveAngularSpectrum o e u → SM → AngularData B E :=
  letI := CS
  letI := IM
  fun u hu z ↦
    let c := atPoint o z
    { Ω := c.domain e
      z := c.chart e z
      mem := c.mem_domain e (mem_atPoint o z)
      u := u.read z
      e := e
      expansion := expansion_at o e he u hu z
      X := c.X e
      H := c.H e
      frame := c.span_XHV e (c.read_mem e (mem_atPoint o z)) }

theorem angularDataAt_frame :
    letI := CS
    letI := IM
    ∀ (u : ScalarDistribution E SM) (hu : PositiveAngularSpectrum o e u) (z : SM),
      (angularDataAt o e he u hu z).HasSurfaceFrame (gaussianCurvature IB z.val.proj) := by
  let := CS
  let := IM
  intro u hu z
  let c := atPoint o z
  have hz : z ∈ c.source := mem_atPoint o z
  have h := c.frame_equations e (c.read_mem e hz)
  rw [c.decode_read e hz] at h
  exact ⟨_, _, _, _, h, .rfl, .rfl⟩

variable [CompactSpace M]

local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

/-- A motion atlas through any given unit vector, with analytic overlaps.
The distribution need not yet be invariant. -/
theorem exists_geometricAtlas :
    letI := CS
    letI := IM
    ∀ (u : ScalarDistribution E SM) (hu : PositiveAngularSpectrum o e u) (z : SM),
      ∃ m : MotionAtlas B E,
        (∀ t, m.c t = angularDataAt o e he u hu (Φ t z)) ∧ m.AnalyticOverlaps := by
  let := CS
  let := IM
  intro u hu z
  let a := fun t ↦ angularDataAt o e he u hu (Φ t z)
  obtain ⟨I, U, m, hr, hc, hx, hs, hw, h₀, hk, hf, ha⟩ := orbit_motions o e z
  have h : ∀ t, ∀ᶠ s in 𝓝 t, AgreeNear (a 0).z
      ((m t).pull s (a t).u) ((m s).pull s (a s).u) := by
    intro t
    filter_upwards [hk t] with s hts
    exact u.agreeNear_read (a := Φ t z) (b := Φ s z) (hx t) (hx s) hts.1 hts.2
  exact ⟨⟨a, I, hr, hc, U, hx, hs, m, hw, h₀, h, hf⟩, fun _ ↦ rfl, ha⟩

/-- Apply the coordinate theorem with curvature evaluated along the
projected unit geodesic. No motion data are required from the caller. -/
theorem analytic_in_angular_chart (he : MeasurePreserving e volume volume) :
    letI := CS
    letI := IM
    letI := UnitTangent.compactSpace IB M
    ∀ u : ScalarDistribution E SM, u.SolvesTransport (geodesicVector o e) →
      PositiveAngularSpectrum o e u → ∀ z : SM,
      (∀ ξ, (chartAt E z z, ξ) ∈ chartAnalyticWaveFrontSet (u.read z) →
        ⟪(atPoint o z).X e (chartAt E z z), ξ⟫ = 0 ∧ 0 < ⟪e (0, 1), ξ⟫) ∧
      (∀ b : ℝ → ℝ, ContDiff ℝ 1 b → HasCompactSupport b →
        (∫ t : ℝ, (deriv b t) ^ 2 - gaussianCurvature IB (Φ t z).val.proj * b t ^ 2) < 0 →
        HasAnalyticRepresentative (u.read z) (chartAt E z z)) := by
  let := CS
  let := IM
  let := UnitTangent.compactSpace IB M
  intro u hX hu z
  obtain ⟨m, hm, ha⟩ := exists_geometricAtlas o e he u hu z
  have hγ : Continuous fun t ↦ (Φ t z).val.proj :=
    (FiberBundle.continuous_proj B (fun x : M ↦ TangentSpace IB x)).comp
      (continuous_subtypeVal.comp ((Φ).continuous continuous_id continuous_const))
  have hK := continuous_gauss_along (I := IB) hγ
  have hs : ∀ t, (m.c t).HasSurfaceFrame (gaussianCurvature IB (Φ t z).val.proj) := by
    intro t
    rw [hm t]
    exact angularDataAt_frame o e he u hu _
  have ht : ∀ t, SolvesAnalyticTransport (m.c t).u (m.c t).X := by
    intro t
    rw [hm t]
    exact geodesic_transport o e u hX _
  have h := m.analytic_waveFront hK hs ha ht
  rw [hm 0, Flow.map_zero_apply] at h
  exact h

end GrassmannianEquidistribution.Surface
