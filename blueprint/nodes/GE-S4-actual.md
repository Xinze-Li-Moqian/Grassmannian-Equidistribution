---
id: GE-S4-actual
kind: step
status: audited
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
provider_target: GrassmannianYangyang.Provider.actualCrossingIntersection
provider_module: GrassmannianYangyang.Provider.Paper.ActualCrossingIntersection
layer: paper
audited_by: 20261215T0519Z-ddfa5701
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

Outline. Restrict to the Borel space of genuine paths with their correct ideal endpoints. Compare there the pullback of the endpoint transversal with the crossing-point transversal for the same free action. This expands paper/sections/04-currents.tex:119–125.

### Step 1: Establish measurable support and endpoint correctness

Justification: For a fixed metric and initial unit vector, the base geodesic depends continuously on time and the initial vector. The set of pairs of a path and an initial unit vector whose projections agree at every time is closed, as an intersection of closed equality sets. The downstairs unit sphere is compact, so its projection onto the path space is closed by `isClosedMap_fst_of_compactSpace`. This is the set of actual lifted lines.

The condition that a continuous path has a complex limit at positive infinity is Borel. For each positive integer $n$ require a rational threshold beyond which all pairs of rational evaluations are within $1/n$. By continuity and density this is equivalent to the Cauchy criterion at infinity, with complex completeness supplying the limit. The negative end is analogous. On these Borel subsets the limits are measurable, as limits of the integer evaluations. Thus the condition that both limits have the coefficients of a supplied measurable endpoint map is Borel. Intersect these predicates to obtain the good paths for each input. The frozen representation hypotheses give full transverse measure to the good paths. Both laws are sigma-finite by the transverse predicate, so their product gives full measure to the product of the good supports.

### Step 2: Obtain a Borel crossing point on good linked pairs

Justification: The linked predicate is Borel on the unordered coefficient pairs. Locally label each of the distinct endpoints in disjoint neighborhoods. The continuous determinant expression with its strict sign then defines an open set, invariant under renaming the roots. For pairs of good paths whose endpoints are linked, their ranges are distinct, since the same unit-speed line has the same unordered ideal ends. [GE-S4-linked](GE-S4-linked.md) gives one meeting and unique crossing parameters. The equality of the two path evaluations defines a closed incidence set in the product of path and parameter spaces. Restrict times to $[-n,n]^2$. Projection over this compact parameter interval is closed, so the hitting set of path pairs is closed. On its intersection with the linked good support, the unique parameter pair depends continuously on the paths in the relative topology: projecting the restricted equality graph intersected with a closed parameter subset is closed by compactness, and detects the inverse image of that subset. On this set evaluation at the crossing time is also continuous. Use the Borel partition according to the first $n$ for which a hit occurs. The crossing point is therefore Borel on all good linked pairs. Its restriction to $W$ gives exactly the measurable set in the frozen statement.

### Step 3: Compare the two transversals of the free action on actual pairs

Justification: The canonical centered representative of each oriented line is unique. Apply [GE-S4-lift](GE-S4-lift.md) to each input. The deck map on centered paths is Borel, given by application of the deck transformation and recentering. It preserves the oriented transverse measure and forms an action on the centered paths. Correct endpoints on transformed paths agree with the translated unordered endpoints, since the deck action extends continuously to the closed disk. Correctness for a supplied measurable representative may only hold almost everywhere. Intersect the centered good supports with their inverse images under every deck transformation. The deck group is countable, by its free action on a discrete covering fiber in a second-countable disk, and its action preserves the law. Hence the smaller supports are invariant and still have full measure, with both endpoint maps equivariant there.

The endpoint map on ordered pairs pulls back the endpoint transversal $D$ to a Borel transversal on these actual linked pairs. Its image orbit meets $D$ at one point, and the action on linked endpoint pairs is free by the auxiliary crossing point argument of [GE-S4-domain](GE-S4-domain.md). Therefore exactly one deck element moves each pair into the pullback of $D$, regardless of the number of actual lines with a given endpoint pair. The actual crossing point is also equivariant. Its preimage of $W$ is a second Borel transversal, since $W$ meets each disk covering fiber exactly once and the deck action is free on the disk. Partition the first transversal by the countably many deck elements taking its points into the second. Transverse product invariance and countable additivity identify their masses, using the same comparison as in GE-S4-domain.

### Step 4: Identify the endpoint mass with the restricted product

Justification: The componentwise pushforward of the two sigma-finite transverse laws is the product of their pushed currents. This follows first on measurable rectangles and then by the product measure identity for measurable maps, since the current measures are locally finite and sigma-finite on the locally compact second-countable endpoint space. Therefore the mass of the pullback of $D$ is its product current mass in the frozen intersection definition. By Step 3 it equals the mass of the actual crossing transversal. Restoring the null complement of the invariant good support does not change either extended mass.

## Lean correspondence

The candidate uses the chosen oriented transverse laws and their measurable endpoint maps. The measurable crossing set restricts both paths to actual lifted geodesics whose endpoint maps give their genuine endpoints, requires the frozen linked predicate, and restricts the common point to a Borel section of the cover. The equality is in the frozen extended nonnegative intersection range. Native provider `GrassmannianYangyang.Provider.actualCrossingIntersection` is implemented in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ActualCrossingIntersection.lean` (`layer: paper`) with support module `formalization_Yangyang/GrassmannianYangyang/Library/Measures/LinkedDeckFreeness.lean` (openness/irreflexivity of linked pairs, countability of `FundamentalGroup M o`, and freeness of the diagonal boundary action on linked pairs).

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: pass | campaign/reviews/currents-tracking-and-comparison-expansion.md
- 2026-12-14 | reviewer: ctx_7d137dcfb9fb | scope: acceptance | verdict: pass | campaign/reviews/currents-actual-acceptance-v1.md
