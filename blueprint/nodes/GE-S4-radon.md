---
id: GE-S4-radon
kind: step
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:110-117 · paper/sections/04-currents.tex:174-189"
package: currents
statement_inputs: [GE-D4-push, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-reverse, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-lift, GE-S4-end, GE-S4-track, GE-D2-radial]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.endpointCurrentRadon
lean_module: GrassmannianYangyang.Frozen.Paper.EndpointCurrentRadon
provider_target: GrassmannianYangyang.Provider.endpointCurrentRadon
provider_module: GrassmannianYangyang.Provider.Paper.EndpointCurrentRadon
layer: paper
lean_fingerprint: n1:00000000e0cbffd1
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S4-radon: Radon property of the endpoint push

## Statement

All lines over a compact set of endpoint pairs meet a common ball and spend uniformly positive time in a larger ball, giving local finiteness of the equivariant endpoint push.

Consequently for every admissible finite input the endpoint pushforward is a Γ-invariant Radon measure, even when endpoints fail to distinguish lines.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md).

## Proof

Outline. Construct the endpoint representative from lifted transverse measure. Use the common tracking constant to bound the transverse mass above compact sets of endpoint pairs, then prove invariance and regularity. This expands paper/sections/04-currents.tex:104–117 and 174–189.

### Step 1: Bound the distance of ideal chords from the disk center

Justification: A compact set $K$ of unordered distinct endpoint pairs has a positive minimum separation. In the coefficient representation $(s,p)$ the separation is the continuous function $sqrt{|s^2-4p|}$, strictly positive on $K$. Use the radial change to the Klein disk $zmapsto 2z/(1+|z|^2)$. This is a homeomorphism of the open disk, extends continuously as the identity on the circle, and sends each Poincaré geodesic to its Euclidean chord. For the last identity, diameters are fixed radially. A non-diameter hyperbolic line is the arc of a circle orthogonal to the unit circle, as follows by applying a disk Möbius automorphism to a diameter. For its Euclidean center $q$ and radius $R$, orthogonality gives $|q|^2=1+R^2$. Thus points $z$ on the arc satisfy $2operatorname{Re}(overline q z)=1+|z|^2$, which becomes the line equation for their Klein coordinates. The midpoint of the chord with ends $a,b$ has squared norm $1-|a-b|^2/4$. By the separation bound these midpoints lie in a fixed closed subdisk strictly inside the unit disk. Their inverse images in the Poincaré disk lie in a common finite-radius hyperbolic ball. If $K$ is empty any positive bound suffices.

### Step 2: Get a common compact ball and a uniform interval of visit time

Justification: Apply [GE-S4-track](GE-S4-track.md) to the constant metric sequence $g$ in the fixed auxiliary disk. It gives a factor $lambda$ and bound $D$ shared by all lifted lines. The auxiliary line has the given unordered ideal ends by uniqueness of limits in the closed disk. The matching bound from that line to the lifted line gives a point $c(t_0)$ within $D$ of the inverse midpoint from Step 1. In the hyperbolic metric $d$ the distance from zero of $c(t_0)$ is at most the fixed ball radius plus $D$. Since $d(0,z)=2operatorname{artanh}|z|$, this gives a uniform Euclidean radius $r<1$ for $c(t_0)$, chosen positive if necessary. For $|t-t_0|le 1$ the distance from $c(t)$ to $c(t_0)$ is at most $lambda$. Choose a larger Euclidean radius $R$ so that the hyperbolic ball enlarged by $lambda$ is contained in the closed Euclidean disk of radius $R<1$. This gives the required visit-time estimate with $delta=1$.

### Step 3: Construct the endpoint push in the frozen graph

Justification: Given $
u$, use [GE-S4-lift](GE-S4-lift.md) to obtain the unique local lift and an oriented transverse law $	au$. For almost every centered line use its Borel initial map to obtain the incident phase triple for [GE-S4-end](GE-S4-end.md), taking the reference metric equal to $g$. By uniqueness of lifted paths with a prescribed initial point, the path in that result is the centered line. Thus the ordered circle ends are measurable functions of the centered path on the Borel set of genuine centered lines. Equivalently, their values are the limits in the circle of the evaluations at integer times tending to the respective ends. The unordered endpoint map is obtained by taking the two coefficients continuously. Off the supporting Borel set extend by any fixed endpoint pair. The pushforward of $	au$ has the stated representation. The two orientations contribute through the same unordered map, so the construction uses the oriented transverse law once.

### Step 4: Show that every represented measure is locally finite and regular

Justification: Let $alpha=operatorname{ends}_*	au$ be any representative. On the set of lines with endpoints in $K$, the time spent in the closed subdisk of radius $R$ is at least $2delta$ by Step 2. The time evaluation map on the path product is continuous, so the occupation integral is measurable. Tonelli and the frozen transverse product identity bound $(2delta)	au(operatorname{ends}^{-1}K)$ by the local lifted mass of all phase vectors with footpoint in that subdisk. This mass is finite: finitely many open injective sheets cover the subdisk and each such phase sheet has mass at most $
u$ of the whole downstairs sphere. Therefore $alpha(K)<infty$. The image of the circle squared under the coefficient map is compact Hausdorff, with the repeated-root set closed, and $E$ is its open complement. It is locally compact, second countable and sigma-compact. Each point has a compact neighborhood, so finiteness on compacts gives local finiteness. Borel regularity follows from `MeasureTheory.Measure.Regular.of_sigmaCompactSpace_of_isLocallyFiniteMeasure`.

### Step 5: Prove deck invariance for every represented measure

Justification: The uniqueness clause of GE-S4-lift identifies any transverse representative with its deck-invariant transverse law for the given $
u$. Deck transport is the action on each path followed by a finite time shift to the canonical center. This shift preserves the ordered limits. The action extends continuously to the closed disk and restricts to the stipulated circle action, so the ordered ends of the transported path are the translates of the ordered ends. Applying the common coefficient map gives the specified action on $E$. The arbitrary endpoint representative agrees with these limits almost everywhere, by uniqueness of limits. It also agrees on transported paths almost everywhere because deck transport preserves $	au$. Thus pushing $	au$ to $E$ gives the same measure after every deck transformation. Together with Step 4 this is membership in the frozen current set.

## Lean correspondence

The provider constructs the common compact-ball and positive visit-time estimate before producing the endpoint representatives. For Steps 1–2 it proves the normalized-line bound directly from the disk distance formula. After multiplying the exponentials of the two half-segment distances by the disk-deficit factors, the equality on a hyperbolic line has a continuous limit at both ideal ends. At a point equidistant from those ends the equality and the Euclidean triangle inequality give the squared-radius bound with the same endpoint separation as in the expansion. Apply GE-S4-track at the constant sequence, use its line-to-geodesic matching and the auxiliary Riemannian triangle inequality, and take the unit time interval about the resulting visit.

Step 3 uses GE-S4-lift for the transverse law and GE-S4-end for the continuous endpoint map on the incidence subtype with reference metric equal to the metric of the line. The measurable initial map and uniqueness of covering lifts identify the endpoints of almost every centered path. Steps 4–5 apply the occupation-time bound to any represented pushforward, using compact-finiteness of the local lift on finitely many injective sheets. The coefficient space is the open set of distinct-root pairs in the compact image of the circle squared. The closed-disk deck action restricts to the open action for GE-S4-lift, and the limits of the transported path give the stipulated boundary action on each coefficient pair.

The open-disk restriction adapts the construction in the short-identity provider. The local compactness argument adapts the coefficient-space proof in the intersection fundamental-domain provider. The provider proves both supporting arguments locally. The conditional dependence on the cited Morse result is inherited through the frozen tracking and endpoint-continuity inputs.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
- 2026-12-13 | reviewer: ctx_df5ab130845d | scope: expansion | verdict: pass | campaign/reviews/currents-measure-and-crofton-expansion.md
- 2026-12-14 | reviewer: ctx_21a7a342ce57 | scope: acceptance | verdict: pass | campaign/reviews/currents-endpoint-radon-acceptance-v1.md
