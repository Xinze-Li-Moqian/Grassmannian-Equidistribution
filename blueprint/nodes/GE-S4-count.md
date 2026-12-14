---
id: GE-S4-count
kind: step
status: statement-frozen
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · paper/sections/04-currents.tex:227-238"
package: currents
statement_inputs: [GE-D4-L, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-sphere, GE-D4-current, GE-D4-mass]
proof_inputs: [GE-S4-domain, GE-S4-tangent, GE-S4-densityAngle]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.mixedIntersectionBound
lean_module: GrassmannianYangyang.Frozen.Paper.MixedIntersectionBound
lean_fingerprint: n1:0000000042d6ab68
---

# GE-S4-count: Mixed intersection bound

## Statement

Count all transverse crossing triples modulo deck maps. Forgetting the point costs at least one crossing per linked pair almost everywhere. Tonelli gives density 2‖v‖_h/π per g-arclength.

For every g,h∈N this gives i(C_g,C_h)≤(2/π)∫_{S_gM}‖v‖_h dL_g(v).

## Conventions

Use counting measure on the transverse intersection points of each ordered pair of actual lifted lines. Permit countably many and infinite total multiplicity.

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-L](GE-D4-L.md), [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. In countably many pairs of parametrized flow boxes, the equation γ(t)=η(u) has invertible derivative in (t,u) at a transverse solution. The incidence space thus admits a countable cover by open sets projecting homeomorphically onto open subsets of the line-pair space. Subtract earlier sets to obtain disjoint Borel sheets with Borel images. Summing their indicators gives a measurable count and defines the invariant triple measure by integration. On linked triples partition by the unique deck element taking the endpoint-domain representative to the crossing-point domain. Countable additivity and invariance give equal masses, also for infinite counts. GE-S4-tangent gives the lower bound on linked pairs. Include unlinked triples and apply the transverse density on each sheet by Tonelli.

Reference argument (paper/sections/04-currents.tex:219–238).

~~~tex
Consider an actual lifted $g$-line and an actual lifted $h$-line.
Linked endpoints force a meeting, although there can now be several.
For a fixed $g$-line the tangent $h$-lines have transverse Liouville
measure zero. In the two-dimensional space of $h$-lines these are
the image of the smooth one-parameter family of tangent initial
data, using countably many flow boxes. Thus almost every linked pair
contributes at least one transverse crossing.

Count all transverse crossings modulo deck transformations, retaining
the crossing point as part of the data. Forgetting that point on
linked pairs counts each pair at least once. Equivalently, one may
first fix a fundamental domain on linked pairs and sum over all
their crossings, then use the crossing point to choose a fundamental
domain and include also crossings of unlinked pairs. Tonelli's
theorem and \eqref{eq:crofton-density} for $h$ along a $g$-line
give a density $2|v|_h/\pi$ per unit of $g$-arclength. Integrating
against the transverse $g$-Liouville measure therefore gives
\[
 i(C_g,C_h)\le\frac{2}{\pi}\int_{S_gM}|v|_h\,dL_g(v).
\]
~~~

Use [GE-S4-domain](GE-S4-domain.md), [GE-S4-tangent](GE-S4-tangent.md), [GE-S4-densityAngle](GE-S4-densityAngle.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:227-238.

## Lean correspondence

The candidate compares the ordered intersection mass in the extended nonnegative range with the real speed integral embedded there. It uses the target norm of a source unit vector, the unnormalized source Liouville measure, and the factor $2/\pi$. Both endpoints and the diagonal action use the same auxiliary disk.

## Open issues

None at statement level. The proof obligations above remain.

## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
