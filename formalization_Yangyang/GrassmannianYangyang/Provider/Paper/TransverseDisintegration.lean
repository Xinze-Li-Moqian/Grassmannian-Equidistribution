module

import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MinimizeLift
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.Nonconjugate
import GrassmannianEquidistribution.Paper.Definitions.Geometry.Radial
public import GrassmannianYangyang.Frozen.Paper.EndpointCurrent
import GrassmannianYangyang.Library.Measures.CoveringFlowDisintegration
public import TauCeti.AlgebraicTopology.UniversalCover.Action
import TauCeti.Geometry.Manifold.Riemannian.Covering.Universal
public import TauCeti.Geometry.Manifold.Topology

/-! # Transverse disintegration for geodesic currents -/

public noncomputable section

open ContinuousMap GrassmannianEquidistribution.SmoothMetric
open GrassmannianYangyang.Internal.CoveringFlow
open Manifold Metric TauCeti.Manifold Bundle Module Set TauCeti MeasureTheory
open scoped ContDiff Manifold ENNReal

namespace GrassmannianYangyang.Provider

universe u v

local notation "Disk" => Metric.ball (0 : ℂ) 1
local instance transverseDiskNonempty : Nonempty Disk := ⟨⟨0, by simp⟩⟩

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
    have hv := congrArg (fun z : TangentBundle 𝓘(ℝ, B) M ↦ z.proj)
      (GrassmannianEquidistribution.UnitTangent.velocity_lift v s)
    exact hv
  rw [heq]
  exact (congrArg (fun z : TangentBundle 𝓘(ℝ, B) M ↦ ‖z.snd‖)
    (GrassmannianEquidistribution.UnitTangent.velocity_lift v t)).symm.trans
      (geodesicFlow g t v).property

/-- The pulled-back metric measures the unit-speed parameter difference along
every lifted line. This argument uses the dimension-free exponential covering. -/
private theorem liftedDistance
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      Nonempty (UnitSphere g) ∧ ∃ d : C(Disk × Disk, ℝ),
        ∀ (c : C(ℝ, Disk)) (v : UnitSphere g),
          (∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)) →
          ∀ s t : ℝ, d (c s, c t) = |t - s| := by
  let I := 𝓘(ℝ, B)
  let _ := I.locallyPathConnectedSpace_of_chartedSpace M
  let _ := I.semilocallySimplyConnectedSpace M
  intro e p hp
  let U := UniversalCover o
  let q : U → M := UniversalCover.proj
  let lifted := g.universalCover o
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace I x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : M ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle g
  let _ : RiemannianBundle (fun x : U ↦ TangentSpace I x) := ⟨lifted.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle I ∞ B (fun x : U ↦ TangentSpace I x) :=
    instIsContMDiffRiemannianBundle lifted
  let _ : IsContinuousRiemannianBundle B (fun x : U ↦ TangentSpace I x) :=
    IsContMDiffRiemannianBundle.toIsContinuousRiemannianBundle
      (IB := I) (n := ∞) (F := B) (V := fun x : U ↦ TangentSpace I x)
  let _ : LocallyCompactSpace U := Manifold.locallyCompact_of_finiteDimensional I
  let _ : MetricSpace U := TauCeti.MetricSpace.ofRiemannianMetric I U
  let _ : IsRiemannianManifold I U := ⟨fun _ _ ↦ rfl⟩
  let d : C(Disk × Disk, ℝ) :=
    ⟨fun z ↦ dist (e.symm z.1) (e.symm z.2),
      (e.symm.continuous.comp continuous_fst).dist (e.symm.continuous.comp continuous_snd)⟩
  have hq : IsCoveringMap q := UniversalCover.isCoveringMap o
  have hi := g.isLocalRiemannianIsometry_universalCoverProj o
  have complete (x : U) : IsGeodesicallyCompleteAt I U x :=
    hi.isGeodesicallyCompleteAt_of_isCoveringMap hq
      (isGeodesicallyCompleteAt_of_compactSpace (q x))
  have bijective (x : U) : Function.Bijective (riemannianExp I U x) :=
    GrassmannianEquidistribution.bijective_exp_on_cover hq hi x (complete x)
      (GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate hg (q x))
  have hnonempty : Nonempty (UnitSphere g) := by
    let a : Disk := ⟨0, by simp⟩
    let b : Disk := ⟨((1 / 2 : ℝ) : ℂ), by
      norm_num [Metric.mem_ball, dist_zero_right, Complex.norm_real]⟩
    have hab : a ≠ b := by
      intro heq
      have h := congrArg (fun z : Disk => Complex.re z.val) heq
      norm_num [a, b] at h
    let x := e.symm a
    obtain ⟨v, hv⟩ := (bijective x).surjective x
    obtain ⟨w, hw⟩ := (bijective x).surjective (e.symm b)
    have hne : v ≠ w := by
      intro h
      apply hab
      apply e.symm.injective
      change x = e.symm b
      rw [← hv, ← hw, h]
    obtain ⟨u, hu⟩ : ∃ y : TangentSpace I x, y ≠ 0 := by
      by_contra! h
      exact hne ((h v).trans (h w).symm)
    let z : TangentBundle I M := ⟨o, u⟩
    exact ⟨⟨normalizeVector g z, (unit_iff g _).mpr (normalizeVector_unit g z hu)⟩⟩
  refine ⟨hnonempty, d, ?_⟩
  intro c v hline s t
  let γ : C(ℝ, U) := ⟨fun t ↦ e.symm (c t), e.symm.continuous.comp c.continuous⟩
  have hproj (a : ℝ) : q (γ a) = baseProjection g (geodesicFlow g a v) := by
    calc
      q (γ a) = p (e (γ a)) := (hp (γ a)).symm
      _ = _ := by
        simpa only [γ, ContinuousMap.coe_mk, Homeomorph.apply_symm_apply] using hline a
  have ⟨hγ, hspeed⟩ := isGeodesic_lift_unitFlow g q γ v hproj hi
  have radialDistance (x : U) (v : TangentSpace I x) :
      dist x (riemannianExp I U x v) = ‖v‖ :=
    GrassmannianEquidistribution.dist_exp_of_injective (complete x) (bijective x).injective v
  change dist (γ s) (γ t) = |t - s|
  rw [hγ.eq_riemannianExp_sub_smul s t, radialDistance, norm_smul,
    Real.norm_eq_abs, hspeed s, mul_one]

/-- Unit speed excludes periodic lifted lines and gives a common visit-time
bound whenever the two lifted points lie in a fixed compact set. -/
private theorem liftedFreenessProperness
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    ∀ (e : UniversalCover o ≃ₜ Disk) (p : C(Disk, M)),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      let IsLine (c : C(ℝ, Disk)) := ∃ z : UnitSphere g, ∀ t : ℝ,
        p (c t) = baseProjection g (geodesicFlow g t z)
      (∀ (c : C(ℝ, Disk)), IsLine c → ∀ t : ℝ, c t = c 0 → t = 0) ∧
      (∀ K : Set Disk, IsCompact K → ∃ bound : ℝ, ∀ (c : C(ℝ, Disk)), IsLine c →
        c 0 ∈ K → ∀ t : ℝ, c t ∈ K → |t| ≤ bound) := by
  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  intro e p hp
  obtain ⟨_, d, hd⟩ := liftedDistance g hg o e p hp
  constructor
  · rintro c ⟨v, hv⟩ t ht
    have hr := hd c v hv 0 t
    simp only [ht, hd c v hv 0 0, sub_zero, abs_zero] at hr
    exact abs_eq_zero.mp hr.symm
  · intro K hK
    obtain ⟨b, hb⟩ := (hK.prod hK).exists_bound_of_continuousOn d.continuous.continuousOn
    refine ⟨b, ?_⟩
    rintro c ⟨v, hv⟩ hzero t ht
    have h := hb (c 0, c t) ⟨hzero, ht⟩
    rw [hd c v hv 0 t, sub_zero, Real.norm_eq_abs, abs_abs] at h
    exact h

section Paths

variable {X Y V : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace V]

private def phasePaths (p : C(X, Y)) (b : C(V, Y)) (Φ : Flow ℝ (Phase p b)) :
    C(Phase p b, C(ℝ, X)) :=
  (⟨fun z : Phase p b × ℝ => (Φ z.2 z.1).val.1,
    continuous_fst.comp (continuous_subtypeVal.comp
      (Φ.continuous continuous_snd continuous_fst))⟩ : C(Phase p b × ℝ, X)).curry

private theorem phasePaths_zero (p : C(X, Y)) (b : C(V, Y)) (Φ : Flow ℝ (Phase p b))
    (z : Phase p b) : phasePaths p b Φ z 0 = z.val.1 := by
  change (Φ 0 z).val.1 = z.val.1
  rw [Φ.map_zero_apply]

private theorem phasePaths_shift (p : C(X, Y)) (b : C(V, Y)) (Φ : Flow ℝ (Phase p b))
    (z : Phase p b) (s t : ℝ) :
    phasePaths p b Φ (Φ t z) s = phasePaths p b Φ z (s + t) := by
  change (Φ s (Φ t z)).val.1 = (Φ (s + t) z).val.1
  rw [Φ.map_add]

private theorem phasePaths_proj (p : C(X, Y)) (b : C(V, Y)) (φ : Flow ℝ V)
    (Φ : Flow ℝ (Phase p b)) (hΦ : ∀ t z, (Φ t z).val.2 = φ t z.val.2)
    (z : Phase p b) (t : ℝ) : p (phasePaths p b Φ z t) = b (φ t z.val.2) :=
  (Φ t z).property.trans (congrArg b (hΦ t z))

private theorem phasePaths_unique (p : C(X, Y)) (hp : IsCoveringMap p) (b : C(V, Y))
    (φ : Flow ℝ V) (Φ : Flow ℝ (Phase p b)) (hΦ : ∀ t z, (Φ t z).val.2 = φ t z.val.2)
    (c : C(ℝ, X)) (z : Phase p b) (hz : c 0 = z.val.1)
    (hc : ∀ t, p (c t) = b (φ t z.val.2)) : c = phasePaths p b Φ z := by
  apply ContinuousMap.coe_injective
  exact hp.eq_of_comp_eq c.continuous (phasePaths p b Φ z).continuous
    (funext fun t => (hc t).trans (phasePaths_proj p b φ Φ hΦ z t).symm) 0
    (hz.trans (phasePaths_zero p b Φ z).symm)

end Paths

section CenterPaths

private theorem compact_disk_sublevel {r : ℝ} (hr : r < 1) :
    IsCompact {z : Disk | ‖z.val‖ ≤ r} := by
  have hs : Metric.closedBall (0 : ℂ) r ⊆ range (Subtype.val : Disk → ℂ) := by
    rw [Subtype.range_coe]
    exact Metric.closedBall_subset_ball hr
  have heq : {z : Disk | ‖z.val‖ ≤ r} =
      Subtype.val ⁻¹' Metric.closedBall (0 : ℂ) r := by
    ext z
    simp [Metric.mem_closedBall, dist_zero_right]
  rw [heq]
  exact Topology.IsInducing.subtypeVal.isCompact_preimage' (isCompact_closedBall 0 r) hs

variable {Y V : Type*} [TopologicalSpace Y] [TopologicalSpace V]
  [MeasurableSpace V] [BorelSpace V] [T2Space Y]

omit [T2Space Y] in
private theorem phaseCenters (p : C(Disk, Y)) (b : C(V, Y)) (φ : Flow ℝ V)
    (Φ : Flow ℝ (Phase p b)) (hΦ : ∀ t z, (Φ t z).val.2 = φ t z.val.2)
    (hproper : ∀ K : Set Disk, IsCompact K → ∃ bound : ℝ, ∀ c : C(ℝ, Disk),
      (∃ v : V, ∀ t : ℝ, p (c t) = b (φ t v)) →
      c 0 ∈ K → ∀ t : ℝ, c t ∈ K → |t| ≤ bound) :
    ∃ center : Phase p b → ℝ, Measurable center ∧
      (∀ z t, center (Φ t z) = center z - t) ∧
      (∀ z t, ‖(phasePaths p b Φ z (center z)).val‖ ≤ ‖(phasePaths p b Φ z t).val‖) ∧
      ∀ z t, ‖(phasePaths p b Φ z t).val‖ = ‖(phasePaths p b Φ z (center z)).val‖ →
        center z ≤ t := by
  let f (z : Phase p b) (t : ℝ) := ‖(phasePaths p b Φ z t).val‖
  have hf (z : Phase p b) : Continuous (f z) :=
    (continuous_subtypeVal.comp (phasePaths p b Φ z).continuous).norm
  have hc (t : ℝ) : Continuous (fun z => f z t) :=
    (continuous_subtypeVal.comp ((continuous_eval_const t).comp
      (phasePaths p b Φ).continuous)).norm
  have hcompact (z : Phase p b) (q : ℝ) : IsCompact {t | f z t ≤ f z q} := by
    let K := insert (phasePaths p b Φ z 0) {x : Disk | ‖x.val‖ ≤ f z q}
    have hr : f z q < 1 := by
      have h := (phasePaths p b Φ z q).property
      change ((phasePaths p b Φ z q).val) ∈ Metric.ball (0 : ℂ) 1 at h
      rwa [Metric.mem_ball, dist_zero_right] at h
    obtain ⟨bound, hbound⟩ := hproper K ((compact_disk_sublevel hr).insert _)
    refine (isCompact_closedBall (0 : ℝ) bound).of_isClosed_subset
      (isClosed_le (hf z) continuous_const) ?_
    intro t ht
    rw [Metric.mem_closedBall, dist_zero_right, Real.norm_eq_abs]
    exact hbound _ ⟨z.val.2, phasePaths_proj p b φ Φ hΦ z⟩
      (mem_insert _ _) t (mem_insert_of_mem _ ht)
  obtain ⟨center, hm, hmin, hfirst⟩ :=
    measurable_first_minimum f hf hc (fun _ _ => norm_nonneg _) hcompact
  refine ⟨center, hm, ?_, hmin, hfirst⟩
  intro z t
  have hs (s : ℝ) : f (Φ t z) s = f z (s + t) :=
    congrArg (fun q : Disk => ‖q.val‖) (phasePaths_shift p b Φ z s t)
  have hmin₁ := hmin (Φ t z) (center z - t)
  rw [hs, hs, sub_add_cancel] at hmin₁
  have heq := (hmin z (center (Φ t z) + t)).antisymm hmin₁
  have hle := hfirst z _ heq.symm
  have hle' := hfirst (Φ t z) (center z - t) (by
    rw [hs, hs, sub_add_cancel, heq])
  exact hle'.antisymm (sub_le_iff_le_add.mpr hle)

end CenterPaths

section SphericalPaths

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M]

private theorem initial_eq_of_base_paths (g : SmoothMetric B M) {v w : UnitSphere g}
    (h : ∀ t : ℝ, baseProjection g (geodesicFlow g t v) =
      baseProjection g (geodesicFlow g t w)) : v = w := by
  let _ : RiemannianBundle (fun x : M => TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M => TangentSpace 𝓘(ℝ, B) x) :=
    instIsContMDiffRiemannianBundle g
  have hbase (z : UnitSphere g) : (fun t ↦ baseProjection g (geodesicFlow g t z)) =
      maximalGeodesic 𝓘(ℝ, B) M z.val.proj z.val.snd := by
    funext t
    have he := congrArg (fun x : TangentBundle 𝓘(ℝ, B) M => x.proj)
      (GrassmannianEquidistribution.UnitTangent.velocity_lift z t)
    exact he
  have hcurve := (hbase v).symm.trans ((funext h).trans (hbase w))
  have hv (z : UnitSphere g) : z.val =
      TotalSpace.mk' B ((maximalGeodesic 𝓘(ℝ, B) M z.val.proj z.val.snd) 0)
        (curveVelocity 𝓘(ℝ, B) (maximalGeodesic 𝓘(ℝ, B) M z.val.proj z.val.snd) 0) := by
    have he := GrassmannianEquidistribution.UnitTangent.velocity_lift z 0
    change (geodesicFlow g 0 z).val = _ at he
    rw [(geodesicFlow g).map_zero_apply] at he
    exact he
  apply Subtype.ext
  rw [hv v, hv w, hcurve]

end SphericalPaths

section Disintegration

variable {Y V : Type*} [TopologicalSpace Y] [TopologicalSpace V] [T2Space Y]
  [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace V] [BorelSpace V] [CompactSpace V] [T2Space V]

private theorem continuous_measurableEmbedding_of_sigmaCompact
    {A T : Type*} [TopologicalSpace A] [MeasurableSpace A] [BorelSpace A] [T2Space A]
    [SigmaCompactSpace A] [TopologicalSpace T] [MeasurableSpace T] [BorelSpace T] [T2Space T]
    (f : A → T) (hf : Continuous f) (hi : Function.Injective f) :
    MeasurableEmbedding f := by
  refine ⟨hi, hf.measurable, ?_⟩
  intro S hS
  let E := compactCovering A
  have hS' : (⋃ n, S ∩ E n) = S := by
    simp only [E, ← inter_iUnion, iUnion_compactCovering, inter_univ]
  rw [← hS', image_iUnion]
  apply MeasurableSet.iUnion
  intro n
  let _ : CompactSpace (E n) := isCompact_iff_compactSpace.mp (isCompact_compactCovering A n)
  let F : E n → T := f ∘ Subtype.val
  have hF : MeasurableEmbedding F :=
    ((hf.comp continuous_subtypeVal).isClosedEmbedding
      (hi.comp Subtype.val_injective)).measurableEmbedding
  have heq : f '' (S ∩ E n) = F '' (Subtype.val ⁻¹' S) := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hx.2⟩, hx.1, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.val, ⟨hx, x.property⟩, rfl⟩
  rw [heq]
  exact hF.measurableSet_image.mpr (measurable_subtypeVal hS)

omit [T2Space Y] [MeasurableSpace Y] [BorelSpace Y] [BorelSpace V] [CompactSpace V] [T2Space V] in
private theorem sheetLift_finite_on_compact
    (p : C(Disk, Y)) (hp : IsCoveringMap p) (b : C(V, Y))
    (ν : Measure V) [IsFiniteMeasure ν] (μ : Measure (Disk × V))
    (hlift : SheetLift p b ν μ) {S : Set Disk} (hS : IsCompact S) :
    μ (S ×ˢ (univ : Set V)) < ⊤ := by
  choose W hWopen hWmem hWinj using hp.isLocalHomeomorph.isLocallyInjective
  obtain ⟨I, hI⟩ := hS.elim_finite_subcover W hWopen
    (fun x _ => mem_iUnion.mpr ⟨x, hWmem x⟩)
  have hsub : S ×ˢ (univ : Set V) ⊆ ⋃ x ∈ I, W x ×ˢ (univ : Set V) := by
    intro q hq
    obtain ⟨x, hx, hqx⟩ := mem_iUnion₂.mp (hI hq.1)
    exact mem_iUnion₂.mpr ⟨x, hx, hqx, trivial⟩
  calc
    μ (S ×ˢ univ) ≤ μ (⋃ x ∈ I, W x ×ˢ univ) := measure_mono hsub
    _ ≤ ∑ x ∈ I, μ (W x ×ˢ univ) := measure_biUnion_finset_le _ _
    _ < ⊤ := by
      refine ENNReal.sum_lt_top.mpr fun x _ => ?_
      have heq : μ (W x ×ˢ univ) = ((μ.restrict (W x ×ˢ univ)).map Prod.snd) univ := by
        rw [Measure.map_apply measurable_snd MeasurableSet.univ, preimage_univ,
          Measure.restrict_apply_univ]
      rw [heq, hlift.2 (W x) (hWopen x) (hWinj x)]
      exact (Measure.restrict_apply_le _ _).trans_lt (measure_lt_top ν univ)

omit [MeasurableSpace Y] [BorelSpace Y] [MeasurableSpace V] [BorelSpace V] [T2Space V] in
private theorem phase_sigmaCompact (p : C(Disk, Y)) (b : C(V, Y)) :
    SigmaCompactSpace (Phase p b) := by
  let _ : LocallyCompactSpace Disk := Metric.isOpen_ball.locallyCompactSpace
  exact (isClosed_eq (p.continuous.comp continuous_fst)
    (b.continuous.comp continuous_snd)).sigmaCompactSpace

private theorem time_product
    (p : C(Disk, Y)) (hp : IsCoveringMap p) (b : C(V, Y))
    (φ : Flow ℝ V) (Φ : Flow ℝ (Phase p b)) (hΦ : ∀ t z, (Φ t z).val.2 = φ t z.val.2)
    (ν : Measure V) [IsFiniteMeasure ν] (hinv : ∀ t : ℝ, ν.map (φ t) = ν)
    (ρ : Measure (Phase p b)) (hρlift : SheetLift p b ν (ρ.map Subtype.val))
    (hρ : ∀ S, MeasurableSet S → InjOn (phaseVector p b) S →
      ρ S = ν (phaseVector p b '' S))
    (center : Phase p b → ℝ) (hm : Measurable center)
    (hs : ∀ t z, center (Φ t z) = center z - t) :
    let hΦm : Measurable (fun z : ℝ × Phase p b => Φ z.1 z.2) := Φ.cont'.measurable
    let coords := centeredCoordinates Φ hΦm center hm hs
    ∃ τ : Measure (Section center), SigmaFinite τ ∧
      τ.prod (volume : Measure ℝ) = ρ.map coords := by
  let hΦm : Measurable (fun z : ℝ × Phase p b => Φ z.1 z.2) := Φ.cont'.measurable
  let coords := centeredCoordinates Φ hΦm center hm hs
  let _ : SigmaCompactSpace (Phase p b) := phase_sigmaCompact p b
  let E (n : ℕ) : Set (Section center) := Subtype.val ⁻¹' compactCovering (Phase p b) n
  have hE (n : ℕ) : MeasurableSet (E n) :=
    measurable_subtypeVal (isCompact_compactCovering (Phase p b) n).measurableSet
  have hcov : (⋃ n, E n) = univ := by
    simp only [E, ← preimage_iUnion, iUnion_compactCovering, preimage_univ]
  have hinvt (t : ℝ) : (ρ.map coords).map (shift t) = ρ.map coords := by
    have htime : ρ.map (Φ t) = ρ :=
      phaseLift_invariant p hp b ν ρ hρ (Φ.toHomeomorph t).toMeasurableEquiv
        (φ.toHomeomorph t).toMeasurableEquiv (hΦ t) (hinv t)
    have htm : Measurable (Φ t) := (Φ.continuous_toFun t).measurable
    calc
      (ρ.map coords).map (shift t) = ρ.map (shift t ∘ coords) :=
        Measure.map_map (measurable_shift t) coords.measurable
      _ = ρ.map (coords ∘ Φ t) := by
        congr 1
        funext z
        exact (coords_flow Φ hΦm center hm hs t z).symm
      _ = ρ.map coords := by rw [← Measure.map_map coords.measurable htm, htime]
  have hfinite (n : ℕ) (r s : ℝ) : (ρ.map coords) (E n ×ˢ Icc r s) < ⊤ := by
    let G : Phase p b × ℝ → Disk := fun q => (Φ q.2 q.1).val.1
    have hG : Continuous G := continuous_fst.comp (continuous_subtypeVal.comp
      (Φ.continuous continuous_snd continuous_fst))
    let K : Set Disk := G '' (compactCovering (Phase p b) n ×ˢ Icc r s)
    have hK : IsCompact K :=
      ((isCompact_compactCovering (Phase p b) n).prod isCompact_Icc).image hG
    have hsub : coords ⁻¹' (E n ×ˢ Icc r s) ⊆
        Subtype.val ⁻¹' (K ×ˢ (univ : Set V)) := by
      intro z hz
      have hz' : (Φ (coords z).2 (coords z).1.val) = z := coords.symm_apply_apply z
      exact ⟨⟨((coords z).1.val, (coords z).2), ⟨hz.1, hz.2⟩,
        congrArg (fun w : Phase p b => w.val.1) hz'⟩, trivial⟩
    rw [Measure.map_apply coords.measurable ((hE n).prod measurableSet_Icc)]
    apply (measure_mono hsub).trans_lt
    rw [← Measure.map_apply measurable_subtypeVal (hK.measurableSet.prod MeasurableSet.univ)]
    exact sheetLift_finite_on_compact p hp b ν _ hρlift hK
  exact product_of_shift_invariant (ρ.map coords) hinvt E hE hcov hfinite

end Disintegration

section Transport

variable {Y V : Type*} [TopologicalSpace Y] [TopologicalSpace V]
  [MeasurableSpace V] [BorelSpace V]

private def phaseDeck (p : C(Disk, Y)) (b : C(V, Y)) (d : Disk ≃ₜ Disk)
    (hd : ∀ x, p (d x) = p x) : Phase p b ≃ₜ Phase p b where
  toFun z := ⟨(d z.val.1, z.val.2), (hd z.val.1).trans z.property⟩
  invFun z := ⟨(d.symm z.val.1, z.val.2),
    ((hd (d.symm z.val.1)).symm.trans (congrArg p (d.apply_symm_apply z.val.1))).trans z.property⟩
  left_inv z := Subtype.ext (Prod.ext (d.symm_apply_apply z.val.1) rfl)
  right_inv z := Subtype.ext (Prod.ext (d.apply_symm_apply z.val.1) rfl)
  continuous_toFun := ((d.continuous.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
    (continuous_snd.comp continuous_subtypeVal)).subtype_mk _
  continuous_invFun := ((d.symm.continuous.comp (continuous_fst.comp continuous_subtypeVal)).prodMk
    (continuous_snd.comp continuous_subtypeVal)).subtype_mk _

omit [MeasurableSpace V] [BorelSpace V] in
private theorem phaseDeck_path (p : C(Disk, Y)) (hp : IsCoveringMap p) (b : C(V, Y))
    (φ : Flow ℝ V) (Φ : Flow ℝ (Phase p b)) (hΦ : ∀ t z, (Φ t z).val.2 = φ t z.val.2)
    (d : Disk ≃ₜ Disk) (hd : ∀ x, p (d x) = p x) (z : Phase p b) (t : ℝ) :
    phasePaths p b Φ (phaseDeck p b d hd z) t = d (phasePaths p b Φ z t) := by
  let D : C(Disk, Disk) := ⟨d, d.continuous⟩
  have heq := phasePaths_unique p hp b φ Φ hΦ (D.comp (phasePaths p b Φ z))
    (phaseDeck p b d hd z)
    (congrArg d (phasePaths_zero p b Φ z))
    (fun s => (hd (phasePaths p b Φ z s)).trans (phasePaths_proj p b φ Φ hΦ z s))
  exact (congrArg (fun c : C(ℝ, Disk) => c t) heq).symm

omit [MeasurableSpace V] [BorelSpace V] in
private theorem phaseDeck_flow (p : C(Disk, Y)) (hp : IsCoveringMap p) (b : C(V, Y))
    (φ : Flow ℝ V) (Φ : Flow ℝ (Phase p b)) (hΦ : ∀ t z, (Φ t z).val.2 = φ t z.val.2)
    (d : Disk ≃ₜ Disk) (hd : ∀ x, p (d x) = p x) (z : Phase p b) (t : ℝ) :
    phaseDeck p b d hd (Φ t z) = Φ t (phaseDeck p b d hd z) := by
  apply Subtype.ext
  apply Prod.ext
  · exact (phaseDeck_path p hp b φ Φ hΦ d hd z t).symm
  · change (Φ t z).val.2 = (Φ t (phaseDeck p b d hd z)).val.2
    rw [hΦ, hΦ]
    rfl

private theorem recentering_invariant
    (p : C(Disk, Y)) (b : C(V, Y)) (Φ : Flow ℝ (Phase p b))
    (center : Phase p b → ℝ) (hm : Measurable center)
    (hs : ∀ t z, center (Φ t z) = center z - t)
    (D : Phase p b ≃ₜ Phase p b) (hcomm : ∀ z t, D (Φ t z) = Φ t (D z))
    (ρ : Measure (Phase p b)) (hρ : ρ.map D = ρ)
    (τ : Measure (Section center)) [SigmaFinite τ]
    (hτ : τ.prod (volume : Measure ℝ) =
      ρ.map (centeredCoordinates Φ Φ.cont'.measurable center hm hs)) :
    let coords := centeredCoordinates Φ Φ.cont'.measurable center hm hs
    let R : Section center → Section center := fun z => (coords (D z.val)).1
    Measurable R ∧ τ.map R = τ := by
  let coords := centeredCoordinates Φ Φ.cont'.measurable center hm hs
  let R : Section center → Section center := fun z => (coords (D z.val)).1
  let r : Section center → ℝ := fun z => (coords (D z.val)).2
  have hD := D.continuous.measurable
  have hR : Measurable R :=
    measurable_fst.comp (coords.measurable.comp (hD.comp measurable_subtypeVal))
  have hr : Measurable r :=
    measurable_snd.comp (coords.measurable.comp (hD.comp measurable_subtypeVal))
  refine ⟨hR, centered_transport_invariant τ R hR r hr ?_⟩
  change τ.prod (volume : Measure ℝ) = ρ.map coords at hτ
  let F : Section center × ℝ → Section center × ℝ := fun q => (R q.1, r q.1 + q.2)
  have hF : Measurable F :=
    (hR.comp measurable_fst).prodMk ((hr.comp measurable_fst).add measurable_snd)
  change (τ.prod (volume : Measure ℝ)).map F = _
  rw [hτ, Measure.map_map hF coords.measurable]
  conv_rhs => rw [← hρ, Measure.map_map coords.measurable hD]
  congr 1
  funext z
  have hz : Φ (coords z).2 (coords z).1.val = z := coords.symm_apply_apply z
  have h := coords_flow Φ Φ.cont'.measurable center hm hs (coords z).2 (D (coords z).1.val)
  rw [← hcomm, hz] at h
  exact ((congrArg (fun a => (a.1, a.2)) h).trans (by
    change (R (coords z).1, (coords z).2 + r (coords z).1) = F (coords z)
    exact congrArg (Prod.mk (R (coords z).1)) (add_comm _ _))).symm

end Transport

section PathMeasures

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]
  {g : SmoothMetric B M} {p : C(Disk, M)}

local notation "Paths" => C(ℝ, Disk)
local instance pathEvaluationMeasurableSpace : MeasurableSpace Paths := borel Paths
local instance pathEvaluationBorelSpace : BorelSpace Paths := ⟨rfl⟩

private def pathEvaluation (f : Paths → UnitSphere g) (q : Paths × ℝ) :
    Disk × UnitSphere g := (q.1 q.2, geodesicFlow g q.2 (f q.1))

omit [MeasurableSpace M] [BorelSpace M] in
private theorem measurable_pathEvaluation (f : Paths → UnitSphere g) (hf : Measurable f) :
    Measurable (pathEvaluation f) :=
  (continuous_fst.eval continuous_snd).measurable.prodMk
    ((geodesicFlow g).cont'.measurable.comp (measurable_snd.prodMk (hf.comp measurable_fst)))

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
private theorem lifted_phasePath_injective (Φ : Flow ℝ (Phase p (baseProjection g)))
    (hΦ : ∀ t z, (Φ t z).val.2 = geodesicFlow g t z.val.2) :
    Function.Injective (phasePaths p (baseProjection g) Φ) := by
  let b := baseProjection g
  let φ := geodesicFlow g
  intro z w heq
  apply Subtype.ext
  apply Prod.ext
  · exact (phasePaths_zero p b Φ z).symm.trans
      ((congrArg (fun c : Paths => c 0) heq).trans (phasePaths_zero p b Φ w))
  · apply initial_eq_of_base_paths g
    intro t
    exact (phasePaths_proj p b φ Φ hΦ z t).symm.trans
      ((congrArg (fun c : Paths => p (c t)) heq).trans (phasePaths_proj p b φ Φ hΦ w t))

omit [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] in
private theorem centered_path_mem (hp : IsCoveringMap p) (Φ : Flow ℝ (Phase p (baseProjection g)))
    (hΦ : ∀ t z, (Φ t z).val.2 = geodesicFlow g t z.val.2)
    (center : Phase p (baseProjection g) → ℝ)
    (hmin : ∀ z t, ‖(phasePaths p (baseProjection g) Φ z (center z)).val‖ ≤
      ‖(phasePaths p (baseProjection g) Φ z t).val‖)
    (hfirst : ∀ z t, ‖(phasePaths p (baseProjection g) Φ z t).val‖ =
      ‖(phasePaths p (baseProjection g) Φ z (center z)).val‖ → center z ≤ t)
    (c : Paths) (v₀ : UnitSphere g)
    (hc : ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v₀) ∧
      ‖(c 0).val‖ ≤ ‖(c t).val‖ ∧ (‖(c 0).val‖ = ‖(c t).val‖ → 0 ≤ t)) :
    ∃ z : Section center, c = phasePaths p (baseProjection g) Φ z.val ∧ z.val.val.2 = v₀ := by
  let b := baseProjection g
  let φ := geodesicFlow g
  let z : Phase p b := ⟨(c 0, v₀), by simpa only [b, φ, Flow.map_zero_apply] using (hc 0).1⟩
  have hz : c = phasePaths p b Φ z :=
    phasePaths_unique p hp b φ Φ hΦ c z rfl (fun t => (hc t).1)
  have hmin₁ := (hc (center z)).2.1
  rw [hz] at hmin₁
  have h := hmin₁.antisymm (hmin z 0)
  have hz0 : center z = 0 :=
    (hfirst z 0 h).antisymm ((hc (center z)).2.2 (by rwa [hz]))
  exact ⟨⟨z, hz0⟩, hz, rfl⟩

end PathMeasures

section UniqueProduct

variable {A P T : Type*} [MeasurableSpace A] [MeasurableSpace P] [MeasurableSpace T]

private theorem unique_path_product (j : A → P) (hj : MeasurableEmbedding j)
    (timed : A × ℝ → T) (htimed : MeasurableEmbedding timed) (F G : P × ℝ → T)
    (κ : Measure A) (σ : Measure P)
    (hmap : ∀ γ : Measure A,
      ((γ.map j).prod (volume : Measure ℝ)).map F = (γ.prod (volume : Measure ℝ)).map timed)
    (hgood : ∀ᵐ c ∂σ, c ∈ range j ∧ ∀ t, G (c, t) = F (c, t))
    (hlift : (σ.prod (volume : Measure ℝ)).map G = (κ.prod (volume : Measure ℝ)).map timed) :
    σ = κ.map j := by
  let γ := σ.comap j
  have hγ : γ.map j = σ := by
    change (σ.comap j).map j = σ
    rw [hj.map_comap]
    exact Measure.restrict_eq_self_of_ae_mem (hgood.mono fun _ h => h.1)
  have hae : G =ᵐ[σ.prod (volume : Measure ℝ)] F := by
    filter_upwards [Measure.quasiMeasurePreserving_fst.ae (hgood.mono fun _ h => h.2)] with q hq
    exact hq q.2
  have hγprod : (γ.prod (volume : Measure ℝ)).map timed =
      (κ.prod (volume : Measure ℝ)).map timed := by
    rw [← hmap, hγ, ← Measure.map_congr hae, hlift]
  have heqprod := htimed.map_injective hγprod
  have heq : γ = κ := by
    ext S hS
    have h := congrArg (fun μ : Measure (A × ℝ) => μ (S ×ˢ Ico (0 : ℝ) 1)) heqprod
    have hvol : (volume : Measure ℝ) (Ico (0 : ℝ) 1) = 1 := by simp [Real.volume_Ico]
    simpa only [Measure.prod_prod, hvol, mul_one] using h
  rw [← hγ, heq]

/-- A measure mapped along a measurable embedding lives on its range. -/
private theorem ae_mem_path_range (j : A → P) (hj : MeasurableEmbedding j) (κ : Measure A) :
    ∀ᵐ c ∂κ.map j, c ∈ range j :=
  (mem_ae_map_iff hj.measurable.aemeasurable hj.measurableSet_range).mpr
    (Filter.Eventually.of_forall mem_range_self)

end UniqueProduct

section PhaseMeasure

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
  [CompactSpace M] [T2Space M] [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M]

local notation "Paths" => C(ℝ, Disk)
local instance transversePathMeasurableSpace : MeasurableSpace Paths := borel Paths
local instance transversePathBorelSpace : BorelSpace Paths := ⟨rfl⟩

private theorem centered_path_transport {g : SmoothMetric B M} {p : C(Disk, M)}
    (hp : IsCoveringMap p) (Φ : Flow ℝ (Phase p (baseProjection g)))
    (hΦ : ∀ t z, (Φ t z).val.2 = geodesicFlow g t z.val.2)
    (center : Phase p (baseProjection g) → ℝ) (hm : Measurable center)
    (hs : ∀ t z, center (Φ t z) = center z - t)
    (νm : Measure (UnitSphere g)) (ρ : Measure (Phase p (baseProjection g)))
    (hρ : ∀ S, MeasurableSet S → InjOn (phaseVector p (baseProjection g)) S →
      ρ S = νm (phaseVector p (baseProjection g) '' S))
    (κ : Measure (Section center)) [SigmaFinite κ] [Nonempty (Section center)]
    (hprodκ : κ.prod (volume : Measure ℝ) =
      ρ.map (centeredCoordinates Φ Φ.cont'.measurable center hm hs)) :
    let path := phasePaths p (baseProjection g) Φ
    let j : Section center → Paths := path ∘ Subtype.val
    ∀ (_ : MeasurableEmbedding j)
      (_ : ∀ z t, ‖(j z 0).val‖ ≤ ‖(j z t).val‖ ∧
        (‖(j z 0).val‖ = ‖(j z t).val‖ → 0 ≤ t))
      (d : Disk ≃ₜ Disk), (∀ x, p (d x) = p x) →
      ∃ transport : Paths → Paths, Measurable transport ∧ (κ.map j).map transport = κ.map j ∧
        ∀ᵐ c ∂κ.map j, (∃ s : ℝ, ∀ t : ℝ, transport c t = d (c (t + s))) ∧
          ∀ t : ℝ, ‖(transport c 0).val‖ ≤ ‖(transport c t).val‖ ∧
            (‖(transport c 0).val‖ = ‖(transport c t).val‖ → 0 ≤ t) := by
  dsimp only
  intro hj hcent d hd
  let b := baseProjection g
  let φ := geodesicFlow g
  let path := phasePaths p b Φ
  let A := Section center
  let j : A → C(ℝ, Disk) := path ∘ Subtype.val
  let coords := centeredCoordinates Φ Φ.cont'.measurable center hm hs
  let D := phaseDeck p b d hd
  have hD : ρ.map D = ρ :=
    phaseLift_invariant p hp b νm ρ hρ D.toMeasurableEquiv (MeasurableEquiv.refl _) (fun _ => rfl)
      Measure.map_id
  let R : A → A := fun z => (coords (D z.val)).1
  have hcomm := phaseDeck_flow p hp b φ Φ hΦ d hd
  have ⟨hR, hRinv⟩ := recentering_invariant p b Φ center hm hs D hcomm ρ hD κ hprodκ
  change Measurable R at hR
  change κ.map R = κ at hRinv
  let transform : C(ℝ, Disk) → C(ℝ, Disk) := j ∘ R ∘ hj.invFun
  have hT : Measurable transform := hj.measurable.comp (hR.comp hj.measurable_invFun)
  have hTj (a : A) : transform (j a) = j (R a) := by
    change j (R (hj.invFun (j a))) = _
    rw [hj.leftInverse_invFun]
  refine ⟨transform, hT, ?_, ?_⟩
  · change (κ.map j).map transform = κ.map j
    calc
      (κ.map j).map transform = κ.map (transform ∘ j) := Measure.map_map hT hj.measurable
      _ = κ.map (j ∘ R) := congrArg (fun F => κ.map F) (funext hTj)
      _ = κ.map j := by rw [← Measure.map_map hj.measurable hR, hRinv]
  · filter_upwards [ae_mem_path_range j hj κ] with c hc
    obtain ⟨a, rfl⟩ := hc
    rw [hTj]
    refine ⟨⟨center (D a.val), ?_⟩, fun t => hcent (R a) t⟩
    intro t
    change path (Φ (center (D a.val)) (D a.val)) t = d (path a.val (t + center (D a.val)))
    rw [show path (Φ (center (D a.val)) (D a.val)) t =
      path (D a.val) (t + center (D a.val)) from phasePaths_shift p b Φ _ _ _]
    exact phaseDeck_path p hp b φ Φ hΦ d hd a.val _

private theorem phase_transverse_measure (g : SmoothMetric B M) (p : C(Disk, M))
    (hp : IsCoveringMap p) (ν : FiniteMeasure (UnitSphere g))
    (hflow : ∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν)
    (hproper : ∀ K : Set Disk, IsCompact K → ∃ bound : ℝ, ∀ c : Paths,
      (∃ v : UnitSphere g, ∀ t : ℝ, p (c t) = baseProjection g (geodesicFlow g t v)) →
      c 0 ∈ K → ∀ t : ℝ, c t ∈ K → |t| ≤ bound)
    (hnonempty : Nonempty (Phase p (baseProjection g))) :
    ∃ τ : Measure Paths, (endpointCurrent g p hp).2.1 ν τ ∧
      (∀ σ : Measure Paths, (endpointCurrent g p hp).2.1 ν σ → σ = τ) ∧
      ∀ d : Disk ≃ₜ Disk, (∀ x, p (d x) = p x) → ∃ transport : Paths → Paths,
        Measurable transport ∧ τ.map transport = τ ∧
          ∀ᵐ c ∂τ, (∃ s : ℝ, ∀ t : ℝ, transport c t = d (c (t + s))) ∧
            ∀ t : ℝ, ‖(transport c 0).val‖ ≤ ‖(transport c t).val‖ ∧
              (‖(transport c 0).val‖ = ‖(transport c t).val‖ → 0 ≤ t) := by
  let _ : CompactSpace (UnitSphere g) := sphere_compact g
  let b := baseProjection g
  let φ := geodesicFlow g
  let νm := (ν : Measure (UnitSphere g))
  have hunique : ∃! μ : Measure (Disk × UnitSphere g), SheetLift p b νm μ :=
    existsUniqueSheetLift p hp b νm
  obtain ⟨Φ, hΦ⟩ := existsLiftedFlow p hp b φ
  obtain ⟨center, hm, hs₀, hmin, hfirst⟩ := phaseCenters p b φ Φ hΦ hproper
  obtain ⟨ρ, hρlift, hρ⟩ := existsPhaseLift p hp b νm
  have hs (t : ℝ) (z : Phase p b) := hs₀ z t
  let coords := centeredCoordinates Φ Φ.cont'.measurable center hm hs
  obtain ⟨κ, hκ, hprodκ⟩ := time_product p hp b φ Φ hΦ νm hflow ρ hρlift hρ center hm hs
  change κ.prod (volume : Measure ℝ) = ρ.map coords at hprodκ
  let _ : SigmaFinite κ := hκ
  let Z := Phase p b
  let A := Section center
  let path : C(Z, C(ℝ, Disk)) := phasePaths p b Φ
  let j : A → C(ℝ, Disk) := path ∘ Subtype.val
  let _ : SigmaCompactSpace Z := phase_sigmaCompact p b
  have hinj := lifted_phasePath_injective Φ hΦ
  have hma : MeasurableSet {z : Z | center z = 0} := measurableSet_eq_fun hm measurable_const
  have hj : MeasurableEmbedding j :=
    (continuous_measurableEmbedding_of_sigmaCompact path path.continuous hinj).comp
      (MeasurableEmbedding.subtypeVal hma)
  let _ : Nonempty A := ⟨(coords hnonempty.some).1⟩
  let τ := κ.map j
  let init : C(ℝ, Disk) → UnitSphere g := fun c => (hj.invFun c).val.val.2
  have hinit : Measurable init := measurable_snd.comp
    (measurable_subtypeVal.comp (measurable_subtypeVal.comp hj.measurable_invFun))
  have hinit_j (z : A) : init (j z) = z.val.val.2 := by
    change (hj.invFun (j z)).val.val.2 = _
    rw [hj.leftInverse_invFun]
  have hcent (z : A) (t : ℝ) : ‖(j z 0).val‖ ≤ ‖(j z t).val‖ ∧
      (‖(j z 0).val‖ = ‖(j z t).val‖ → 0 ≤ t) := by
    change ‖(path z.val 0).val‖ ≤ ‖(path z.val t).val‖ ∧ _
    have h := hmin z.val t
    have h' := hfirst z.val t
    rw [z.property] at h h'
    exact ⟨h, fun he => h' he.symm⟩
  let val : Z → Disk × UnitSphere g := Subtype.val
  have hval : MeasurableEmbedding val := MeasurableEmbedding.subtypeVal (measurable_incidence p b)
  let timed : A × ℝ → Disk × UnitSphere g := val ∘ coords.symm
  have htimed : MeasurableEmbedding timed := hval.comp coords.symm.measurableEmbedding
  have heval_eq (q : A × ℝ) : pathEvaluation init (Prod.map j id q) = timed q := by
    apply Prod.ext
    · rfl
    · change φ q.2 (init (j q.1)) = (Φ q.2 q.1.val).val.2
      rw [hinit_j, hΦ]
  have hmap (γ : Measure A) :
      (((γ.map j).prod (volume : Measure ℝ)).map (pathEvaluation init)) =
        (γ.prod (volume : Measure ℝ)).map timed := by
    have heq := Measure.map_prod_map γ (volume : Measure ℝ) hj.measurable
      (measurable_id (α := ℝ))
    rw [Measure.map_id] at heq
    rw [heq, Measure.map_map (measurable_pathEvaluation init hinit)
      (hj.measurable.prodMap measurable_id)]
    exact congrArg (fun F => (γ.prod (volume : Measure ℝ)).map F) (funext heval_eq)
  have hmass : (κ.prod (volume : Measure ℝ)).map timed = ρ.map val := by
    rw [hprodκ, Measure.map_map htimed.measurable coords.measurable]
    have heq : timed ∘ coords = val := by
      funext z
      exact congrArg val (coords.symm_apply_apply z)
    rw [heq]
  refine ⟨τ, ?_, ?_, ?_⟩
  · refine ⟨hj.sigmaFinite_map, init, hinit, ?_, ?_⟩
    · filter_upwards [ae_mem_path_range j hj κ] with c hc t
      obtain ⟨z, rfl⟩ := hc
      rw [hinit_j]
      exact ⟨phasePaths_proj p b φ Φ hΦ z.val t, hcent z t⟩
    · change SheetLift p b νm (((κ.map j).prod (volume : Measure ℝ)).map (pathEvaluation init))
      rw [hmap, hmass]
      exact hρlift
  · intro σ hσ
    obtain ⟨hσfin, ini, hini, hale, hσlift⟩ := hσ
    apply unique_path_product j hj timed htimed (pathEvaluation init) (pathEvaluation ini)
      κ σ hmap
    · filter_upwards [hale] with c hc
      obtain ⟨a, ha, hv⟩ := centered_path_mem hp Φ hΦ center hmin hfirst c (ini c) hc
      have hi : init c = ini c := (congrArg init ha).trans ((hinit_j a).trans hv)
      exact ⟨⟨a, ha.symm⟩, fun t => by simp only [pathEvaluation, hi]⟩
    · obtain ⟨μ, _, hμ⟩ := hunique
      exact (hμ _ hσlift).trans ((hμ _ hρlift).symm.trans hmass.symm)

  · intro d hd
    exact centered_path_transport hp Φ hΦ center hm hs νm ρ hρ κ hprodκ hj hcent d hd

end PhaseMeasure

/-- Finite flow- and reversal-invariant measures lift locally to the disk cover and
disintegrate uniquely into arclength and an oriented transverse measure. Recentring
after a deck translation preserves the transverse measure. -/
theorem transverseDisintegration
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [CompactSpace M] [T2Space M] [SecondCountableTopology M]
    [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : NoConjugatePoints g) (o : M) :
    letI := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
    letI := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
    let disk : Set ℂ := Metric.ball 0 1
    let paths := C(ℝ, disk)
    letI : MeasurableSpace paths := borel paths
    ∀ (e : UniversalCover o ≃ₜ disk) (p : C(disk, M)) (hp : IsCoveringMap p)
      (deck : FundamentalGroup M o →* (disk ≃ₜ disk)),
      (∀ x : UniversalCover o, p (e x) = UniversalCover.proj x) →
      (∀ (δ : FundamentalGroup M o) (x : UniversalCover o), deck δ (e x) = e (δ • x)) →
      let isLine : paths → Prop := fun c ↦ ∃ z : UnitSphere g, ∀ t : ℝ,
        p (c t) = baseProjection g (geodesicFlow g t z)
      (∀ (c : paths), isLine c → ∀ t : ℝ, c t = c 0 → t = 0) ∧
      (∀ K : Set disk, IsCompact K → ∃ bound : ℝ, ∀ (c : paths), isLine c →
        c 0 ∈ K → ∀ t : ℝ, c t ∈ K → |t| ≤ bound) ∧
      ∀ ν : FiniteMeasure (UnitSphere g),
        (ν : Measure (UnitSphere g)).map (reversal g) = ν →
        (∀ t : ℝ, (ν : Measure (UnitSphere g)).map (geodesicFlow g t) = ν) →
        (∃! lift : Measure (disk × UnitSphere g), (endpointCurrent g p hp).1 ν lift) ∧
        ∃ τ : Measure paths, (endpointCurrent g p hp).2.1 ν τ ∧
          (∀ σ : Measure paths, (endpointCurrent g p hp).2.1 ν σ → σ = τ) ∧
          ∀ δ : FundamentalGroup M o, ∃ transport : paths → paths,
            Measurable transport ∧ τ.map transport = τ ∧
            ∀ᵐ c ∂τ,
              (∃ s : ℝ, ∀ t : ℝ, transport c t = deck δ (c (t + s))) ∧
              ∀ t : ℝ, ‖(transport c 0).val‖ ≤ ‖(transport c t).val‖ ∧
                (‖(transport c 0).val‖ = ‖(transport c t).val‖ → 0 ≤ t) := by

  let _ := 𝓘(ℝ, B).locallyPathConnectedSpace_of_chartedSpace M
  let _ := 𝓘(ℝ, B).semilocallySimplyConnectedSpace M
  dsimp only
  intro e p hp deck hproj hdeck
  obtain ⟨hfree, hproper⟩ := liftedFreenessProperness g hg o e p hproj
  refine ⟨hfree, hproper, fun ν _ hflow => ?_⟩
  let b := baseProjection g
  have hnonempty : Nonempty (Phase p b) := by
    obtain ⟨⟨v₀⟩, _⟩ := liftedDistance g hg o e p hproj
    obtain ⟨x, hx⟩ := UniversalCover.proj_surjective_of_preconnectedSpace (x₀ := o) (b v₀)
    exact ⟨⟨(e x, v₀), (hproj x).trans hx⟩⟩
  refine ⟨existsUniqueSheetLift p hp b ν, ?_⟩
  obtain ⟨τ, hτ, huniq, htransport⟩ :=
    phase_transverse_measure g p hp ν hflow hproper hnonempty
  refine ⟨τ, hτ, huniq, fun δ => htransport (deck δ) ?_⟩
  intro x
  obtain ⟨y, rfl⟩ := e.surjective x
  rw [hdeck, hproj, hproj, UniversalCover.proj_smul]

end GrassmannianYangyang.Provider
