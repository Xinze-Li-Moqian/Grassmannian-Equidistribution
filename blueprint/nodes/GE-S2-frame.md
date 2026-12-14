---
id: GE-S2-frame
kind: step
status: audited
source: "§2 lem:jacobi-transport (overleaf/sections/02-preliminaries.tex:120) · overleaf/sections/02-preliminaries.tex:112-118 · paper/sections/02-preliminaries.tex:74-77"
package: jacobi
statement_inputs: [GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientedFrameBrackets
lean_module: GrassmannianYangyang.Frozen.Paper.OrientedFrameBrackets
lean_fingerprint: n1:0000000011ed97d5
provider_target: GrassmannianYangyang.Provider.orientedFrameBrackets
provider_module: GrassmannianYangyang.Provider.Paper.OrientedFrameBrackets
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-S2-frame: Oriented frame brackets

## Statement

On the oriented unit tangent bundle, X,H,V form a global frame, H=[V,X], [X,H]=(K_g ∘ π)V and [H,V]=X.

## Conventions

Assume M oriented. On S_gM write X for the geodesic generator, V=∂θ for positive rotation in an oriented orthonormal frame, H=[V,X] and [A,B]f=A(Bf)−B(Af). Time ranges over ℝ.

For surface statements take M closed, connected and smooth of real dimension two. Use the full parameter line, a parallel normal and Gaussian curvature equal to half scalar curvature.

See [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Work in the smooth angular atlas of the chosen orientation. The
pointwise frame equations supply the brackets and spanning. The flow and
positive rotation give the transition law for their infinitesimal generators,
and transport of the Lie bracket gives the transition law for the normal field.

### Step 1: Smooth angular charts cover the unit tangent bundle

Justification: Fix the metric $g$ and the orientation $o$ in the statement.
Install $g$'s Riemannian bundle structure and take the order parameter of
`AngularFrame` to be $\infty$. For each $z\in S_gM$, the pinned
`AngularFrame.exists_centered_of_order` supplies a chart whose source contains
$z$. Its chart maps a unit direction to the coordinates of its basepoint and
its angle in a positively oriented smooth orthonormal frame. All coordinate
models here are $B\times\mathbb R$, with the identity linear equivalence.

### Step 2: The chart fields span and satisfy the three bracket equations

Justification: Fix a smooth angular chart $c$ containing $z$ and write
$w=c(z)$. The chart target membership of $w$ is `AngularFrame.read_mem`.
The chart decoding identity `AngularFrame.decode_read` identifies the basepoint
in `AngularFrame.frame_equations_of_le` with $\pi z$. Apply that theorem at
order $\infty$ and use the resulting `SurfaceFrameAt` projections for spanning
and for $[V,X]=H$, $[X,H]=K_g(\pi z)V$, and $[H,V]=X$. In the pinned calculation,
zero torsion cancels the horizontal part of $[X,H]$ and the connection
curvature gives the vertical coefficient. The same data give differentiability
of $X$ at every chart point: each of its two horizontal lifts is differentiable
by the differentiability fields of `SurfaceFrameAt` and `hasFDerivAt_liftField`,
and `differentiableAt_rotateFrame` differentiates their sine and cosine
combination. The actual flow generator equation is `hasDerivAt_orbit_of_le`
at $t=0$, after using $\varphi^g_0z=z$. The model has dimension three because
$\dim_\mathbb R B=2$. The range of the family indexed by `Fin 3` is the three
vectors whose span is the whole model, so equal cardinality and dimension
give linear independence by `linearIndependent_of_top_le_span_of_card_eq_finrank`.

### Step 3: Chart changes carry the geodesic and vertical generators

Justification: Fix charts $c,d$ and $w$ in the source of the transition
$\tau=d\circ c^{-1}$. Put $z=c^{-1}(w)$, so $w=c(z)$ and $\tau(w)=d(z)$.
For either the geodesic curve $s\mapsto\varphi_s^g z$ or the positive rotation
curve $s\mapsto\operatorname{rotate}_o(s,z)$, both chart readings are defined
near $s=0$. This follows from continuity and the openness of the chart
sources, or directly from `eventually_rotate` in the rotation case.
The $d$ reading there equals the transition applied to the $c$ reading by
the inverse law for $c$. Differentiate that local equality at zero, using
the $C^\infty$ transition from `AngularFrame.change_regular`. For the first
curve, the derivatives in the two charts are the $X$ fields by Step 2. For
the rotation curve, `AngularFrame.hasDerivAt_rotate` identifies both
derivatives with $(0,1)$. The chain rule and uniqueness of the derivative
give $D\tau(w)X_c(w)=X_d(\tau(w))$ and $D\tau(w)V_c(w)=V_d(\tau(w))$.

### Step 4: The bracket transports the normal field on chart overlaps

Justification: The two identities in Step 3 hold at every point of the open
transition source, so they hold in a neighborhood of $w$. By Step 2 the two
geodesic fields are differentiable at the corresponding points, and the
vertical fields are constant in the respective coordinates. Apply
`fderiv_lieBracket_of_eventually_related` to the $C^2$ transition and these
two neighborhood identities. It sends $[V_c,X_c](w)$ to
$[V_d,X_d](\tau(w))$. The bracket identity from Step 2 converts this into
$D\tau(w)H_c(w)=H_d(\tau(w))$. The three fields therefore agree on chart
overlaps and give the asserted global frame.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- `GrassmannianYangyang.Provider.orientedFrameBrackets` proves chart coverage, the pointwise frame equations and the three smooth transition laws. The smooth proof uses the strict local chart formulas and bracket naturality.
- Import `GrassmannianEquidistribution.Surface.AngularFrame.frame_equations_of_le` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Surface/ChartFields.lean:62` at `836d63c`.
- Import `GrassmannianEquidistribution.Microlocal.AngularData.HasSurfaceFrame.brackets` from `formalization/GrassmannianEquidistribution/Paper/ConjugatePoints/SurfaceAtlas.lean:53` at `836d63c`.

## Open issues

- [filled] The paper at §2 lines 74–77 states the global identities from
  local frame formulas. Steps 1, 3 and 4 supply the chart coverage and the
  differentiable transition identities for the smooth metric.

## Review log
- 2026-12-13 | reviewer: ctx_d29a13c8a1ef | scope: statement | verdict: pass | campaign/reviews/GE-S2-frame-statement.md
- 2026-12-13 | reviewer: ctx_92122155f376 | scope: acceptance | verdict: pass | campaign/reviews/jacobi-five-proofs-acceptance.md
