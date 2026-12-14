module

public import GrassmannianYangyang.Frozen.Geometry.Area
public import GrassmannianYangyang.Frozen.Geometry.SurfaceEuler
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import GrassmannianYangyang.Library.GaussBonnet.OrientationCover
import GrassmannianYangyang.Library.GaussBonnet.OrientedIntegral
import Mathlib.Analysis.InnerProductSpace.PiL2
import TauCeti.Geometry.Manifold.ChartedSpace
import TauCeti.Geometry.Manifold.ModelTransport.Diffeomorph
import TauCeti.Geometry.Manifold.PullbackGroupoid
import TauCeti.Geometry.Manifold.Riemannian.VolumeDensity.Isometry
import TauCeti.Topology.Instances.Shrink

/-!
# Gauss–Bonnet for the paper's smooth metrics

Apply the oriented formula to the canonical orientation cover of a small
surface. The covering degree cancels, and the formula transports to the
original surface through the isometry to a small model.
-/

public noncomputable section

open Bundle MeasureTheory Module TauCeti TauCeti.Manifold
open scoped ContDiff Manifold
open scoped GrassmannianEquidistribution.OrientationLift

namespace GrassmannianYangyang.Provider

open GrassmannianEquidistribution.OrientationLift
open GrassmannianYangyang.Library.GaussBonnet

private theorem gaussBonnet_small
    {B : Type} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [T2Space M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M]
    (g : SmoothMetric B M) :
    (∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)) =
      2 * Real.pi * (surfaceEuler B M : ℝ) := by
  have hcover := oriented_integral (metric g) (canonical B M)
  rw [integral_orientationCover, euler_orientationCover] at hcover
  push_cast at hcover
  rw [nsmul_eq_mul] at hcover
  exact mul_left_cancel₀ (Nat.cast_ne_zero.mpr Nat.card_pos.ne')
    (hcover.trans (by ring))

universe u v

/-- The complete orientation-free Gauss–Bonnet formula for the frozen paper statement. -/
theorem gaussBonnet
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) :
    (∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M)) =
      2 * Real.pi * (surfaceEuler B M : ℝ) := by
  let P := EuclideanSpace ℝ (Fin 2)
  let : Fact (finrank ℝ P = 2) := ⟨finrank_euclideanSpace_fin⟩
  let L : B ≃L[ℝ] P := ContinuousLinearEquiv.ofFinrankEq
    ((Fact.out (p := finrank ℝ B = 2)).trans (finrank_euclideanSpace_fin (𝕜 := ℝ)).symm)
  let : Small.{0} B := small_of_injective L.injective
  let : Small.{0} M := ChartedSpace.small_of_lindelof B M
  let S := Shrink.{0} M
  let p : S ≃ₜ M := (Shrink.homeomorph M).symm
  let : ChartedSpace B S := p.pullbackChartedSpace
  let : IsManifold 𝓘(ℝ, B) ∞ S := p.pullback_isManifold 𝓘(ℝ, B) ∞
  let : ChartedSpace P S := L.toDiffeomorph.toHomeomorph.chartedSpaceComp S
  let : IsManifold 𝓘(ℝ, P) ∞ S := L.toDiffeomorph.isManifold_chartedSpaceComp S
  let ΦB := p.pullbackDiffeomorph 𝓘(ℝ, B) ∞
  let Φ : S ≃ₘ^∞⟮𝓘(ℝ, P), 𝓘(ℝ, B)⟯ M :=
    (L.toDiffeomorph.chartedSpaceCompDiffeomorph S).trans ΦB
  let : T2Space S := p.isEmbedding.t2Space
  let : CompactSpace S := Function.Surjective.compactSpace p.symm.continuous p.symm.surjective
  let : MeasurableSpace S := borel S
  let : BorelSpace S := ⟨rfl⟩
  let hΦ : ContMDiff 𝓘(ℝ, P) 𝓘(ℝ, B) (∞ + 1) Φ := by simpa using Φ.contMDiff
  let hinj (x : S) := (Φ.isInvertible_mfderiv (by simp) (x := x)).injective
  let gS : SmoothMetric P S := g.pullback Φ hΦ hinj
  let : RiemannianBundle (TangentSpace 𝓘(ℝ, B) : M → Type _) := ⟨g.toRiemannianMetric⟩
  let := g.continuous_metric
  let : RiemannianBundle (TangentSpace 𝓘(ℝ, P) : S → Type _) := ⟨gS.toRiemannianMetric⟩
  let := gS.continuous_metric
  let iso := g.pullbackRiemannianIsometry Φ hΦ hinj
  have hiso : iso.toDiffeomorph = Φ := g.toDiffeomorph_pullbackRiemannianIsometry Φ hΦ hinj
  have hmeasure : MeasurePreserving Φ (area gS : Measure S) (area g : Measure M) := by
    rw [← hiso, RiemannianIsometry.coe_toDiffeomorph]
    exact iso.measurePreserving_riemannianVolume
  have hcurv (x : S) : gS.scalarCurvature x = g.scalarCurvature (Φ x) :=
    g.scalarCurvature_pullback Φ hΦ hinj x
  have harea : (∫ x : S, gS.scalarCurvature x / 2 ∂(area gS : Measure S)) =
      ∫ x : M, g.scalarCurvature x / 2 ∂(area g : Measure M) := by
    simp only [hcurv]
    exact hmeasure.integral_comp Φ.toHomeomorph.measurableEmbedding
      (fun x ↦ g.scalarCurvature x / 2)
  let : FiniteCWType M := FiniteCWType.of_isManifold (I := 𝓘(ℝ, B)) M
  let : FiniteCWType S := FiniteCWType.of_isManifold (I := 𝓘(ℝ, P)) S
  have heuler : surfaceEuler P S = surfaceEuler B M :=
    ((p.symm.trans Homeomorph.ulift.symm).eulerChar_eq.trans (eulerChar_ulift S)).symm
  have h := gaussBonnet_small gS
  rwa [harea, heuler] at h

end GrassmannianYangyang.Provider
