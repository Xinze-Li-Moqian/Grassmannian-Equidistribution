module

public import GrassmannianYangyang.Frozen.Geometry.NoConjugatePoints
public import Mathlib.Analysis.SpecialFunctions.Arsinh
public import Mathlib.Geometry.Manifold.Riemannian.PathELength
public import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology

public import GrassmannianYangyang.Frozen.Paper.CoverComparison
public import GrassmannianYangyang.Frozen.Paper.DiskGeometry
public import GrassmannianYangyang.Frozen.Paper.ExternalMorseTracking
public import GrassmannianYangyang.Frozen.Paper.TrackLimits
public import GrassmannianYangyang.Frozen.Paper.UniversalCoverMinimization

public noncomputable section

open Manifold Metric TauCeti.Manifold Bundle Filter Module Set TauCeti
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace GrassmannianYangyang.Provider

universe u v

/-- A continuous lift of the base unit-tangent flow is a unit-speed geodesic
for the pullback metric. -/
private theorem isGeodesic_lift_unitFlow
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M]
    {X : Type w} [TopologicalSpace X] [ChartedSpace B X] [IsManifold 𝓘(ℝ, B) ∞ X]
    [RiemannianBundle (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : X ↦ TangentSpace 𝓘(ℝ, B) x)]
    (g : SmoothMetric B M) (q : X → M) (γ : C(ℝ, X)) (v : UnitSphere g)
    (hproj : ∀ t : ℝ, q (γ t) = baseProjection g (geodesicFlow g t v)) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    IsLocalRiemannianIsometry 𝓘(ℝ, B) 𝓘(ℝ, B) q →
      IsGeodesicCurve 𝓘(ℝ, B) γ ∧ ∀ t : ℝ, ‖curveVelocity 𝓘(ℝ, B) γ t‖ = 1 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    instIsContMDiffRiemannianBundle g
  intro hi
  have hp : q ∘ γ = fun t ↦ baseProjection g (geodesicFlow g t v) := funext hproj
  have hb : IsGeodesicCurveOn 𝓘(ℝ, B) (q ∘ γ) univ := by
    rw [hp]
    exact (GrassmannianEquidistribution.UnitTangent.geodesic v).isGeodesicCurveOn
  have hs : ContMDiffOn 𝓘(ℝ) 𝓘(ℝ, B) 2 γ univ :=
    ((hi.isLocalDiffeomorph (n := 2) (by norm_num) (by simp)).comp_contMDiffOn_iff
      γ.continuous.continuousOn).mp hb.contMDiffOn
  have hl := (hi.isGeodesicCurveOn_comp_iff hs).mp hb
  refine ⟨isGeodesicCurveOn_univ.mp hl, fun t ↦ ?_⟩
  have hm : ‖curveVelocity 𝓘(ℝ, B) (q ∘ γ) t‖ = ‖curveVelocity 𝓘(ℝ, B) γ t‖ := by
    rw [curveVelocity_map (hi.mdifferentiableAt (γ t))
        ((contMDiffOn_univ.mp hs).mdifferentiable (by norm_num) t)]
    exact hi.norm_mfderiv _ _
  rw [← hm, hp]
  have heq : (fun t ↦ baseProjection g (geodesicFlow g t v)) =
      maximalGeodesic 𝓘(ℝ, B) M v.val.proj v.val.snd := by
    funext s
    exact congrArg TotalSpace.proj (GrassmannianEquidistribution.UnitTangent.velocity_lift v s)
  rw [heq]
  exact (congrArg (fun z : TangentBundle 𝓘(ℝ, B) M ↦ ‖z.snd‖)
    (GrassmannianEquidistribution.UnitTangent.velocity_lift v t)).symm.trans
      (geodesicFlow g t v).property


/-- Convert compact norm comparison and global geodesic minimization into one
quasigeodesic comparison for the smoothly convergent metric family. -/
private theorem trackComparison
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [ConnectedSpace M]
    (o : M) (h g : SmoothMetric B M) (gSeq : ℕ → SmoothMetric B M)
    (hg : NoConjugatePoints g) (hgSeq : ∀ n : ℕ, NoConjugatePoints (gSeq n))
    (hSeq : Tendsto gSeq atTop (𝓝 g)) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    letI : RiemannianBundle (fun x : UniversalCover o ↦ TangentSpace 𝓘(ℝ, B) x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    let disk : Set ℂ := Metric.ball 0 1
    let d : disk → disk → ℝ := fun z w ↦
      2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
    ∀ e : UniversalCover o ≃ₜ disk,
      (∀ x y : UniversalCover o,
        Manifold.riemannianEDist 𝓘(ℝ, B) x y = ENNReal.ofReal (d (e x) (e y))) →
      ∃ scale : ℝ, 1 ≤ scale ∧ ∀ k ∈ insert g (range gSeq),
        ∀ (v : UnitSphere k) (c : C(ℝ, disk)),
          (∀ t : ℝ, UniversalCover.proj (e.symm (c t)) =
            baseProjection k (geodesicFlow k t v)) →
          ∀ s t : ℝ,
            |t - s| / scale ≤ d (c s) (c t) ∧ d (c s) (c t) ≤ scale * |t - s| := by
  dsimp only
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  intro e hdisk
  let U := UniversalCover o
  let d (z w : Metric.ball (0 : ℂ) 1) : ℝ :=
    2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
  have hdn (z w : Metric.ball (0 : ℂ) 1) : 0 ≤ d z w := by
    unfold d
    exact mul_nonneg (by norm_num) (Real.arsinh_nonneg_iff.mpr (by positivity))
  obtain ⟨scale, hscale, hcomp⟩ :=
    _root_.GrassmannianYangyang.coverComparison o h (insert g (range gSeq))
      hSeq.isCompact_insert_range
  refine ⟨scale, hscale, ?_⟩
  intro k hk v c hline s t
  have hkN : NoConjugatePoints k := by
    rcases hk with rfl | ⟨n, rfl⟩
    · exact hg
    · exact hgSeq n
  let q : U → M := UniversalCover.proj
  let γ : C(ℝ, U) := ⟨fun t ↦ e.symm (c t), e.symm.continuous.comp c.continuous⟩
  let lifted := k.universalCover o
  let _ : RiemannianBundle (fun x : U ↦ TangentSpace I x) := ⟨lifted.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : U ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle lifted
  let _ : IsContinuousRiemannianBundle B (fun x : U ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
      (IB := I) (n := ∞) (F := B) (V := fun x : U ↦ TangentSpace I x)
  let _ : LocallyCompactSpace U := Manifold.locallyCompact_of_finiteDimensional I
  let _ : MetricSpace U := TauCeti.MetricSpace.ofRiemannianMetric I U
  let _ : IsRiemannianManifold I U := ⟨fun _ _ ↦ rfl⟩
  have hq : IsCoveringMap q := UniversalCover.isCoveringMap o
  have ⟨hγ, hspeed⟩ :=
    isGeodesic_lift_unitFlow k q γ v hline (k.isLocalRiemannianIsometry_universalCoverProj o)
  have hdist := (_root_.GrassmannianYangyang.universalCoverMinimization k hkN q hq
    (k.isLocalRiemannianIsometry_universalCoverProj o)).2.2.2 γ hγ hspeed s t
  have hkED : Manifold.riemannianEDist I (γ s) (γ t) = ENNReal.ofReal |t - s| := by
    change edist (γ s) (γ t) = _
    rw [edist_dist, hdist]
  let hDist : ENNReal :=
    letI : RiemannianBundle (fun x : U ↦ TangentSpace I x) :=
      ⟨(h.universalCover o).toRiemannianMetric⟩
    Manifold.riemannianEDist I (γ s) (γ t)
  have hhED : hDist = ENNReal.ofReal (d (c s) (c t)) := by
    simpa [hDist, γ, d] using hdisk (γ s) (γ t)
  have hscale0 : 0 ≤ scale := zero_le_one.trans hscale
  have hm : ENNReal.ofReal scale⁻¹ * hDist ≤ Manifold.riemannianEDist I (γ s) (γ t) ∧
      Manifold.riemannianEDist I (γ s) (γ t) ≤ ENNReal.ofReal scale * hDist :=
    (hcomp k hk).2 (γ s) (γ t)
  rw [hkED, hhED, ← ENNReal.ofReal_mul (inv_nonneg.mpr hscale0),
    ← ENNReal.ofReal_mul hscale0] at hm
  rw [ENNReal.ofReal_le_ofReal_iff (abs_nonneg (t - s)),
    ENNReal.ofReal_le_ofReal_iff (mul_nonneg hscale0 (hdn (c s) (c t)))] at hm
  rcases hm with ⟨hlo, hhi⟩
  constructor
  · exact (div_le_iff₀ (zero_lt_one.trans_le hscale)).mpr (by linarith)
  · have hd : d (c s) (c t) / scale ≤ |t - s| := by
      simpa only [div_eq_mul_inv, mul_comm] using hlo
    simpa only [mul_comm] using (div_le_iff₀ (zero_lt_one.trans_le hscale)).mp hd

/-- On a compact parameter interval the quantitative Morse bound has actual
matching points in each direction, with no increase of the constant. -/
private theorem matchMorseSegment {X : Type*} [MetricSpace X]
    (δ scale a b : ℝ) (hδ : 0 ≤ δ) (hscale : 1 ≤ scale) (hab : a ≤ b)
    (hhyp : ∀ x y z o : X,
      min ((dist x o + dist y o - dist x y) / 2) ((dist y o + dist z o - dist y z) / 2) - δ ≤
        (dist x o + dist z o - dist x z) / 2)
    (f c : C(ℝ, X))
    (hquasi : ∀ s t : ℝ, |t - s| / scale ≤ dist (f s) (f t) ∧
      dist (f s) (f t) ≤ scale * |t - s|)
    (h₀ : c 0 = f a) (h₁ : c (dist (f a) (f b)) = f b)
    (hc : ∀ s t : ℝ, dist (c s) (c t) = |t - s|) :
    let D := 92 * scale ^ 2 * δ
    (∀ s ∈ Icc a b, ∃ t ∈ Icc 0 (dist (f a) (f b)), dist (f s) (c t) ≤ D) ∧
    (∀ t ∈ Icc 0 (dist (f a) (f b)), ∃ s ∈ Icc a b, dist (c t) (f s) ≤ D) := by
  let F := f '' Icc a b
  let C := c '' Icc 0 (dist (f a) (f b))
  have hF : IsCompact F := isCompact_Icc.image f.continuous
  have hC : IsCompact C := isCompact_Icc.image c.continuous
  have hFne : F.Nonempty := (nonempty_Icc.mpr hab).image _
  have hCne : C.Nonempty := (nonempty_Icc.mpr dist_nonneg).image _
  have hfin : hausdorffEDist F C ≠ ⊤ :=
    hausdorffEDist_ne_top_of_nonempty_of_bounded hFne hCne hF.isBounded hC.isBounded
  have hclose : hausdorffDist F C ≤ 92 * scale ^ 2 * δ := by
    simpa only [F, C, zero_add] using
      _root_.GrassmannianYangyang.externalMorseTracking δ a b scale 0 hδ hhyp hab hscale le_rfl
        f c (fun s t _ _ ↦ by simpa only [abs_sub_comm, sub_zero, add_zero] using hquasi s t)
        h₀ h₁ (fun s t _ _ ↦ by simpa only [abs_sub_comm] using hc s t)
  constructor
  · intro s hs
    obtain ⟨point, ⟨t, ht, rfl⟩, hd⟩ := hC.exists_infDist_eq_dist hCne (f s)
    refine ⟨t, ht, ?_⟩
    rw [← hd]
    exact (infDist_le_hausdorffDist_of_mem (mem_image_of_mem f hs) hfin).trans hclose
  · intro t ht
    obtain ⟨point, ⟨s, hs, rfl⟩, hd⟩ := hF.exists_infDist_eq_dist hFne (c t)
    refine ⟨s, hs, ?_⟩
    rw [← hd]
    have hinf := infDist_le_hausdorffDist_of_mem (mem_image_of_mem c ht)
      (show hausdorffEDist C F ≠ ⊤ by rw [hausdorffEDist_comm]; exact hfin)
    rw [hausdorffDist_comm] at hinf
    exact hinf.trans hclose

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
                  (∀ t : ray, ∃ s : ray, d (l t) (c (ε * s.val)) ≤ D) := by
  dsimp only
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  intro e hdisk
  let disk : Set ℂ := Metric.ball 0 1
  let circle : Set ℂ := Metric.sphere 0 1
  let d : disk → disk → ℝ := fun z w ↦
    2 * Real.arsinh (‖z.val - w.val‖ / Real.sqrt ((1 - ‖z.val‖ ^ 2) * (1 - ‖w.val‖ ^ 2)))
  obtain ⟨scale, hs, hquasi⟩ := trackComparison x₀ h g gSeq hg hgSeq hSeq e hdisk
  obtain ⟨⟨metric, htop, _, hdist⟩, hgp, model, hmodel, hline, hseg, _⟩ :=
    _root_.GrassmannianYangyang.diskGeometry
  let hyperbolicMetric : MetricSpace disk := metric.replaceTopology htop.symm
  have hd (z w : disk) : @dist disk hyperbolicMetric.toDist z w = d z w := hdist z w
  let δ : ℝ := Real.log 64
  have hδ : 0 ≤ δ := Real.log_nonneg (by norm_num)
  let D := 92 * scale ^ 2 * δ
  have hD : 0 ≤ D := by positivity
  refine ⟨scale, δ, hs, hδ, hgp, ?_⟩
  intro k hk v c hproj
  have hc := hquasi k hk v c hproj
  refine ⟨hc, _root_.GrassmannianYangyang.trackLimits c scale D hs hD hc ?_⟩
  intro a b hab
  have hpath : ∃ u : circle, model (c a, u, d (c a) (c b)) = c b := by
    by_cases heq : c a = c b
    · let u : circle := ⟨1, by simp [circle]⟩
      have hzero : d (c a) (c b) = 0 := by
        rw [← hd, heq]
        exact @dist_self disk hyperbolicMetric.toPseudoMetricSpace (c b)
      exact ⟨u, (by rw [hzero, (hline (c a) u).1, heq])⟩
    · obtain ⟨u, t, ht, hy⟩ := hseg (c a) (c b) heq
      have htime : d (c a) (c b) = t := by
        simpa only [(hline (c a) u).1, hy, sub_zero, abs_of_pos ht] using
          (hline (c a) u).2.1 0 t
      exact ⟨u, htime ▸ hy⟩
  obtain ⟨u, hu⟩ := hpath
  let segment : C(ℝ, disk) :=
    model.comp ((ContinuousMap.const ℝ (c a)).prodMk
      ((ContinuousMap.const ℝ u).prodMk (ContinuousMap.id ℝ)))
  have hzero : segment 0 = c a := (hline (c a) u).1
  have hlast : segment (@dist disk hyperbolicMetric.toDist (c a) (c b)) = c b := by
    rw [hd]
    exact hu
  have hunit (s t : ℝ) : d (segment s) (segment t) = |t - s| := (hline (c a) u).2.1 s t
  obtain ⟨h₂, h₃⟩ := @matchMorseSegment disk hyperbolicMetric δ scale a b hδ hs hab
    (by simpa only [hd] using hgp) c segment
    (fun s t ↦ by simpa only [hd] using hc s t) hzero hlast
    (fun s t ↦ by simpa only [hd] using hunit s t)
  refine ⟨u, segment, hmodel (c a) u, hzero, hu, hunit, ?_, ?_⟩
  · simpa only [hd] using h₂
  · simpa only [hd] using h₃

end GrassmannianYangyang.Provider
