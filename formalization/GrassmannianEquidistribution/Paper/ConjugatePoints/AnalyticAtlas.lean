module

public import GrassmannianEquidistribution.Dynamics.Flow.AnalyticMotion
public import GrassmannianEquidistribution.Paper.ConjugatePoints.AnalyticOrbit
public import GrassmannianEquidistribution.Paper.ConjugatePoints.SurfaceAtlas

/-!
# Lemma 3.3 with analyticity required only of the field and chart changes

Comparing two descriptions of the same time gives a chart transition.
In a fixed target chart the analytic ODE argument compares different
times. The combination propagates analyticity from the identity at zero.
-/

@[expose] public section

noncomputable section

open Set Filter TopologicalSpace VectorField MeasureTheory
open scoped Topology ContDiff Distributions InnerProduct RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

namespace FlowAtlas

variable [MeasurableSpace E] [BorelSpace E] (a : FlowAtlas B E)

/-- The analytic equation and the analyticity of the local time maps. -/
structure AnalyticDynamics : Prop where
  equation : ∀ t, SolvesAnalyticTransport (a.c t).u (a.c t).X
  maps : ∀ t, AnalyticAt ℝ ((a.motion t).e t) (a.c 0).z

theorem analyticDynamics_toOrbitCharts (ha : a.AnalyticDynamics) :
    (a.toOrbitCharts (fun t ↦ (ha.equation t).smooth)).HasAnalyticDynamics :=
  ⟨ha.equation, ha.maps⟩

/-- The two conclusions in Lemma 3.3, for the above chart data. -/
theorem waveFront_bound (ha : a.AnalyticDynamics) {ξ : E}
    (hw : ((a.c 0).z, ξ) ∈ chartAnalyticWaveFrontSet (a.c 0).u) :
    ⟪(a.c 0).X (a.c 0).z, ξ⟫ = 0 ∧ 0 < ⟪(a.c 0).V, ξ⟫ :=
  OrbitCharts.waveFront_bound _ (a.analyticDynamics_toOrbitCharts ha) hw

theorem analytic_of_negative_index (ha : a.AnalyticDynamics)
    {b : ℝ → ℝ} (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b)
    (hneg : (∫ t : ℝ, (deriv b t) ^ 2 - a.K t * b t ^ 2) < 0) :
    HasAnalyticRepresentative (a.c 0).u (a.c 0).z :=
  OrbitCharts.analytic_of_negative_index _ (a.analyticDynamics_toOrbitCharts ha) hb hs hneg

end FlowAtlas

/-- At the same time s, the compositions through the source chart are
just the coordinate changes between the two target charts. -/
def MotionAtlas.AnalyticOverlaps (m : MotionAtlas B E) : Prop :=
  ∀ t, ∀ᶠ s in 𝓝 t,
    let f := (m.motion t).e s
    let g := (m.motion s).e s
    AnalyticAt ℝ (f.symm.trans g) (f (m.c 0).z) ∧
    AnalyticAt ℝ (g.symm.trans f) (g (m.c 0).z)

theorem MotionAtlas.analytic_time_maps (m : MotionAtlas B E) (ha : m.AnalyticOverlaps)
    (hX : ∀ t, AnalyticOnNhd ℝ (m.c t).X (m.c t).Ω) (t : ℝ) :
    AnalyticAt ℝ ((m.motion t).e t) (m.c 0).z := by
  let P := fun s ↦ AnalyticAt ℝ ((m.motion s).e s) (m.c 0).z
  have hloc : ∀ r, ∀ᶠ s in 𝓝 r, P r ↔ P s := by
    intro r
    have hg := (m.motion r).analyticAt_nearby (m.around r) (m.mem r)
      (hX r _ ((m.motion r).maps r (m.mem r)))
    filter_upwards [ha r, hg] with s hs h
    exact h.trans ⟨analyticAt_of_transition ((m.motion r).source s (m.mem r)) hs.1,
      analyticAt_of_transition ((m.motion s).source s (m.mem s)) hs.2⟩
  have h₀ : P 0 := by
    unfold P
    rw [m.zero]
    exact analyticAt_id
  exact (isPreconnected_univ.induction₂ (fun r s ↦ P r ↔ P s)
    (fun r _ ↦ (hloc r).filter_mono nhdsWithin_le_nhds)
    (fun _ _ _ _ _ _ ↦ Iff.trans) (fun _ _ _ _ ↦ Iff.symm)
    (mem_univ 0) (mem_univ t)).mp h₀

theorem FlowAtlas.analyticDynamics_of_overlaps (a : FlowAtlas B E)
    (ha : a.AnalyticOverlaps) (hu : ∀ t, SolvesAnalyticTransport (a.c t).u (a.c t).X) :
    a.AnalyticDynamics :=
  ⟨hu, a.analytic_time_maps ha (fun t ↦ (hu t).analyticOnNhd)⟩

variable [MeasurableSpace E] [BorelSpace E]

/-- Both conclusions in the analytic wave front lemma for a surface
orbit in angular coordinates. The inputs are the surface equations, a
compatible atlas of smooth motions, analytic chart changes, the angular
series in each chart and the analytic transport equation. -/
theorem MotionAtlas.analytic_waveFront (m : MotionAtlas B E) {K : ℝ → ℝ}
    (hc : Continuous K) (hs : ∀ t, (m.c t).HasSurfaceFrame (K t))
    (ha : m.AnalyticOverlaps) (hu : ∀ t, SolvesAnalyticTransport (m.c t).u (m.c t).X) :
    (∀ ξ, ((m.c 0).z, ξ) ∈ chartAnalyticWaveFrontSet (m.c 0).u →
      ⟪(m.c 0).X (m.c 0).z, ξ⟫ = 0 ∧ 0 < ⟪(m.c 0).V, ξ⟫) ∧
    (∀ b : ℝ → ℝ, ContDiff ℝ 1 b → HasCompactSupport b →
      (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) < 0 →
      HasAnalyticRepresentative (m.c 0).u (m.c 0).z) := by
  let a := m.ofSurfaceFrames hc hs
  have hd := a.analyticDynamics_of_overlaps ha hu
  exact ⟨fun _ ↦ a.waveFront_bound hd, fun _ ↦ a.analytic_of_negative_index hd⟩

end GrassmannianEquidistribution.Microlocal
