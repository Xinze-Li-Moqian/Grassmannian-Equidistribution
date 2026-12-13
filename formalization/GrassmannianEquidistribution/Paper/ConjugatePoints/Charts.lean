module

public import GrassmannianEquidistribution.Analysis.Fourier.Angular.Expansion
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Jacobi.LieTransport
public import TauCeti.Analysis.Distribution.ChangeOfVariables

/-!
# Angular charts and cotangent transport along a complete orbit
-/

@[expose] public section

noncomputable section

open Filter Set TopologicalSpace MeasureTheory VectorField
open scoped Distributions Topology ContDiff InnerProduct RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- An angular chart with a marked point z. V is the constant angular
coordinate vector. The base B can be taken to be Euclidean two-space. -/
structure AngularData (B E : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] where
  Ω : Opens E
  z : E
  mem : z ∈ Ω
  u : 𝓓'(Ω, ℂ)
  e : (B × ℝ) ≃L[ℝ] E
  expansion : ∃ a, HasPositiveAngularExpansion u e a
  X : E → E
  H : E → E
  frame : Submodule.span ℝ ({X z, H z, e (0, 1)} : Set E) = ⊤

def AngularData.V (c : AngularData B E) : E := c.e (0, 1)

/-- A chart expression for a time map and the local distributional
invariance identity. Its domain may depend on time. -/
structure TimeMap (c d : AngularData B E) where
  f : OpenPartialHomeomorph E E
  smooth : ContDiffOn ℝ (⊤ : ℕ∞) f f.source
  inverse : ContDiffOn ℝ (⊤ : ℕ∞) f.symm f.target
  image : f c.z = d.z
  U : Opens E
  mem : c.z ∈ U
  subset : U ≤ c.Ω
  source : (U : Set E) ⊆ f.source
  maps : MapsTo f U d.Ω
  invariant : (Distribution.restrictCLM c.u : 𝓓'(U, ℂ)) =
    Distribution.compCLMOfOpenPartialHomeomorph f smooth inverse source maps d.u

namespace TimeMap

variable {c d : AngularData B E}

def back (τ : TimeMap c d) : E →L[ℝ] E := fderiv ℝ τ.f.symm d.z

end TimeMap

/-- Around each time t we may compute in the one fixed chart c t. Here y
and A describe the position and inverse differential in that chart. The
last two equations identify the pulled-back frame vectors on overlaps.
Only the derivatives at t are used. -/
structure OrbitCharts (B E : Type*) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
    [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] where
  c : ℝ → AngularData B E
  time : ∀ t, TimeMap (c 0) (c t)
  zero : ((time 0).f.symm : E → E) =ᶠ[𝓝 (c 0).z] id
  K : ℝ → ℝ
  curvature : Continuous K
  horizontal : ∀ t, DifferentiableAt ℝ (c t).H (c t).z
  bracketV : ∀ t, lieBracket ℝ (c t).X (fun _ ↦ (c t).V) (c t).z = -(c t).H (c t).z
  bracketH : ∀ t, lieBracket ℝ (c t).X (c t).H (c t).z = K t • (c t).V
  variation : ∀ t, ∃ (y : ℝ → E) (A : ℝ → E →L[ℝ] E),
    y t = (c t).z ∧ HasDerivAt y ((c t).X (y t)) t ∧
    HasDerivAt A (-(A t).comp (fderiv ℝ (c t).X (y t))) t ∧
    ∀ᶠ s in 𝓝 t, (time s).back (c s).V = A s (c t).V ∧
      (time s).back ((c s).H (c s).z) = A s ((c t).H (y s))

namespace OrbitCharts

variable (o : OrbitCharts B E) {ξ : E}

/-- A covector in the starting chart is pushed forward by the
transpose of the differential of the inverse time map. -/
def covector (ξ : E) (t : ℝ) : E := ((o.time t).back†) ξ

theorem jacobi (ξ : E) : JacobiTransport o.K (fun t ↦ (o.c t).X (o.c t).z)
    (fun t ↦ (o.c t).H (o.c t).z) (fun t ↦ (o.c t).V) (o.covector ξ) := by
  refine jacobiTransport_of_local_charts ξ (fun t ↦ (o.c t).frame) (fun t ↦ ?_)
  obtain ⟨y, A, hy, hd, hA, he⟩ := o.variation t
  refine ⟨y, A, (o.c t).X, (o.c t).H, fun _ ↦ (o.c t).V, hd, hA,
    differentiableAt_const _, hy.symm ▸ o.horizontal t, ?_, ?_, ?_⟩
  · rw [hy]
    exact o.bracketV t
  · rw [hy]
    exact o.bracketH t
  · filter_upwards [he] with s hs
    simp only [covector, ContinuousLinearMap.adjoint_inner_right, hs.1, hs.2, and_self]

end OrbitCharts

end GrassmannianEquidistribution.Microlocal
