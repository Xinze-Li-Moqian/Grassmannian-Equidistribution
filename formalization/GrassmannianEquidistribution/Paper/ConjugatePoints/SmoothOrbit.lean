module

public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Smooth.Angular
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Smooth.OneSided
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Smooth.Transport
public import GrassmannianEquidistribution.Paper.ConjugatePoints.Charts

/-!
# The smooth case, including the regularity step in Lemma 3.1

The positive-mode distribution may be F − 1 in the notation of the
paper. A constant real part in a support gap is sufficient for smoothness.
There is no analyticity assumption on the time maps or on the generator.
-/

@[expose] public section

open Set Filter TopologicalSpace LineDeriv Distribution MeasureTheory
open scoped Distributions Topology ContDiff RealInnerProductSpace ComplexConjugate InnerProduct

namespace GrassmannianEquidistribution.Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
  [FiniteDimensional ℝ B] [MeasurableSpace B] [BorelSpace B]
  [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

theorem TimeMap.propagate_smooth {c d : AngularData B E} (τ : TimeMap c d)
    {ξ : E} (hw : (c.z, ξ) ∈ c.u.waveFrontSet) : (d.z, (τ.back†) ξ) ∈ d.u.waveFrontSet := by
  have h := (mem_waveFrontSet_iff_of_pullback τ.subset τ.mem τ.invariant).mp hw
  rw [τ.image] at h
  exact h

namespace OrbitCharts

variable (o : OrbitCharts B E) {ξ : E}

/-- The positive-mode argument only needs the two-sided time maps, their
invariance, and the equation at time zero for strict sign at time zero. -/
theorem smooth_waveFront_bound (he : SolvesSmoothTransport (o.c 0).u (o.c 0).X)
    (hw : ((o.c 0).z, ξ) ∈ (o.c 0).u.waveFrontSet) :
    ⟪(o.c 0).X (o.c 0).z, ξ⟫ = 0 ∧ 0 < ⟪(o.c 0).V, ξ⟫ := by
  have h0 : o.covector ξ 0 = ξ := by simp [covector, TimeMap.back, o.zero.fderiv_eq]
  have hd := (o.jacobi ξ).vertical 0
  rw [h0] at hd
  have hx := he.characteristic hw
  refine ⟨hx, strict_vertical_of_transport (o.c 0).frame (mem_waveFrontSet_iff.mp hw).2.1 hx
    (j := fun t ↦ ⟪(o.c t).V, o.covector ξ t⟫) (by rw [h0]) hd (.of_forall fun t ↦ ?_)⟩
  obtain ⟨a, ha⟩ := (o.c t).expansion
  exact ha.nonneg_of_mem_waveFrontSet ((o.time t).propagate_smooth hw)

variable [MeasurableSpace E] [BorelSpace E]

/-- No singular point with a negative compact index test, for the
positive-mode distribution in smooth charts. -/
theorem smooth_of_negative_index
    (he : ∀ t, SolvesSmoothTransport (o.c t).u (o.c t).X)
    {b : ℝ → ℝ} (hb : ContDiff ℝ 1 b) (hs : HasCompactSupport b)
    (hneg : (∫ t : ℝ, (deriv b t) ^ 2 - o.K t * b t ^ 2) < 0) :
    (o.c 0).z ∉ (o.c 0).u.singularSupport := by
  rw [← fst_image_waveFrontSet]
  rintro ⟨⟨x, ξ⟩, hw, hx⟩
  change x = (o.c 0).z at hx
  subst x
  have h (t : ℝ) := (o.time t).propagate_smooth hw
  refine (o.jacobi ξ).impossible o.curvature (fun t ↦ (mem_waveFrontSet_iff.mp (h t)).2.1)
    (fun t ↦ (he t).characteristic (h t)) (fun t ↦ ?_) hb hs hneg
  obtain ⟨_, hexp⟩ := (o.c t).expansion
  exact hexp.nonneg_of_mem_waveFrontSet (h t)

/-- The real part is tested only on real test functions. With the zero
mode removed, use c = −1 when the original real part vanishes in a gap. -/
theorem smooth_of_constant_real_part (he : SolvesSmoothTransport (o.c 0).u (o.c 0).X)
    {W : Set E} (ho : IsOpen W) (hp : (o.c 0).z ∈ W) {c : ℝ}
    (hr : ∀ φ : 𝓓((o.c 0).Ω, ℝ), tsupport φ ⊆ W →
      ((o.c 0).u φ).re = c * ∫ x, φ x) :
    (o.c 0).z ∉ (o.c 0).u.singularSupport := by
  apply notMem_singularSupport_of_oneSided (V := (o.c 0).V)
    (fun _ hw ↦ (o.smooth_waveFront_bound he hw).2)
  refine (notMem_singularSupport_iff (o.c 0).mem).mpr
    ⟨W, ho, hp, fun _ ↦ (2 * c : ℂ), contDiffOn_const, fun φ hφ ↦ ?_⟩
  rw [integral_smul_const, Complex.real_smul]
  change (o.c 0).u φ + conj ((o.c 0).u φ) = _
  rw [Complex.add_conj, hr φ hφ]
  push_cast
  ring

end OrbitCharts

end GrassmannianEquidistribution.Microlocal
