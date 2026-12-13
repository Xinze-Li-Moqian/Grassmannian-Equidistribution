module

public import GrassmannianEquidistribution.Paper.ConjugatePoints.GeometricAtlas
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.WaveFrontSet.Representative

/-!
# Lemma 3.3 on the unit tangent bundle

The metric on the tangent bundle is real analytic. The orientation has
rank two. X and V are the velocities of the complete geodesic flow and
positive fiber rotation. The local spectrum hypothesis is distributional
and uniform in the mode on each compact subset of the base chart.
-/

@[expose] public noncomputable section

open Bundle MeasureTheory Set
open scoped ContDiff Manifold RealInnerProductSpace

namespace GrassmannianEquidistribution
open Surface

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  [MeasurableSpace B] [BorelSpace B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [T2Space M] [CompactSpace M]
  [IsManifold 𝓘(ℝ, B) ω M] [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "E" => WithLp 2 (B × ℝ)
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M

/-- Lemma 3.3 (`lem:analytic`). The analytic wave front set annihilates
the geodesic generator and is strictly positive on the vertical generator.
At every unit vector admitting a negative compactly supported variation
along its complete geodesic the distribution has an analytic representative. -/
theorem lemma33 (o : TauCeti.Manifold.Orientation IB M (Fin 2)) :
    let e := (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ).symm
    letI := AngularFrame.chartedSpace o e
    letI := AngularFrame.isManifold o e
    letI := UnitTangent.compactSpace IB M
    ∀ u : ScalarDistribution E SM, u.SolvesTransport (geodesicVector o e) →
      PositiveAngularSpectrum o e u →
      u.analyticWaveFrontSet ⊆
        {q | q.snd (geodesicVector o e q.proj) = 0 ∧ 0 < q.snd (verticalVector o e q.proj)} ∧
      ∀ z : SM, (∃ b : ℝ → ℝ, ContDiff ℝ ∞ b ∧ HasCompactSupport b ∧
        (∫ t : ℝ, (deriv b t) ^ 2 - gaussianCurvature IB (Φ t z).val.proj * b t ^ 2) < 0) →
        u.HasAnalyticRepresentative z := by
  intro e
  let := AngularFrame.chartedSpace o e
  let := AngularFrame.isManifold o e
  let := UnitTangent.compactSpace IB M
  intro u hX hu
  have he : MeasurePreserving e volume volume := WithLp.volume_preserving_toLp _ _
  have h := analytic_in_angular_chart o e he u hX hu
  constructor
  · intro q hq
    let c := AngularFrame.atPoint o q.proj
    have hz := AngularFrame.mem_atPoint o q.proj
    have hp (v : TangentSpace 𝓘(ℝ, E) q.proj) (w : E)
        (hw : mvfderiv 𝓘(ℝ, E) (c.chart e) q.proj v = w) :
        q.snd v = ⟪w, chartFrequency (c.chart e) q⟫ := by
      rw [← hw]
      exact (chartFrequency_pair (q := q) (IsManifold.chart_mem_maximalAtlas q.proj)
        (mem_chart_source E q.proj) v).symm
    change q.snd _ = 0 ∧ 0 < q.snd _
    rw [hp _ _ (c.geodesicVector_chart e hz), hp _ _ (c.verticalVector_chart e hz)]
    exact (h q.proj).1 _ hq
  · rintro z ⟨b, hb, hs, hneg⟩
    exact u.representative_of_chart (mem_chart_source E z)
      ((h z).2 b (hb.of_le (by simp)) hs hneg)

end GrassmannianEquidistribution
