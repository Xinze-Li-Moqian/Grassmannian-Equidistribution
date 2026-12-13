module

public import TauCeti.Geometry.Manifold.VectorBundle.Section.Distribution.ChartFamily
public import TauCeti.Geometry.Manifold.MFDeriv.ModelChart
public import GrassmannianEquidistribution.Analysis.Distribution.LocalPullback

/-!
# Complex scalar distributions on boundaryless manifolds

The tests are real, compactly supported smooth densities. A complex
distribution is a continuous real-linear functional with values in ℂ.
The normalization in different charts is related by the absolute
Jacobian, also when the chart reverses orientation.
-/

@[expose] public noncomputable section

open MeasureTheory Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N]

local notation "IE" => 𝓘(ℝ, E)

variable (E N) in
abbrev ScalarDistribution :=
  DualDensityTest IE N ℝ (Trivial N ℝ) →L_c[ℝ] ℂ

variable (E) in
abbrev chartRegion (a : N) : Opens E := ⟨(chartAt E a).target, (chartAt E a).open_target⟩

namespace ScalarDistribution

omit [T2Space N] in
variable (E) in
theorem density_chart (a : N) : scalarDensityChart IE a ≈ chartAt E a :=
  ⟨by simp [baseSetChart_source], fun y _ ↦ by simp [coe_baseSetChart]⟩

omit [T2Space N] in
variable (E) in
theorem chartRegion_le (a : N) :
    chartRegion E a ≤ ⟨(scalarDensityChart IE a).target, (scalarDensityChart IE a).open_target⟩ :=
  fun _ h ↦ (density_chart E a).target_eq.symm.subset h

variable [MeasurableSpace E] [BorelSpace E] (u : ScalarDistribution E N)

variable (E) in
/-- Change from the density of the reference basis to Euclidean volume. -/
def volumeFactor : ℝ :=
  Measure.addHaarScalarFactor (volume : Measure E) (Module.finBasis ℝ E).addHaar

variable (E) in
theorem volumeFactor_pos : 0 < volumeFactor E :=
  NNReal.coe_pos.2 (Measure.addHaarScalarFactor_pos_of_isAddHaarMeasure _ _)

variable (E) in
/-- The density with coefficient φ in Euclidean volume coordinates. -/
def coordinateDensity (a : N) :
    𝓓(chartRegion E a, ℝ) →L[ℝ] DualDensityTest IE N ℝ (Trivial N ℝ) :=
  volumeFactor E • chartDensityCLM IE (chartRegion E a) a

/-- The reading on coordinate tests, obtained by extension as densities. -/
def read (a : N) : 𝓓'(chartRegion E a, ℂ) :=
  (coordinateDensity E a).precompCompactConvergenceCLM ℂ u

theorem read_apply (a : N) (φ : 𝓓(chartRegion E a, ℝ)) :
    u.read a φ = u (coordinateDensity E a φ) := rfl

variable (E) in
/-- Every density supported inside a chart is represented by exactly one coordinate test. -/
theorem existsUnique_test (a : N) (s : DualDensityTest IE N ℝ (Trivial N ℝ))
    (hs : closure {x | s x ≠ 0} ⊆ (chartAt E a).source) :
    ∃! φ : 𝓓(chartRegion E a, ℝ), coordinateDensity E a φ = s := by
  have hk : closure {x | s x ≠ 0} ⊆
      (scalarDensityChart IE a).source ∩ scalarDensityChart IE a ⁻¹' chartRegion E a := by
    intro y hy
    have h := (density_chart E a).1.symm.subset (hs hy)
    exact ⟨h, (density_chart E a).target_eq.subset ((scalarDensityChart IE a).map_source h)⟩
  obtain ⟨_, _, hn, F, hF⟩ := exists_chartDensityCLM_eq a (chartRegion_le E a)
    s.isCompact_tsupport hk
  have h₀ := (volumeFactor_pos E).ne'
  have he : coordinateDensity E a ((volumeFactor E)⁻¹ • F s) = s := by
    rw [coordinateDensity, IsSMulApply.smul_apply, map_smul, hF s hn,
      smul_inv_smul₀ h₀]
  refine ⟨_, he, fun φ h ↦ chartDensityCLM_injective (chartRegion_le E a) ?_⟩
  exact smul_right_injective _ h₀ (h.trans he.symm)

variable (E) in
theorem support_coordinateDensity (a : N) (φ : 𝓓(chartRegion E a, ℝ)) :
    closure {x | coordinateDensity E a φ x ≠ 0} = (chartAt E a).symm '' tsupport φ := by
  have he : {x | coordinateDensity E a φ x ≠ 0} =
      {x | chartDensityCLM IE (chartRegion E a) a φ x ≠ 0} := by
    ext x
    simp [coordinateDensity, (volumeFactor_pos E).ne']
  rw [he, tsupport_chartDensityCLM (chartRegion_le E a)]
  exact image_congr fun _ hx ↦ (density_chart E a).symm_eqOn_target
    (chartRegion_le E a (φ.tsupport_subset hx))

variable {a b : N}
local notation "κ" => OpenPartialHomeomorph.trans (OpenPartialHomeomorph.symm (chartAt E a)) (chartAt E b)

theorem read_change {U : Opens E} (hU : (U : Set E) ⊆ (κ).source)
    {hf : ContDiffOn ℝ ∞ κ (κ).source} {hi : ContDiffOn ℝ ∞ (κ).symm (κ).target}
    {hm : MapsTo κ U (chartRegion E b)} :
    (restrictCLM (u.read a) : 𝓓'(U, ℂ)) =
      compCLMOfOpenPartialHomeomorph κ hf hi hU hm (u.read b) := by
  have hk := (density_chart E a).symm'.trans' (density_chart E b)
  have h₁ : U ≤ chartRegion E a := fun _ hx ↦ (hU hx).1
  have h₂ := hU.trans hk.1.symm.subset
  have he := hk.2.mono h₂
  ext φ
  rw [restrictCLM_apply, compCLMOfOpenPartialHomeomorph_apply, read_apply, read_apply,
    coordinateDensity, coordinateDensity, IsSMulApply.smul_apply,
    IsSMulApply.smul_apply,
    chartDensityCLM_monoCLM (chartRegion_le E a) h₁,
    chartDensityCLM_eq_chartDensityCLM_pushforwardCLM h₂ (chartRegion_le E b)
      (fun _ hx ↦ (he hx).symm ▸ hm hx)]
  refine congrArg u (congrArg (volumeFactor E • ·) ?_)
  exact congrArg (chartDensityCLM IE (chartRegion E b) b)
    (Microlocal.pushforward_eqOn he φ)

/-- Two maps from a common source point into overlapping charts reading
the same distribution have identical pullbacks as germs there. -/
theorem agreeNear_read {U W : Opens E} {x : E} {f g : OpenPartialHomeomorph E E}
    {hf : ContDiffOn ℝ ∞ f f.source} {hi : ContDiffOn ℝ ∞ f.symm f.target}
    {hg : ContDiffOn ℝ ∞ g g.source} {hj : ContDiffOn ℝ ∞ g.symm g.target}
    {hu : (U : Set E) ⊆ f.source} {hw : (W : Set E) ⊆ g.source}
    {hm : MapsTo f U (chartRegion E a)} {hn : MapsTo g W (chartRegion E b)}
    (hx : x ∈ U) (hx' : x ∈ W) (hfx : f x ∈ (κ).source) (he : ⇑g =ᶠ[𝓝 x] κ ∘ f) :
    Microlocal.AgreeNear x (compCLMOfOpenPartialHomeomorph f hf hi hu hm (u.read a))
      (compCLMOfOpenPartialHomeomorph g hg hj hw hn (u.read b)) := by
  let D : Opens E := ⟨(κ).source, (κ).open_source⟩
  have hk : ContDiffOn ℝ ∞ κ (κ).source := contDiffOn_symm_trans_of_mem_maximalAtlas
    (IsManifold.chart_mem_maximalAtlas _) (IsManifold.chart_mem_maximalAtlas _)
  have hl : ContDiffOn ℝ ∞ (κ).symm (κ).target := fun _ hy ↦
    (contDiffAt_symm_trans_symm_of_mem_maximalAtlas (IsManifold.chart_mem_maximalAtlas _)
      (IsManifold.chart_mem_maximalAtlas _) hy).contDiffWithinAt
  have hr : MapsTo κ D (chartRegion E b) := fun _ hy ↦ ((κ).map_source hy).1
  exact Microlocal.AgreeNear.of_pullbacks hx hx'
    (show D ≤ chartRegion E a from fun _ hy ↦ hy.1) hfx he
    (u.read_change (hf := hk) (hi := hl) (hm := hr) subset_rfl)

variable (E) in
/-- A finite expansion suffices for each global test, including on noncompact manifolds. -/
theorem decompose_density (s : DualDensityTest IE N ℝ (Trivial N ℝ)) :
    ∃ (n : ℕ) (p : Fin n → N) (φ : ∀ i, 𝓓(chartRegion E (p i), ℝ)),
      ∑ i, coordinateDensity E (p i) (φ i) = s := by
  obtain ⟨n, χ, p, hχ, hsum⟩ := s.isCompact_tsupport.exists_finite_smooth_sum_eq_one_subordinate
    IE (fun x : N ↦ (chartAt E x).open_source) fun x _ ↦ mem_iUnion.mpr ⟨x, mem_chart_source E x⟩
  have h (k : Fin n) : closure {x | BundleTest.smulLeftCLM (χ k) s x ≠ 0} ⊆
      (chartAt E (p k)).source :=
    fun _ hx ↦ hχ k (BundleTest.tsupport_smulLeftCLM_subset _ _ hx).1
  choose φ hφ using fun i ↦ (existsUnique_test E (p i) _ (h i)).exists
  exact ⟨n, p, φ, (Finset.sum_congr rfl fun i _ ↦ hφ i).trans
    (BundleTest.sum_smulLeftCLM_eq_self Finset.univ hsum)⟩

theorem eq_of_read_eq {u v : ScalarDistribution E N} (h : ∀ a, u.read a = v.read a) : u = v := by
  ext s
  obtain ⟨_, p, φ, rfl⟩ := decompose_density E s
  rw [map_sum, map_sum]
  exact Finset.sum_congr rfl fun i _ ↦ DFunLike.congr_fun (h (p i)) (φ i)

variable [SigmaCompactSpace N]

variable (E) in
/-- Coordinate normalization for sections that are only locally integrable.
The second hypothesis is integrability of the scalar reading against the
reference Haar measure on the chart target. -/
theorem integral_coordinateDensity_of_locallyIntegrable {f : N → ℝ}
    (hf : LocallyIntegrableSection IE ℝ (W := Trivial N ℝ) f)
    (a : N) (φ : 𝓓(chartRegion E a, ℝ))
    (hc : LocallyIntegrableOn (fun y ↦ (f ((scalarDensityChart IE a).symm y) : ℂ))
      (scalarDensityChart IE a).target (Module.finBasis ℝ E).addHaar) :
    BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) f (coordinateDensity E a φ) =
      ∫ y, φ y * f ((chartAt E a).symm y) := by
  have hφ := BundleDistribution.restrictCLM_chartReading_apply
    (BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) f) a φ
  rw [BundleDistribution.chartReading_ofSection hf,
    restrictCLM_apply, ofFun_apply
      hc,
    TestFunction.coe_monoCLM_of_le le_rfl (chartRegion_le E a)] at hφ
  have he : BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) f
      (chartDensityCLM IE (chartRegion E a) a φ) =
      ∫ y, φ y * f ((chartAt E a).symm y) ∂(Module.finBasis ℝ E).addHaar := by
    apply Complex.ofReal_injective
    rw [← hφ, ← integral_complex_ofReal]
    apply integral_congr_ae
    filter_upwards with y
    by_cases hy : y ∈ tsupport φ
    · simp [(density_chart E a).symm_eqOn_target
        (chartRegion_le E a (φ.tsupport_subset hy)), Complex.real_smul]
    · simp [image_eq_zero_of_notMem_tsupport hy]
  rw [coordinateDensity, IsSMulApply.smul_apply, map_smul, he]
  conv_rhs => rw [Measure.isAddLeftInvariant_eq_smul volume (Module.finBasis ℝ E).addHaar]
  rw [integral_smul_nnreal_measure, NNReal.smul_def]
  rfl

variable (E) in
/-- The density normalization is fixed by the pairing with continuous functions.
In particular no constant is lost when passing to product Fourier coordinates. -/
theorem integral_coordinateDensity {f : N → ℝ} (hf : Continuous f)
    (a : N) (φ : 𝓓(chartRegion E a, ℝ)) :
    BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) f (coordinateDensity E a φ) =
      ∫ y, φ y * f ((chartAt E a).symm y) := by
  have hc := Complex.continuous_ofReal.comp_continuousOn
    (hf.comp_continuousOn (scalarDensityChart IE a).symm.continuousOn)
  exact integral_coordinateDensity_of_locallyIntegrable E (hf.locallyIntegrableSection_trivial IE)
    a φ (hc.locallyIntegrableOn (scalarDensityChart IE a).open_target.measurableSet)

end ScalarDistribution

end GrassmannianEquidistribution
