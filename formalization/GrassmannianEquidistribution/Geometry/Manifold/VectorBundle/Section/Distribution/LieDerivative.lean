module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Scalar
public import GrassmannianEquidistribution.Analysis.Distribution.TransportTest
import TauCeti.Geometry.Manifold.VectorBundle.Section.Distribution.OfSection.DoubleDual
import TauCeti.Geometry.Manifold.VectorBundle.Trivial

/-!
# Distributional transport on manifolds

The equation is tested on global densities.  The Lie derivative of a
test density is characterized by duality with smooth scalar functions.
For fields given in smooth charts we prove existence and uniqueness,
and compute it by ordinary coordinate divergence.
-/

@[expose] public noncomputable section

open Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N]

local notation "IE" => 𝓘(ℝ, E)

namespace ScalarDistribution

open MeasureTheory Microlocal

variable [MeasurableSpace E] [BorelSpace E] [SigmaCompactSpace N]

local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

variable {X : ∀ x : N, TangentSpace 𝓘(ℝ, E) x}

/-- σ is the Lie derivative of ρ along X if ∫ f σ = -∫ X(f) ρ. -/
def IsDensityDerivative (X : ∀ x : N, TangentSpace IE x) (ρ σ : Dens) : Prop :=
  ∀ f : N → ℝ, ContMDiff IE 𝓘(ℝ) ∞ f →
    BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) f σ =
      -BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ)
        (fun x ↦ mvfderiv IE f x (X x)) ρ

/-- Xu = 0 in the weak sense. No chart, volume form or flow occurs here. -/
def SolvesTransport (u : ScalarDistribution E N) (X : ∀ x : N, TangentSpace IE x) : Prop :=
  ∀ ρ σ : Dens, IsDensityDerivative X ρ σ → u σ = 0

theorem IsDensityDerivative.unique {ρ σ σ' : Dens} (h : IsDensityDerivative X ρ σ)
    (h' : IsDensityDerivative X ρ σ') : σ = σ' := by
  apply BundleTest.ofSectionApplyCLM_injective
  ext f
  rw [BundleTest.ofSectionApplyCLM_apply, BundleTest.ofSectionApplyCLM_apply]
  have hf : ContMDiff IE 𝓘(ℝ) ∞ (fun x ↦ f x) :=
    (Bundle.Trivial.contMDiff_mk_iff.mp f.contMDiff).2
  exact (h _ hf).trans (h' _ hf).symm

variable {Y : N → E → E}
  (hY : ∀ a : N, ∀ x ∈ (chartAt E a).source,
    mvfderiv 𝓘(ℝ, E) (chartAt E a) x (X x) = Y a (chartAt E a x))
  (hc : ∀ a, ContinuousOn (Y a) (chartRegion E a))

omit [FiniteDimensional ℝ E] [T2Space N] [MeasurableSpace E] [BorelSpace E]
  [SigmaCompactSpace N] in
include hY in
private theorem derivative_in_chart (a : N) (f : N → ℝ) {x : N}
    (hx : x ∈ (chartAt E a).source) :
    mvfderiv IE f x (X x) =
      fderiv ℝ (f ∘ (chartAt E a).symm) (chartAt E a x) (Y a (chartAt E a x)) := by
  have he : EqOn f ((f ∘ (chartAt E a).symm) ∘ (chartAt E a)) (chartAt E a).source :=
    fun _ hy ↦ congrArg f ((chartAt E a).left_inv hy).symm
  have h := mfderiv_eq_fderiv_comp_of_eqOn (𝕜 := ℝ)
    (IsManifold.subset_maximalAtlas (chart_mem_atlas E a)) he hx
  change mfderiv IE 𝓘(ℝ) f x (X x) = _
  rw [h, ← hY a x hx]
  rfl

omit [FiniteDimensional ℝ E] [T2Space N] [MeasurableSpace E] [BorelSpace E]
  [SigmaCompactSpace N] in
include hY hc in
private theorem continuous_action {f : N → ℝ} (hf : ContMDiff IE 𝓘(ℝ) ∞ f) :
    Continuous (fun x ↦ mvfderiv IE f x (X x)) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  have hd : ContDiffOn ℝ ∞ (f ∘ (chartAt E x).symm) (chartRegion E x) :=
    contMDiffOn_iff_contDiffOn.mp (hf.comp_contMDiffOn contMDiffOn_chart_symm)
  have ha := (hd.continuousOn_fderiv_of_isOpen (chartRegion E x).isOpen
    (by simp)).clm_apply (hc x)
  have h := (ha.comp (chartAt E x).continuousOn (chartAt E x).mapsTo).continuousAt
    ((chartAt E x).open_source.mem_nhds (mem_chart_source E x))
  exact h.congr ((chartAt E x).open_source.eventually_mem (mem_chart_source E x) |>.mono
    fun _ hy ↦ (derivative_in_chart hY x f hy).symm)

include hY hc in
theorem derivative_coordinateDensity (p : N) {ι : Type*} [Fintype ι]
    {v : ι → E} {a : ι → E → ℝ} (ha : ∀ i, ContDiffOn ℝ ∞ (a i) (chartRegion E p))
    (he : ∀ y ∈ chartRegion E p, Y p y = ∑ i, a i y • v i)
    (φ : 𝓓(chartRegion E p, ℝ)) :
    IsDensityDerivative X (coordinateDensity E p φ)
      (coordinateDensity E p (divergenceTest v ha φ)) := by
  intro f hf
  have hd : ContDiffOn ℝ 1 (f ∘ (chartAt E p).symm) (chartRegion E p) :=
    contMDiffOn_iff_contDiffOn.mp
      ((hf.of_le (by simp)).comp_contMDiffOn contMDiffOn_chart_symm)
  rw [integral_coordinateDensity E hf.continuous,
    integral_coordinateDensity E (continuous_action hY hc hf)]
  refine (integral_divergenceTest ha he φ hd).trans (congrArg Neg.neg (integral_congr_ae ?_))
  filter_upwards with y
  by_cases hy : y ∈ (chartAt E p).target
  · rw [derivative_in_chart hY p f ((chartAt E p).map_target hy), (chartAt E p).right_inv hy]
  · have h : φ y = 0 := image_eq_zero_of_notMem_tsupport (fun h ↦ hy (φ.tsupport_subset h))
    rw [h, zero_mul, zero_mul]

include hY in
/-- For a smooth field the weak definition indeed specifies one smooth
compactly supported density for each input test. -/
theorem existsUnique_densityDerivative (hd : ∀ p, ContDiffOn ℝ ∞ (Y p) (chartRegion E p))
    (ρ : Dens) : ∃! σ, IsDensityDerivative X ρ σ := by
  let b := stdOrthonormalBasis ℝ E
  let a (p : N) (i) (y : E) := inner ℝ (b i) (Y p y)
  have ha (p i) : ContDiffOn ℝ ∞ (a p i) (chartRegion E p) :=
    (innerSL ℝ (b i)).contDiff.comp_contDiffOn (hd p)
  have he (p) : ∀ y ∈ chartRegion E p, Y p y = ∑ i, a p i y • b i :=
    fun _ _ ↦ (b.sum_repr' _).symm
  obtain ⟨n, p, φ, rfl⟩ := decompose_density E ρ
  let σ (i : Fin n) := coordinateDensity E (p i) (divergenceTest b (ha (p i)) (φ i))
  have hσ (i) : IsDensityDerivative X (coordinateDensity E (p i) (φ i)) (σ i) :=
    derivative_coordinateDensity hY (fun q ↦ (hd q).continuousOn) (p i) (ha _) (he _) _
  have h : IsDensityDerivative X (∑ i, coordinateDensity E (p i) (φ i)) (∑ i, σ i) := by
    intro f hf
    rw [map_sum, map_sum, ← Finset.sum_neg_distrib]
    exact Finset.sum_congr rfl fun i _ ↦ hσ i f hf
  exact ⟨_, h, fun _ h' ↦ h'.unique h⟩

include hY in
/-- The global weak equation implies the analytic transport equation in
each chart. The derivatives act on the products of coefficients and tests. -/
theorem SolvesTransport.in_chart {u : ScalarDistribution E N}
    (h : u.SolvesTransport X) (ha : ∀ p, AnalyticOnNhd ℝ (Y p) (chartRegion E p)) (p : N) :
    SolvesAnalyticTransport (u.read p) (Y p) := by
  let b := stdOrthonormalBasis ℝ E
  let a (i) (y : E) := inner ℝ (b i) (Y p y)
  have hb (i) : AnalyticOnNhd ℝ (a i) (chartRegion E p) :=
    fun _ hy ↦ ((innerSL ℝ (b i)).analyticAt _).comp (ha p _ hy)
  have he : ∀ y ∈ chartRegion E p, Y p y = ∑ i, a i y • b i :=
    fun _ _ ↦ (b.sum_repr' _).symm
  refine ⟨_, b, a, hb, he, ?_⟩
  ext φ
  rw [transport_apply, read_apply, h _ _ (derivative_coordinateDensity hY
    (fun q ↦ (ha q).continuousOn) p (fun i ↦ (hb i).contDiffOn_of_completeSpace) he φ), neg_zero]
  rfl

end ScalarDistribution

end GrassmannianEquidistribution
