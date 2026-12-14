---
id: GE-S6-hopfIndex
kind: step
status: formalized
source: "§6 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/06-conclusion.tex:3-7 · audit/CLOSING_LEMMA.md:234-238"
package: conclusion
statement_inputs: [GE-D1-metric, GE-D1-region, GE-D1-liouville, GE-D1-sphere, GE-D1-base]
proof_inputs: [GE-S2-segment, GE-S2-liouville, GE-D2-index, GE-D1-flow, GE-D1-admissible, GE-D1-jacobi]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
lean_target: GrassmannianYangyang.hopfAveragedIndexNonnegative
lean_module: GrassmannianYangyang.Frozen.Paper.HopfAveragedIndex
lean_fingerprint: n1:00000000eaff9119
provider_target: GrassmannianYangyang.Provider.hopfAveragedIndexNonnegative
provider_module: GrassmannianYangyang.Provider.Paper.HopfAveragedIndex
layer: paper
---

# GE-S6-hopfIndex: Averaged index inequality for base tests

## Statement

For every closed connected smooth Riemannian surface (M,g) without conjugate points and every smooth f : M → ℝ, set F(z) = f(π z), D_f(z) = (df)_{π z}(z) and K = Scal_g/2. Then

0 ≤ ∫ ( D_f(z)² − K(π z) F(z)² ) dm_g(z),

where z ranges over the actual unit sphere bundle S_gM and m_g is Liouville probability.

This is Step 3 of the independently passed expansion of [GE-S6-Hopf](GE-S6-Hopf.md) (audit/CLOSING_LEMMA.md III.H, lines 234–238), split out as an internal child with sole consumer GE-S6-Hopf. Variant project: the paper cites E. Hopf for the parent and does not state this inequality separately.

## Conventions

The differential df is Mathlib's mfderiv of f, evaluated at the base point π z on the unit vector z. "Without conjugate points" is the region of [GE-D1-region](GE-D1-region.md); m_g is the Liouville probability of [GE-D1-liouville](GE-D1-liouville.md) on the unit sphere bundle of [GE-D1-sphere](GE-D1-sphere.md), with base projection π from [GE-D1-base](GE-D1-base.md). The metric is that of [GE-D1-metric](GE-D1-metric.md). Allow nonorientable M. The integrand is continuous and bounded on the compact unit bundle, so the integral is finite.

## Proof

Outline. Lift a cutoff of the time scale T times the test to each geodesic, apply the segment index inequality, average against Liouville probability, and let T → +∞. This follows audit/CLOSING_LEMMA.md III.H, lines 234–238, and Steps 1–3 of the GE-S6-Hopf expansion.

### Step 1: Every compactly supported real normal test has nonnegative index

Justification: Fix g without conjugate points. For any unit vector z and smooth compactly supported b : ℝ → ℝ, [GE-S2-segment](GE-S2-segment.md) says that a strictly negative value of ∫((b′)² − K(π φ_t z) b²) dt implies two conjugate times on this complete geodesic, contradicting [GE-D1-region](GE-D1-region.md). The normal index ([GE-D2-index](GE-D2-index.md)) uses one parallel normal along each parameter line, available on either orientation type. [GE-S2-liouville](GE-S2-liouville.md) supplies invariance of m_g under every φ_t of [GE-D1-flow](GE-D1-flow.md) (admissibility, [GE-D1-admissible](GE-D1-admissible.md)).

### Step 2: The flow derivative of a smooth base test is a continuous test on the unit bundle

Justification: The lifted flow is the velocity lift of a unit-speed geodesic, so the chain rule gives d/dt F(φ_t z) = D_f(φ_t z). Each orbitwise function is smooth. D_f is continuous by smoothness of the tangent map of f restricted to the unit bundle. F, D_f and K∘π are bounded there by compactness.

### Step 3: The averaged index without a cutoff is nonnegative

Justification: Choose a nonzero smooth compactly supported real ρ on ℝ with c₀ = ∫ρ² > 0 and c₁ = ∫(ρ′)² ≥ 0. For T > 0 and unit z set b(t) = ρ(t/T) F(φ_t z); Step 1 applies. Its derivative is T⁻¹ρ′(t/T)F(φ_t z) + ρ(t/T)D_f(φ_t z). The terms are continuous in (t,z) with compact support in a product, hence integrable for Lebesgue measure times m_g. Integrate in z, use Fubini and invariance to replace each z-integral of a function at φ_t z by its time-zero integral. The cross term carries the factor ∫ρ′ρ = 0. Substituting t = Tu gives 0 ≤ (c₁/T)∫F² dm_g + T c₀ ∫(D_f² − (K∘π)F²) dm_g. Divide by T c₀ > 0 and let T → +∞.

## Lean correspondence

`GrassmannianYangyang.Provider.hopfAveragedIndexNonnegative` in `GrassmannianYangyang.Provider.Paper.HopfAveragedIndex` (layer `paper`) proves the frozen statement `GrassmannianYangyang.hopfAveragedIndexNonnegative` in `GrassmannianYangyang.Frozen.Paper.HopfAveragedIndex`, conditional on the registered external stubs [GE-X-liouville](GE-X-liouville.md) and [GE-X-morseIndex](GE-X-morseIndex.md) (via [GE-S2-liouville](GE-S2-liouville.md) and [GE-S2-segment](GE-S2-segment.md)).

- Step 1: `normalIndex_nonneg_of_noConjugatePoints` applies `GrassmannianYangyang.conjugateDirection_iff_negativeIndex` against `NoConjugatePoints g`.
- Step 2: `continuous_base_derivative`, `contDiff_orbit_base_test`, and `hasDerivAt_orbit_base_test` establish continuity of `D_f` on `UnitSphere g`, orbitwise `C^∞` regularity via `UnitTangent.smooth_sprayFlow`, and the chain rule `(f ∘ π ∘ φ_t z)' = D_f(φ_t z)` via `TauCeti.Manifold.hasDerivAt_comp_curve` and `SmoothMetric.flow_is_velocity`.
- Step 3: `integral_time_average_flow` (product integrability, Fubini `integral_integral_swap`, and Liouville flow invariance from `GrassmannianYangyang.liouvilleMemAdmissible`), `integral_mul_deriv_eq_zero` (vanishing cross term), `orbit_cutoff_index_split`, and `hopfAveragedIndex_cutoff_bound` (rescaling `t = T u` via `Measure.integral_comp_div` for a `ContDiffBump (0 : ℝ)` cutoff) yield the `O(T⁻²)` upper bound, and `hopfAveragedIndexNonnegative` takes `T → +∞` via `ge_of_tendsto`.

## Open issues

- [note] Provider `GrassmannianYangyang.Provider.hopfAveragedIndexNonnegative` is implemented and checked without `sorry`; linking `GrassmannianYangyang.Frozen.Paper.HopfAveragedIndex` to the provider is pending coordinator publication. Conditional on registered external stubs `GE-X-liouville` and `GE-X-morseIndex`.
- [note] Targeted blueprint audit (`check_blueprint.py --lean GE-S6-hopfIndex`) exposed one missing frozen dependency edge `GE-S6-hopfIndex -> GE-D1-jacobi` (`GrassmannianYangyang.HasConjugatePoints`, appearing as the implicit LHS of `Iff.mpr` on `GrassmannianYangyang.conjugateDirection_iff_negativeIndex`); `proof_inputs` was left unchanged per worker boundary for coordinator/lead update.

## Review log
- 2026-12-13 | reviewer: ctx_c7b20d610662 | scope: statement | verdict: pass | campaign/reviews/conclusion-hopf-index-statement.md
- 2026-12-13 | reviewer: ctx_356c1e6db83b | scope: expansion | verdict: pass | campaign/reviews/conclusion-hopf-index-expansion.md
- 2026-12-13 | reviewer: ctx_dee397afccc0 | scope: acceptance | verdict: pass | campaign/reviews/conclusion-hopf-acceptance.md
