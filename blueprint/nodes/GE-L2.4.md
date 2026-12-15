---
id: GE-L2.4
kind: lemma
status: audited
source: "§2 lem:positive-jacobi (overleaf/sections/02-preliminaries.tex:100) · overleaf/sections/02-preliminaries.tex:100-109 · paper/sections/02-preliminaries.tex:62-71"
package: jacobi
statement_inputs: [GE-D2-index, GE-D1-jacobi, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base]
proof_inputs: [GE-S2-square, GE-S2-segment]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.positiveJacobiSolutions
lean_module: GrassmannianYangyang.Frozen.Paper.PositiveJacobiSolutions
provider_target: GrassmannianYangyang.Provider.positiveJacobiSolutions
provider_module: GrassmannianYangyang.Provider.Paper.PositiveJacobiSolutions
layer: paper
lean_fingerprint: n1:00000000b433ea2f
audited_by: 20261215T0519Z-ddfa5701
---

# GE-L2.4: Lemma 2.4 · Positive Jacobi solutions

## Statement

If $j$ is a positive solution of the normal Jacobi equation along
$\gamma$ on all of $\mathbb R$, then
$$
 I_\gamma(b,b)=\int_{\mathbb R}j^2
 \left(\frac{d}{dt}\frac{b}{j}\right)^2dt
 \qquad (b\in C_c^\infty(\mathbb R)).
$$
In particular, a geodesic with conjugate points admits no such solution.

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md), [GE-D1-jacobi](GE-D1-jacobi.md).

## Proof

Outline. Use the positive-solution square identity for every test.
Nonnegativity of the resulting index excludes any conjugate pair by the
complete-line criterion.

### Step 1: Apply the weighted square identity for the same geodesic

Justification: Fix the given metric, unit direction and positive C² normal
Jacobi solution $j$ on the entire real line, with curvature along that
geodesic. For every smooth real compactly supported test $b$,
[GE-S2-square](GE-S2-square.md) gives the displayed identity with that same
$j$ and a pointwise nonzero denominator.

### Step 2: A conjugate pair would give a negative test

Justification: If the complete geodesic had conjugate times,
[GE-S2-segment](GE-S2-segment.md) would supply a smooth real compactly
supported $b$ of strictly negative index. Use Step 1 at that witness.
At each time the integrand is a product of two real squares, so its
integral is nonnegative. This contradicts the strict negativity of the
index and excludes a conjugate pair.

## Lean correspondence

Relative to registered literature inputs.

- `GrassmannianYangyang.Provider.positiveJacobiSolutions` applies the frozen
  positive-square identity to arbitrary compact smooth tests. The frozen
  segment criterion supplies the negative witness in the contradiction.
- Import `GrassmannianEquidistribution.Microlocal.index_eq_of_positive_jacobi` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.no_positive_jacobi` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_4/Proof.lean:28` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_8de5ed8c76db | scope: statement | verdict: pass | campaign/reviews/jacobi-remaining-theorem-statements.md
- 2026-12-13 | reviewer: ctx_e2f8c2e83136 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-index-acceptance.md
