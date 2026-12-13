module

public import GrassmannianEquidistribution.Dynamics.Flow.Variation
public import GrassmannianEquidistribution.Paper.ConjugatePoints.ChartSegments

/-!
# From local flow data to cotangent transport

Only coordinate compatibility at the *same* time is assumed. The
transport equation gives invariance between different times. Local
motions give the inverse variational equation, with no derivative of a
time-dependent choice of charts.
-/

@[expose] public section

noncomputable section

open Filter Set TopologicalSpace Distribution VectorField MeasureTheory
open scoped ContDiff Topology Distributions InnerProduct RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- A family of flow segments. The motion indexed by t describes nearby
times s in a *fixed* target chart c t. Its source is a neighborhood U t
of the initial point in c 0. The two overlap conditions are the coordinate
compatibility of the scalar distribution and of the frame, respectively. -/
structure MotionAtlas (B E : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] where
  c : ℝ → AngularData B E
  I : ℝ → Opens ℝ
  around : ∀ t, t ∈ I t
  connected : ∀ t, IsPreconnected (I t : Set ℝ)
  U : ℝ → Opens E
  mem : ∀ t, (c 0).z ∈ U t
  subset : ∀ t, U t ≤ (c 0).Ω
  motion : ∀ t, SmoothMotion (I t) (U t) (c t).Ω (c t).X
  image : ∀ t, (motion t).e t (c 0).z = (c t).z
  zero : (motion 0).e 0 = OpenPartialHomeomorph.refl E
  overlap : ∀ t, ∀ᶠ s in 𝓝 t, AgreeNear (c 0).z
    ((motion t).pull s (c t).u) ((motion s).pull s (c s).u)
  frameOverlap : ∀ t, ∀ᶠ s in 𝓝 t,
    (motion s).back s (c 0).z (c s).V = (motion t).back s (c 0).z (c t).V ∧
    (motion s).back s (c 0).z ((c s).H (c s).z) =
      (motion t).back s (c 0).z ((c t).H ((motion t).e s (c 0).z))

/-- The two bracket identities encode the geometry of the surface along the orbit. -/
structure FlowAtlas (B E : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    extends MotionAtlas B E where
  K : ℝ → ℝ
  curvature : Continuous K
  horizontal : ∀ t, DifferentiableAt ℝ (c t).H (c t).z
  bracketV : ∀ t, lieBracket ℝ (c t).X (fun _ ↦ (c t).V) (c t).z = -(c t).H (c t).z
  bracketH : ∀ t, lieBracket ℝ (c t).X (c t).H (c t).z = K t • (c t).V

namespace FlowAtlas

variable [MeasurableSpace E] [BorelSpace E] (a : FlowAtlas B E)

/-- Constancy on each interval, then constancy of the germ on ℝ. -/
theorem invariant (he : ∀ t, SolvesSmoothTransport (a.c t).u (a.c t).X) (t : ℝ) :
    AgreeNear (a.c 0).z (a.c 0).u ((a.motion t).pull t (a.c t).u) := by
  refine AgreeNear.all_times (a := fun s ↦ (a.motion s).pull s (a.c s).u) ?_ ?_ t
  · rw [(a.motion 0).pull_of_refl a.zero]
    exact ⟨a.U 0, a.mem 0, a.subset 0, le_rfl, (restrictCLM_self _).symm⟩
  · intro r
    filter_upwards [(a.I r).isOpen.mem_nhds (a.around r), a.overlap r] with s hs hh
    rw [(a.motion r).pull_eq (he r) (a.connected r) (a.around r) hs]
    exact hh

/-- The global-in-time hypotheses of the Jacobi argument now follow
from local transport and the change of coordinates at each time. -/
def toOrbitCharts (he : ∀ t, SolvesSmoothTransport (a.c t).u (a.c t).X) :
    OrbitCharts B E where
  c := a.c
  time t := TimeMap.ofGerm (a.motion t) t (a.image t) (a.invariant he t)
  zero := by
    change (((a.motion 0).e 0).symm : E → E) =ᶠ[𝓝 (a.c 0).z] id
    rw [a.zero]
    exact .rfl
  K := a.K
  curvature := a.curvature
  horizontal := a.horizontal
  bracketV := a.bracketV
  bracketH := a.bracketH
  variation t := by
    let z := (a.c 0).z
    have hX := (he t).differentiableAt ((a.motion t).maps t (a.mem t))
    refine ⟨fun s ↦ (a.motion t).e s z, fun s ↦ (a.motion t).back s z, a.image t,
      (a.motion t).ode t (a.around t) z (a.mem t),
      (a.motion t).inverse_variation (a.around t) (a.mem t) hX, ?_⟩
    filter_upwards [a.frameOverlap t] with s hs
    have hh : (TimeMap.ofGerm (a.motion s) s (a.image s) (a.invariant he s)).back =
        (a.motion s).back s z := by
      change fderiv ℝ ((a.motion s).e s).symm (a.c s).z =
        fderiv ℝ ((a.motion s).e s).symm ((a.motion s).e s (a.c 0).z)
      rw [a.image]
    rw [hh]
    exact hs

end FlowAtlas

end GrassmannianEquidistribution.Microlocal
