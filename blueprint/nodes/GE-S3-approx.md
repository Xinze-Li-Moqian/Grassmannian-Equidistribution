---
id: GE-S3-approx
kind: step
status: accepted
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:306-322"
package: density
statement_inputs: [GE-D1-metric, GE-D2-cover, GE-D1-sphere]
proof_inputs: [GE-X-whitneyApproximation]
owner: unassigned
interface_version: 2
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.analyticApproximation
lean_module: GrassmannianYangyang.Frozen.Paper.AnalyticApproximation
provider_target: GrassmannianYangyang.Provider.analyticApproximation
provider_module: GrassmannianYangyang.Provider.Paper.AnalyticApproximation
layer: paper
lean_fingerprint: n1:00000000010bf4b6
---

# GE-S3-approx: Approximate in the chosen finite orders

## Statement

On a compact analytic model equipped with an analytic Euclidean embedding with injective tangent derivative, every chart Cʳ neighborhood of a smooth metric, for finite r≥2, contains an analytic metric whose prescribed orientation-cover pullback is analytic.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-metric](GE-D1-metric.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. On the fixed embedded analytic model, approximate smooth Euclidean symmetric coefficients in finite-order chart neighborhoods. Transfer this to density of analytic symmetric sections, restrict to the positive metric cone and pull the resulting analytic metric back to the orientation cover.

### Step 1: Apply Whitney to a finite-dimensional coefficient target

Justification: Let $H$ be the Euclidean ambient space and $E$ the finite-dimensional real space of symmetric bilinear forms on $H$. Choose a linear equivalence from $E$ to a Euclidean space of its dimension. Use the analytic embedding supplied in the v2 statement for the source and the identity analytic embedding for this Euclidean target. For the source, recenter analytic charts at their chosen centers and choose small positive radii with closed balls in the chart targets. Compactness and shrinking give finitely many such balls whose smaller concentric balls cover the source. A finite chart family automatically satisfies the source finiteness condition. On the target, use translations of the identity chart centered at integer lattice points and balls of a fixed radius greater than the distance to the nearest lattice center. Every point is covered, all closed balls lie in the full chart targets, and only finitely many translates meet a given compact set because their lattice centers lie in a fixed bounded enlargement of the compact set.

### Step 2: Convert derivative estimates into any selected finite-order coefficient neighborhood

Justification: Apply [GE-X-whitneyApproximation](GE-X-whitneyApproximation.md) at the selected finite order to the Euclidean coordinates of the smooth coefficient map and a positive constant tolerance. The target charts are translations. Their differences at order zero and differences of derivatives through the chosen order equal those in the fixed Euclidean coordinates. At order $d$, the Whitney estimate is for the basis inputs of a $d$-linear form. Expanding each unit vector in the fixed orthonormal basis bounds its operator norm by the maximum basis estimate times a finite dimension-dependent factor, for example $(\dim B)^d$ when $d>0$ and $1$ for $d=0$. Thus the approximation is uniformly small in all required derivatives on the chosen source chart balls. For a compact test set of the finite-order topology, take a finite closed refinement of its cover by these smaller balls. The transition maps between the test chart and each selected analytic ball have bounded derivatives through the order on the corresponding compact pieces. The chain rule bounds the derivatives of the difference in the test chart by finite multiples of the estimates in those balls, including the zero-order term. The inverse linear coefficient equivalence contributes its fixed operator norm. Choose the Whitney tolerance below the minimum of the finitely many desired test tolerances divided by these bounds. The analytic map returned by Whitney then meets the selected finite-order neighborhood. Since smooth neighborhoods of coefficient maps have a basis of finitely many chart derivative tests, finite-order approximation yields smooth density of analytic coefficient maps by the finite-order-lift argument in the original proof.

### Step 3: Transfer coefficient density to analytic positive metrics

Justification: At each point $x$ the linear map $T_x:E\to\operatorname{Sym}^2(T_x^*M)$ is pullback by $d\iota_x$. Its surjectivity follows from injectivity of $d\iota_x$. Use a left inverse of this linear map, or orthogonal projection onto the image followed by the inverse on the image, to extend any form on the tangent space. The analytic embedding gives an analytic bundle map $T$, since its local coefficient formula uses products of entries of the analytic derivative. The induced operator on smooth sections is continuous and surjective by local right inverses and a smooth partition of unity on the compact source. It maps analytic coefficients to analytic sections. The dense set of analytic coefficient maps therefore has dense image among smooth symmetric sections. The smooth topology on metrics is the topology induced by its open embedding into the positive symmetric sections. In local frames, positivity remains open under a uniform zero-order bound on the compact base, since the starting metric has a positive lower bound on the reference unit vectors. Hence any smooth-open neighborhood of a metric corresponds to an open portion of the symmetric section space containing its image and contains an analytic positive metric.

### Step 4: Meet the chart Cʳ neighborhood and obtain analytic pullback

Justification: The identity from chart $C^\infty$ metrics to chart $C^r$ metrics is continuous by antitonicity of the chart topology in the order. The given neighborhood at the starting metric is therefore also a smooth neighborhood. Density from Step 3 gives an analytic metric in it. Its analytic pullback along the fixed orientation covering projection is analytic in the lifted analytic atlas, because that projection is an analytic local diffeomorphism and its tangent map gives the pullback tensor. This is exactly the metric component of the frozen orientation cover.

## Lean correspondence

Port the assembly of formalization/GrassmannianEquidistribution/Paper/External/Whitney.lean:54–59 and its symmetric-section step in formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/AnalyticDensity.lean:39–61. The provider must derive finite-order coefficient neighborhood approximation from the registered derivative estimates on recentered charts. The original proof takes that neighborhood approximation as an input.

## Open issues

- [filled] The approved v2 statement supplies the embedding of the fixed atlas, and the finite coefficient order is chosen before applying Whitney. Positivity is enforced in the open metric cone and analyticity on the cover follows by pullback.

## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
- 2026-12-13 | reviewer: ctx_87d623925ef0 | scope: statement | verdict: pass | campaign/reviews/density-approx-statement-v2.md
- 2026-12-13 | reviewer: ctx_fbd791b21a55 | scope: expansion | verdict: pass | campaign/reviews/density-expansion-density-and-approx.md
- 2026-12-13 | reviewer: ctx_b76606fdbb5e | scope: acceptance | verdict: pass | campaign/reviews/density-acceptance-v3.md
