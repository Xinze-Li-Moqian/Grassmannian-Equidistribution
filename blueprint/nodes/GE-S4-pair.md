---
id: GE-S4-pair
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:52-57"
package: currents
statement_inputs: [GE-D4-intersection, GE-D2-cover, GE-D1-metric, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-domain, GE-S4-Bonahon]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientationCoverIntersection
lean_module: GrassmannianYangyang.Frozen.Paper.OrientationCoverIntersection
lean_fingerprint: n1:0000000023c1fe14
---

# GE-S4-pair: Intersection descends

## Statement

The two translates of a domain give i_up(Jα,Jβ)=2i_down(α,β), so joint continuity, symmetry and bilinearity descend.

Thus i_M is jointly continuous, symmetric and bilinear for all downstairs currents, with J retaining the same measure on E.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Interpret the oriented-cover pairing in the common endpoint space. Use the two translates of a downstairs transversal and transfer the three pairing properties through restriction of invariance. This expands paper/sections/04-currents.tex:52–57.

### Step 1: Identify the oriented-cover pairing on this endpoint space

Justification: The common disk covers the orientation double cover as well, with deck group the image $H$ of its based fundamental group. The upstairs action is its restriction. On the oriented surface, use the local transverse charts from the conventions of [GE-S4-Bonahon](GE-S4-Bonahon.md). A small transverse box of unoriented auxiliary lines lifts to an open endpoint-pair chart by taking the two limits of each line. The charts overlap by holonomy and deck transformations. The local transverse measure is precisely the restriction of the invariant endpoint measure, and conversely these restrictions glue over the covering charts. Compactly supported tests transfer by finite partitions of unity in these charts, so the weak transverse topology is the frozen vague topology on endpoint measures.

At an ordered linked pair the two auxiliary lines have a unique crossing and two distinct tangent directions, as in [GE-S4-domain](GE-S4-domain.md). Taking that crossing and the two unoriented tangent directions identifies the linked pair with an element of the ordered fiber product off the diagonal. Its inverse follows the two geodesics from those directions. On each transverse chart the upstairs measure on this fiber product is the transverse product in Proposition 4.5. Partition it by countably many disjoint Borel pieces subordinate to such charts and use the comparison of fundamental domains in GE-S4-domain. The mass agrees with the upstairs endpoint product on any Borel transversal. Thus the Bonahon pairing is jointly continuous, symmetric and bilinear in the endpoint description with exactly the ordered convention of the node.

### Step 2: Double the mass by the index-two partition

Justification: Let $D$ be the downstairs Borel transversal and $b$ the chosen representative of the second coset. The two translates $D$ and $bD$ are disjoint because the action on ordered linked pairs is free. Their union is an upstairs transversal: each full deck orbit splits into its $H$ orbit and the $H$ orbit of the second translate, with one representative in each. Translating a product of full deck-invariant measures preserves its mass. Consequently the mass of the union is twice the mass of $D$. Independence of the upstairs transversal then gives the same equality for the supplied upstairs domain, and the downstairs mass is finite by GE-S4-domain.

### Step 3: Descend the pairing laws and the topology

Justification: The restriction map $J$ leaves each underlying endpoint measure unchanged, so it is continuous for the topology induced by the same family of compactly supported tests. The downstairs pairing is one half of the finite upstairs pairing evaluated on the two restricted currents. Continuity of scalar multiplication by one half on the finite nonnegative values gives joint continuity. Symmetry follows by exchanging the two ordered inputs in the upstairs pairing. The same restriction commutes with addition and multiplication of the underlying measures by any nonnegative real scalar. Applying upstairs bilinearity and the doubling identity gives the two additivity identities and the two scalar identities in the extended nonnegative range, with the same finite values as in the real pairing.

## Lean correspondence

The candidate uses the fundamental-group map of the frozen orientation-cover projection to restrict the common disk action. The restriction of a current keeps its measure on the same endpoint space. The formula holds for any Borel fundamental domains upstairs and downstairs. Joint continuity uses the frozen vague topology on the current subspace. The two additivity and scalar identities are evaluated on the underlying product measures, with their finiteness stated in the extended nonnegative range.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_cbc90a4da3ad | scope: statement | verdict: pass | campaign/reviews/currents-orientation-cover-statement-v1.md
