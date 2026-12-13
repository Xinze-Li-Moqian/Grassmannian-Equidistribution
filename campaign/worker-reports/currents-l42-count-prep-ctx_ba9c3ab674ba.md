# GE-L4.2 mixed count preparation

Codex / gpt-6.3-astra / low, worker_routine prepare slot 0. Task task_3b378a57eb8e, dispatch ctx_0f80155b9101, parent task_746f5efa196d / ctx_ba9c3ab674ba. Brief 882a43e5de09, shared HEAD observed 835727479d44fd4584cb37a833a338386c041319. Source inspection only, no compilation, proof or independent review. All listed nodes v1. Draft locations below refer to formalization_Yangyang/GrassmannianYangyang/Drafts/Currents.lean. Local formalization_Yangyang toolchain v4.37.0-rc2, .lake/packages/mathlib HEAD a7bad5ae42e320dcf36ebf887120108d5239c727.

## Route and proposed child statements

1. Paper §4 lines 107–115, 132–143. Use the two witnesses of Push (draft 104–133), including their σ-finite oriented centered laws, measurable unordered endpoint maps and a.e. HasEnds. Pull D back along the product of these maps. Both orientations are already present. No extra factor for swapping an ordered pair. The angular law dθ/(2π) times normal speed with orientations summed gives sin θ/π on (0,π), integral 2/π.
2. **Missing mixed meeting conclusion** (219–225). Add to GE-S4-tangent or a child consumed by count “For g,h in N, Line P g c, Line P h d, HasEnds c x, HasEnds d y and Linked x y imply ∃ s t : ℝ, c s = d t.” Draft crossingCriterion 170–175 only covers one metric and gives inappropriate uniqueness here. Draft tangentNull 186–190 supplies only “For each fixed such c and Transverse P h (mass h) τ, τ {d | ∃ s t, c s = d t ∧ det (deriv c s) (deriv d t) = 0} = 0.” Its geometric obligation is countably many smooth one-parameter tangent images in two-dimensional h-transversals with absolutely continuous transverse law. Counting transverse hits alone says nothing about tangent mass. Use nullity sectionwise on the measurable event that the endpoint pair is in D and the transverse count vanishes. No joint measurability of the projected tangent locus need be presumed.
3. **Multiplicity and selector transfer** (227–232). Proposed child “For every Borel crossing-point set W the number N_W(c,d) of transverse parameter pairs with common point in W is a.e. measurable for τ_g × τ_h, valued in ℝ≥0∞. For fundamental W, the integral of N_disk restricted to endpoint pairs in D equals the integral of N_W restricted to linked endpoint pairs.” Need countable disjoint Borel incidence sheets, compatibility of parameter counts with actual points, and invariant re-centering under deck maps. PathSpace is a function space (113), so joint evaluation and derivatives need measurable representatives on supported smooth paths. Domain independence 204–208 concerns endpoint masses only. Include unlinked hits only after transfer. Do not use σ-finiteness of counting measure on ℝ.
4. **Mixed density** (233–237). Proposed child “For each lifted unit g-line c and Borel W in the disk, ∫⁻ d, N_W(c,d) ∂τ_h equals the integral in g-time of 1_W(c(s)) times ENNReal.ofReal ((2/π)‖c′(s)‖_h).” Draft angleDensity 339–350 requires a globally smooth path, unit h-speed on Ioo 0 L and measurable nonnegative extended test. Supply smooth h-arclength reparametrization on enlarged finite arcs, local smooth extension and a disjoint measurable time partition inside those open intervals via the test, retaining boundary hits. Then use Transverse/Lift 116–125 on injective patches of W to identify the g-time integral with mass g downstairs. This needs a measurable fundamental W and an identification of lifted speed with speed 192–193.
5. **Finite comparison** (237–240). Proposed intermediate “(C.prod K) D ≤ ENNReal.ofReal ((2/π) ∫ z, speed g h z ∂mass g).” Establish nonnegative integrability by continuity on the compact unit bundle and finite mass. Convert only after the finite upper bound, since intersection 63–64 takes toReal and infinity maps to zero. Draft mixedCount 232–235 then feeds lengthBound 238–243 unchanged. Length D K C at 136 multiplies intersection D C K by π/2. This cancels 2/π. For h = g.conformal f use speed = exp(f ∘ baseProjection g), and “(mass g).map (baseProjection g) = (area g : Measure M)” from normalized footpoint projection and area rescaling. This uses fixed g-area, with neither an area denominator nor a second exponential.

## Exact source signatures

Mathlib paths relative to Mathlib/MeasureTheory, ambient variables as in source.

- Measure/Prod.lean 872–874, Measure.map_prod_map {δ} [MeasurableSpace δ] {f : α → β} {g : γ → δ} (μa : Measure α) (μc : Measure γ) [SFinite μc] (hf : Measurable f) (hg : Measurable g) : (map f μa).prod (map g μc) = map (Prod.map f g) (μa.prod μc)
- Same file 1037–1038, lintegral_prod [SFinite ν] (f : α × β → ℝ≥0∞) (hf : AEMeasurable f (μ.prod ν)) : ∫⁻ z, f z ∂μ.prod ν = ∫⁻ x, ∫⁻ y, f (x, y) ∂ν ∂μ
- Integral/Lebesgue/Countable.lean 96–97, lintegral_count [MeasurableSingletonClass α] (f : α → ℝ≥0∞) : ∫⁻ a, f a ∂count = ∑' a, f a
- Integral/Bochner/Basic.lean 750–751, ofReal_integral_eq_lintegral_ofReal {f : α → ℝ} (hfi : Integrable f μ) (f_nn : 0 ≤ᵐ[μ] f) : ENNReal.ofReal (∫ x, f x ∂μ) = ∫⁻ x, ENNReal.ofReal (f x) ∂μ
- Same file 1092–1094, integral_map {β} [MeasurableSpace β] {φ : α → β} (hφ : AEMeasurable φ μ) {f : β → G} (hfm : AEStronglyMeasurable f (Measure.map φ μ)) : ∫ y, f y ∂Measure.map φ μ = ∫ x, f (φ x) ∂μ
- Measure/Map.lean 143–144, Measure.map_smul {R : Type*} [SMul R ℝ≥0∞] [IsScalarTower R ℝ≥0∞ ℝ≥0∞] (c : R) {μ : Measure α} {f : α → β} (hf : AEMeasurable f μ) : (c • μ).map f = c • μ.map f
- formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean 47, liouville_base : g.liouville.map g.base = g.areaProbability. Probability level only. Check coercions and normalization cancellation against the eventual mass interface.

Standing endpoint is mixed crossing normalization and counting when GE-D4-intersection and GE-D4-L freeze. GE-L4.2 also awaits GE-D4-length, GE-D4-mass and GE-D5-conformal. Draft declarations are exploratory. A proof needs a fresh gated launch.

## Input SHA-256

b8e4e6bb6f5bb943e4caaede9487cd9f4943eb494b37b8c12c3f5293b3196289  formalization.json
d3a11886fcd7a4ae88e11c39635cd136a5ba73014cba04ef12bbac779abbd7a8  paper/sections/04-currents.tex
f9b177bb45bcc100540685f2e28f377fbab098fba19b4b9bee44627bb14781e8  formalization_Yangyang/GrassmannianYangyang/Drafts/Currents.lean
c6dc4de901994195a87fe9921c18c9ccd6723b2596704e7bc42e37837c092960  blueprint/nodes/GE-L4.2.md
2f12858e40cf3b5e0f6cc2330ea0be575cd93c70e9ed700b8322b9163f3b5178  blueprint/nodes/GE-D1-region.md
0ae585c739932cf5cd54ebb445ae1ef15dfb45613d6ba35c168f3b3817bb76f7  blueprint/nodes/GE-D4-length.md
18a236dd440b8e1a5945c1ea1a53b747fc8cf8fe79a4bd92cdf8f339ec5d9155  blueprint/nodes/GE-D4-mass.md
8cb4f814fbfdc3c2241a4ae5aadb63b20ab3e343393fa0954d1e2c4a8b0d6cc7  blueprint/nodes/GE-D5-conformal.md
5d425e3c996a9d226d8b4e1af6065e5d42de1ac4d8e305363c396dd266e9a8de  blueprint/nodes/GE-S4-count.md
6868caabf960f0df5c0782cbf403400bbe2749823024743ac40d28d163b04ee1  blueprint/nodes/GE-S4-tangent.md
f3905ca16a30c326487e7c85764279755656eaeee6f4acdb1e4d991d47821e46  blueprint/nodes/GE-S4-densityAngle.md
