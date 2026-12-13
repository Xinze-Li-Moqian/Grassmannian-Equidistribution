module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.Angular
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.ChangeOfVariables
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.VectorField
public import GrassmannianEquidistribution.Paper.ConjugatePoints.Charts

/-!
# The chartwise statement of Lemma 3.3

The geometric data are local along an orbit. In particular we never
differentiate an arbitrary choice of coordinates as a function of time.
The analytic estimates, the transport of singular directions, strict sign,
index contradiction and analytic representation are conclusions.
-/

@[expose] public section

noncomputable section

open Filter Set TopologicalSpace MeasureTheory LineDeriv VectorField
open scoped Distributions Topology ContDiff InnerProduct RealInnerProductSpace

namespace GrassmannianEquidistribution.Microlocal

section

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

namespace TimeMap

variable {c d : AngularData B E}

theorem propagate (τ : TimeMap c d) (ha : AnalyticAt ℝ τ.f c.z)
    {ξ : E} (hw : (c.z, ξ) ∈ chartAnalyticWaveFrontSet c.u) :
    (d.z, (τ.back†) ξ) ∈ chartAnalyticWaveFrontSet d.u := by
  have h := mem_chartAnalyticWaveFrontSet_of_pullback τ.subset τ.mem ha τ.invariant hw
  rw [τ.image] at h
  exact h

end TimeMap

namespace OrbitCharts

variable (o : OrbitCharts B E) {ξ : E}

/-- Additional hypotheses for the analytic case. The same orbit data
and frame calculation can also be used for merely smooth metrics. -/
structure HasAnalyticDynamics : Prop where
  equation : ∀ t, SolvesAnalyticTransport (o.c t).u (o.c t).X
  maps : ∀ t, AnalyticAt ℝ (o.time t).f (o.c 0).z

theorem characteristic (ha : o.HasAnalyticDynamics)
    (hw : ((o.c 0).z, ξ) ∈ chartAnalyticWaveFrontSet (o.c 0).u)
    (t : ℝ) : ⟪(o.c t).X (o.c t).z, o.covector ξ t⟫ = 0 :=
  (ha.equation t).characteristic ((o.time t).propagate (ha.maps t) hw)

theorem positive (ha : o.HasAnalyticDynamics)
    (hw : ((o.c 0).z, ξ) ∈ chartAnalyticWaveFrontSet (o.c 0).u)
    (t : ℝ) : 0 < ⟪(o.c t).V, o.covector ξ t⟫ := by
  refine (o.jacobi ξ).positive (fun s ↦ ((o.time s).propagate (ha.maps s) hw).2.1)
    (o.characteristic ha hw) (fun s ↦ ?_) t
  obtain ⟨_, hexp⟩ := (o.c s).expansion
  exact hexp.nonneg_of_mem_chartAnalyticWaveFrontSet ((o.time s).propagate (ha.maps s) hw)

/-- The strict one-sided inclusion of Lemma 3.3, at the marked point. -/
theorem waveFront_bound (ha : o.HasAnalyticDynamics)
    (hw : ((o.c 0).z, ξ) ∈ chartAnalyticWaveFrontSet (o.c 0).u) :
    ⟪(o.c 0).X (o.c 0).z, ξ⟫ = 0 ∧ 0 < ⟪(o.c 0).V, ξ⟫ := by
  refine ⟨(ha.equation 0).characteristic hw, ?_⟩
  simpa [covector, TimeMap.back, o.zero.fderiv_eq] using o.positive ha hw 0

theorem no_waveFront_of_negative_index (ha : o.HasAnalyticDynamics)
    {b : ℝ → ℝ} (hb : ContDiff ℝ 1 b)
    (hs : HasCompactSupport b) (hneg : (∫ t : ℝ, (deriv b t) ^ 2 - o.K t * b t ^ 2) < 0)
    (ξ : E) : ((o.c 0).z, ξ) ∉ chartAnalyticWaveFrontSet (o.c 0).u := by
  intro hw
  exact (o.jacobi ξ).impossible o.curvature (fun t ↦ ((o.time t).propagate (ha.maps t) hw).2.1)
    (o.characteristic ha hw) (fun t ↦ (o.positive ha hw t).le) hb hs hneg

/-- A fixed compact negative variation gives an analytic representative on
an open neighborhood of the marked point. -/
theorem analytic_of_negative_index [MeasurableSpace E] [BorelSpace E]
    (ha : o.HasAnalyticDynamics) {b : ℝ → ℝ} (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b)
    (hneg : (∫ t : ℝ, (deriv b t) ^ 2 - o.K t * b t ^ 2) < 0) :
    HasAnalyticRepresentative (o.c 0).u (o.c 0).z :=
  hasAnalyticRepresentative_of_no_waveFront (o.c 0).mem (o.no_waveFront_of_negative_index ha hb hs hneg)

end OrbitCharts

end

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- The remaining geometric inputs are explicit. If a putative analytic
wave front covector can be transported through angular charts as a
characteristic covector satisfying the frame equations, then a negative
compact index variation rules it out. The charts may vary with time. -/
theorem not_forall_chartAnalyticWaveFrontSet_of_negative_index
    [FiniteDimensional ℝ E] {B : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
    {Ω : ℝ → Opens E} {u : ∀ t, 𝓓'(Ω t, ℂ)} {e : ℝ → (B × ℝ) ≃L[ℝ] E}
    {a : ℝ → ℕ → B → ℂ} {K b : ℝ → ℝ} {X H η : ℝ → E}
    (hu : ∀ t, HasPositiveAngularExpansion (u t) (e t) (a t))
    (h : JacobiTransport K X H (fun t ↦ e t (0, 1)) η) (hK : Continuous K)
    (hx : ∀ t, ⟪X t, η t⟫ = 0) (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b)
    (hneg : (∫ t : ℝ, (deriv b t) ^ 2 - K t * b t ^ 2) < 0) (z : ℝ → E) :
    ¬ ∀ t, (z t, η t) ∈ chartAnalyticWaveFrontSet (u t) := by
  intro hw
  exact h.impossible hK (fun t ↦ (hw t).2.1) hx
    (fun t ↦ (hu t).nonneg_of_mem_chartAnalyticWaveFrontSet (hw t)) hb hs hneg

end GrassmannianEquidistribution.Microlocal
