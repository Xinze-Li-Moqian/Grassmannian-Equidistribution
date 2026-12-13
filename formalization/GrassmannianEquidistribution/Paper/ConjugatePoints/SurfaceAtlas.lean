module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Frame
public import GrassmannianEquidistribution.Paper.ConjugatePoints.FlowAtlas

/-!
# Surface frame data for the microlocal argument

The horizontal lift formulas produce both the spanning condition in an
angular chart and the curvature bracket in a family of such charts.
-/

@[expose] public section

noncomputable section

open Filter Set TopologicalSpace Distribution VectorField
open scoped ContDiff Topology Distributions

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

def AngularData.ofSurfaceFrame {Ω : Opens E} {z : E} (hz : z ∈ Ω)
    {u : 𝓓'(Ω, ℂ)} {e : (B × ℝ) ≃L[ℝ] E} {f : ℕ → B → ℂ}
    (hu : HasPositiveAngularExpansion u e f) {K : ℝ} {a b : B → B} {p q : B → ℝ}
    (h : SurfaceFrameAt (baseCoord e z) K a b p q) : AngularData B E where
  Ω := Ω
  z := z
  mem := hz
  u := u
  e := e
  expansion := ⟨f, hu⟩
  X := geodesicField e a b p q
  H := normalField e a b p q
  frame := h.frame_span e

/-- Only germs of the fields enter the bracket computations. -/
def AngularData.HasSurfaceFrame (c : AngularData B E) (K : ℝ) : Prop :=
  ∃ a b p q, SurfaceFrameAt (baseCoord c.e c.z) K a b p q ∧
    c.X =ᶠ[𝓝 c.z] geodesicField c.e a b p q ∧
    c.H =ᶠ[𝓝 c.z] normalField c.e a b p q

theorem AngularData.ofSurfaceFrame_hasSurfaceFrame {Ω : Opens E} {z : E} (hz : z ∈ Ω)
    {u : 𝓓'(Ω, ℂ)} {e : (B × ℝ) ≃L[ℝ] E} {f : ℕ → B → ℂ}
    (hu : HasPositiveAngularExpansion u e f) {K : ℝ} {a b : B → B} {p q : B → ℝ}
    (h : SurfaceFrameAt (baseCoord e z) K a b p q) :
    (AngularData.ofSurfaceFrame hz hu h).HasSurfaceFrame K :=
  ⟨a, b, p, q, h, .rfl, .rfl⟩

theorem AngularData.HasSurfaceFrame.brackets {c : AngularData B E} {K : ℝ}
    (h : c.HasSurfaceFrame K) :
    DifferentiableAt ℝ c.H c.z ∧
    lieBracket ℝ c.X (fun _ ↦ c.V) c.z = -c.H c.z ∧
    lieBracket ℝ c.X c.H c.z = K • c.V ∧
    lieBracket ℝ c.H (fun _ ↦ c.V) c.z = c.X c.z := by
  obtain ⟨a, b, p, q, hs, hx, hh⟩ := h
  refine ⟨(hs.normal_differentiableAt c.e).congr_of_eventuallyEq hh, ?_, ?_, ?_⟩
  · rw [lieBracket_swap, lieBracket, hx.fderiv_eq, hx.eq_of_nhds, hh.eq_of_nhds]
    exact congrArg Neg.neg (hs.bracket_VX c.e)
  · rw [lieBracket, hx.fderiv_eq, hh.fderiv_eq, hx.eq_of_nhds, hh.eq_of_nhds]
    exact hs.bracket_XH c.e
  · rw [lieBracket, hh.fderiv_eq, hh.eq_of_nhds, hx.eq_of_nhds]
    exact hs.bracket_HV c.e

/-- Supply the geometric part of the flow atlas from the base structure
equations. No additional bracket hypothesis is needed. -/
def MotionAtlas.ofSurfaceFrames (m : MotionAtlas B E) {K : ℝ → ℝ}
    (hc : Continuous K) (h : ∀ t, (m.c t).HasSurfaceFrame (K t)) : FlowAtlas B E where
  toMotionAtlas := m
  K := K
  curvature := hc
  horizontal t := (h t).brackets.1
  bracketV t := (h t).brackets.2.1
  bracketH t := (h t).brackets.2.2.1

end GrassmannianEquidistribution.Microlocal
