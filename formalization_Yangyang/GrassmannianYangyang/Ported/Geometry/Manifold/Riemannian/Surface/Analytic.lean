-- Ported from formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/Analytic.lean (last changed 7f9e95840c, sha256 c80d6121c94b7eb814cd85ecf67a56851637eb1d62ed0c60e25dde4a26d78e42).
-- Declarations keep their original names; see campaign/migration.md.
module

public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Coordinates
public import GrassmannianYangyang.Ported.Geometry.Manifold.Riemannian.Surface.Oriented

/-!
# Analytic angular fields on a Riemannian surface

Choose an oriented frame near a point. In the inverse base chart f, the
lift of its i-th vector has components (D f)⁻¹ sᵢ and −ω(sᵢ).
The chart is fixed while the point and the angle vary.
-/

@[expose] public section

noncomputable section

open Bundle CovariantDerivative VectorField Set
open scoped ContDiff Manifold Topology

namespace GrassmannianEquidistribution.Surface

open Microlocal

variable {B E : Type*} [NormedAddCommGroup B] [NormedSpace ℝ B]
  [NormedAddCommGroup E] [NormedSpace ℝ E] (e : (B × ℝ) ≃L[ℝ] E)

/-- Real analyticity of a horizontal lift in linear product coordinates. -/
theorem analyticAt_liftField {a : B → B} {p : B → ℝ} {z : E}
    (ha : AnalyticAt ℝ a (baseCoord e z)) (hp : AnalyticAt ℝ p (baseCoord e z)) :
    AnalyticAt ℝ (liftField e a p) z :=
  (e.toContinuousLinearMap.analyticAt _).comp
    ((ha.prod hp.neg).comp ((baseCoord e).analyticAt z))

variable [FiniteDimensional ℝ B]
  {M : Type*} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ω M]
  [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
  [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ω B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]

variable {s : Fin 2 → Π x : M, TangentSpace 𝓘(ℝ, B) x} {U : Set M}

/-- Frame rotation rates inherit real analyticity from the metric. -/
theorem analytic_spin (hs : IsLocalFrameOn 𝓘(ℝ, B) B ω s U) (hU : IsOpen U) (i : Fin 2) :
    ContMDiffOn 𝓘(ℝ, B) 𝓘(ℝ) ω (spin s i) U := by
  exact ContMDiffOn.inner_bundle (E := fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) (b := id)
    (v := s 1) (w := fun y ↦ leviCivitaConnection 𝓘(ℝ, B) M (s 0) y (s i y)) (hs.contMDiffOn 1)
    (contMDiffOn_leviCivitaConnection_apply (n := ω) (m := ω) (k := ω) hU
      le_rfl le_rfl (hs.contMDiffOn i) (hs.contMDiffOn 0))

/-- The angular field and the horizontal lift of the positive normal are analytic. -/
theorem analytic_fields (hs : IsLocalFrameOn 𝓘(ℝ, B) B ω s U) (hU : IsOpen U)
    {f : B → M} {z : E} (hz : f (baseCoord e z) ∈ U)
    (hf : ContMDiffAt 𝓘(ℝ, B) 𝓘(ℝ, B) ω f (baseCoord e z)) (hi : (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) f (baseCoord e z)).IsInvertible) :
    let v := fun i ↦ mpullback 𝓘(ℝ, B) 𝓘(ℝ, B) f (s i)
    let c := fun i ↦ spin s i ∘ f
    AnalyticAt ℝ (geodesicField e (v 0) (v 1) (c 0) (c 1)) z ∧
    AnalyticAt ℝ (normalField e (v 0) (v 1) (c 0) (c 1)) z := by
  have h (i : Fin 2) : AnalyticAt ℝ (liftField e (mpullback 𝓘(ℝ, B) 𝓘(ℝ, B) f (s i)) (spin s i ∘ f)) z :=
    analyticAt_liftField e
      (contMDiffAt_vectorSpace_iff_contDiffAt.mp
        ((hs.contMDiffAt hU hz i).mpullback_vectorField_preimage hf hi le_rfl)).analyticAt
      ((((analytic_spin hs hU i).contMDiffAt (hU.mem_nhds hz)).comp _ hf).contDiffAt.analyticAt)
  have hc := Real.analyticAt_cos.comp ((angleCoord e).analyticAt z)
  have ht := Real.analyticAt_sin.comp ((angleCoord e).analyticAt z)
  exact ⟨(hc.smul (h 0)).add (ht.smul (h 1)), (ht.neg.smul (h 0)).add (hc.smul (h 1))⟩

variable [T2Space M]

/-- A single positively oriented analytic frame works on an open set around x,
for every angle. The curvature and all structure equations are conclusions. -/
theorem exists_analytic_surface_frame (o : TauCeti.Manifold.Orientation 𝓘(ℝ, B) M (Fin 2)) (x : M) :
    let f := (chartAt B x).symm
    ∃ U : Set M, IsOpen U ∧ x ∈ U ∧ U ⊆ (chartAt B x).source ∧
      ∃ s : Fin 2 → Π y : M, TangentSpace 𝓘(ℝ, B) y,
        IsLocalFrameOn 𝓘(ℝ, B) B ω s U ∧ (∀ y ∈ U, Orthonormal ℝ (fun i ↦ s i y)) ∧
        (∀ y ∈ U, TauCeti.riemannianVolumeForm o y (fun i ↦ s i y) = 1) ∧
        ∀ z : E, baseCoord e z ∈ (chartAt B x).target → f (baseCoord e z) ∈ U →
          let v := fun i ↦ mpullback 𝓘(ℝ, B) 𝓘(ℝ, B) f (s i)
          let c := fun i ↦ spin s i ∘ f
          SurfaceFrameAt (baseCoord e z)
            ((leviCivitaConnection 𝓘(ℝ, B) M).scalarCurvature (f (baseCoord e z)) / 2)
            (v 0) (v 1) (c 0) (c 1) ∧
          AnalyticAt ℝ (geodesicField e (v 0) (v 1) (c 0) (c 1)) z ∧
          AnalyticAt ℝ (normalField e (v 0) (v 1) (c 0) (c 1)) z := by
  obtain ⟨U, hU, hx, s, hs, ho, hpos⟩ := exists_oriented_frame ω o x
  let φ := chartAt B x
  refine ⟨U ∩ φ.source, hU.inter φ.open_source, ⟨hx, mem_chart_source B x⟩,
    inter_subset_right, s, hs.mono inter_subset_left, fun y hy ↦ ho y hy.1,
    fun y hy ↦ hpos y hy.1, ?_⟩
  intro z hz hy
  have hf : ContMDiffAt 𝓘(ℝ, B) 𝓘(ℝ, B) ω φ.symm (baseCoord e z) :=
    contMDiffOn_chart_symm.contMDiffAt (φ.open_target.mem_nhds hz)
  have hi : (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) φ.symm (baseCoord e z)).IsInvertible := by
    have h := isInvertible_mfderivWithin_extChartAt_symm (I := 𝓘(ℝ, B)) (x := x)
      (y := baseCoord e z) (by simpa using hz)
    simpa [φ] using! h
  have hsm : IsLocalFrameOn 𝓘(ℝ, B) B ∞ s U :=
    ⟨hs.linearIndependent, hs.generating, fun i ↦ (hs.contMDiffOn i).of_le le_top⟩
  exact ⟨surfaceFrameAt hsm hU ho hy.1 (hf.of_le le_top) hi,
    analytic_fields e hs hU hy.1 hf hi⟩

end GrassmannianEquidistribution.Surface
