---
id: GE-S2-segment
kind: step
status: audited
source: "§2 lem:index-criterion (overleaf/sections/02-preliminaries.tex:90) · overleaf/sections/02-preliminaries.tex:90-97 · paper/sections/02-preliminaries.tex:50-55"
package: jacobi
statement_inputs: [GE-D2-index, GE-D1-jacobi, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base]
proof_inputs: [GE-X-morseIndex]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.conjugateDirection_iff_negativeIndex
lean_module: GrassmannianYangyang.Frozen.Paper.ConjugateDirectionIffNegativeIndex
lean_fingerprint: n1:000000006b48771d
provider_target: GrassmannianYangyang.Provider.conjugateDirection_iff_negativeIndex
provider_module: GrassmannianYangyang.Provider.Paper.ConjugateDirectionIffNegativeIndex
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S2-segment: From segment index to a compact test

## Statement

For every complete unit geodesic γ, two distinct conjugate times exist iff some real b ∈ C_c^∞(ℝ) satisfies Iγ(b,b) < 0.

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md), [GE-D1-jacobi](GE-D1-jacobi.md).

## Proof

Outline. On a finite segment the strict Morse index theorem detects a
conjugate time in its interior through the sign of the two-component
Dirichlet index. In a parallel frame the normal component is the only
possible negative term. Smooth approximation and an interval containing
the support of a given test relate this segment criterion to the full line.

### Step 1: Identify the strict segment criterion with scalar smooth tests

Justification: On $[a,b]$ choose a parallel orthonormal frame with first
vector equal to the velocity. The curve is complete and unit speed and the
parallel unit normal can be defined over the real parameter line. Its
curvature matrix is $\operatorname{diag}(0,K)$, with
$K=K_g\circ\gamma_z$. The field index in [GE-X-morseIndex](GE-X-morseIndex.md)
is the sum of the squared tangential derivative and the scalar normal
Dirichlet index on $(a,b)$. Negativity implies negativity of the normal term,
and a negative scalar field gives a negative full field by taking its
tangential coefficient zero. The scalar quadratic form is continuous in
$H^1_0(a,b)$ because curvature is bounded on the segment and the derivative
and value maps are continuous into $L^2$. By density a strictly negative
normal coefficient has a strictly negative smooth approximation compactly
supported in $(a,b)$. Extending by zero preserves smoothness and the index
value. Conversely a real smooth test supported strictly inside $(a,b)$
defines the required Dirichlet field. This gives the exact pinned
`interior_conjugate_iff_negative_test` specialization.

### Step 2: Two conjugate times give a negative full-line test

Justification: Order the two conjugate times as $a<t$ and restrict the
nonzero Jacobi field to $[a,t]$. Uniqueness for the Jacobi initial-value
problem ensures that the restriction remains nonzero somewhere. Choose
$b>t$. In $[a,b]$ the time $t$ is now strictly interior, as required by the
strict index theorem. Step 1 gives a smooth negative test on the full line.

### Step 3: A negative full-line test gives two conjugate times

Justification: Enclose the entire topological support of the test inside
some open interval $(a,b)$. By Step 1, its strictly negative scalar index
gives a conjugate time $t\in(a,b)$ to $a$. Extend the Jacobi field on $[a,t]$
by the linear Jacobi equation along the complete geodesic. The extension is
nonzero and vanishes at both distinct times, proving full-line conjugacy.

## Lean correspondence

`GrassmannianYangyang.Provider.conjugateDirection_iff_negativeIndex` proves
the frozen equivalence conditional on [GE-X-morseIndex](GE-X-morseIndex.md).

- Step 1 applies `GrassmannianEquidistribution.SmoothMetric.interior_conjugate_iff_negative_test`
  from `Paper/Section02/Lemma_2_3/Segment.lean` with `GrassmannianYangyang.morseIndex B M`.
  The strict and frozen normal indices agree definitionally.
- Steps 2 and 3 use `GrassmannianEquidistribution.hasConjugatePoints_iff_segment`
  from `Geometry/Manifold/Riemannian/Jacobi/Segment.lean` for restriction and extension.
  The provider adapts the complete-line argument of the strict library's
  `SmoothMetric.conjugateDirection_iff_negativeIndex` in `Paper/Section02/Lemma_2_3/Proof.lean`.
  It extends past the conjugate time to $t+1$ and encloses the compact support
  in $(a-1,\max(a,b)+1)$ for lower and upper bounds $a,b$, including empty support.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_757a333626db | scope: statement | verdict: pass | campaign/reviews/jacobi-index-children-statements.md
- 2026-12-13 | reviewer: ctx_92122155f376 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-five-proofs-acceptance.md
