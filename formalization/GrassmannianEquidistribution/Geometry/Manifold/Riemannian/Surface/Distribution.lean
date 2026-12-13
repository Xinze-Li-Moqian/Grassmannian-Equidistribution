module

public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.FourierPhase
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Surface.Canonical
public import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.UnitTangent.Compact
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Atlas
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.LieDerivative

/-!
# Weak equations and Fourier series on a unit tangent bundle
-/

@[expose] public noncomputable section

open Bundle Real Set Filter MeasureTheory TopologicalSpace
open scoped ContDiff Manifold Topology Distributions

namespace GrassmannianEquidistribution.Surface
open Microlocal AngularFrame

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [MeasurableSpace E] [BorelSpace E]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "IE" => 𝓘(ℝ, E)
local notation "TM" => TangentBundle 𝓘(ℝ, B) M
local notation "SM" => UnitTangent 𝓘(ℝ, B) M

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
  (e : (B × ℝ) ≃L[ℝ] E)

variable [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

variable [T2Space M]

local notation "CS" => AngularFrame.chartedSpace o e
local notation "IM" => AngularFrame.isManifold o e

section Fourier

variable [MeasurableSpace B] [BorelSpace B]

/-- The positive distributional Fourier series in every oriented angular
chart. The functions a k are only read on the base chart. The frequencies
are k+1 for k starting at zero. Only convergence of the ordinary partial
sums on each test is assumed. -/
def PositiveAngularSpectrum :
    letI := CS
    letI := IM
    ScalarDistribution E SM → Prop :=
  letI := CS
  letI := IM
  fun u ↦ ∀ c : AngularFrame o, ∃ a : ℕ → B → ℂ, LocallyBoundedModes c.baseDomain a ∧
    ∀ φ : 𝓓(⟨c.target e, c.open_target e⟩, ℂ),
      Tendsto (fun n ↦ ∑ k ∈ Finset.range n, ∫ w, angularTerm e a k w * φ w)
        atTop (𝓝 ((u.inChart (c := c.chart e)
          (IsManifold.subset_maximalAtlas ⟨c, rfl⟩)).complexPairing φ))

theorem expansion_at (he : MeasurePreserving e volume volume) :
    letI := CS
    letI := IM
    ∀ u : ScalarDistribution E SM, PositiveAngularSpectrum o e u →
      ∀ z : SM, ∃ a, HasPositiveAngularExpansion (u.read z) e a := by
  let := CS
  let := IM
  intro u hu z
  obtain ⟨a, ha, hh⟩ := hu (atPoint o z)
  have h : ∀ φ : 𝓓(chartRegion E z, ℂ),
      HasSum (fun k ↦ ∫ w, angularTerm e a k w * φ w) ((u.read z).complexPairing φ) := by
    intro φ
    apply (ha.hasSum_iff_partialSums he (fun _ hw ↦ (atPoint o z).base_mem e hw) φ _).mpr
    rw [← u.inChart_preferred]
    exact hh φ
  exact ⟨_, ha.expansion he (atPoint o z).isOpen_baseDomain
    (fun _ hw ↦ (atPoint o z).base_mem e hw) h⟩

end Fourier

variable [CompactSpace M]

/-- The intrinsic geodesic derivative of a test density is well defined. -/
theorem geodesic_density_derivative :
    letI := CS
    letI := IM
    letI := UnitTangent.compactSpace IB M
    ∀ ρ : TauCeti.DualDensityTest IE SM ℝ (Trivial SM ℝ), ∃! σ,
      ScalarDistribution.IsDensityDerivative (geodesicVector o e) ρ σ := by
  let := CS
  let := IM
  let := UnitTangent.compactSpace IB M
  intro ρ
  exact ScalarDistribution.existsUnique_densityDerivative
    (Y := fun p ↦ (atPoint o p).X e)
    (fun p _ hx ↦ (atPoint o p).geodesicVector_chart e hx)
    (fun p ↦ (show AnalyticOnNhd ℝ ((atPoint o p).X e) (chartRegion E p) from
      fun _ hw ↦ ((atPoint o p).analytic_XH e hw).1).contDiffOn_of_completeSpace) ρ

/-- Xu=0, tested on global densities, gives precisely the required chart PDE. -/
theorem geodesic_transport :
    letI := CS
    letI := IM
    letI := UnitTangent.compactSpace IB M
    ∀ u : ScalarDistribution E SM, u.SolvesTransport (geodesicVector o e) →
      ∀ z : SM, SolvesAnalyticTransport (u.read z) ((atPoint o z).X e) := by
  let := CS
  let := IM
  let := UnitTangent.compactSpace IB M
  intro u hu z
  exact ScalarDistribution.SolvesTransport.in_chart (Y := fun p ↦ (atPoint o p).X e)
    (fun p _ hx ↦ (atPoint o p).geodesicVector_chart e hx) hu
    (fun p _ hw ↦ ((atPoint o p).analytic_XH e hw).1) z

end GrassmannianEquidistribution.Surface
