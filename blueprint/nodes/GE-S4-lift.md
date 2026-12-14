---
id: GE-S4-lift
kind: step
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:104-113"
package: currents
statement_inputs: [GE-D4-push, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-reverse, GE-D1-sphere]
proof_inputs: [GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.transverseDisintegration
lean_module: GrassmannianYangyang.Frozen.Paper.TransverseDisintegration
provider_target: GrassmannianYangyang.Provider.transverseDisintegration
provider_module: GrassmannianYangyang.Provider.Paper.TransverseDisintegration
layer: paper
lean_fingerprint: n1:000000005f1cbd01
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-lift: Local lift and transverse disintegration

## Statement

The lifted flow is free and proper by minimization. Translation invariance gives a unique transverse measure compatible on overlaps, invariant under deck transport.

For each finite invariant ν there is a deck-invariant transverse measure whose product with dt gives the local lift in every flow box, unique by this requirement.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md).

## Proof

Outline. Construct the local lift on the incidence bundle. Use minimization to parametrize the lifted flow by its oriented line and the time from the earliest closest point. Translation invariance then gives the transverse product measure. This expands paper/sections/04-currents.tex:104–113.

### Step 1: Lift the phase measure with the open-sheet identities

Justification: The incidence space consists of $(y,v)$ with $p(y)=operatorname{baseProjection}_g(v)$. It is closed in the product and is the pulled-back unit sphere bundle over the disk. On an open injective sheet $V$ of $p$, projection to $v$ is a homeomorphism onto the base-footpoint preimage of $p(V)$. Transport the restriction of $
u$ along each inverse sheet. On intersections the transported measures agree because they use the same projection on the overlap. Take a countable such cover of the disk and partition it by removing earlier sheets. Summing the transported restrictions on these disjoint Borel pieces gives the lift $widetilde
u$ and the identity on every open injective sheet. Conversely those identities and incidence determine the measure on each member of the partition, hence on the whole space. The measure is locally finite since every point has an open sheet of finite mass, and is finite on compact phase sets by a finite sheet cover. Deck transformations permute sheets and act trivially on the downstairs vector, so uniqueness gives deck invariance. Lifted flow invariance follows by covering any fixed flow time by open neighborhoods on which the starting and arriving points are in injective sheets. On each such neighborhood, the lifted flow is identified by projection with the downstairs geodesic flow. The two projected restricted measures agree by invariance of $
u$. A countable Borel partition subordinate to those neighborhoods gives equality globally.

### Step 2: Prove freeness, properness and the Borel centering rule

Justification: The lifted flow is the unit-speed geodesic flow for the pulled-back metric, by uniqueness of continuous lifts and the fact that a local Riemannian isometry identifies a lifted geodesic and its speed with their downstairs counterparts. Use the dimension-free minimization argument underlying [GE-S4-min](GE-S4-min.md). The frozen no-conjugate-points predicate supplies `GrassmannianEquidistribution.isCoveringMap_exp_of_no_conjugate` at every base point. Geodesic completeness of the compact base lifts along the Riemannian covering. Then `GrassmannianEquidistribution.bijective_exp_on_cover` and `GrassmannianEquidistribution.dist_exp_of_injective` give the distance-to-norm identity for the lifted exponential. All three pinned lemmas allow arbitrary finite-dimensional model spaces. Apply that identity to the lifted geodesic written as the exponential of time times its initial velocity. The result is distance $|t|$ from the initial point at time $t$. In particular a return implies $t=0$, and if both points are in a compact subset of the disk then $|t|$ is bounded by its diameter in the lifted metric. This diameter is finite by continuity of the lifted distance. The full lifted path through a phase vector depends continuously on that vector in the compact-open topology, using continuity of the flow and the covering homotopy lift.

An actual line escapes every compact subset in both time directions. On each line the Euclidean norm in the disk has a minimum, since any sublevel through one point is a compact subdisk and the set of times spent there is closed and bounded. The least minimizing parameter exists in that compact set. This parameter is Borel in the initial phase vector. The full minimum is the infimum over rational times. For any rational $q$, the minimum on times $tle q$ is attained and equals the infimum over rational times $tle q$. Equality of the two Borel infima is exactly the event that the least minimizing parameter is at most $q$. Shifting time by this parameter is Borel and selects the same centered vector from any translate of the orbit.

### Step 3: Identify the centered section with the Borel space of its paths

Justification: The phase-to-path map is continuous and injective. The lifted curve gives the initial footpoint, and its downstairs derivative at zero gives the initial unit vector. The phase bundle has a countable compact exhaustion, by local compactness and second countability, and the target path space is Hausdorff. On each compact piece the phase-to-path map is a homeomorphism onto a compact image. The maps inverse to these restrictions combine on the countable union to a Borel inverse. In particular the actual paths and the centered subspace of actual paths are Borel. This inverse gives a Borel assignment of the initial vector to each centered path. Extend it off the centered subspace by a fixed unit vector. To get a nonzero tangent vector without a dimension hypothesis, note that a subsingleton chart model would make the base discrete: each chart domain injects into a subsingleton and contains its center, so the singletons are open. A covering of a discrete space is discrete, since each point lies in a local injective sheet and the inverse image of its projected singleton is open. This contradicts the nondiscrete open disk which covers the base. Thus the model is nontrivial. At the distinguished base point, any nonzero tangent vector can be divided by its metric norm to give the required unit vector.

Mapping a phase vector to its centered path and signed time since centering is a Borel bijection to the centered path subspace times the real line. Its inverse evaluates the path and its flow vector at that time. Under this bijection, lifted flow becomes time translation on the second coordinate.

### Step 4: Recover the transverse measure and prove uniqueness

Justification: Transport the lift to the product of the centered paths with $mathbb R$. On a Borel set $A$ of centered paths whose initial phase vectors lie in one compact piece, its restriction to time rectangles $A	imes I$ defines a translation-invariant locally finite Borel measure as a function of the Borel time set $I$. Local finiteness follows because the image of the compact initial piece times a compact time interval lies in a compact phase set. The measure on $mathbb R$ is its mass on $[0,1)$ times Lebesgue measure, by translation invariance and uniqueness of locally finite Haar measure on the line. Partition the centered paths by the first compact piece containing the initial phase vector. Countable additivity gives the same rectangle identity for arbitrary centered Borel sets. The set function $	au(A)=widetilde
u(A	imes[0,1))$ in these coordinates is a measure and is finite on each piece of the partition. The two sigma-finite measures agreeing on rectangles are equal. Extend $	au$ by zero off the centered paths. Its initial map and the product identity give exactly the frozen transverse predicate.

Any other measure satisfying that predicate is concentrated on centered paths: the almost-everywhere conditions specify a genuine lifted line and the least minimizing parameter. Its product with Lebesgue measure maps to a local lift, hence to the same unique $widetilde
u$. On rectangles with the unit time interval, this recovers the same transverse measure.

### Step 5: Show deck transport preserves the transverse law

Justification: For each deck transformation apply it to a centered path and then use the Borel centering rule on the transformed path. This gives a Borel transport map on the centered paths with exactly the stated translated-path formula. Extend it by any fixed path off that Borel set. In product coordinates the deck transformation sends $(c,t)$ to the newly centered path and to $t-s(c)$, where $s(c)$ is its new centering time. Lebesgue measure is unchanged by this shift for each $c$. Evaluate invariance of $widetilde
u$ on the inverse image of an arbitrary centered Borel set times $[0,1)$ and use the product formula. The resulting identity is $	au$-invariance for the transport map.

## Lean correspondence

The provider proves the frozen statement without a dimension or curvature-sign hypothesis. It uses the pinned exponential-covering and distance-to-norm results underlying GE-S4-min to get both freeness and a uniform bound on compact visits. The same surjective exponential, applied to two distinct points of the lifted disk, gives a nonzero tangent vector for the default unit vector used off the centered path range.

The general covering and measure arguments are in `GrassmannianYangyang.Library.Measures.CoveringFlowDisintegration`. Step 1 is the countable disjoint-sheet construction and the open-sheet uniqueness and invariance identities. Steps 2–3 lift the flow by covering homotopy, form its continuous phase-to-path map by currying, and prove injectivity using the base velocity at time zero. The first-minimum proof uses upper semicontinuity of the infimum over all times and over a closed past half-line. Compact sublevels give attainment on both sets. The measurable section consists of the phases whose first minimizing time is zero.

Step 4 applies additive Haar uniqueness to the time slices restricted to the compact exhaustion and then sums on its disjoint pieces. The map from a centered phase and a time to the evaluated lifted phase is a measurable embedding. This gives the exact product identity in the frozen endpoint-current predicate and recovers the unique transverse law by testing the unit time interval. Step 5 uses the invariance of the lifted phase law under each conjugated deck homeomorphism. In centered coordinates, it preserves the transverse marginal because the time sections of a rectangle are translates of the unit interval. Outside the centered path range the construction uses a fixed centered path via the measurable inverse extension. The oriented transverse construction uses flow invariance. The frozen statement also assumes reversal invariance.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
- 2026-12-13 | reviewer: ctx_df5ab130845d | scope: expansion | verdict: fail | campaign/reviews/currents-measure-and-crofton-expansion.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: pass | campaign/reviews/currents-tracking-and-comparison-expansion.md
- 2026-12-14 | reviewer: ctx_40019ccc9e2c | scope: acceptance | verdict: pass | campaign/reviews/currents-transverse-disintegration-acceptance-v1.md
