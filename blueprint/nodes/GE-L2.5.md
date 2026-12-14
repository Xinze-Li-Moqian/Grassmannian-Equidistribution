---
id: GE-L2.5
kind: lemma
status: audited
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
provider_target: GrassmannianYangyang.Provider.jacobiCotangentTransport
provider_module: GrassmannianYangyang.Provider.Paper.JacobiCotangentTransport
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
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

Outline. Apply the covector child to the arbitrary initial covector.
For a local first integral, obtain equality of function germs along a
finite negative-time map based at the endpoint. Differentiate that germ
to identify the same transported negative differential used by the child.

### Step 1: Apply the cotangent transport child

Justification: Fix the metric, initial unit direction, orientation, initial
chart and covering family of smooth angular charts in the statement.
[GE-S2-covector](GE-S2-covector.md) uses the derivative of the same actual
negative-time map, with the same initial covector and chart data. Its
vertical pairing gives the claimed first derivative, C² regularity,
normal Jacobi equation and simultaneous nonvanishing under the stated
characteristic hypothesis.

### Step 2: Keep nearby trajectories inside the first integral's domain

Justification: Fix any real $t$, put $q=\varphi_t(z)$ and let $I$ be the
closed interval with endpoints $0$ and $-t$. The orbit of $q$ stays in the
given open set $U$ on $I$, by the group law and the assumption on the
entire orbit of $z$. The inverse image of $U$ under the jointly continuous
flow is open and contains the compact set $I\times\{q\}$. The tube lemma
gives a neighborhood $N$ of $q$ such that all $(s,w)$ with $s\in I$ and
$w\in N$ still map into $U$. For each such $w$, differentiation in any
smooth angular chart at the current orbit point gives
$\frac{d}{ds}h(\varphi_s w)=(Xh)(\varphi_s w)=0$. The resulting real function
is constant on $I$ by the zero derivative criterion. Thus
$h(\varphi_{-t} w)=h(w)$ for all $w$ in that neighborhood. The interval
argument applies to positive, zero and negative $t$.

### Step 3: Differentiate the germ at the endpoint

Justification: Let $a=d(t)$, $x=c(z)$, $y=a(q)$ and
$G(v)=c(\varphi_{-t}(a^{-1}v))$. By continuity, for $v$ near $y$,
$a^{-1}v\in N$ and $\varphi_{-t}(a^{-1}v)$ lies in the source of $c$.
The germ from Step 2 gives
$(h\circ c^{-1})\circ G=h\circ a^{-1}$ near $y$. The chart expression $G$
is differentiable by the joint smoothness theorem with time fixed at
$-t$, and $G(y)=x$. Differentiating gives
$$
  D(h\circ c^{-1})_x\,DG_y = D(h\circ a^{-1})_y.
$$
Choose the actual initial covector $-D(h\circ c^{-1})_x$. The left side
with the minus sign is its transported value as a covector in the target
chart, so evaluating at the positive angular vector $(0,1)$ yields
$j(t)=-(Vh)(q)$. This is the same $j$ as in Step 1, and the construction
does not require a global first integral or an invariant neighborhood.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- `GrassmannianYangyang.Provider.jacobiCotangentTransport` uses the frozen
  covector child for the scalar equation and nonvanishing. The provider
  proves the local first-integral clause using joint smooth angular
  coordinates, the compact interval tube and the derivative of the
  resulting negative-time germ.
- The frozen `GrassmannianYangyang.jacobiCotangentTransport` links to this
  provider and uses the proved covector transport theorem.
- Import `GrassmannianEquidistribution.Surface.jacobi_of_first_integral` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_5/FirstIntegral.lean:66` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.OrbitCharts.jacobi` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/Charts.lean:93` at `836d63c`.

## Open issues

- [filled] The finite-segment neighborhood and the negative-time germ justify the differential transport used in the local first-integral clause at Overleaf §2 lines 131–135 and paper §3 lines 52–58.


## Review log
- 2026-12-13 | reviewer: ctx_8de5ed8c76db | scope: statement | verdict: pass | campaign/reviews/jacobi-remaining-theorem-statements.md
- 2026-12-13 | reviewer: ctx_30c2d660181e | scope: acceptance | verdict: pass | campaign/reviews/jacobi-transport-acceptance.md
