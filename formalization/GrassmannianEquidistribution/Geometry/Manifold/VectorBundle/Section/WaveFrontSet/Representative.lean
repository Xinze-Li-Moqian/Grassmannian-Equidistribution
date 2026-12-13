module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.WaveFrontSet.Analytic
public import GrassmannianEquidistribution.Analysis.Distribution.WaveFrontSet.Analytic.SingularSupport
import TauCeti.Geometry.Manifold.BumpFunction

/-!
# Analytic representatives tested on all local densities

A cutoff makes the representative a globally continuous function
without affecting the germ. Analyticity is required on the indicated
open neighbourhood only.
-/

@[expose] public noncomputable section

open Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ω N]

local notation "IE" => 𝓘(ℝ, E)

namespace ScalarDistribution

open Microlocal
open scoped InnerProduct

variable [MeasurableSpace E] [BorelSpace E] (u : ScalarDistribution E N)

open MeasureTheory

variable [SigmaCompactSpace N]
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

variable (E) in
/-- Integral of a complex scalar function against a real test density,
defined componentwise using the intrinsic pairing. -/
def densityIntegral (f : N → ℂ) (ρ : Dens) : ℂ :=
  (BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) (Complex.re ∘ f) ρ : ℂ) +
  (BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) (Complex.im ∘ f) ρ : ℂ) * Complex.I

/-- Equality with the regular distribution on every test supported in U. -/
def HasAnalyticRepresentative (z : N) : Prop :=
  ∃ U : Set N, IsOpen U ∧ z ∈ U ∧ ∃ f : N → ℂ, Continuous f ∧ ContMDiffOn IE 𝓘(ℝ, ℂ) ω f U ∧
    ∀ ρ : Dens, closure {x | ρ x ≠ 0} ⊆ U → u ρ = densityIntegral E f ρ

variable (E) in
theorem densityIntegral_coordinateDensity {f : N → ℂ} (hf : Continuous f)
    (p : N) (φ : 𝓓(chartRegion E p, ℝ)) :
    densityIntegral E f (coordinateDensity E p φ) = ∫ y, φ y • f ((chartAt E p).symm y) := by
  have hi : Integrable (fun y ↦ φ y • f ((chartAt E p).symm y)) :=
    φ.integrable_smul ((hf.comp_continuousOn (chartAt E p).symm.continuousOn).locallyIntegrableOn
      (chartAt E p).open_target.measurableSet)
  rw [densityIntegral, integral_coordinateDensity E (Complex.continuous_re.comp hf),
    integral_coordinateDensity E (Complex.continuous_im.comp hf), ← integral_re_add_im hi]
  simp [RCLike.re, RCLike.im, RCLike.I]

variable {z p : N}

/-- Turn the coordinate conclusion into a genuine local representative on N. -/
theorem representative_of_chart (hz : z ∈ (chartAt E p).source)
    (h : Microlocal.HasAnalyticRepresentative (u.read p) (chartAt E p z)) :
    u.HasAnalyticRepresentative z := by
  obtain ⟨V, hv, hzv, _, f, hf, he⟩ := h
  let c := chartAt E p
  let W := c.source ∩ c ⁻¹' V
  have hw : IsOpen W := c.continuousOn.isOpen_inter_preimage c.open_source hv
  have hzW : z ∈ W := ⟨hz, hzv⟩
  have hfW : ContMDiffOn IE 𝓘(ℝ, ℂ) ω (f ∘ c) W :=
    (contMDiffOn_iff_contDiffOn.mpr (hf.contDiffOn_of_completeSpace (n := ω))).comp
      (contMDiffOn_chart.mono inter_subset_left) (fun _ hy ↦ hy.2)
  obtain ⟨χ, hχ, h₁⟩ := ContMDiffMap.exists_tsupport_subset_eventually_eq_one
    (I := IE) (n := ∞) (hw.mem_nhds hzW)
  let F : N → ℂ := fun y ↦ χ y • f (c y)
  have hF : Continuous F := by
    refine continuous_iff_continuousAt.mpr fun y ↦ ?_
    by_cases hy : y ∈ W
    · exact χ.contMDiff.continuous.continuousAt.smul (hfW.continuousOn.continuousAt (hw.mem_nhds hy))
    · refine (continuousAt_const (y := (0 : ℂ))).congr ?_
      filter_upwards [(isClosed_tsupport χ).isOpen_compl.mem_nhds
        (show y ∈ (tsupport χ)ᶜ from fun h ↦ hy (hχ h))] with w hw'
      simp [F, image_eq_zero_of_notMem_tsupport hw']
  obtain ⟨U, hu, ho, hzu⟩ := mem_nhds_iff.mp (inter_mem (hw.mem_nhds hzW) h₁)
  have hFU : EqOn F (f ∘ c) U := fun y hy ↦ by simp [F, show χ y = 1 from (hu hy).2]
  refine ⟨U, ho, hzu, F, hF, (hfW.mono (fun _ hy ↦ (hu hy).1)).congr hFU, ?_⟩
  intro ρ hρ
  obtain ⟨φ, rfl, _⟩ := existsUnique_test E p ρ (fun _ hy ↦ (hu (hρ hy)).1.1)
  rw [support_coordinateDensity] at hρ
  have hmem (y) (hy : y ∈ tsupport φ) : c.symm y ∈ U := hρ ⟨y, hy, rfl⟩
  have hs : tsupport φ ⊆ V := by
    intro y hy
    have hcy : c (c.symm y) ∈ V := (hu (hmem y hy)).1.2
    rwa [c.right_inv (φ.tsupport_subset hy)] at hcy
  rw [← read_apply, he φ hs, densityIntegral_coordinateDensity E hF]
  apply integral_congr_ae
  filter_upwards with y
  by_cases hy : y ∈ tsupport φ
  · rw [hFU (hmem y hy), Function.comp_apply, c.right_inv (φ.tsupport_subset hy)]
  · simp [image_eq_zero_of_notMem_tsupport hy]

theorem representative_iff_chart (hz : z ∈ (chartAt E p).source) :
    u.HasAnalyticRepresentative z ↔
      Microlocal.HasAnalyticRepresentative (u.read p) (chartAt E p z) := by
  refine ⟨?_, u.representative_of_chart hz⟩
  rintro ⟨U, ho, hzu, f, hf, ha, he⟩
  let c := chartAt E p
  let V := c.target ∩ c.symm ⁻¹' U
  have hv : IsOpen V := c.symm.continuousOn.isOpen_inter_preimage c.open_target ho
  have hzv : c z ∈ V := ⟨c.map_source hz, by simpa [c.left_inv hz] using hzu⟩
  have hd : ContDiffOn ℝ ω (f ∘ c.symm) V :=
    contMDiffOn_iff_contDiffOn.mp (ha.comp (contMDiffOn_chart_symm.mono inter_subset_left)
      (fun _ hy ↦ hy.2))
  refine ⟨V, hv, hzv, inter_subset_left, f ∘ c.symm,
    fun _ hy ↦ (hd.contDiffAt (hv.mem_nhds hy)).analyticAt, ?_⟩
  intro φ hs
  have hρ : closure {x | coordinateDensity E p φ x ≠ 0} ⊆ U := by
    rw [support_coordinateDensity]
    rintro _ ⟨y, hy, rfl⟩
    exact (hs hy).2
  rw [read_apply, he _ hρ, densityIntegral_coordinateDensity E hf]
  rfl

/-- The complement of the projection is exactly the set of points with
an analytic representative, with the quantifier over the true cotangent fibre. -/
theorem representative_iff_empty_fiber (z : N) :
    u.HasAnalyticRepresentative z ↔
      ∀ ξ : TangentSpace IE z →L[ℝ] ℝ, (⟨z, ξ⟩ : CotangentBundle IE N) ∉ u.analyticWaveFrontSet := by
  have hz := mem_chart_source E z
  rw [u.representative_iff_chart hz,
    Microlocal.hasAnalyticRepresentative_iff ((chartAt E z).map_source hz)]
  refine ⟨fun h ξ ↦ h (chartFrequency (chartAt E z) ⟨z, ξ⟩), ?_⟩
  intro h η
  have he := chartFrequency_realize (IsManifold.chart_mem_maximalAtlas z) hz η
  exact he ▸ h ((InnerProductSpace.toDual ℝ E η).comp (mvfderiv IE (chartAt E z) z))

end ScalarDistribution

end GrassmannianEquidistribution
