---
id: GE-S4-diverge
kind: step
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:91-99 · audit/CLOSING_LEMMA.md:198-199"
package: currents
statement_inputs: [GE-D1-region, GE-D4-current, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S4-track, GE-S4-min, GE-S4-diskGeometry, GE-S4-coverComparison]
owner: unassigned
interface_version: 1
difficulty: research
variant: project
ml: []
lean_target: GrassmannianYangyang.intersectingLinesDisjointEndpoints
lean_module: GrassmannianYangyang.Frozen.Paper.IntersectingLinesDisjointEndpoints
lean_fingerprint: n1:0000000007e8895b
layer: paper
provider_target: GrassmannianYangyang.Provider.intersectingLinesDisjointEndpoints
provider_module: GrassmannianYangyang.Provider.Paper.IntersectingLinesDisjointEndpoints
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S4-diverge: Intersecting lifts have disjoint endpoints

## Statement

A shared endpoint forces bounded equal-time distance for two rays from the intersection, contradicting divergence of distinct rays on the simply connected cover.

For every g∈N the two endpoint sets of distinct intersecting lifted lines are disjoint.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-region](GE-D1-region.md), [GE-D4-current](GE-D4-current.md).

## Proof

Outline. A common ideal end would give bounded equal-time distance between two distinct rays from the crossing. Derive divergence of those rays by the scalar Jacobi equation and the length formula in polar coordinates (paper/sections/04-currents.tex:91–99 and audit/CLOSING_LEMMA.md III.G lines 198–199).

### Step 1: Convert a common ideal end to bounded equal-time distance

Justification: Translate the parameters so the lines start at their common point and apply [GE-S4-track](GE-S4-track.md) to the constant sequence of their common metric. Use the sign in that theorem selecting the proposed common ideal end for each line. Both auxiliary rays start at the crossing and have the same end. In the disk, moving the starting point to zero gives the ray $t\mapsto \tanh(t/2)u$, with $u$ its transformed endpoint. This follows from the radial distance formula and equality in the reverse triangle inequality for the ray's points. Both auxiliary rays therefore coincide. The two tracking bounds give a bound $2D$ in auxiliary distance between any point on the first lifted ray and some point on the second. The two lifted metrics are Lipschitz comparable by compactness of the base auxiliary unit sphere, positivity and continuity of the source norm there, and integration of the norm bound over paths. Thus the distance in the lifted source metric is at most a fixed constant $C$ for these matches. Since each ray minimizes by [GE-S4-min](GE-S4-min.md), a pair of matched times $t,s$ satisfies $|t-s|\le C$ by the reverse triangle inequality from their common origin. The source distance at equal time $t$ is at most $2C$. The initial unit directions of the two chosen rays are different, because equality would give the same full geodesic by uniqueness of the lifted initial value problem, contrary to the inequality of their ranges.

### Step 2: Prove integrability of the inverse square Jacobi coefficient

Justification: Use global exponential coordinates at the crossing point, available by GE-S4-min and local invertibility from absence of conjugate points. Choose an orthonormal basis of its tangent plane and use its angular coordinate. The polar Gauss lemma gives the line element $dr^2+j(r,\theta)^2d\theta^2$. Along each radial geodesic the normal Jacobi coefficient solves $j''+Kj=0$ with $j(0)=0$ and $j'(0)=1$. There are no second zeros, so $j>0$ for $r>0$. Along the same complete geodesic take the solution $b$ with $b(-1)=0$ and $b'(-1)=1$, which is positive for $r>-1$. The Wronskian $j'b-jb'$ is constant and equals $b(0)>0$. Hence $(b/j)'=-b(0)j^{-2}$ on $r>0$. Integrating from $1$ to $R$ and using $b(R)/j(R)>0$ gives a uniform upper bound $b(1)/(b(0)j(1))$ on the integral. This proves $\int_1^\infty j^{-2}<\infty$ at every fixed angle.

### Step 3: Prove that the Jacobi coefficient diverges on every ray

Justification: The absolute curvature along the cover is bounded by a constant $K_0$ from the compact base. On a window of length $1/2$ on either side of $r\ge1$ the coefficient is positive. Its logarithmic derivative $u=j'/j$ satisfies $u'=-u^2-K$. If $u<-A$ at the center, for $A>\max(4,\sqrt{2K_0})$, then $u'\le-u^2/2$ while $u<-A$. The inequality retains that range forward. With $v=-u$, the inequality $(1/v)'\le-1/2$ forces loss of positivity of $1/v$ before half a time unit, contradicting positivity and smoothness of $j$ on the window. Applying the same argument to the reversed window bounds positive $u$. Thus $|j'|\le Aj$ for all $r\ge1$. If $j$ stayed bounded along a sequence tending to infinity, select disjoint unit intervals starting at those radii. On each interval the logarithmic derivative bound gives a common upper bound for $j$, and each contributes a fixed positive amount to $\int j^{-2}$. This contradicts Step 2. Consequently $j(r,\theta)\to\infty$ as $r\to\infty$ for each fixed angle.

### Step 4: Rule out bounded-length connectors between distinct rays

Justification: Suppose that points at a sequence of common radii $T\to\infty$ on two distinct angular rays can be joined by piecewise smooth paths of length at most a fixed $B$. Their radial distance to the origin stays in $[T-B,T+B]$ by the triangle inequality. Set $m_R(\theta)=\inf_{r\ge R}j(r,\theta)$. This is measurable, since the infimum can be taken over a countable dense set in $[R,\infty)$ by continuity. By Step 3 it tends pointwise to infinity as $R\to\infty$.

Lift a connector's angular coordinate continuously to the real line. On the compact radial interval of that path the minimum of $j$ over the radial coordinate is a continuous function of angle and is bounded below by $m_{T-B}$. The polar line element bounds the path length below by the integral of this continuous weight against absolute angular speed. Integrating a primitive of the continuous periodic weight along the lifted angle shows this is at least the lesser of the weights of the two complementary circle arcs between the distinct directions. Winding can only add a nonnegative contribution. In particular the length is at least the lesser of the integrals of $m_{T-B}$ over those two fixed arcs. Both arcs have positive angular length. Fatou and pointwise divergence make both integrals tend to infinity, contradicting the chosen length bound. This proves equal-time divergence and contradicts Step 1. Therefore the two endpoint sets are disjoint.

## Lean correspondence

Candidate `GrassmannianYangyang.intersectingLinesDisjointEndpoints` fixes one auxiliary disk chart by the lifted Poincaré distance identity. Each path projects to the complete unit-speed flow for its own initial vector under the same metric. Distinctness is inequality of the two path ranges, so translations of parameter and orientation reversal represent the same actual line. Endpoints are the two ordered circle limits, and the conclusion compares the resulting unordered endpoint sets. Proved directly in `GrassmannianYangyang.Provider.Paper.IntersectingLinesDisjointEndpoints` (with 1D scalar Jacobi/Riccati and polar-angle helpers in `GrassmannianYangyang.Provider.Paper.IntersectingLinesDisjointEndpoints.Analysis`).

## Open issues

- [filled] The Wronskian and logarithmic derivative estimates supply the radial growth used in the direct polar-coordinate proof. The angular estimate treats either arc, including connectors with winding.
- [note] The lifted metric comparison is shared with GE-S4-track. The polar-coordinate construction and scalar Jacobi estimates are internal obligations.

## Review log
- 2026-12-13 | reviewer: ctx_db0dc52b99e9 | scope: statement | verdict: pass | campaign/reviews/currents-lifted-endpoints-statement-v1.md
- 2026-12-13 | reviewer: ctx_d1e76c50f872 | scope: expansion | verdict: pass | campaign/reviews/currents-lifted-endpoints-expansion-v1.md
- 2026-12-14 | reviewer: ctx_a0dcb7270d8f | scope: acceptance | verdict: pass | campaign/reviews/currents-diverge-acceptance-v1.md
