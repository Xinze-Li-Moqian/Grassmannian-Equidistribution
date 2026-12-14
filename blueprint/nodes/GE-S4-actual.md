---
id: GE-S4-actual
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:119-125"
package: currents
statement_inputs: [GE-D4-push, GE-D4-intersection, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-reverse, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-domain, GE-S4-linked, GE-S4-radon, GE-S4-lift]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.actualCrossingIntersection
lean_module: GrassmannianYangyang.Frozen.Paper.ActualCrossingIntersection
lean_fingerprint: n1:0000000046748c5b
---

# GE-S4-actual: Pairing via actual crossing domains

## Statement

Pull back a linked-pair domain to actual lines. Equivariance, freeness and the unique crossing for a fixed metric let one use the crossing point as domain selector. No endpoint injectivity is needed.

For any two currents obtained from invariant measures for the same g, their pairing equals the transverse product mass of actual transverse crossings with point in a base fundamental domain.


For any representing oriented transverse laws τ₁ and τ₂ and their measurable endpoint maps, let D be a Borel transversal of ordered linked endpoint pairs and W a Borel transversal of the disk covering. The set of pairs of actual lifted g-geodesics with linked endpoint pairs and their common point in W is Borel in the product of the two continuous-path spaces. The intersection mass computed on D is the product measure τ₁ × τ₂ of this set, as an extended nonnegative value.
## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:119–128).

~~~tex
No inverse to the endpoint map is needed. For the pairing pull
a fundamental domain on linked endpoint pairs back to pairs of
actual lines. This is again a fundamental domain, by equivariance
and freeness of the action on linked pairs. For a common metric
every such pair crosses exactly once, even when several lines have
the same endpoints. Thus the actual crossing point may equally
well be used to choose the domain. For the orbital measure of a
closed geodesic $\gamma$, each orientation contributes half the
traversal multiplicity on every lift, giving
$\mathcal C_g(\nu_\gamma)=c$, the current of its class.
~~~

Use [GE-S4-domain](GE-S4-domain.md), [GE-S4-linked](GE-S4-linked.md), [GE-S4-radon](GE-S4-radon.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:119-125.

## Lean correspondence

The candidate uses the chosen oriented transverse laws and their measurable endpoint maps. The measurable crossing set restricts both paths to actual lifted geodesics whose endpoint maps give their genuine endpoints, requires the frozen linked predicate, and restricts the common point to a Borel section of the cover. The equality is in the frozen extended nonnegative intersection range.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
