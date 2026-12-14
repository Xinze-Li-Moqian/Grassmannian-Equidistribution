module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology
import GrassmannianYangyang.Provider.Paper.UniformHyperbolicTracking

public noncomputable section

open Bundle Filter Module Set TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang

universe u v

/-- Lifted lines and rays for a smoothly convergent family without conjugate points
are uniformly tracked in both directions by auxiliary hyperbolic lines and rays. -/
theorem uniformHyperbolicTracking
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (x₀ : M) (h g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M)
    (hg : NoConjugatePoints g) (hgSeq : ∀ n : ℕ, NoConjugatePoints (gSeq n))
    (hSeq : Tendsto gSeq atTop (𝓝 g)) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover x₀ ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover x₀).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let circle : Set ℂ := Metric.sphere 0 1
    let ray : Set ℝ := Ici 0
    let d : disk → disk → ℝ := fun z w ↦
      2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
    let gp : disk → disk → disk → ℝ := fun z w o ↦ (d z o + d w o - d z w) / 2
    ∀ e : UniversalCover x₀ ≃ₜ disk,
      (∀ x y : UniversalCover x₀,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (d (e x) (e y))) →
      ∃ scale δ : ℝ, 1 ≤ scale ∧ 0 ≤ δ ∧
        (∀ x y z o : disk, min (gp x y o) (gp y z o) - δ ≤ gp x z o) ∧
        let D : ℝ := 92 * scale ^ 2 * δ
        ∀ k : SmoothMetric B M, k ∈ insert g (range gSeq) →
          ∀ (v : UnitSphere k) (c : C(ℝ, disk)),
            (∀ t : ℝ, UniversalCover.proj (e.symm (c t)) =
              baseProjection k (geodesicFlow k t v)) →
            (∀ s t : ℝ,
              |t - s| / scale ≤ d (c s) (c t) ∧ d (c s) (c t) ≤ scale * |t - s|) ∧
            ∃ a b : circle, a ≠ b ∧
              Tendsto (fun t ↦ (c t).val) atBot (𝓝 a.val) ∧
              Tendsto (fun t ↦ (c t).val) atTop (𝓝 b.val) ∧
              (∃ line : C(ℝ, disk), (∀ s t : ℝ, d (line s) (line t) = |t - s|) ∧
                Tendsto (fun t ↦ (line t).val) atBot (𝓝 a.val) ∧
                Tendsto (fun t ↦ (line t).val) atTop (𝓝 b.val) ∧
                (∀ s : ℝ, ∃ t : ℝ, d (c s) (line t) ≤ D) ∧
                (∀ t : ℝ, ∃ s : ℝ, d (line t) (c s) ≤ D)) ∧
              ∀ ε : ℝ, ε = 1 ∨ ε = -1 →
                ∃ l : C(ray, disk), l ⟨0, le_refl 0⟩ = c 0 ∧
                  (∀ s t : ray, d (l s) (l t) = |t.val - s.val|) ∧
                  Tendsto (fun t ↦ (l t).val) atTop (𝓝 (if ε = 1 then b.val else a.val)) ∧
                  (∀ s : ray, ∃ t : ray, d (c (ε * s.val)) (l t) ≤ D) ∧
                  (∀ t : ray, ∃ s : ray, d (l t) (c (ε * s.val)) ≤ D) :=
  Provider.uniformHyperbolicTracking x₀ h g gSeq hg hgSeq hSeq

end GrassmannianYangyang
