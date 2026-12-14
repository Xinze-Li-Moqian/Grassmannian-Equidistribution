module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianEquidistribution.Paper.Definitions.Geometry.Radial
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology

public noncomputable section

open Bundle Manifold MeasureTheory Module Set TauCeti
open scoped ContDiff ENNReal Manifold TauCeti.MetricCInfty

namespace GrassmannianYangyang.Provider

universe u v

/-- Comparing a compact family on the reference unit sphere gives positive
lower and finite upper bounds for every tangent norm. -/
private theorem compareTangentNorms
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M]
    (h : SmoothMetric B M) (K : Set (SmoothMetric B M)) (hK : IsCompact K) :
    ∃ scale : ℝ, 1 ≤ scale ∧ ∀ g ∈ K,
      ∀ (x : M) (v : TangentSpace 𝓘(ℝ, B) x),
        scale⁻¹ * Real.sqrt (h.inner x v v) ≤ Real.sqrt (g.inner x v v) ∧
          Real.sqrt (g.inner x v v) ≤ scale * Real.sqrt (h.inner x v v) := by
  let _ : CompactSpace h.Sphere := h.sphere_compact
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨h.toRiemannianMetric⟩
  let Q : Set (SmoothMetric B M × h.Sphere) := K ×ˢ univ
  let value (q : SmoothMetric B M × h.Sphere) : ℝ :=
    Real.sqrt (q.1.inner q.2.val.proj q.2.val.snd q.2.val.snd)
  have hQ : IsCompact Q := hK.prod isCompact_univ
  have hv : Continuous value := Real.continuous_sqrt.comp
    (GrassmannianEquidistribution.SmoothMetric.continuous_metric_pairing ⊤
      (P := SmoothMetric B M × h.Sphere) (x := fun q ↦ q.2.val.proj)
      (u := fun q ↦ q.2.val.snd) (w := fun q ↦ q.2.val.snd)
      (continuous_subtypeVal.comp continuous_snd) (continuous_subtypeVal.comp continuous_snd)
      continuous_fst)
  obtain ⟨lo, hlo, hlow⟩ := hQ.exists_forall_le' hv.continuousOn
    (a := 0) fun q _ ↦ Real.sqrt_pos.mpr (q.1.pos _ _ (h.unit_ne_zero q.2))
  obtain ⟨hi, hhigh⟩ := hQ.bddAbove_image hv.continuousOn
  let scale := max 1 (max lo⁻¹ hi)
  have hs : 1 ≤ scale := le_max_left _ _
  have hslo : scale⁻¹ ≤ lo := inv_le_of_inv_le₀ hlo
    ((le_max_left lo⁻¹ hi).trans (le_max_right 1 (max lo⁻¹ hi)))
  have hshi : hi ≤ scale := (le_max_right lo⁻¹ hi).trans (le_max_right 1 (max lo⁻¹ hi))
  refine ⟨scale, hs, ?_⟩
  intro g hg x v
  by_cases hzero : v = 0
  · simp [hzero]
  let r : ℝ := ‖v‖
  let w : TangentSpace 𝓘(ℝ, B) x := r⁻¹ • v
  have hr : 0 < r := norm_pos_iff.mpr hzero
  have hunit : ‖w‖ = 1 := by
    simp [w, norm_smul, hr.ne', r]
  let z : h.Sphere := ⟨⟨x, w⟩, hunit⟩
  have hvlo : scale⁻¹ ≤ value (g, z) := hslo.trans (hlow (g, z) ⟨hg, mem_univ _⟩)
  have hvhi : value (g, z) ≤ scale := (hhigh ⟨(g, z), ⟨hg, mem_univ _⟩, rfl⟩).trans hshi
  have hrv : r • w = v := smul_inv_smul₀ hr.ne' v
  have hnv : Real.sqrt (h.inner x v v) = r := by
    change Real.sqrt (inner ℝ v v) = _
    rw [real_inner_self_eq_norm_sq, Real.sqrt_sq (norm_nonneg _)]
  have hgv : Real.sqrt (g.inner x v v) = r * value (g, z) := by
    change Real.sqrt (g.inner x v v) = r * Real.sqrt (g.inner x w w)
    rw [← hrv, g.fiber_square_smul, Real.sqrt_mul (sq_nonneg r), Real.sqrt_sq hr.le]
  rw [hnv, hgv, mul_comm scale⁻¹ r, mul_comm scale r]
  exact ⟨mul_le_mul_of_nonneg_left hvlo hr.le, mul_le_mul_of_nonneg_left hvhi hr.le⟩

/-- Positive pointwise speed factors compare the corresponding intrinsic
extended distances. Both infima use the same differentiable paths. -/
private theorem scaledRiemannianEDist_le
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    (g h : SmoothMetric B M) (a b : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hnorm : ∀ (x : M) (v : TangentSpace 𝓘(ℝ, B) x),
      a * Real.sqrt (g.inner x v v) ≤ b * Real.sqrt (h.inner x v v))
    (x y : M) :
    let d : SmoothMetric B M → ENNReal := fun k ↦
      letI : RiemannianBundle (fun z : M ↦ TangentSpace 𝓘(ℝ, B) z) :=
        ⟨k.toRiemannianMetric⟩
      Manifold.riemannianEDist 𝓘(ℝ, B) x y
    ENNReal.ofReal a * d g ≤ ENNReal.ofReal b * d h := by
  have ha0 : ENNReal.ofReal a ≠ 0 := (ENNReal.ofReal_pos.mpr ha).ne'
  have hb0 : ENNReal.ofReal b ≠ 0 := (ENNReal.ofReal_pos.mpr hb).ne'
  simp only [Manifold.riemannianEDist_def, ENNReal.mul_iInf_of_ne ha0 ENNReal.ofReal_ne_top,
    ENNReal.mul_iInf_of_ne hb0 ENNReal.ofReal_ne_top]
  refine iInf_mono fun γ ↦ iInf_mono fun _ ↦ ?_
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top, ← lintegral_const_mul' _
    _ ENNReal.ofReal_ne_top]
  apply lintegral_mono
  intro t
  let v : TangentSpace 𝓘(ℝ, B) (γ t) :=
    mfderiv (𝓡∂ 1) 𝓘(ℝ, B) (⇑γ) t 1
  have hn (k : SmoothMetric B M) :
      letI : RiemannianBundle (fun z : M ↦ TangentSpace 𝓘(ℝ, B) z) := ⟨k.toRiemannianMetric⟩
      ‖v‖ₑ = ENNReal.ofReal (Real.sqrt (k.inner (γ t) v v)) := by
    let _ : RiemannianBundle (fun z : M ↦ TangentSpace 𝓘(ℝ, B) z) := ⟨k.toRiemannianMetric⟩
    have hnormValue : ‖v‖ = Real.sqrt (k.inner (γ t) v v) := by
      change ‖v‖ = Real.sqrt (inner ℝ v v)
      rw [real_inner_self_eq_norm_sq, Real.sqrt_sq (norm_nonneg _)]
    exact (ofReal_norm v).symm.trans (congrArg ENNReal.ofReal hnormValue)
  change ENNReal.ofReal a * _ ≤ ENNReal.ofReal b * _
  rw [hn g, hn h, ← ENNReal.ofReal_mul ha.le, ← ENNReal.ofReal_mul hb.le]
  exact ENNReal.ofReal_le_ofReal (hnorm _ _)

/-- A compact family of smooth metrics has one comparison factor with a fixed
metric. It bounds both tangent norms and intrinsic distances on the common
universal cover, with each bundle metric pulled back along its projection. -/
theorem coverComparison
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (o : M) (h : SmoothMetric B M) (K : Set (SmoothMetric B M)) (hK : IsCompact K) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    let liftedNorm : SmoothMetric B M → (x : UniversalCover o) → TangentSpace 𝓘(ℝ, B) x → ℝ :=
      fun g x v ↦ Real.sqrt ((g.universalCover o).inner x v v)
    let liftedDistance : SmoothMetric B M → UniversalCover o → UniversalCover o → ENNReal :=
      fun g x y ↦
        letI : RiemannianBundle (fun z : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) z) :=
          ⟨(g.universalCover o).toRiemannianMetric⟩
        Manifold.riemannianEDist 𝓘(ℝ, B) x y
    ∃ scale : ℝ, 1 ≤ scale ∧ ∀ (g : SmoothMetric B M), g ∈ K →
      (∀ (x : UniversalCover o) (v : TangentSpace 𝓘(ℝ, B) x),
        scale⁻¹ * liftedNorm h x v ≤ liftedNorm g x v ∧
          liftedNorm g x v ≤ scale * liftedNorm h x v) ∧
      ∀ x y : UniversalCover o,
        ENNReal.ofReal scale⁻¹ * liftedDistance h x y ≤ liftedDistance g x y ∧
          liftedDistance g x y ≤ ENNReal.ofReal scale * liftedDistance h x y :=
  by
    dsimp only
    let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    obtain ⟨scale, hs, hnorm⟩ := compareTangentNorms h K hK
    have hspos := zero_lt_one.trans_le hs
    refine ⟨scale, hs, fun g hg ↦ ?_⟩
    have hup (x : UniversalCover o) (v : TangentSpace 𝓘(ℝ, B) x) :
        scale⁻¹ * Real.sqrt ((h.universalCover o).inner x v v) ≤
          Real.sqrt ((g.universalCover o).inner x v v) ∧
        Real.sqrt ((g.universalCover o).inner x v v) ≤
          scale * Real.sqrt ((h.universalCover o).inner x v v) := by
      simp only [Bundle.ContMDiffRiemannianMetric.universalCover_inner]
      exact hnorm g hg _ _
    refine ⟨hup, fun x y ↦ ⟨?_, ?_⟩⟩
    · simpa only [ENNReal.ofReal_one, one_mul] using
        scaledRiemannianEDist_le (h.universalCover o) (g.universalCover o)
          scale⁻¹ 1 (inv_pos.mpr hspos) zero_lt_one
          (fun p v ↦ by simpa only [one_mul] using (hup p v).1) x y
    · simpa only [ENNReal.ofReal_one, one_mul] using
        scaledRiemannianEDist_le (g.universalCover o) (h.universalCover o)
          1 scale zero_lt_one hspos (fun p v ↦ by simpa only [one_mul] using (hup p v).2) x y

end GrassmannianYangyang.Provider
