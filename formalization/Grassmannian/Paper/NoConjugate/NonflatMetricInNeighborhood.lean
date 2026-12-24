module

public import Grassmannian.Geometry.Riemannian.SmoothMetric
public import Grassmannian.Geometry.Riemannian.Conformal
public import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Scalar.Basic
import Grassmannian.Geometry.Riemannian.ConformalFamily
import Mathlib.Analysis.Normed.Module.RCLike.Real
import Mathlib.Geometry.Manifold.PartitionOfUnity
import TauCeti.Analysis.Calculus.IteratedFDeriv.Prod
import TauCeti.Geometry.Manifold.Riemannian.Harmonic
import TauCeti.Geometry.Manifold.VectorBundle.CovariantDerivative.Curvature.Conformal.Basic
import TauCeti.Geometry.Manifold.VectorBundle.NondegenerateMetric.Family
import TauCeti.Geometry.Manifold.VectorBundle.Riemannian.Topology

public noncomputable section

open Bundle Filter Module Set TauCeti TauCeti.Manifold ContMDiffRiemannianMetric
open scoped ContDiff Manifold TauCeti.MetricCInfty Topology

namespace Grassmannian.Surfaces

universe u v

/-- A nonempty chart in a nontrivial real model contains two distinct points. Smooth
separation of their singletons gives a nonconstant real test on the manifold. -/
private theorem exists_nonconstant_smooth_test
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [T2Space M] [CompactSpace M] [Nonempty M] :
    ∃ f : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯, ∃ x y : M, f x ≠ f y := by
  have hdim : finrank ℝ B = 2 := Fact.out
  have hpos : 0 < finrank ℝ B := by
    rw [hdim]
    decide
  let _ : Nontrivial B := Module.finrank_pos_iff.mp hpos
  obtain ⟨x⟩ := ‹Nonempty M›
  let e := chartAt B x
  have hx : e x ∈ e.target := mem_chart_target B x
  have hopen : ∀ᶠ t in 𝓝[≠] e x, t ∈ e.target :=
    mem_nhdsWithin_of_mem_nhds (e.open_target.mem_nhds hx)
  have hne : ∀ᶠ t in 𝓝[≠] e x, t ≠ e x := self_mem_nhdsWithin
  obtain ⟨t, ht, htx⟩ := (hopen.and hne).exists
  let y := e.symm t
  have hxy : x ≠ y := fun h ↦ htx ((e.right_inv ht).symm.trans (congrArg e h.symm))
  obtain ⟨f, h0, h1, _⟩ := exists_contMDiffMap_zero_one_of_isClosed (I := 𝓘(ℝ, B))
    (n := ⊤) (s := {x}) (t := {y}) isClosed_singleton isClosed_singleton
    (disjoint_singleton.mpr hxy)
  refine ⟨f, x, y, ?_⟩
  rw [show f x = 0 from h0 (mem_singleton x), show f y = 1 from h1 (mem_singleton y)]
  exact zero_ne_one

/-- A smooth test with two unequal values has nonzero Laplacian somewhere on a
closed connected manifold. -/
private theorem exists_laplaceBeltrami_ne_zero_of_nonconstant
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B] [FiniteDimensional ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]
    [T2Space M] [CompactSpace M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    [RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    [IsContMDiffRiemannianBundle 𝓘(ℝ, B) 1 B (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x)]
    {f : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯} {x y : M} (hxy : f x ≠ f y) :
    ∃ z : M, laplaceBeltrami 𝓘(ℝ, B) f z ≠ 0 := by
  by_contra! h
  exact hxy (apply_eq_of_laplaceBeltrami_eq_zero (f.contMDiff.of_le (by simp)) h x y)

section ConformalRay

variable {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M] [IsManifold 𝓘(ℝ, B) ∞ M]

/-- The chart derivatives in the model direction are continuous for a jointly
smooth function of the parameter and the chart variable. -/
private theorem continuous_chart_slices
    {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {s : Set B} {f : ℝ × B → F}
    (hf : ∀ t : ℝ, ∀ y ∈ s, ContDiffAt ℝ ∞ f (t, y)) (m : ℕ) :
    Continuous (fun q : ℝ × s ↦ iteratedFDeriv ℝ m (fun y ↦ f (q.1, y)) q.2) := by
  have hjoint : Continuous (fun q : ℝ × s ↦ iteratedFDeriv ℝ m f (q.1, q.2.val)) := by
    refine continuous_iff_continuousAt.mpr fun q ↦ ?_
    exact ((hf q.1 _ q.2.property).continuousAt_iteratedFDeriv (k := m) (by simp)).comp'
      (f := fun z : ℝ × s ↦ (z.1, z.2.val)) (x := q)
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd)).continuousAt
  have hslices (q : ℝ × s) := (hf q.1 _ q.2.property).iteratedFDeriv_prod_right m (by simp)
  simp_rw [hslices]
  exact (ContinuousMultilinearMap.compContinuousLinearMapL
    (fun _ : Fin m ↦ ContinuousLinearMap.inr ℝ ℝ B)).continuous.comp hjoint

variable [FiniteDimensional ℝ B]

/-- The conformal ray is continuous in the all-orders smooth metric topology. -/
private theorem continuous_conformal_test_ray (g : SmoothMetric B M)
    (f : C^∞⟮𝓘(ℝ, B), M; 𝓘(ℝ), ℝ⟯) :
    Continuous (fun t : ℝ ↦ g.conformal (t • f)) := by
  let ray : ℝ → SmoothMetric B M := fun t ↦ g.conformal (t • f)
  change Continuous ray
  have hfactor : ContMDiff (𝓘(ℝ).prod 𝓘(ℝ, B)) 𝓘(ℝ) ∞
      (fun q : ℝ × M ↦ Real.exp (2 * (q.1 * f q.2))) :=
    Real.contDiff_exp.comp_contMDiff
      (contMDiff_const.mul (contMDiff_fst.mul (f.contMDiff.comp contMDiff_snd)))
  have hmetric (q : ℝ × M) : (ray q.1).inner q.2 =
      Real.exp (2 * (q.1 * f q.2)) • g.inner q.2 := by
    ext v w
    simp only [ray, Grassmannian.SmoothMetric.conformal, rescale_inner]
    rfl
  have hsmooth : ContMDiff (𝓘(ℝ).prod 𝓘(ℝ, B))
      (𝓘(ℝ, B).prod 𝓘(ℝ, B →L[ℝ] B →L[ℝ] ℝ)) ∞
      (fun q : ℝ × M ↦ TotalSpace.mk' (B →L[ℝ] B →L[ℝ] ℝ)
        (E := fun x : M ↦
          TangentSpace 𝓘(ℝ, B) x →L[ℝ] TangentSpace 𝓘(ℝ, B) x →L[ℝ] ℝ)
        q.2 ((ray q.1).inner q.2)) := by
    simp_rw [hmetric]
    exact hfactor.smul_totalSpace (g.contMDiff.comp contMDiff_snd)
  obtain ⟨G, hG⟩ :=
    ContMDiffNondegenerateMetricFamily.exists_metric_eq_toNondegenerateMetric ray hsmooth
  refine (continuous_chartCk_iff ⊤ (g := ray)).2 ?_
  intro x m _
  apply continuous_chart_slices
    (f := fun q : ℝ × B ↦ (ray q.1).toNondegenerateMetric.chartMetric x q.2)
  intro t y hy
  have h := G.contMDiffAt_chartMetric x (q := (t, y)) hy (by simp)
  rw [← modelWithCornersSelf_prod, chartedSpaceSelf_prod] at h
  simpa only [hG] using h.contDiffAt

end ConformalRay

/-- A conformal ray with a nonzero Laplacian at one point gives nonflat
metrics in every smooth neighborhood of a flat surface metric. -/
theorem existsNonflatConformalMetricInNeighborhood
    {B : Type u} [NormedAddCommGroup B] [InnerProductSpace ℝ B]
    [FiniteDimensional ℝ B] [Fact (finrank ℝ B = 2)]
    {M : Type v} [TopologicalSpace M] [ChartedSpace B M]
    [IsManifold 𝓘(ℝ, B) ∞ M] [CompactSpace M] [T2Space M]
    [SecondCountableTopology M] [MeasurableSpace M] [BorelSpace M] [ConnectedSpace M]
    (g : SmoothMetric B M) (hg : ∀ x : M, g.scalarCurvature x / 2 = 0)
    (U : Set (SmoothMetric B M)) (hU : U ∈ 𝓝 g) :
    ∃ h : SmoothMetric B M, h ∈ U ∧ h ∈ Grassmannian.SmoothMetric.conformalClass g ∧
      ∃ x : M, h.scalarCurvature x / 2 ≠ 0 := by
  let _ : RiemannianBundle (fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) := ⟨g.toRiemannianMetric⟩
  let _ := IsContMDiffRiemannianBundle.of_le (IB := 𝓘(ℝ, B)) (F := B)
    (E := fun x : M ↦ TangentSpace 𝓘(ℝ, B) x) (n := ∞) (n' := 1) (by simp)
  obtain ⟨f, x, y, hxy⟩ := exists_nonconstant_smooth_test (B := B) (M := M)
  obtain ⟨z, hz⟩ := exists_laplaceBeltrami_ne_zero_of_nonconstant hxy
  let ray : ℝ → SmoothMetric B M :=
    fun t ↦ conformalFamily g (fun _ : Fin 1 ↦ f) (fun _ ↦ t)
  have hRay (t : ℝ) : ray t = g.conformal (t • f) := by
    simp [ray, conformalFamily]
  have hcontinuous : Continuous ray := by
    rw [show ray = (fun t : ℝ ↦ g.conformal (t • f)) from funext hRay]
    exact continuous_conformal_test_ray g f
  have hzero : ray 0 = g := by
    rw [hRay, zero_smul]
    ext z v w
    simp [Grassmannian.SmoothMetric.conformal]
  have hnear : ray ⁻¹' U ∈ 𝓝 (0 : ℝ) :=
    hcontinuous.continuousAt.preimage_mem_nhds (hzero.symm ▸ hU)
  have hnear' : ∀ᶠ t in 𝓝[≠] (0 : ℝ), ray t ∈ U := mem_nhdsWithin_of_mem_nhds hnear
  have hnonzero : ∀ᶠ t in 𝓝[≠] (0 : ℝ), t ≠ 0 := self_mem_nhdsWithin
  obtain ⟨t, htU, ht⟩ := (hnear'.and hnonzero).exists
  have htclass : ray t ∈ Grassmannian.SmoothMetric.conformalClass g := by
    change ray t ∈ Set.range g.conformal
    rw [hRay]
    exact Set.mem_range_self _
  refine ⟨ray t, htU, htclass, z, ?_⟩
  intro hflat
  have hscalar : (g.conformal (t • f)).scalarCurvature z = 0 := by
    rw [hRay] at hflat
    linarith
  have hdim : finrank ℝ B = 2 := Fact.out
  have hΔ := (g.scalarCurvature_rescale_eq_iff_of_finrank_eq_two hdim
    (Real.contDiff_exp.comp_contMDiff (contMDiff_const.mul (t • f).contMDiff))
    (fun _ ↦ Real.exp_pos _) (fun _ ↦ rfl) 0 z).mp hscalar
  rw [hg z, zero_div, zero_mul, add_zero] at hΔ
  have hscale := laplaceBeltrami_smul 𝓘(ℝ, B) t (f.contMDiff.of_le (by simp)) z
  exact (mul_ne_zero ht hz) (hscale.symm.trans (neg_eq_zero.mp hΔ))

end Grassmannian.Surfaces
