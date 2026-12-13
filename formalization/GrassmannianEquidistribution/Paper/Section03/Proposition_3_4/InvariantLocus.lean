module

public import GrassmannianEquidistribution.Paper.Section03.Proposition_3_4.ReturnValue
public import GrassmannianEquidistribution.Paper.ConjugatePoints.GeometricAtlas
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.WaveFrontSet.AnalyticValue

/-! # Proposition 3.4. Pointwise invariance along every regular orbit -/

@[expose] public noncomputable section

open Bundle Set TauCeti Filter Real MeasureTheory
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface

open Microlocal AngularFrame

variable {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

local notation "IB" => 𝓘(ℝ, B)
local notation "SM" => UnitTangent 𝓘(ℝ, B) M
local notation "ℰ" => WithLp 2 (B × ℝ)
local notation "IE" => 𝓘(ℝ, ℰ)
local notation "ι" => ContinuousLinearEquiv.symm (WithLp.prodContinuousLinearEquiv 2 ℝ B ℝ)

variable (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2))
local notation "CS" => AngularFrame.chartedSpace o ι
local notation "IM" => AngularFrame.isManifold o ι
local notation "Φ" => UnitTangent.flow 𝓘(ℝ, B) M
local notation "Dens" => DualDensityTest IE SM ℝ (Trivial SM ℝ)

variable [CompactSpace M] [T2Space M]

variable [MeasurableSpace B] [BorelSpace B]

theorem analyticValue_flow :
    letI := CS
    letI := IM
    letI := UnitTangent.compactSpace IB M
    ∀ (u : ScalarDistribution ℰ SM), u.SolvesTransport (geodesicVector o ι) →
    PositiveAngularSpectrum o ι u →
    ∀ z : SM, (∀ t, u.HasAnalyticRepresentative (Φ t z)) →
      ∀ t, u.analyticValue (Φ t z) = u.analyticValue z := by
  let := CS
  have := IM
  have := UnitTangent.compactSpace IB M
  intro u hX hu z ha t
  have he : MeasurePreserving ι volume volume := WithLp.volume_preserving_toLp _ _
  obtain ⟨m,hm,_⟩ := exists_geometricAtlas o ι he u hu z
  have hγ : Continuous fun t ↦ (Φ t z).val.proj :=
    (FiberBundle.continuous_proj B (fun x : M ↦ TangentSpace IB x)).comp
      (continuous_subtypeVal.comp ((Φ).continuous continuous_id continuous_const))
  have hK := continuous_gauss_along (I := IB) hγ
  have hs : ∀ s, (m.c s).HasSurfaceFrame (gaussianCurvature IB (Φ s z).val.proj) := by
    intro s
    rw [hm]
    exact angularDataAt_frame o ι he u hu _
  have ht : ∀ s, SolvesSmoothTransport (m.c s).u (m.c s).X := by
    intro s
    rw [hm]
    exact (geodesic_transport o ι u hX _).smooth
  have hr : ∀ s, HasAnalyticRepresentative (m.c s).u (m.c s).z := by
    intro s
    rw [hm]
    exact (u.representative_iff_chart (mem_chart_source ℰ _)).mp (ha s)
  have hv : analyticValue (m.c 0).u (m.c 0).z = analyticValue (m.c t).u (m.c t).z :=
    (m.ofSurfaceFrames hK hs).value_eq ht hr t
  rw [hm 0, Flow.map_zero_apply, hm t] at hv
  exact hv.symm

end GrassmannianEquidistribution.Surface

