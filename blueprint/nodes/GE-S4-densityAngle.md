---
id: GE-S4-densityAngle
kind: step
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:135-143"
package: currents
statement_inputs: [GE-D4-L, GE-D4-mass, GE-D4-push, GE-D4-intersection, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-lift, GE-S2-liouville, GE-S4-linked, GE-S4-densityBox, GE-D1-admissible, GE-D1-area, GE-D1-liouville, GE-D1-reverse, GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.liouvilleCrossingDensity
lean_module: GrassmannianYangyang.Frozen.Paper.LiouvilleCrossingDensity
lean_fingerprint: n1:00000000cd4d6c6b
provider_target: GrassmannianYangyang.Provider.liouvilleCrossingDensity
provider_module: GrassmannianYangyang.Provider.Paper.LiouvilleCrossingDensity
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S4-densityAngle: Crofton density

## Statement

For crossings of a short arclength arc the transverse Liouville density is sin θ dθ ds/π on (0,π), from normal speed and the two orientations. Count multiplicities on longer arcs.

Here 0<θ<π is the unoriented angle and ds denotes arclength for the metric defining the transverse measure. Count every transverse crossing separately.


For every complete lifted g-geodesic c with its ideal endpoint pair and every Borel set S of its arclength parameters, the oriented Liouville transverse measure of actual lifted g-geodesics linked with c and meeting it at a parameter in S is ENNReal.ofReal(2/π) times the Lebesgue measure of S. The short-arc angle statement retains both original oriented contributions of density |sin θ|/(2π); forgetting orientation sums them.
## Conventions

For each parameter pair (s,t) giving an interior transverse hit, choose the sign of the unit line tangent w so det(c′(s),w)>0 in the oriented disk. Take θ=arccos g(c′(s),w). Reversing the line leaves θ fixed. A change of disk orientation replaces θ by π−θ and preserves the density. Sum over parameter pairs before integration, retaining the two original oriented contributions of weight 1/(2π) each (paper/sections/04-currents.tex:135–142).

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-L](GE-D4-L.md), [GE-D4-mass](GE-D4-mass.md).

## Proof

Outline. Compute the local transverse density from the Liouville volume in a crossing flow box. Count parameter pairs on general arcs by decomposing the crossing data into countably many injective pieces. For the same-metric complete line, integrate over angles on the Borel arclength restriction. This expands paper/sections/04-currents.tex:135–143.

### Step 1: Describe the Liouville volume in a local crossing box

Justification: The normalization of [GE-D4-mass](GE-D4-mass.md) gives $dA_g,d	heta/(2pi)$ on a local lifted oriented unit sphere chart. The area multiplier cancels the probability normalization and the local lift keeps the same sheet mass. At a transverse hit, let $s$ be the arc parameter and write the target direction as $cos	heta,T(s)+sin	heta,N(s)$, where $T$ is the given unit tangent and $N$ is the chosen normal. In dimension two a continuous choice of unit orthogonal normal agrees locally with one choice of smooth rotation of $T$, so it is smooth near the hit. The parametrization by $(s,	heta)$ is a transversal in phase space when $sin	heta
e0$. Add the signed flow time $u$ from this transversal. At $u=0$ the determinant of the two base derivatives along $s$ and $u$ in an orthonormal frame is $sin	heta$. The derivative along $	heta$ has zero base projection and unit vertical angular derivative; the other vertical components do not affect the determinant. The absolute volume density of the pullback is therefore $|sin	heta|/(2pi)$ at time zero. Flow invariance of the Liouville measure, supplied by [GE-S2-liouville](GE-S2-liouville.md) and lifted on sheets as in [GE-S4-lift](GE-S4-lift.md), transports this density to each time in the box. The inverse function theorem and the change-of-variables formula give the local density $|sin	heta|,ds,d	heta,du/(2pi)$.

### Step 2: Compare the flow-box volume with the oriented transverse law

Justification: Shrink each crossing box so that any oriented orbit meets its transverse slice at most once. To see that this is possible, suppose contrary meetings occur for arbitrarily small slices about one phase point. Both meeting points converge to that phase point. Properness of the lifted flow bounds the time differences, so along a subsequence a limiting time fixes the phase point. Freeness makes that time zero. The local inverse-function flow box already excludes two different hits with small time difference, a contradiction. The parametrization of the injective crossing slice by centered paths is Borel. It uses the Borel recentering rule of GE-S4-lift; on actual paths the inverse crossing time on that slice is Borel as well, by the Borel inverse theorem for an injective map between standard Borel spaces. Here the slice lies in a real coordinate box and the continuous-path space is separable metrizable with its compact-open topology; it is Polish since the disk admits a complete compatible metric. Countably many compact intervals in the source and a compatible complete metric on the disk give a complete compact-open metric.

On a Borel subset of an injective slice take a fixed short time interval inside the flow-box coordinates. The phase volume is its time length times the crossing density integrated over the subset, by Step 1. The transverse product description of the same phase measure uses time from the canonical center. That time differs from the local time by a Borel translation depending on the line, so the time length of every strip is unchanged. Dividing by the positive time length identifies the oriented transverse measure on the subset with the stated angle and arclength density.

### Step 3: Count all parameter pairs and fold the two orientations

Justification: The transverse crossing data $(s,	heta)$ lie in the second-countable open parameter domain with $	heta
e0,pi,2pi$. Choose countably many open injective slices as in Step 2 and remove earlier slices to obtain disjoint Borel pieces. For each path the number of visits in a Borel subset of a piece is the indicator that its unique crossing datum there belongs to the subset. Each indicator is measurable by the slice parametrization. Each datum gives exactly one oriented actual path and one time on its centered parametrization. Conversely each transverse hit determines its unique angle in $(0,2pi)$, so summing the indicators counts precisely the frozen parameter pairs even if a path has several hits on the original arc. Monotone convergence and Step 2 give the first integral identity. Applying it to the inverse image of a Borel set under the fold modulo $pi$ gives the second identity. Each branch contributes $|sin	heta|/(2pi)$, and the fold sends both contributions to the density $sin	heta/pi$ on $(0,pi)$.

### Step 4: Integrate the angular law on the Borel arclength restriction

Justification: Fix a complete first lifted geodesic of the same metric and a Borel arclength set $S$. By [GE-S4-linked](GE-S4-linked.md), a meeting with a distinct actual line is transverse, is unique, and corresponds to linked endpoints. The distinctness excludes the first line itself, which contributes no transverse visits. The transverse law gives almost-everywhere correct endpoints, so restricting to the good lines in the frozen second clause does not change the measure. Cover the first line by short open arc intervals with smooth orthonormal frames, partition $S$ into Borel restrictions inside those intervals, and apply Steps 2–3. Unique crossing makes the corresponding sets of centered paths disjoint. Boundaries of arc subdivisions have zero mass by the density. Integrating $|sin	heta|/(2pi)$ on $(0,2pi)$ gives $2/pi$ and countable additivity gives the extended mass $operatorname{ofReal}(2/pi),operatorname{volume}(S)$.

## Lean correspondence

The provider `GrassmannianYangyang.Provider.liouvilleCrossingDensity` uses the frozen flow-box law [GE-S4-densityBox](GE-S4-densityBox.md) on the incidence phase space. Freeness and the compact return-time bound of [GE-S4-lift](GE-S4-lift.md) give orbit-injective slices. The product disintegration already supplied in the statement identifies each strip’s phase volume with the integrated path visit time.

`GrassmannianYangyang.Library.Measures.TransverseCounting` contains the general strip comparison, countable partition, and angle-folding arguments. The complete-line marginal uses [GE-S4-linked](GE-S4-linked.md) on distinct ranges. Unit-speed minimality gives the two possible parameter changes on a common range and therefore the same unordered endpoints and tangential velocities. Local normal frames and a countable Borel partition give the marginal on the full arclength restriction.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: pass | campaign/reviews/currents-tracking-and-comparison-expansion.md
- 2026-12-14 | reviewer: ctx_8c99ad827e23 | scope: acceptance | verdict: pass | campaign/reviews/currents-density-angle-acceptance-v1.md
