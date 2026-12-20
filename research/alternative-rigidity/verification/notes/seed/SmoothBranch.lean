module

public import Grassmannian.Paper.Theorem_1_3.Alternative.ReturnCover
import all Grassmannian.Dynamics.PoincareMap.SelectJetsFlowBox

/-! Every germ of a local inverse of the two-sheeted projection takes a
smooth disk to a smooth disk, on a neighborhood of the center. -/

@[expose] public noncomputable section

open Bundle Filter Module
open scoped ContDiff Manifold Topology

namespace Grassmannian.NoWidth
open Grassmannian.OrientationLift

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [Fact (finrank ℝ B = 2)] {M : Type*} [TopologicalSpace M] [ChartedSpace B M]
  [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]

local notation "IB" => 𝓘(ℝ,B)

theorem smooth_lift_param (g : SmoothMetric B M) {w : (metric g).Sphere}
    {σ : g.Sphere → (metric g).Sphere} (ht : Tendsto σ (𝓝 (sphereProjection g w)) (𝓝 w))
    (hr : ∀ᶠ y in 𝓝 (sphereProjection g w), sphereProjection g (σ y) = y)
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a : E → g.Sphere}
    (ha : Tendsto a (𝓝 0) (𝓝 (sphereProjection g w)))
    (hs : ∀ᶠ y in 𝓝 (0 : E), ContMDiffAt 𝓘(ℝ, E) (IB).tangent ∞ (fun x ↦ (a x).val) y) :
    ∀ᶠ y in 𝓝 (0 : E),
      ContMDiffAt 𝓘(ℝ, E) (IB).tangent ∞ (fun x ↦ (σ (a x)).val) y := by
  obtain ⟨Q,hQ,hinv⟩ := Surfaces.Dynamics.smooth_ambient_inverse g w
  have he : ∀ᶠ x in 𝓝 (0 : E), (σ (a x)).val = Q (a x).val := by
    filter_upwards [(ht.comp ha).eventually hinv, ha.eventually hr] with x hx hy
    change Q (sphereProjection g (σ (a x))).val = (σ (a x)).val at hx
    rw [hy] at hx
    exact hx.symm
  have htval := (continuous_subtypeVal.tendsto (sphereProjection g w)).comp ha
  filter_upwards [he.eventually_nhds, htval.eventually hQ, hs] with y he' hy hy'
  exact (hy.comp y hy').congr_of_eventuallyEq he'

end Grassmannian.NoWidth
