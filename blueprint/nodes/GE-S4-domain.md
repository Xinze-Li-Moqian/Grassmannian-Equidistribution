---
id: GE-S4-domain
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:13-22"
package: currents
statement_inputs: [GE-D4-intersection, GE-D1-metric, GE-D4-current]
proof_inputs: [GE-S4-hyp]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.intersectionFundamentalDomain
lean_module: GrassmannianYangyang.Frozen.Paper.IntersectionFundamentalDomain
lean_fingerprint: n1:00000000936a4c3f
---

# GE-S4-domain: Fundamental domains on linked pairs

## Statement

Choose a domain via the unique hyperbolic crossing. Deck invariance makes the product mass independent of the domain and counts two orders at a transverse self-crossing.

For all α,β the defining product mass is finite and independent of the Borel transversal. Use a relatively compact base domain for the finiteness assertion.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:9–22).

~~~tex
Fix an auxiliary hyperbolic metric, so the ideal boundary of the
universal cover $\widetilde M$ is a circle. A geodesic current is
a $\pi_1(M)$-invariant Radon measure on the space of unordered
pairs of distinct points of this circle. Convergence is tested on
continuous compactly supported functions. Call two pairs
\emph{linked} if their four endpoints alternate. The intersection
$i(\alpha,\beta)$ is the mass for $\alpha\otimes\beta$ of
\emph{ordered} pairs of linked unoriented lines modulo the diagonal
deck action. Equivalently, restrict the product to a Borel fundamental
domain on linked pairs. In the hyperbolic plane each such pair has
a unique crossing, so one may use a fundamental domain for the
crossing point. This is Bonahon's convention
\cite[proof of Proposition~4.5]{Bonahon}. In particular a transverse
self-crossing contributes twice to $i(c,c)$.
~~~

Use [GE-S4-hyp](GE-S4-hyp.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:13-22.

## Lean correspondence

The candidate asserts a Borel transversal exists for the frozen ordered linked-pair action in one auxiliary disk. For every current pair and any two transversals it gives finiteness in the extended nonnegative range and equality of the two product masses.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
