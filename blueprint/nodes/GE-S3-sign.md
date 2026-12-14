---
id: GE-S3-sign
kind: step
status: audited
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:40-50"
package: support
statement_inputs: [GE-D2-mode, GE-D1-admissible, GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-liouville, GE-D1-base, GE-D1-area, GE-D1-normal]
proof_inputs: [GE-S3-gap]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.derivativeSign
lean_module: GrassmannianYangyang.Frozen.Paper.DerivativeSign
provider_target: GrassmannianYangyang.Provider.derivativeSign
provider_module: GrassmannianYangyang.Provider.Paper.DerivativeSign
layer: paper
lean_fingerprint: n1:00000000a520be06
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-sign: Pointwise vertical sign

## Statement

The imaginary derivative is at most −1/2 because csc²≥1 and the conditional mass is one. Extend to the entire smooth gap by positivity on tests.

For every such product gap the bound V Im F≤−1/2 holds pointwise throughout, hence at every time on each orbit covered by such gaps.

## Conventions

Let μ∈P_g be an invariant, reversal-symmetric probability projecting to normalized area. In oriented charts F has constant coefficient 1 and positive coefficients twice those of μ, with no negative modes. Support is closed support in S_gM.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Use the conditional derivative at one fixed angle and continuity in the base (paper/sections/03-conjugate-points.tex:40–50). Adapt the integral comparison of `im_herglotz_derivative_le` and the fixed-angle argument of `vertical_im_le_on_gap` to the given real-angle probabilities.

### Step 1: Exclude every periodic copy of a pole

Justification: Fix any θ∈J. Let q be reduction modulo 2π and G=q(J), open on the circle. The local disintegration on continuous bundle tests identifies the corresponding finite Borel measures, so it holds for the indicator of W. By disjointness from support μ(W)=0. For x∈U the set of φ with turn(φ,e(x))∈W is exactly q⁻¹G by the base point condition and freeness of circle rotation. Hence κₓ(q⁻¹G)=0 for almost every x in U for normalized area, equivalently for area. This stronger null set is needed because κₓ lives on the real line and the integrand is periodic.

### Step 2: Apply the gap formula at the singleton

Justification: Take K={θ} in [GE-S3-gap](GE-S3-gap.md) with the supplied hypotheses, including recOn. For almost every x in U the imaginary part of the vertical derivative is −1/2 times the κₓ-integral of 1/sin²((θ−φ)/2). On the compact complement of G the circle function sin²((θ−φ)/2) is positive, since its only zero modulo 2π is q(θ). Thus its reciprocal is bounded there and integrable after pullback against the probability concentrated there. If the complement is empty no such probability exists and the almost-everywhere assertion follows by contradiction. The reciprocal is at least one there, so the integral is at least one. Multiplication by −1/2 gives the required upper bound.

### Step 3: Remove the exceptional base set

Justification: The recOn witness makes F smooth on W. The generator of positive rotation is smooth, so the imaginary part of the vertical derivative is continuous there. Composition with x↦turn(θ,e(x)) is continuous on U even though the section need only be continuous. A strict violation would persist on a nonempty open subset of U, which has positive area by the positive local density. Equivalently one could integrate against a nonzero nonnegative bump supported there. This contradicts the almost-everywhere bound for the fixed θ. Since θ was arbitrary this proves the bound for all base points and all angles without intersecting uncountably many full-measure sets.

## Lean correspondence

Adapt the circle integral comparison and the fixed-angle continuity argument to the real-angle conditional law and the supplied smooth representative.

- Adapt `GrassmannianEquidistribution.vertical_im_le_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Vertical.lean:76` at `836d63c`.
- Adapt `GrassmannianEquidistribution.im_herglotz_derivative_le` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/GapDerivative.lean:95` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_ea8b13a4ec25 | scope: statement | verdict: pass | campaign/reviews/support-gap-statement-v1.md
- 2026-12-14 | reviewer: ctx_1656ba615c7b | scope: expansion | verdict: pass | campaign/reviews/support-sign-expansion-v1.md
- 2026-12-14 | reviewer: ctx_90ba5c8e77d5 | scope: acceptance | verdict: pass | campaign/reviews/support-sign-acceptance-v1.md
