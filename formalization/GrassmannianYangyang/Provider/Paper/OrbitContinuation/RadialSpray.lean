module

public import GrassmannianYangyang.Frozen.Geometry.SmoothMetric
public import GrassmannianYangyang.Frozen.Geometry.Radial
public import GrassmannianYangyang.Frozen.Geometry.UnitSphere
public import GrassmannianYangyang.Frozen.Geometry.GeodesicFlow
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import TauCeti.Geometry.Manifold.Flow.Complete
public import TauCeti.Geometry.Manifold.Riemannian.Geodesic.Spray
public import TauCeti.Geometry.Manifold.SmoothEmbedding.Basic
public import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Sphere
import GrassmannianEquidistribution.Geometry.Manifold.Riemannian.Geodesic.MetricDependence
import Mathlib.Topology.VectorBundle.Hom
import TauCeti.Geometry.Manifold.ContMDiff.Sqrt
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.LeviCivita.Christoffel.Family
import TauCeti.Geometry.Manifold.VectorBundle.Scalar

/-!
# Smooth unit sphere manifold and radial geodesic spray for `GE-S5-continue`

Equips `UnitSphere g` with its regular-level smooth 3-manifold structure via
`TauCeti.sphereBundleChartedSpace`, constructs the smooth radial retraction `retractToSphere`,
and defines the radially conjugated geodesic spray `radialSpray` on `UnitSphere g` together with
its joint `C^n` dependence on metric families and flow identification `flowOf_radialSpray`.
-/

@[expose] public noncomputable section

open Bundle ContMDiffRiemannianMetric Filter Manifold Module Set TauCeti TauCeti.Manifold
open scoped ContDiff Manifold Topology

namespace GrassmannianYangyang.Provider.OrbitContinuation

universe u v

/-! ### Section 1: Smooth 3-manifold structure on `UnitSphere g` and smooth retraction -/

section UnitSphereManifold

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

/-- Model Euclidean space for the unit tangent sphere bundle `UnitSphere g`. -/
abbrev SphereModel (B : Type u) [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] : Type :=
  Fin (finrank ℝ (B × B) - 1) → ℝ

/-- Smooth 3-manifold charted space structure on `UnitSphere g` as a regular level set. -/
@[instance_reducible]
def unitSphereChartedSpace (g : SmoothMetric B M) :
    ChartedSpace (SphereModel B) (UnitSphere g) :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  letI : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    Bundle.instIsContMDiffRiemannianBundle g
  TauCeti.sphereBundleChartedSpace (I := 𝓘(ℝ, B)) (F := B)
    (V := fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) (n := ∞) (r := fun _ : M ↦ (1 : ℝ))
    contMDiff_const (by simp) (fun _ ↦ zero_lt_one)

/-- `UnitSphere g` is a `C^∞` manifold under `unitSphereChartedSpace g`. -/
lemma unitSphere_isManifold (g : SmoothMetric B M) :
    letI := unitSphereChartedSpace g
    IsManifold 𝓘(ℝ, SphereModel B) ∞ (UnitSphere g) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    Bundle.instIsContMDiffRiemannianBundle g
  exact TauCeti.isManifold_sphereBundle (I := 𝓘(ℝ, B)) (F := B)
    (V := fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) (n := ∞) (r := fun _ : M ↦ (1 : ℝ))
    contMDiff_const (by simp) (fun _ ↦ zero_lt_one)

/-- The canonical inclusion `UnitSphere g → TM` is a `C^∞` smooth embedding. -/
lemma unitSphere_isSmoothEmbedding_val (g : SmoothMetric B M) :
    letI := unitSphereChartedSpace g
    Manifold.IsSmoothEmbedding 𝓘(ℝ, SphereModel B) (𝓘(ℝ, B)).tangent ∞
      (Subtype.val : UnitSphere g → TangentBundle 𝓘(ℝ, B) M) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) ∞ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    Bundle.instIsContMDiffRiemannianBundle g
  exact TauCeti.isSmoothEmbedding_coe_sphereBundle (I := 𝓘(ℝ, B)) (F := B)
    (V := fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) (n := ∞) (r := fun _ : M ↦ (1 : ℝ))
    contMDiff_const (by simp) (fun _ ↦ zero_lt_one)

/-- Global retraction from `TM` onto `UnitSphere g`, normalizing nonzero vectors for `g`. -/
def retractToSphere (g : SmoothMetric B M) (p₀ : UnitSphere g)
    (z : TangentBundle 𝓘(ℝ, B) M) : UnitSphere g := by
  classical
  exact if hz : z.snd ≠ 0 then
    ⟨g.normalizeVector z, (g.unit_iff _).mpr (g.normalizeVector_unit z hz)⟩
  else p₀

omit [FiniteDimensional ℝ B] in
/-- On nonzero tangent vectors, `retractToSphere` agrees with `g.normalizeVector`. -/
lemma retractToSphere_of_ne_zero (g : SmoothMetric B M) (p₀ : UnitSphere g)
    {z : TangentBundle 𝓘(ℝ, B) M} (hz : z.snd ≠ 0) :
    (retractToSphere g p₀ z).val = g.normalizeVector z := by
  simp [retractToSphere, hz]

/-- `retractToSphere` fixes every point of `UnitSphere g`. -/
lemma retractToSphere_val (g : SmoothMetric B M) (p₀ : UnitSphere g)
    (z : UnitSphere g) : retractToSphere g p₀ z.val = z := by
  apply Subtype.ext
  rw [retractToSphere_of_ne_zero g p₀ (g.unit_ne_zero z)]
  exact congrArg Subtype.val (g.radial_self z)

/-- Fiber of continuous bilinear forms on `T_x M`. -/
abbrev BilinE {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] (x : M) : Type u :=
  TangentSpace 𝓘(ℝ, B) x →L[ℝ] TangentSpace 𝓘(ℝ, B) x →L[ℝ] ℝ

omit [FiniteDimensional ℝ B] in
private lemma bilin_trivializationAt_apply {x₀ x : M}
    (hx : x ∈ (trivializationAt B (TangentSpace 𝓘(ℝ, B)) x₀).baseSet)
    (A : BilinE (B := B) x) (u v : B) :
    (trivializationAt (B →L[ℝ] B →L[ℝ] ℝ) (BilinE (B := B)) x₀
      (TotalSpace.mk' (E := BilinE (B := B)) (B →L[ℝ] B →L[ℝ] ℝ) x A)).2 u v =
    A ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) x₀).symm x u)
      ((trivializationAt B (TangentSpace 𝓘(ℝ, B)) x₀).symm x v) := by
  have hx0 : x ∈ (chartAt B x₀).source := by
    rwa [TangentBundle.trivializationAt_baseSet] at hx
  have hx' : x ∈ (trivializationAt (B →L[ℝ] ℝ)
      (fun y : M ↦ TangentSpace 𝓘(ℝ, B) y →L[ℝ] ℝ) x₀).baseSet := by
    simp [hom_trivializationAt_baseSet, hx0]
  rw [hom_trivializationAt_apply]
  simp only [ContinuousLinearMap.inCoordinates, ContinuousLinearMap.comp_apply,
    Trivialization.symmL_apply, hx]
  rw [Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ hx', hom_trivializationAt_apply]
  simp only [ContinuousLinearMap.inCoordinates, ContinuousLinearMap.comp_apply,
    Trivialization.symmL_apply, hx]
  rw [Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ (mem_univ x)]
  rfl

omit [FiniteDimensional ℝ B] in
private lemma contMDiffAt_inner_family
    {EP HP N : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
    [TopologicalSpace HP] {J : ModelWithCorners ℝ EP HP}
    [TopologicalSpace N] [ChartedSpace HP N] {n : ℕ∞ω} [ENat.LEInfty n]
    {m : N → ContMDiffRiemannianMetric 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)}
    (hm : ContMDiff (J.prod 𝓘(ℝ, B))
      ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) n
      (fun q : N × M ↦ TotalSpace.mk' (E := BilinE (B := B))
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((m q.1).inner q.2)))
    {EY HY Y : Type*} [NormedAddCommGroup EY] [NormedSpace ℝ EY]
    [TopologicalSpace HY] {JY : ModelWithCorners ℝ EY HY}
    [TopologicalSpace Y] [ChartedSpace HY Y]
    {s : Y → N} {f : Y → TangentBundle 𝓘(ℝ, B) M} {y : Y}
    (hs : ContMDiffAt JY J n s y) (hf : ContMDiffAt JY (𝓘(ℝ, B)).tangent n f y) :
    ContMDiffAt JY 𝓘(ℝ) n
      (fun q ↦ (m (s q)).inner (f q).proj (f q).snd (f q).snd) y := by
  have hproj : ContMDiffAt JY 𝓘(ℝ, B) n (fun q ↦ (f q).proj) y :=
    (contMDiffAt_totalSpace_iff.mp hf).1
  have hvf : ContMDiffAt JY 𝓘(ℝ, B) n
      (fun q ↦ (trivializationAt B (TangentSpace 𝓘(ℝ, B)) (f y).proj (f q)).2) y :=
    (contMDiffAt_totalSpace_iff.mp hf).2
  have hbil : ContMDiffAt JY 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ) n
      (fun q ↦ (trivializationAt (B →L[ℝ] B →L[ℝ] ℝ) (BilinE (B := B))
        (f y).proj (TotalSpace.mk' (E := BilinE (B := B)) (B →L[ℝ] B →L[ℝ] ℝ) (f q).proj
          ((m (s q)).inner (f q).proj))).2) y :=
    (contMDiffAt_totalSpace_iff.mp
      ((hm (s y, (f y).proj)).comp y (hs.prodMk hproj))).2
  refine ((hbil.clm_apply hvf).clm_apply hvf).congr_of_eventuallyEq ?_
  filter_upwards [hproj.continuousAt.preimage_mem_nhds
    (chart_source_mem_nhds B (f y).proj)] with q hq
  have hq' : (f q).proj ∈ (chartAt B (f y).proj).source := hq
  have hmem : (f q).proj ∈ (trivializationAt B (TangentSpace 𝓘(ℝ, B)) (f y).proj).baseSet := by
    simpa only [TangentBundle.trivializationAt_baseSet] using hq'
  change (m (s q)).inner (f q).proj (f q).snd (f q).snd = _
  rw [bilin_trivializationAt_apply hmem,
    (trivializationAt B (TangentSpace 𝓘(ℝ, B)) (f y).proj).symm_apply_apply_mk hmem]

/-- Normalize a tangent vector to unit length with respect to a `C^n` Riemannian metric `k`. -/
def normalizeVectorOfMetric {n : ℕ∞ω}
    (k : ContMDiffRiemannianMetric 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x))
    (z : TangentBundle 𝓘(ℝ, B) M) : TangentBundle 𝓘(ℝ, B) M :=
  TotalSpace.mk' B z.proj ((Real.sqrt (k.inner z.proj z.snd z.snd))⁻¹ • z.snd)

omit [FiniteDimensional ℝ B] in
/-- `normalizeVectorOfMetric` is jointly `C^n` in metric families and nonzero tangent vectors. -/
lemma contMDiffAt_normalizeVectorOfMetric
    {EP HP N : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
    [TopologicalSpace HP] {J : ModelWithCorners ℝ EP HP}
    [TopologicalSpace N] [ChartedSpace HP N] {n : ℕ∞ω} [ENat.LEInfty n]
    {m : N → ContMDiffRiemannianMetric 𝓘(ℝ, B) n B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)}
    (hm : ContMDiff (J.prod 𝓘(ℝ, B))
      ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) n
      (fun q : N × M ↦ TotalSpace.mk' (E := BilinE (B := B))
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((m q.1).inner q.2)))
    {EY HY Y : Type*} [NormedAddCommGroup EY] [NormedSpace ℝ EY]
    [TopologicalSpace HY] {JY : ModelWithCorners ℝ EY HY}
    [TopologicalSpace Y] [ChartedSpace HY Y]
    {s : Y → N} {f : Y → TangentBundle 𝓘(ℝ, B) M} {y : Y}
    (hs : ContMDiffAt JY J n s y) (hf : ContMDiffAt JY (𝓘(ℝ, B)).tangent n f y)
    (hnz : (f y).snd ≠ 0) :
    ContMDiffAt JY (𝓘(ℝ, B)).tangent n
      (fun q ↦ normalizeVectorOfMetric (m (s q)) (f q)) y := by
  have hc := contMDiffAt_inner_family hm hs hf
  have hp : 0 < (m (s y)).inner (f y).proj (f y).snd (f y).snd := (m (s y)).pos _ _ hnz
  exact ((hc.sqrt hp.ne').inv₀ (Real.sqrt_pos.mpr hp).ne').smul_totalSpace hf

/-- `retractToSphere g p₀` is `C^∞` at every nonzero tangent vector. -/
lemma contMDiffAt_retractToSphere (g : SmoothMetric B M) (p₀ : UnitSphere g)
    {z : TangentBundle 𝓘(ℝ, B) M} (hz : z.snd ≠ 0) :
    letI := unitSphereChartedSpace g
    ContMDiffAt (𝓘(ℝ, B)).tangent 𝓘(ℝ, SphereModel B) ∞ (retractToSphere g p₀) z := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have hemb := unitSphere_isSmoothEmbedding_val g
  rw [hemb.contMDiffAt_iff_comp]
  have hm : ContMDiff (𝓘(ℝ, ℝ).prod 𝓘(ℝ, B))
      ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) ∞
      (fun q : ℝ × M ↦ TotalSpace.mk' (E := BilinE (B := B))
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 (g.inner q.2)) :=
    g.contMDiff.comp contMDiff_snd
  have hnorm : ContMDiffAt (𝓘(ℝ, B)).tangent (𝓘(ℝ, B)).tangent ∞
      (fun w ↦ normalizeVectorOfMetric g w) z :=
    contMDiffAt_normalizeVectorOfMetric (m := fun _ : ℝ ↦ g) hm
      (contMDiffAt_const (c := (0 : ℝ))) contMDiffAt_id hz
  have hopen : IsOpen {w : TangentBundle 𝓘(ℝ, B) M | w.snd ≠ 0} := by
    have hcont : Continuous (fun w : TangentBundle 𝓘(ℝ, B) M ↦ g.inner w.proj w.snd w.snd) := by
      refine continuous_iff_continuousAt.mpr fun w ↦ ?_
      exact (contMDiffAt_inner_family (m := fun _ : ℝ ↦ g) hm
        (contMDiffAt_const (c := (0 : ℝ))) contMDiffAt_id).continuousAt
    have hset : {w : TangentBundle 𝓘(ℝ, B) M | w.snd ≠ 0} =
        (fun w : TangentBundle 𝓘(ℝ, B) M ↦ g.inner w.proj w.snd w.snd) ⁻¹' {0}ᶜ := by
      ext w
      constructor
      · intro hne heq
        exact (g.pos w.proj w.snd hne).ne' heq
      · intro hne heq
        exact hne (by simp [heq])
    rw [hset]
    exact isOpen_ne.preimage hcont
  refine hnorm.congr_of_eventuallyEq ?_
  filter_upwards [hopen.mem_nhds hz] with w hw
  exact retractToSphere_of_ne_zero g p₀ hw

end UnitSphereManifold

/-! ### Section 2: Jointly `C^n` radial geodesic spray on `UnitSphere g` -/

section RadialSpray

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
  {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

/-- Geodesic spray vector field on `TM` associated to a `C^k` Riemannian metric (`k ≥ 1`). -/
def sprayOfMetric {k : ℕ∞ω} (hk : 1 ≤ k)
    (g : ContMDiffRiemannianMetric 𝓘(ℝ, B) k B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x))
    (z : TangentBundle 𝓘(ℝ, B) M) : TangentSpace (𝓘(ℝ, B)).tangent z :=
  letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  letI : IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    (Bundle.instIsContMDiffRiemannianBundle g).of_le hk
  geodesicSpray 𝓘(ℝ, B) M z

private lemma christoffelMap_leviCivita_eq_christoffelSecondKind {k : ℕ∞ω} [ENat.LEInfty k]
    (hk : 1 ≤ k)
    (g : ContMDiffRiemannianMetric 𝓘(ℝ, B) k B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x))
    {x₀ y : M} (hy : y ∈ (extChartAt 𝓘(ℝ, B) x₀).source) (v u : B) :
    letI : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
    letI : IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      (Bundle.instIsContMDiffRiemannianBundle g).of_le hk
    christoffelMap (finBasis ℝ B)
      ((CovariantDerivative.leviCivitaConnection 𝓘(ℝ, B) M).isCovariantDerivativeOn
        (s := (trivializationAt B (TangentSpace 𝓘(ℝ, B)) x₀).baseSet)) y v u =
      christoffelSecondKind (g.toNondegenerateMetric.chartMetric x₀)
        (extChartAt 𝓘(ℝ, B) x₀ y) u v := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    (Bundle.instIsContMDiffRiemannianBundle g).of_le hk
  have : IsManifold 𝓘(ℝ, B) (minSmoothness ℝ 2) M := by
    rw [minSmoothness_of_isRCLikeNormedField]; infer_instance
  let cov := CovariantDerivative.leviCivitaConnection 𝓘(ℝ, B) M
  have hlc := CovariantDerivative.isLeviCivitaConnection_leviCivitaConnection 𝓘(ℝ, B) (M := M)
  have ht : cov.IsTorsionFree :=
    (CovariantDerivative.isTorsionFree_iff_torsion_eq_zero cov).2 hlc.torsion
  have hA := eq_christoffelSecondKind_of_fderiv_apply_eq
    (g := g.toNondegenerateMetric.chartMetric x₀) (x := extChartAt 𝓘(ℝ, B) x₀ y)
    (LinearMap.BilinForm.isSymm_iff.mpr
      (g.toNondegenerateMetric.isSymm_chartMetric ((extChartAt 𝓘(ℝ, B) x₀).map_source hy)))
    (g.toNondegenerateMetric.nondegenerate_chartMetric ((extChartAt 𝓘(ℝ, B) x₀).map_source hy))
    (A := (christoffelMap (finBasis ℝ B) (cov.isCovariantDerivativeOn
      (s := (trivializationAt B (TangentSpace 𝓘(ℝ, B)) x₀).baseSet)) y).flip)
    (fun u₁ v₁ ↦ by
      simp only [ContinuousLinearMap.flip_apply, christoffelMap_comm ht (finBasis ℝ B) x₀ hy])
    (fun u₁ v₁ w₁ ↦ by
      simp only [ContinuousLinearMap.flip_apply]
      set e := trivializationAt B (TangentSpace 𝓘(ℝ, B)) x₀
      have hbase : y ∈ e.baseSet := by simpa [e] using hy
      have hcov := cov.isCovariantDerivativeOn (s := e.baseSet)
      have hd : DifferentiableAt ℝ (g.toNondegenerateMetric.chartMetric x₀)
          (extChartAt 𝓘(ℝ, B) x₀ y) :=
        (((g.toNondegenerateMetric.contDiffOn_chartMetric x₀) _
          ((extChartAt 𝓘(ℝ, B) x₀).map_source hy)).contDiffAt
          ((isOpen_extChartAt_target x₀).mem_nhds
            ((extChartAt 𝓘(ℝ, B) x₀).map_source hy))).differentiableAt
          (one_pos.trans_le hk).ne'
      have hV (w : B) : MDifferentiableAt 𝓘(ℝ, B) (𝓘(ℝ, B)).tangent
          (fun y' : M ↦ (⟨y', e.symm y' w⟩ : TangentBundle 𝓘(ℝ, B) M)) y :=
        ((contMDiffOn_symm_baseSet (n := 1) w).mdifferentiableOn one_ne_zero).mdifferentiableAt
          (e.open_baseSet.mem_nhds hbase)
      have hloc : (fun y' ↦ inner ℝ (e.symm y' v₁) (e.symm y' w₁)) =ᶠ[𝓝 y]
          (fun z ↦ g.toNondegenerateMetric.chartMetric x₀ z v₁ w₁) ∘ extChartAt 𝓘(ℝ, B) x₀ :=
        eventually_of_mem ((isOpen_extChartAt_source x₀).mem_nhds hy) fun y' hy' ↦ by
          dsimp only [Function.comp_apply]
          have h1 : inner ℝ (e.symm y' v₁) (e.symm y' w₁) =
              g.toNondegenerateMetric y' (e.symm y' v₁) (e.symm y' w₁) := by
            rw [ContMDiffRiemannianMetric.toNondegenerateMetric_apply]; rfl
          rw [h1]
          exact (g.toNondegenerateMetric.chartMetric_extChartAt_apply hy' v₁ w₁).symm
      have hF : HasMFDerivAt 𝓘(ℝ, B) 𝓘(ℝ)
          (fun z ↦ g.toNondegenerateMetric.chartMetric x₀ z v₁ w₁) (extChartAt 𝓘(ℝ, B) x₀ y)
          (((fderiv ℝ (g.toNondegenerateMetric.chartMetric x₀)
            (extChartAt 𝓘(ℝ, B) x₀ y)).flip v₁).flip w₁) := by
        simpa only [ContinuousLinearMap.comp_zero, zero_add] using
          ((hd.hasFDerivAt.clm_apply (hasFDerivAt_const v₁ _)).clm_apply
            (hasFDerivAt_const w₁ _)).hasMFDerivAt
      have hderiv := ((hF.comp y
        (mdifferentiableAt_extChartAt (by simpa using hy)).hasMFDerivAt).congr_of_eventuallyEq
        hloc).mfderiv
      have hcomp := hlc.isMetricCompatible.mvfderiv_inner_eq (fun y' ↦ e.symm y' u₁)
        (hV v₁) (hV w₁)
      dsimp only at hcomp
      rw [covariantDerivative_symm_apply_symm (finBasis ℝ B) hcov hbase,
        covariantDerivative_symm_apply_symm (finBasis ℝ B) hcov hbase] at hcomp
      have hcm_eq (a b : TangentSpace 𝓘(ℝ, B) y) :
          inner ℝ a b = g.toNondegenerateMetric y a b := by
        rw [ContMDiffRiemannianMetric.toNondegenerateMetric_apply]; rfl
      simp only [hcm_eq] at hcomp
      rw [← g.toNondegenerateMetric.chartMetric_extChartAt_apply hy,
        ← g.toNondegenerateMetric.chartMetric_extChartAt_apply hy] at hcomp
      rw [← hcomp]
      have hφ : mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (extChartAt 𝓘(ℝ, B) x₀) y (e.symm y u₁) = u₁ := by
        rw [← TangentBundle.continuousLinearMapAt_trivializationAt (by simpa using hy),
          ← e.symmL_apply (R := ℝ) hbase]
        exact e.continuousLinearMapAt_symmL hbase u₁
      simp only [mvfderiv, hderiv, ContinuousLinearMap.comp_apply]
      change _ = fderiv ℝ (g.toNondegenerateMetric.chartMetric x₀) (extChartAt 𝓘(ℝ, B) x₀ y)
        (mfderiv 𝓘(ℝ, B) 𝓘(ℝ, B) (extChartAt 𝓘(ℝ, B) x₀) y (e.symm y u₁)) v₁ w₁
      rw [hφ])
  rw [← hA, ContinuousLinearMap.flip_apply]

private lemma sprayOfMetric_coordinates {k : ℕ∞ω} [ENat.LEInfty k] (hk : 1 ≤ k)
    (g : ContMDiffRiemannianMetric 𝓘(ℝ, B) k B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x))
    (a z : TangentBundle 𝓘(ℝ, B) M) (hz : z.proj ∈ (chartAt B a.proj).source) :
    let e := trivializationAt B (TangentSpace 𝓘(ℝ, B)) a.proj
    let eT := trivializationAt (B × B) (TangentSpace (𝓘(ℝ, B)).tangent) a
    (eT (TotalSpace.mk' (B × B) z (sprayOfMetric hk g z))).2 =
      ((e z).2, -christoffelSecondKind (g.toNondegenerateMetric.chartMetric a.proj)
        (extChartAt 𝓘(ℝ, B) a.proj z.proj) (e z).2 (e z).2) := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
    (Bundle.instIsContMDiffRiemannianBundle g).of_le hk
  have hbase : z.proj ∈ (extChartAt 𝓘(ℝ, B) a.proj).source := by simpa using hz
  have hze : z.proj ∈ (trivializationAt B (TangentSpace 𝓘(ℝ, B)) a.proj).baseSet := by
    simpa only [TangentBundle.trivializationAt_baseSet] using hz
  have hzT : z ∈ (trivializationAt (B × B) (TangentSpace (𝓘(ℝ, B)).tangent) a).baseSet := by
    rw [TangentBundle.trivializationAt_baseSet]
    exact (TangentBundle.mem_chart_source_iff z a).2 hz
  dsimp only
  rw [← Bundle.Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ hzT,
    ← Bundle.Trivialization.continuousLinearMapAt_apply_of_mem ℝ _ hze,
    TangentBundle.continuousLinearMapAt_trivializationAt_eq_core hz,
    TangentBundle.continuousLinearMapAt_trivializationAt_eq_core hzT,
    ← christoffelMap_leviCivita_eq_christoffelSecondKind hk g hbase]
  exact tangentCoordChange_geodesicSpray (I := 𝓘(ℝ, B)) (M := M) hbase z.snd

omit [FiniteDimensional ℝ B] in
/-- Coordinate chart metric is jointly `C^{m₀}` in parameter and base chart coordinates. -/
lemma contMDiffAt_chartMetric_family
    {EP HP N : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
    [TopologicalSpace HP] {J : ModelWithCorners ℝ EP HP}
    [TopologicalSpace N] [ChartedSpace HP N] [IsManifold J 1 N]
    {m₀ : ℕ∞ω} [ENat.LEInfty m₀]
    {m : N → ContMDiffRiemannianMetric 𝓘(ℝ, B) m₀ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)}
    (hm : ContMDiff (J.prod 𝓘(ℝ, B))
      ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) m₀
      (fun q : N × M ↦ TotalSpace.mk' (E := BilinE (B := B))
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((m q.1).inner q.2)))
    (x₀ : M) {q : N × B} (hq : q.2 ∈ (extChartAt 𝓘(ℝ, B) x₀).target) :
    ContMDiffAt (J.prod 𝓘(ℝ, B)) 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ) m₀
      (fun p : N × B ↦ (m p.1).toNondegenerateMetric.chartMetric x₀ p.2) q := by
  have hinv : ContMDiffAt 𝓘(ℝ, B) 𝓘(ℝ, B) m₀ (extChartAt 𝓘(ℝ, B) x₀).symm q.2 :=
    (contMDiffOn_extChartAt_symm x₀ (n := m₀) q.2 hq).contMDiffAt
      ((isOpen_extChartAt_target x₀).mem_nhds hq)
  have hpair : ContMDiffAt (J.prod 𝓘(ℝ, B)) (J.prod 𝓘(ℝ, B)) m₀
      (fun p : N × B ↦ (p.1, (extChartAt 𝓘(ℝ, B) x₀).symm p.2)) q :=
    contMDiffAt_fst.prodMk (hinv.comp q contMDiffAt_snd)
  have htot := (hm (q.1, (extChartAt 𝓘(ℝ, B) x₀).symm q.2)).comp q hpair
  have hmem : (extChartAt 𝓘(ℝ, B) x₀).symm q.2 ∈
      (trivializationAt (B →L[ℝ] B →L[ℝ] ℝ) (BilinE (B := B)) x₀).baseSet := by
    have h1 := (extChartAt 𝓘(ℝ, B) x₀).map_target hq
    simpa using h1
  have htriv' : ContMDiffAt (J.prod 𝓘(ℝ, B)) 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ) m₀
      (fun p : N × B ↦ (trivializationAt (B →L[ℝ] B →L[ℝ] ℝ) (BilinE (B := B)) x₀
        (TotalSpace.mk' (E := BilinE (B := B)) (B →L[ℝ] B →L[ℝ] ℝ)
          ((extChartAt 𝓘(ℝ, B) x₀).symm p.2)
          ((m p.1).inner ((extChartAt 𝓘(ℝ, B) x₀).symm p.2)))).2) q := by
    have htrivAt := (trivializationAt (B →L[ℝ] B →L[ℝ] ℝ) (BilinE (B := B)) x₀).contMDiffAt
      (IB := 𝓘(ℝ, B)) (n := m₀) (x := TotalSpace.mk' (E := BilinE (B := B)) (B →L[ℝ] B →L[ℝ] ℝ)
        ((extChartAt 𝓘(ℝ, B) x₀).symm q.2) ((m q.1).inner ((extChartAt 𝓘(ℝ, B) x₀).symm q.2)))
      (by simpa [Trivialization.mem_source] using hmem)
    exact contMDiffAt_snd.comp q (htrivAt.comp q htot)
  refine htriv'.congr_of_eventuallyEq ?_
  filter_upwards [continuousAt_snd.preimage_mem_nhds
    ((isOpen_extChartAt_target x₀).mem_nhds hq)] with p hp
  have hp' : p.2 ∈ (extChartAt 𝓘(ℝ, B) x₀).target := hp
  have hpmem : (extChartAt 𝓘(ℝ, B) x₀).symm p.2 ∈
      (trivializationAt B (TangentSpace 𝓘(ℝ, B)) x₀).baseSet := by
    have h1 := (extChartAt 𝓘(ℝ, B) x₀).map_target hp'
    simpa [TangentBundle.trivializationAt_baseSet] using h1
  ext u v
  change (m p.1).toNondegenerateMetric.chartMetric x₀ p.2 u v = _
  rw [(m p.1).toNondegenerateMetric.chartMetric_apply hp',
    ContMDiffRiemannianMetric.toNondegenerateMetric_apply,
    bilin_trivializationAt_apply hpmem]

private lemma contMDiff_sprayOfMetric_family
    {EP HP N : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
    [TopologicalSpace HP] {J : ModelWithCorners ℝ EP HP}
    [TopologicalSpace N] [ChartedSpace HP N] [IsManifold J 1 N]
    {m₀ n : ℕ∞ω} [ENat.LEInfty m₀] (hm1 : 1 ≤ m₀) (hnm : n + 1 ≤ m₀)
    {m : N → ContMDiffRiemannianMetric 𝓘(ℝ, B) m₀ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)}
    (hm : ContMDiff (J.prod 𝓘(ℝ, B))
      ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) m₀
      (fun q : N × M ↦ TotalSpace.mk' (E := BilinE (B := B))
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((m q.1).inner q.2))) :
    ContMDiff (J.prod (𝓘(ℝ, B)).tangent) (𝓘(ℝ, B)).tangent.tangent n
      (fun p : N × TangentBundle 𝓘(ℝ, B) M ↦
        (⟨p.2, sprayOfMetric hm1 (m p.1) p.2⟩ :
          TangentBundle (𝓘(ℝ, B)).tangent (TangentBundle 𝓘(ℝ, B) M))) := by
  rintro ⟨r, a⟩
  rw [contMDiffAt_totalSpace_iff]
  refine ⟨contMDiffAt_snd, ?_⟩
  have hz : ContMDiffAt (J.prod (𝓘(ℝ, B)).tangent) (𝓘(ℝ, B)).tangent n
      (fun p : N × TangentBundle 𝓘(ℝ, B) M ↦ p.2) (r, a) := contMDiffAt_snd
  obtain ⟨hp, hv⟩ := contMDiffAt_totalSpace_iff.mp hz
  have hx : ContMDiffAt (J.prod (𝓘(ℝ, B)).tangent) (J.prod 𝓘(ℝ, B)) n
      (fun p : N × TangentBundle 𝓘(ℝ, B) M ↦ (p.1, extChartAt 𝓘(ℝ, B) a.proj p.2.proj)) (r, a) :=
    contMDiffAt_fst.prodMk ((contMDiffAt_extChartAt (x := a.proj)).comp_of_eq hp rfl)
  have hi : extChartAt 𝓘(ℝ, B) a.proj a.proj ∈ (extChartAt 𝓘(ℝ, B) a.proj).target :=
    mem_extChartAt_target a.proj
  have hc : ContMDiffAt (J.prod 𝓘(ℝ, B)) 𝓘(ℝ, B →L[ℝ] B →L[ℝ] B) n
      (fun q : N × B ↦ christoffelSecondKind ((m q.1).toNondegenerateMetric.chartMetric a.proj) q.2)
      (r, extChartAt 𝓘(ℝ, B) a.proj a.proj) :=
    ContMDiffAt.christoffelSecondKind_family_of_nondegenerate
      (g := fun p x ↦ (m p).toNondegenerateMetric.chartMetric a.proj x)
      (contMDiffAt_chartMetric_family hm a.proj hi) hnm
      ((m r).toNondegenerateMetric.nondegenerate_chartMetric hi)
  have hprod := hv.prodMk_space (((hc.comp_of_eq hx rfl).clm_apply hv).clm_apply hv).neg
  refine hprod.congr_of_eventuallyEq ?_
  filter_upwards [hp.continuousAt.preimage_mem_nhds (chart_source_mem_nhds B a.proj)] with p h
  exact sprayOfMetric_coordinates hm1 (m p.1) a p.2 h

/-- Geodesic spray of `m` conjugated to `UnitSphere g` via radial normalization. -/
def radialSpray (g : SmoothMetric B M) (p₀ : UnitSphere g) {k : ℕ∞ω} (hk : 1 ≤ k)
    (m : ContMDiffRiemannianMetric 𝓘(ℝ, B) k B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x))
    (z : UnitSphere g) :
    letI := unitSphereChartedSpace g
    TangentSpace 𝓘(ℝ, SphereModel B) z :=
  letI := unitSphereChartedSpace g
  let w := normalizeVectorOfMetric m z.val
  have heq : retractToSphere g p₀ w = z := by
    have ha : 0 < (Real.sqrt (m.inner z.val.proj z.val.snd z.val.snd))⁻¹ :=
      inv_pos.mpr (Real.sqrt_pos.mpr (m.pos _ _ (g.unit_ne_zero z)))
    have hwnz : w.snd ≠ 0 := smul_ne_zero ha.ne' (g.unit_ne_zero z)
    apply Subtype.ext
    rw [retractToSphere_of_ne_zero g p₀ hwnz]
    apply TotalSpace.mk_inj.mpr
    change (Real.sqrt (g.inner z.val.proj ((Real.sqrt (m.inner z.val.proj z.val.snd z.val.snd))⁻¹ •
        z.val.snd) ((Real.sqrt (m.inner z.val.proj z.val.snd z.val.snd))⁻¹ • z.val.snd)))⁻¹ •
      ((Real.sqrt (m.inner z.val.proj z.val.snd z.val.snd))⁻¹ • z.val.snd) = z.val.snd
    have hsm : g.inner z.val.proj ((Real.sqrt (m.inner z.val.proj z.val.snd z.val.snd))⁻¹ •
        z.val.snd) ((Real.sqrt (m.inner z.val.proj z.val.snd z.val.snd))⁻¹ • z.val.snd) =
        ((Real.sqrt (m.inner z.val.proj z.val.snd z.val.snd))⁻¹) ^ 2 *
          g.inner z.val.proj z.val.snd z.val.snd := by
      simp [map_smul, smul_eq_mul, mul_assoc, sq]
    rw [hsm, g.unit_inner, mul_one, Real.sqrt_sq ha.le, inv_smul_smul₀ ha.ne']
  heq ▸ mfderiv (𝓘(ℝ, B)).tangent 𝓘(ℝ, SphereModel B) (retractToSphere g p₀) w
    (sprayOfMetric hk m w)

/-- `radialSpray` depends `C^n` jointly on a `C^{m₀}` family of metrics and `z ∈ UnitSphere g`. -/
lemma contMDiff_radialSpray_family (g : SmoothMetric B M) (p₀ : UnitSphere g)
    {EP HP N : Type*} [NormedAddCommGroup EP] [NormedSpace ℝ EP]
    [TopologicalSpace HP] {J : ModelWithCorners ℝ EP HP}
    [TopologicalSpace N] [ChartedSpace HP N] [IsManifold J 1 N]
    {m₀ : ℕ∞ω} {n : ℕ∞} [ENat.LEInfty m₀] (hm1 : 1 ≤ m₀) (hnm : (n : ℕ∞ω) + 1 ≤ m₀)
    {m : N → ContMDiffRiemannianMetric 𝓘(ℝ, B) m₀ B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)}
    (hm : ContMDiff (J.prod 𝓘(ℝ, B))
      ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) m₀
      (fun q : N × M ↦ TotalSpace.mk' (E := BilinE (B := B))
        (B →L[ℝ] B →L[ℝ] ℝ) q.2 ((m q.1).inner q.2))) :
    letI := unitSphereChartedSpace g
    haveI := unitSphere_isManifold g
    ContMDiff (J.prod 𝓘(ℝ, SphereModel B)) (𝓘(ℝ, SphereModel B)).tangent n
      (fun p : N × UnitSphere g ↦
        (⟨p.2, radialSpray g p₀ hm1 (m p.1) p.2⟩ :
          TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have hval := (unitSphere_isSmoothEmbedding_val g).contMDiff
  have hsp := contMDiff_sprayOfMetric_family hm1 hnm hm
  rintro ⟨a₀, z₀⟩
  have hw : ContMDiffAt (J.prod 𝓘(ℝ, SphereModel B)) (𝓘(ℝ, B)).tangent n
      (fun p : N × UnitSphere g ↦ normalizeVectorOfMetric (m p.1) p.2.val) (a₀, z₀) :=
    (contMDiffAt_normalizeVectorOfMetric hm contMDiffAt_fst
      (((hval z₀).comp (a₀, z₀) contMDiffAt_snd).of_le ENat.LEInfty.out)
      (g.unit_ne_zero z₀)).of_le (le_self_add.trans hnm)
  have hwnz : (normalizeVectorOfMetric (m a₀) z₀.val).snd ≠ 0 := by
    have ha : 0 < (Real.sqrt ((m a₀).inner z₀.val.proj z₀.val.snd z₀.val.snd))⁻¹ :=
      inv_pos.mpr (Real.sqrt_pos.mpr ((m a₀).pos _ _ (g.unit_ne_zero z₀)))
    exact smul_ne_zero ha.ne' (g.unit_ne_zero z₀)
  have hn1 : (n : ℕ∞ω) + 1 ≤ ∞ := by cases n <;> simp
  have hret := (contMDiffAt_retractToSphere g p₀ hwnz).contMDiffAt_tangentMap
    (X := (⟨normalizeVectorOfMetric (m a₀) z₀.val,
      sprayOfMetric hm1 (m a₀) (normalizeVectorOfMetric (m a₀) z₀.val)⟩ :
      TangentBundle (𝓘(ℝ, B)).tangent (TangentBundle 𝓘(ℝ, B) M))) (m := n) hn1
  have hcomp := hret.comp (a₀, z₀)
    ((hsp (a₀, normalizeVectorOfMetric (m a₀) z₀.val)).comp (a₀, z₀)
      (contMDiffAt_fst.prodMk hw))
  refine hcomp.congr_of_eventuallyEq (Eventually.of_forall fun p ↦ ?_)
  have heq : retractToSphere g p₀ (normalizeVectorOfMetric (m p.1) p.2.val) = p.2 := by
    have ha : 0 < (Real.sqrt ((m p.1).inner p.2.val.proj p.2.val.snd p.2.val.snd))⁻¹ :=
      inv_pos.mpr (Real.sqrt_pos.mpr ((m p.1).pos _ _ (g.unit_ne_zero p.2)))
    apply Subtype.ext
    rw [retractToSphere_of_ne_zero g p₀ (smul_ne_zero ha.ne' (g.unit_ne_zero p.2))]
    apply TotalSpace.mk_inj.mpr
    change (Real.sqrt (g.inner p.2.val.proj
      ((Real.sqrt ((m p.1).inner p.2.val.proj p.2.val.snd p.2.val.snd))⁻¹ • p.2.val.snd)
      ((Real.sqrt ((m p.1).inner p.2.val.proj p.2.val.snd p.2.val.snd))⁻¹ • p.2.val.snd)))⁻¹ •
      ((Real.sqrt ((m p.1).inner p.2.val.proj p.2.val.snd p.2.val.snd))⁻¹ • p.2.val.snd) =
      p.2.val.snd
    have hsm : g.inner p.2.val.proj
      ((Real.sqrt ((m p.1).inner p.2.val.proj p.2.val.snd p.2.val.snd))⁻¹ • p.2.val.snd)
      ((Real.sqrt ((m p.1).inner p.2.val.proj p.2.val.snd p.2.val.snd))⁻¹ • p.2.val.snd) =
      ((Real.sqrt ((m p.1).inner p.2.val.proj p.2.val.snd p.2.val.snd))⁻¹) ^ 2 *
        g.inner p.2.val.proj p.2.val.snd p.2.val.snd := by
      simp [map_smul, smul_eq_mul, mul_assoc, sq]
    rw [hsm, g.unit_inner, mul_one, Real.sqrt_sq ha.le, inv_smul_smul₀ ha.ne']
  dsimp only [Function.comp_apply, tangentMap, radialSpray]
  exact TotalSpace.ext heq.symm (by simp)

private lemma radialSpray_cast_eq (g : SmoothMetric B M) (p₀ : UnitSphere g) {z : UnitSphere g}
    {w₁ w₂ : TangentBundle 𝓘(ℝ, B) M} (hw : w₁ = w₂)
    {v₁ : TangentSpace (𝓘(ℝ, B)).tangent w₁} {v₂ : TangentSpace (𝓘(ℝ, B)).tangent w₂}
    (hv : HEq v₁ v₂) (h₁ : retractToSphere g p₀ w₁ = z) (h₂ : retractToSphere g p₀ w₂ = z) :
    letI := unitSphereChartedSpace g
    (h₁ ▸ mfderiv (𝓘(ℝ, B)).tangent 𝓘(ℝ, SphereModel B) (retractToSphere g p₀) w₁ v₁ :
      TangentSpace 𝓘(ℝ, SphereModel B) z) =
    h₂ ▸ mfderiv (𝓘(ℝ, B)).tangent 𝓘(ℝ, SphereModel B) (retractToSphere g p₀) w₂ v₂ := by
  subst hw
  cases hv
  rfl

/-- `radialSpray` is invariant under lowering the regularity tag of a smooth metric to `C²`. -/
lemma radialSpray_eq_ofLE (g : SmoothMetric B M) (p₀ : UnitSphere g)
    (k : SmoothMetric B M) (z : UnitSphere g) :
    letI := unitSphereChartedSpace g
    radialSpray g p₀ (k := (2 : ℕ∞ω)) (by norm_num) (k.ofLE (by simp)) z =
      radialSpray g p₀ (k := ∞) (by simp) k z := by
  let _ := unitSphereChartedSpace g
  have hnorm : normalizeVectorOfMetric (k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)) z.val =
      normalizeVectorOfMetric k z.val := by
    simp [normalizeVectorOfMetric, ContMDiffRiemannianMetric.ofLE_inner]
  have hsp : ∀ w, sprayOfMetric (k := (2 : ℕ∞ω)) (by norm_num) (k.ofLE (by simp)) w =
      sprayOfMetric (k := ∞) (by simp) k w := fun w ↦ by
    have h1 := sprayOfMetric_coordinates (k := (2 : ℕ∞ω)) (by norm_num) (k.ofLE (by simp)) w w
      (mem_chart_source B w.proj)
    have h2 := sprayOfMetric_coordinates (k := ∞) (by simp) k w w (mem_chart_source B w.proj)
    have hcm_ev : (k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toNondegenerateMetric.chartMetric w.proj =ᶠ[
        𝓝 (extChartAt 𝓘(ℝ, B) w.proj w.proj)] k.toNondegenerateMetric.chartMetric w.proj := by
      filter_upwards [(isOpen_extChartAt_target w.proj).mem_nhds
        (mem_extChartAt_target w.proj)] with y hy
      ext u v
      rw [(k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toNondegenerateMetric.chartMetric_apply hy,
        k.toNondegenerateMetric.chartMetric_apply hy,
        ContMDiffRiemannianMetric.toNondegenerateMetric_apply,
        ContMDiffRiemannianMetric.toNondegenerateMetric_apply,
        ContMDiffRiemannianMetric.ofLE_inner]
    have hch_eq : christoffelSecondKind
        ((k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)).toNondegenerateMetric.chartMetric w.proj)
        (extChartAt 𝓘(ℝ, B) w.proj w.proj) =
      christoffelSecondKind (k.toNondegenerateMetric.chartMetric w.proj)
        (extChartAt 𝓘(ℝ, B) w.proj w.proj) := by
      simp only [christoffelSecondKind_def, hcm_ev.eq_of_nhds, hcm_ev.fderiv_eq]
    have htriv_eq : (trivializationAt (B × B) (TangentSpace (𝓘(ℝ, B)).tangent) w
        (TotalSpace.mk' (B × B) w (sprayOfMetric (k := (2 : ℕ∞ω)) (by norm_num)
          (k.ofLE (by simp)) w))).2 =
      (trivializationAt (B × B) (TangentSpace (𝓘(ℝ, B)).tangent) w
        (TotalSpace.mk' (B × B) w (sprayOfMetric (k := ∞) (by simp) k w))).2 := by
      rw [h1, h2, hch_eq]
    have hmem : w ∈ (trivializationAt (B × B) (TangentSpace (𝓘(ℝ, B)).tangent) w).baseSet :=
      FiberBundle.mem_baseSet_trivializationAt (B × B) (TangentSpace (𝓘(ℝ, B)).tangent) w
    have hsym := congrArg
      ((trivializationAt (B × B) (TangentSpace (𝓘(ℝ, B)).tangent) w).symm w) htriv_eq
    simpa [(trivializationAt (B × B) (TangentSpace (𝓘(ℝ, B)).tangent) w).symm_apply_apply_mk hmem]
      using hsym
  dsimp only [radialSpray]
  refine radialSpray_cast_eq g p₀ hnorm ?_ _ _
  refine HEq.trans (heq_of_eq (hsp _)) ?_
  generalize normalizeVectorOfMetric (k.ofLE (by simp : (2 : ℕ∞ω) ≤ ∞)) z.val = w₁ at hnorm ⊢
  subst hnorm
  exact HEq.rfl

/-- The flow of `radialSpray g p₀ k` is the radially conjugated geodesic flow of `k`. -/
lemma flowOf_radialSpray [CompactSpace M] [T2Space M]
    (g : SmoothMetric B M) (p₀ : UnitSphere g) (k : SmoothMetric B M)
    (t : ℝ) (z : UnitSphere g) :
    letI := unitSphereChartedSpace g
    flowOf (radialSpray g p₀ (k := ∞) (by simp) k) t z =
      radial k g (geodesicFlow k t (radial g k z)) := by
  let _ := unitSphereChartedSpace g
  have _ := unitSphere_isManifold g
  have _ : IsManifold 𝓘(ℝ, SphereModel B) 1 (UnitSphere g) := .of_le (n := ∞) (by simp)
  have _ : CompactSpace (UnitSphere g) := g.sphere_compact
  let γ : ℝ → UnitSphere g := fun s ↦ radial k g (geodesicFlow k s (radial g k z))
  have hγ_curve : IsMIntegralCurve γ (radialSpray g p₀ (k := ∞) (by simp) k) := by
    intro s
    let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨k.toRiemannianMetric⟩
    let _ : IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) :=
      (Bundle.instIsContMDiffRiemannianBundle k).of_le (by simp)
    let w : ℝ → TangentBundle 𝓘(ℝ, B) M := fun r ↦
      GrassmannianEquidistribution.metricSprayFlow k r (k.normalizeVector z.val)
    have hw_ic : IsMIntegralCurve w (sprayOfMetric (by simp) k) := by
      have h1 := isMIntegralCurve_globalFlow contMDiff_one_geodesicSpray
        GrassmannianEquidistribution.UnitTangent.complete_spray (k.normalizeVector z.val)
      exact h1
    have hws_unit : w s = (geodesicFlow k s (radial g k z)).val := rfl
    have hws_nz : (w s).snd ≠ 0 := by rw [hws_unit]; exact k.unit_ne_zero _
    have hγ_eq : γ = retractToSphere g p₀ ∘ w := funext fun r ↦ by
      apply Subtype.ext
      have hr_nz : (w r).snd ≠ 0 := k.unit_ne_zero (geodesicFlow k r (radial g k z))
      rw [Function.comp_apply, retractToSphere_of_ne_zero g p₀ hr_nz]
      rfl
    have hret_d : MDifferentiableAt (𝓘(ℝ, B)).tangent 𝓘(ℝ, SphereModel B)
        (retractToSphere g p₀) (w s) :=
      (contMDiffAt_retractToSphere g p₀ hws_nz).mdifferentiableAt (by simp)
    have hcomp := (hret_d.hasMFDerivAt.comp s (hw_ic s))
    rw [← hγ_eq] at hcomp
    have hws_norm : normalizeVectorOfMetric k (γ s).val = w s := by
      have h1 := congrArg Subtype.val (k.radialMap_inverse g (geodesicFlow k s (radial g k z)))
      exact h1.trans hws_unit.symm
    refine hcomp.congr_mfderiv ?_
    apply ContinuousLinearMap.ext
    intro (v : ℝ)
    change mfderiv (𝓘(ℝ, B)).tangent 𝓘(ℝ, SphereModel B) (retractToSphere g p₀) (w s)
      (v • sprayOfMetric (by simp) k (w s)) =
      v • radialSpray g p₀ (by simp) k (γ s)
    rw [map_smul]
    congr 1
    dsimp only [radialSpray]
    have hcast : ∀ (q₁ q₂ : UnitSphere g) (heq : q₁ = q₂) (u : TangentSpace 𝓘(ℝ, SphereModel B) q₁),
        (heq ▸ u : TangentSpace 𝓘(ℝ, SphereModel B) q₂) = u := by
      rintro q₁ _ rfl u; rfl
    rw [hcast, hws_norm]
  have hsmooth : ContMDiff 𝓘(ℝ, SphereModel B) (𝓘(ℝ, SphereModel B)).tangent 1
      (fun y : UnitSphere g ↦ (⟨y, radialSpray g p₀ (by simp) k y⟩ :
        TangentBundle 𝓘(ℝ, SphereModel B) (UnitSphere g))) := by
    have hm : ContMDiff (𝓘(ℝ, ℝ).prod 𝓘(ℝ, B))
        ((𝓘(ℝ, B)).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) ∞
        (fun q : ℝ × M ↦ TotalSpace.mk' (E := BilinE (B := B))
          (B →L[ℝ] B →L[ℝ] ℝ) q.2 (k.inner q.2)) :=
      k.contMDiff.comp contMDiff_snd
    have h := contMDiff_radialSpray_family g p₀ (m₀ := ∞) (n := 1) (by simp) (by simp)
      (m := fun _ : ℝ ↦ k) hm
    exact h.comp (contMDiff_const (c := (0 : ℝ)) |>.prodMk contMDiff_id)
  have hγ0 : γ 0 = z := by
    simp only [γ, Flow.map_zero_apply]
    exact g.radialMap_inverse k z
  have hfl := TauCeti.flowOf_eq_of_isMIntegralCurve hsmooth hγ_curve t
  rwa [hγ0] at hfl

end RadialSpray

end GrassmannianYangyang.Provider.OrbitContinuation
