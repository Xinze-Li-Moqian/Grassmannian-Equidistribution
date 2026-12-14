---
id: GE-L4.2
kind: lemma
status: statement-frozen
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · overleaf/sections/04-currents.tex:55-64 · paper/sections/04-currents.tex:207-216 · paper/sections/04-currents.tex:218-241"
package: currents
statement_inputs: [GE-D4-length, GE-D4-mass, GE-D1-region, GE-D5-conformal, GE-D1-area, GE-D1-metric, GE-D1-sphere, GE-D4-L, GE-D4-current, GE-D4-intersection]
proof_inputs: [GE-S4-count]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.currentLengthBound
lean_module: GrassmannianYangyang.Frozen.Paper.CurrentLengthBound
lean_fingerprint: n1:00000000ebd18a6b
---

# GE-L4.2: Lemma 4.2 · Length comparison

## Statement

If $g$ and $h$ have no conjugate points, then
$$
 \ell_h(C_g)\le\int_{S_gM}|v|_h\,d\mathcal{L}_{g}(x,v).
$$
In particular, whenever $g$ and $e^{2f}g$ have no conjugate points,
$$
 \ell_{e^{2f}g}(C_g)\le\int_M e^f\,dA_g .
$$

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-length](GE-D4-length.md), [GE-D4-mass](GE-D4-mass.md), [GE-D1-region](GE-D1-region.md), [GE-D5-conformal](GE-D5-conformal.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:219–240).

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
Now use \eqref{eq:length-current} and, for $h=e^{2f}g$, the equality
$|v|_h=e^f$ on $S_gM$.
~~~

Use [GE-S4-count](GE-S4-count.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:218-241.

## Lean correspondence

The candidate applies the frozen real-valued length in the target metric to the source Liouville current, using one auxiliary disk and its induced action throughout. It integrates the norm in the target metric of a source unit vector against the unnormalized source measure. For a conformal change it uses the exponential of the log length scale against the source Riemannian area.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_214295c735f2 | scope: statement | verdict: pass | campaign/reviews/currents-continuity-length-orbit-statement-v1.md
