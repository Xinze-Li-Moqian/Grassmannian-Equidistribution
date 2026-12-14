---
id: GE-S4-tangent
kind: step
status: statement-frozen
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · paper/sections/04-currents.tex:219-225"
package: currents
statement_inputs: [GE-D4-L, GE-D4-intersection, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-reverse, GE-D1-sphere, GE-D2-radial, GE-D4-current, GE-D4-mass, GE-D4-push]
proof_inputs: [GE-S4-lift, GE-S4-track, GE-S4-densityAngle]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.mixedTangenciesNull
lean_module: GrassmannianYangyang.Frozen.Paper.MixedTangenciesNull
lean_fingerprint: n1:0000000065ad518b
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

Outline. Use separation of the disk to obtain a meeting for linked ends. For a fixed first line, the data for a tangent target line vary in two smooth one-parameter families. Their projections to local transverse coordinates are null for the target Liouville transverse law. This expands paper/sections/04-currents.tex:219–225.

### Step 1: Obtain a mixed-metric meeting from alternating ends

Justification: The lower quasigeodesic inequality of [GE-S4-track](GE-S4-track.md) in each constant metric family makes every lifted line injective. Its ideal limits are the supplied distinct circle ends by uniqueness of limits. Compactifying the two ends of the parameter line therefore extends it to a simple arc in the closed disk. The supplied unordered coefficients determine the two roots, so the frozen determinant sign identifies the alternating order of the two pairs. Join the first arc to either of the two boundary subarcs between its ends. This is a Jordan curve. Of the two distinct target ends, precisely one lies on the chosen boundary subarc, away from its endpoints. Near that point the interior of the disk is on the bounded side of the Jordan curve. Near the other target end the disk is on the unbounded side, since a neighborhood of that endpoint disjoint from the Jordan curve meets the exterior of the closed disk. The target arc must therefore meet the Jordan curve in its interior. That meeting is on the first arc, because the interior of the target arc is in the open disk. No uniqueness of a mixed-metric meeting is required.

### Step 2: Parametrize tangent directions in the target phase bundle

Justification: Fix the first unit-speed lifted $g$-geodesic. At its parameter $s$ take the velocity, normalize it in the target metric $h$, and take both signs. These are smooth functions into the lifted $h$-unit sphere. Normalization is smooth because the source velocity never vanishes. A target line is tangent precisely when its phase orbit passes through one of those two families. Uniqueness of the lifted $h$ initial-value problem shows that a phase vector in either family determines one oriented target line. The two signs are the radial and reversed radial equalities of the frozen statement.

### Step 3: Prove nullity in each target flow box

Justification: Around a phase point on a target orbit choose a short arc of a complete $h$-geodesic meeting it transversely at its footpoint. Restrict the angle and initial point to a small open patch with no tangency to that arc. Together with the signed flow time this gives smooth coordinates by the inverse function theorem. The projection along the flow onto its two transverse coordinates is smooth. Cover the lifted $h$ phase space by countably many such boxes. For any box, restrict each curve of Step 2 to the open preimage of the box and cover that preimage by countably many compact time intervals lying within it. In transverse coordinates the images are compact and two-dimensional Lebesgue-null. Indeed each smooth map is Lipschitz on an individual compact interval, and a subdivision into intervals of length at most $epsilon$ covers its image by disks with total area tending to zero as $epsilon	o0$.

The target representative and the frozen transverse predicate give two initial maps on the same path law. They agree almost everywhere, since the derivative of the projected path at zero recovers the initial unit vector. Thus the representative also has the product-lift identity required by the oriented short-arc density of [GE-S4-densityAngle](GE-S4-densityAngle.md). By that density, the integral of the number of visits in each such compact null set of transverse data is zero for the target law. The set of lines with such a hit therefore has measure zero. Each tangent target line has a hit in one box for one of the compact null images, because its tangent phase point projects to the chosen transversal along its line. Applying countable subadditivity over the boxes, signs and intervals gives zero outer measure for all target lines tangent somewhere. The same null conclusion holds for the measurable transverse representative of the frozen statement, including its specified initial vector.

### Step 4: Use the nullity for linked target paths

Justification: Almost every path of the representative is an actual lifted line with the specified initial direction and correct ends. On that full-measure set a linked pair meets by Step 1. Remove the null set of Step 3. Every such linked target line has a meeting at which neither of the two tangent equalities holds. This is the required almost-everywhere transverse crossing conclusion.

## Lean correspondence

The candidate gives the mixed-metric meeting implication for linked endpoints. At a meeting it compares the source direction normalized in the target metric to both orientations of the target unit direction. The target oriented Liouville transverse law gives zero mass to the resulting tangency set, so almost every linked target line has a transverse crossing.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_6270689aa859 | scope: statement | verdict: pass | campaign/reviews/currents-tracking-inputs-and-tangencies-statement-v1.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: pass | campaign/reviews/currents-tracking-and-comparison-expansion.md
