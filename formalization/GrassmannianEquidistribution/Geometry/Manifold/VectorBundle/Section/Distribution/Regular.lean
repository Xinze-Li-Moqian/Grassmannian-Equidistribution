module

public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Measurable
public import GrassmannianEquidistribution.Geometry.Manifold.VectorBundle.Section.Distribution.Atlas
import TauCeti.Analysis.Distribution.OfFun

/-! # Regular complex distributions in arbitrary smooth charts -/

@[expose] public noncomputable section

open MeasureTheory Bundle Set Filter TopologicalSpace TauCeti Distribution
open scoped Manifold ContDiff Distributions Topology CompactConvergenceCLM

namespace GrassmannianEquidistribution

variable {E N : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace N] [ChartedSpace E N] [T2Space N] [IsManifold 𝓘(ℝ, E) ∞ N]
  [MeasurableSpace E] [BorelSpace E] [MeasurableSpace N] [BorelSpace N]

local notation "IE" => 𝓘(ℝ, E)
local notation "Dens" => DualDensityTest IE N ℝ (Trivial N ℝ)

namespace ScalarDistribution

variable [SigmaCompactSpace N]

variable (E) in
/-- Complex distribution of a function. As with `ofSection`, use the
evaluation identity only under local integrability. -/
def regular (f : N → ℂ) : ScalarDistribution E N :=
  let L (h : N → ℝ) := (ContinuousLinearMap.toUniformConvergenceCLM _ ℝ _).symm
    (BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) h)
  ContinuousLinearMap.toUniformConvergenceCLM _ ℂ _
    ((Complex.ofRealCLM.comp (L (Complex.re ∘ f))) +
      Complex.I • Complex.ofRealCLM.comp (L (Complex.im ∘ f)))

omit [MeasurableSpace N] [BorelSpace N] in
variable (E) in
theorem regular_apply (f : N → ℂ) (s : Dens) :
    regular E f s =
      (BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) (Complex.re ∘ f) s : ℂ) +
      (BundleDistribution.ofSection IE ℝ (W := Trivial N ℝ) (Complex.im ∘ f) s : ℂ) *
        Complex.I := by
  simp [regular, mul_comm]

variable {f : N → ℂ} (hf : Measurable f) {A : ℝ} (hb : ∀ x, ‖f x‖ ≤ A)

include hf hb

variable (E) in
theorem regular_coordinateDensity (a : N) (φ : 𝓓(chartRegion E a, ℝ)) :
    regular E f (coordinateDensity E a φ) = ∫ y, φ y • f ((chartAt E a).symm y) := by
  have hi : Integrable (fun y ↦ φ y • f ((chartAt E a).symm y)) :=
    φ.integrable_smul (bounded_chart_integrable hf hb _ _)
  rw [regular_apply, bounded_coordinateDensity E (Complex.continuous_re.measurable.comp hf)
      (fun x ↦ (Complex.abs_re_le_norm (f x)).trans (hb x)),
    bounded_coordinateDensity E (Complex.continuous_im.measurable.comp hf)
      (fun x ↦ (Complex.abs_im_le_norm (f x)).trans (hb x)), ← integral_re_add_im hi]
  simp [RCLike.re, RCLike.im, RCLike.I]

variable (E) in
theorem read_regular (a : N) : (regular E f).read a =
    ofFun (chartRegion E a) (fun y ↦ f ((chartAt E a).symm y)) volume ⊤ := by
  ext φ
  rw [read_apply, regular_coordinateDensity E hf hb, ofFun_apply
    (bounded_chart_integrable hf hb (chartAt E a) _)]

theorem inChart_regular {c : OpenPartialHomeomorph N E}
    (hc : c ∈ IsManifold.maximalAtlas IE ∞ N) :
    (regular E f).inChart hc =
      ofFun ⟨c.target,c.open_target⟩ (fun y ↦ f (c.symm y)) volume ⊤ := by
  apply (regular E f).existsUnique_inChart hc |>.unique ((regular E f).existsUnique_inChart hc).choose_spec.1
  intro a
  have hl : overlap c a ≤ (⟨c.target,c.open_target⟩ : Opens E) := fun _ h ↦ h.1
  rw [restrictCLM_ofFun hl (bounded_chart_integrable hf hb c _), readIn, read_regular E hf hb]
  erw [compCLMOfOpenPartialHomeomorph_ofFun volume (bounded_chart_integrable hf hb
      (chartAt E a) volume)]
  apply ofFun_congr_ae
  filter_upwards [ae_restrict_mem (overlap c a).isOpen.measurableSet] with x hx
  exact congrArg f ((chartAt E a).left_inv hx.2).symm

end ScalarDistribution
end GrassmannianEquidistribution
