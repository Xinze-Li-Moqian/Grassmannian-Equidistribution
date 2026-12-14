---
id: GE-S2-covector
kind: step
status: audited
source: "§2 lem:jacobi-transport (overleaf/sections/02-preliminaries.tex:120) · overleaf/sections/02-preliminaries.tex:120-129 · paper/sections/02-preliminaries.tex:78-87"
package: jacobi
statement_inputs: [GE-D1-flow, GE-D2-index, GE-D1-angle, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-frame]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.covectorTransport
lean_module: GrassmannianYangyang.Frozen.Paper.CovectorTransport
lean_fingerprint: n1:000000000676142e
provider_target: GrassmannianYangyang.Provider.covectorTransport
provider_module: GrassmannianYangyang.Provider.Paper.CovectorTransport
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-covector: Transported covectors

## Statement

For every z ∈ S_gM, ξ ∈ T*_z(S_gM), smooth field W and real t, put z_t=φ_t z and ξ_t=ξ ∘ (D_z φ_t)⁻¹. Then d/dt ξ_t(W(z_t))=ξ_t([X,W](z_t)). Thus j(t)=ξ_t(V(z_t)) satisfies j′=−ξ_t(H(z_t)), j″=−K_g(πz_t)j, and (j,j′) never vanishes if ξ ≠ 0 and ξ(X(z))=0.

## Conventions

Assume M oriented. On S_gM write X for the geodesic generator, V=∂θ for positive rotation in an oriented orthonormal frame, H=[V,X] and [A,B]f=A(Bf)−B(Af). Time ranges over ℝ.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-flow](GE-D1-flow.md), [GE-D2-index](GE-D2-index.md).

## Proof

Outline. Use one smooth target chart near the time of differentiation.
Differentiate the inverse variational map there, then differentiate its
pairing with a local field. The transition laws of the oriented frame
identify those local pairings with the global scalars along the orbit.

### Step 1: Differentiate the inverse variational map in a fixed chart

Justification: Fix a time $t$, let $c$ be the initial angular chart and
hold the target angular chart $a=d(t)$ fixed near $t$. Write
$F(s,x)=a(\varphi_s(c^{-1}x))$ and $G(s,y)=c(\varphi_{-s}(a^{-1}y))$ on their
local domains. Joint continuity supplies neighborhoods of the initial and
target coordinate points where the displayed chart maps are defined, and
joint smoothness follows from the smooth angular-chart flow theorem.
Let $x_0=c(z)$, $y_s=F(s,x_0)$, $B_s=D_xF(s,x_0)$ and
$A_s=D_yG(s,y_s)$. The flow inverse law gives both inverse germs while
the charts are valid, so $A_sB_s$ and $B_sA_s$ are the identity.
The geodesic generator equation gives $\partial_sF(s,x)=X_a(F(s,x))$.
Differentiate in $x$ and commute the derivatives using the joint C²
regularity. Thus $B'_t=DX_a(y_t)B_t$. Differentiating $A_sB_s=1$ and
multiplying on the right by $A_t$ gives $A'_t=-A_tDX_a(y_t)$.

### Step 2: Compute the derivative for a local field

Justification: With $a$ still fixed, the scalar is $\xi(A_sW(y_s))$.
Differentiate using the product rule for evaluation of a continuous
linear map and the chain rule, with $y'_t=X_a(y_t)$. The derivative is
$$
 \xi\bigl(A_t\{DW(y_t)X_a(y_t)-DX_a(y_t)W(y_t)\}\bigr),
$$
which is the frozen pairing with $[X,W]$. The calculation only uses
smoothness of the local representative of $W$ in a neighborhood of $y_t$.

### Step 3: Identify the vertical and horizontal pairings on overlaps

Justification: For every $s$ close to $t$, the orbit point belongs to both
$a$ and the selected chart $d(s)$. The negative-time maps in these two
target coordinates differ by precomposition with the transition from
$d(s)$ to $a$. The transition laws of [GE-S2-frame](GE-S2-frame.md) identify
the representatives of each of $V,H$ under that derivative. The chain
rule therefore gives equality of their transported pairings in the two
charts at that $s$. This supplies the local equality needed to differentiate
the global vertical and horizontal pairings, without differentiating any
choice of $d(s)$. Apply Step 2 to $V$ and $H$, using $[X,V]=-H$ and
$[X,H]=K_g(\pi z_t)V$. With $j$ the vertical pairing, this gives
$j'=-\xi_t(H)$ and $j''=-K_g(\pi z_t)j$. The right side is continuous, since
$j$ is differentiable everywhere and curvature along the geodesic is
continuous. Thus $j$ is C².

### Step 4: Preserve characteristic nonvanishing

Justification: Differentiate the group law along the geodesic through the
endpoint. The inverse derivative $A_t$ sends the geodesic generator at
$z_t$ to its initial representative at $z$. Thus the transported covector
annihilates $X$ whenever the initial one does. The inverse derivative is
surjective by Step 1, so a nonzero initial covector remains nonzero. If
$j(t)=j'(t)=0$, Step 3 says it also annihilates $V,H$. This would make it
zero on the entire frame from GE-S2-frame, a contradiction.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- `GrassmannianYangyang.Provider.covectorTransport` proves the fixed-chart
  differentiation formula using the forward and inverse variational
  equations. It uses the frozen frame result to identify pairings on
  overlaps and to prove the scalar equation and characteristic nonvanishing.
  The frozen `GrassmannianYangyang.covectorTransport` links to this provider.
- Import `GrassmannianEquidistribution.Microlocal.OrbitCharts.jacobi` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean:93` at `836d63c`.

## Open issues

- [filled] The paper at §2 lines 78–87 differentiates the pairing in one sentence. Steps 1–3 justify the smooth inverse variational equation and the overlap identifications for a time-dependent choice of chart.


## Review log
- 2026-12-13 | reviewer: ctx_8de5ed8c76db | scope: statement | verdict: pass | campaign/reviews/jacobi-remaining-theorem-statements.md
- 2026-12-13 | reviewer: ctx_30c2d660181e | scope: acceptance | verdict: pass | campaign/reviews/jacobi-transport-acceptance.md
