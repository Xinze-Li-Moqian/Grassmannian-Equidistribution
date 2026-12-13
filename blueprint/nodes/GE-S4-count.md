---
id: GE-S4-count
kind: step
status: statement-specified
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · paper/sections/04-currents.tex:227-238"
package: currents
statement_inputs: [GE-D4-L, GE-D4-intersection]
proof_inputs: [GE-S4-domain, GE-S4-tangent, GE-S4-densityAngle]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S4-count: Mixed intersection bound

## Statement

Count all transverse crossing triples modulo deck maps. Forgetting the point costs at least one crossing per linked pair almost everywhere. Tonelli gives density 2‖v‖_h/π per g-arclength.

For every g,h∈N this gives i(C_g,C_h)≤(2/π)∫_{S_gM}‖v‖_h dL_g(v).|Reference argument (paper/sections/04-currents.tex:219–238).@@@@~~~tex@@Consider an actual lifted $g$-line and an actual lifted $h$-line.@@Linked endpoints force a meeting, although there can now be several.@@For a fixed $g$-line the tangent $h$-lines have transverse Liouville@@measure zero. In the two-dimensional space of $h$-lines these are@@the image of the smooth one-parameter family of tangent initial@@data, using countably many flow boxes. Thus almost every linked pair@@contributes at least one transverse crossing.@@@@Count all transverse crossings modulo deck transformations, retaining@@the crossing point as part of the data. Forgetting that point on@@linked pairs counts each pair at least once. Equivalently, one may@@first fix a fundamental domain on linked pairs and sum over all@@their crossings, then use the crossing point to choose a fundamental@@domain and include also crossings of unlinked pairs. Tonelli's@@theorem and \eqref{eq:crofton-density} for $h$ along a $g$-line@@give a density $2|v|_h/\pi$ per unit of $g$-arclength. Integrating@@against the transverse $g$-Liouville measure therefore gives@@\[@@ i(C_g,C_h)\le\frac{2}{\pi}\int_{S_gM}|v

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-L](GE-D4-L.md), [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. _h\,dL_g(v).
\]
~~~

Use [GE-S4-domain](GE-S4-domain.md), [GE-S4-tangent](GE-S4-tangent.md), [GE-S4-densityAngle](GE-S4-densityAngle.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:227-238.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [doubt] Mixed lines may meet more than once. Formalize measurability and the multiplicity count before changing domains.

## Review log
