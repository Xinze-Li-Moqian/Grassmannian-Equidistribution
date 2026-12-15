---
id: GE-S4-tangent
kind: step
status: audited
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · paper/sections/04-currents.tex:219-225"
package: currents
statement_inputs: [GE-D4-L, GE-D4-intersection, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-reverse, GE-D1-sphere, GE-D2-radial, GE-D4-current, GE-D4-mass, GE-D4-push]
proof_inputs: [GE-S4-track]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.mixedTangenciesNull
lean_module: GrassmannianYangyang.Frozen.Paper.MixedTangenciesNull
lean_fingerprint: n1:0000000065ad518b
provider_target: GrassmannianYangyang.Provider.mixedTangenciesNull
provider_module: GrassmannianYangyang.Provider.Paper.MixedTangenciesNull
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S4-tangent: Mixed-metric tangencies are null

## Statement

For a fixed g-line tangent h-lines are covered by countably many smooth one-parameter images in the two-dimensional h-line space, null for transverse Liouville. Linked endpoints force at least one meeting.

Precisely, for each fixed lifted g-line, the set of actual h-lines tangent somewhere to it is transverse L_h-null.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-L](GE-D4-L.md), [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. Use separation of the disk to obtain a meeting for linked ends. Flow the two smooth families of tangent initial data in the target unit sphere. Their saturated images have Liouville measure zero. The supplied local sheet lift and product disintegration turn this into nullity for the transverse path measure. This expands paper/sections/04-currents.tex:219–225.

### Step 1: Obtain a mixed-metric meeting from alternating ends

Justification: The lower quasigeodesic inequality of [GE-S4-track](GE-S4-track.md) in each constant metric family makes every lifted line injective. Its ideal limits are the supplied distinct circle ends by uniqueness of limits. Compactifying the two ends of the parameter line therefore extends it to a simple arc in the closed disk. The supplied unordered coefficients determine the two roots, so the frozen determinant sign identifies the alternating order of the two pairs. Join the first arc to either of the two boundary subarcs between its ends. This is a Jordan curve. Of the two distinct target ends, precisely one lies on the chosen boundary subarc, away from its endpoints. Near that point the interior of the disk is on the bounded side of the Jordan curve. Near the other target end the disk is on the unbounded side, since a neighborhood of that endpoint disjoint from the Jordan curve meets the exterior of the closed disk. The target arc must therefore meet the Jordan curve in its interior. That meeting is on the first arc, because the interior of the target arc is in the open disk. No uniqueness of a mixed-metric meeting is required.

### Step 2: Parametrize tangent directions in the target phase bundle

Justification: Fix the first unit-speed lifted $g$-geodesic. At its parameter $s$ take the velocity, normalize it in the target metric $h$, and take both signs. These are smooth functions into the lifted $h$-unit sphere. Normalization is smooth because the source velocity never vanishes. A target line is tangent precisely when its phase orbit passes through one of those two families. Uniqueness of the lifted $h$ initial-value problem shows that a phase vector in either family determines one oriented target line. The two signs are the radial and reversed radial equalities of the frozen statement.

### Step 3: Prove Liouville nullity of the saturated tangent families

Justification: Write w₊(s) for the downstairs target unit vector obtained by radially normalizing the source velocity, and w₋(s) for its reverse. The target flow saturates each family by (s, u) ↦ φ_h^u(w₊(s)) or (s, u) ↦ φ_h^u(w₋(s)). Each map is smooth into the ambient tangent bundle, since smooth nonzero velocities can be normalized in h and the target geodesic spray is smooth. The image stays in the h-unit sphere. Around each phase point, choose a base chart with a smooth local h-orthonormal frame and a polar half-chart for the unit angle. The chart readout from the ambient tangent bundle is smooth there. Pull these open patches back to the two-dimensional parameter plane and cover the plane by countably many compact subsets inside them. Each compact parameter image is Borel in the target sphere, and its chart image is compact. The chart image has Hausdorff dimension at most two, since it is the image under a differentiable map on a subset of the plane. The three-dimensional chart Haar measure therefore vanishes on this image. The local area-angle formula for the unnormalized Liouville measure has density chartVolumeDensity/(2π) against that Haar measure, so each compact phase image has Liouville measure zero. Their countable union S is a Borel, Liouville-null set containing both full saturations.

The target representative and the supplied transverse predicate may give different initial maps. The derivative of the common projected path at zero recovers the initial unit vector, so the two maps agree almost everywhere and give the same pushforward of the path-time product measure. The local sheet lift property identifies the unit-vector projection measure on each open injective covering sheet with a restriction of the downstairs Liouville measure. On each such sheet the lifted phase set whose unit-vector component lies in S therefore has zero measure. A countable collection of open injective sheets covers the disk, giving zero lifted phase measure above S. If a target path is tangent at time t, its unit vector there belongs to one of w₊ and w₋. The flow law then puts the unit vector of that path in S at every real time, by flowing through time u − t to reach time u. Consequently the tangent path set times [0,1] lies inside the null preimage of the lifted phase set above S. The outer product measure of that rectangle is the outer transverse measure of the tangent path set times the Lebesgue measure of [0,1], which is one. Thus the tangent path set is transverse-null, with no Borel assumption on its existential description.

### Step 4: Use the nullity for linked target paths

Justification: Almost every path of the representative is an actual lifted line with the specified initial direction and correct ends. On that full-measure set a linked pair meets by Step 1. Remove the null set of Step 3. Every such linked target line has a meeting at which neither of the two tangent equalities holds. This is the required almost-everywhere transverse crossing conclusion.

## Lean correspondence

The mixed-metric meeting implication uses the lower tracking bound of [GE-S4-track](GE-S4-track.md) and the disk crosscut separation for alternating ideal ends. The target phase families use the radial identification and reversal in the frozen tangent predicate. Their Liouville nullity uses the local polar-chart area-angle formula and the Haar-null image of a differentiable lower-dimensional parametrization. The transverse predicate supplies the product lift, with agreement of the specified initial map proved by uniqueness of the projected geodesic's initial velocity. The finite time rectangle converts lifted phase nullity to the frozen outer measure claim.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_6270689aa859 | scope: statement | verdict: pass | campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: pass | campaign/reviews/currents-tracking-and-comparison-expansion.md
- 2026-12-14 | reviewer: ctx_ec6cfdb445d6 | scope: expansion | verdict: pass | campaign/reviews/currents-tangent-expansion-v2.md
- 2026-12-14 | reviewer: ctx_4d3224ed20cb | scope: acceptance | verdict: pass | campaign/reviews/currents-tangent-acceptance-v1.md
