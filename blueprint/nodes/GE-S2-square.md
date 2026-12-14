---
id: GE-S2-square
kind: step
status: audited
source: "§2 lem:positive-jacobi (overleaf/sections/02-preliminaries.tex:100) · overleaf/sections/02-preliminaries.tex:100-107 · paper/sections/02-preliminaries.tex:62-69"
package: jacobi
statement_inputs: [GE-D2-index, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.normalIndex_eq_of_positive_jacobi
lean_module: GrassmannianYangyang.Frozen.Paper.PositiveJacobiIndex
lean_fingerprint: n1:0000000099b361b2
provider_target: GrassmannianYangyang.Provider.normalIndex_eq_of_positive_jacobi
provider_module: GrassmannianYangyang.Provider.Paper.PositiveJacobiIndex
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-square: Positive solution identity

## Statement

For positive C² j solving j″+Kj=0 and compactly supported smooth b, expand b=j(b/j), integrate the total derivative of jj′(b/j)² and obtain I(b,b)=∫j²((b/j)′)².

## Conventions

Here γ_z(t)=π(φ_t^g z), g is smooth and K=K_g ∘ γ. Tests are real and the normal need not descend to the closed orbit.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Divide the compact test by the positive Jacobi solution. The
difference of the two integrands is the derivative of a compactly supported
function, so its integral vanishes.

### Step 1: Expand the normal index integrand

Justification: Write $K=K_g\circ\gamma_z$ and $u=b/j$. Strict positivity
makes $u$ C², and $u$ vanishes on the open complement of the support of $b$.
The product rule for $b=ju$ gives
$$
(b')^2-Kb^2=j^2(u')^2+2jj'uu'+((j')^2-Kj^2)u^2.
$$
The last two terms equal $(jj'u^2)'$ because $j''=-Kj$.

### Step 2: Integrate the total derivative

Justification: The C¹ function $jj'u^2$ and its derivative are supported in
the compact support of $b$. On a closed interval containing that support in
its interior, the fundamental theorem gives zero integral for the derivative
because the two endpoint values vanish. Outside the interval the derivative
and both index integrands vanish. This gives the real-line equality.
The pinned `index_eq_of_positive_jacobi` specializes to this integrand with
the frozen test lowered from smooth to C¹.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- `GrassmannianYangyang.Provider.normalIndex_eq_of_positive_jacobi` applies the scalar identity to half the scalar curvature along the given orbit and lowers the smoothness of the compact test to C¹.
- Import `GrassmannianEquidistribution.Microlocal.index_eq_of_positive_jacobi` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/IndexForm/Scalar.lean:42` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_757a333626db | scope: statement | verdict: pass | campaign/reviews/jacobi-index-children-statements.md
- 2026-12-13 | reviewer: ctx_92122155f376 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-five-proofs-acceptance.md
