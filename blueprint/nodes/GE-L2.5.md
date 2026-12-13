---
id: GE-L2.5
kind: lemma
status: statement-frozen
source: "§2 lem:jacobi-transport (overleaf/sections/02-preliminaries.tex:120) · overleaf/sections/02-preliminaries.tex:120-136 · paper/sections/02-preliminaries.tex:74-87 · paper/sections/03-conjugate-points.tex:52-58"
package: jacobi
statement_inputs: [GE-D1-flow, GE-D2-index, GE-D1-angle, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-covector]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.jacobiCotangentTransport
lean_module: GrassmannianYangyang.Frozen.Paper.JacobiCotangentTransport
lean_fingerprint: n1:0000000019fd6da7
---

# GE-L2.5: Lemma 2.5 · Cotangent transport

## Statement

Let $(x_t,v_t)=\varphi^{g}_{t}(x,v)$. For
$\xi\in T^*_{(x,v)}(S_gM)$ set
$$
 \xi_t=\bigl((D_{(x,v)}\varphi^{g}_{t})^{-1}\bigr)^*\xi,
 \qquad j(t)=\xi_t(V_{(x_t,v_t)}).
$$
Then $j'(t)=-\xi_t(H_{(x_t,v_t)})$ and $j$ solves the normal
Jacobi equation along $\gamma_{x,v}$. If $\xi\ne0$ and
$\xi(X_{(x,v)})=0$, then $j$ and $j'$ never vanish simultaneously.

If $h$ is smooth and $Xh=0$ on an open neighborhood of the orbit,
the choice $\xi=-dh_{(x,v)}$ gives the solution
$$
 j(t)=-(Vh)(\varphi^{g}_{t}(x,v)).
$$

## Conventions

Assume M oriented. On S_gM write X for the geodesic generator, V=∂θ for positive rotation in an oriented orthonormal frame, H=[V,X] and [A,B]f=A(Bf)−B(Af). Time ranges over ℝ.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-flow](GE-D1-flow.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Apply the covector derivative formula and frame identities. For each fixed t, compactness of the intervening orbit segment gives a neighborhood of z flowing inside the domain up to t. There h ∘ φ_t=h by Xh=0. Differentiate at z and compose with the inverse derivative to obtain ξ_t=−dh at z_t.

Use [GE-S2-covector](GE-S2-covector.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:52-58.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Surface.jacobi_of_first_integral` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_5/FirstIntegral.lean:66` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.OrbitCharts.jacobi` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean:93` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_8de5ed8c76db | scope: statement | verdict: pass | campaign/reviews/jacobi-remaining-theorem-statements.md
