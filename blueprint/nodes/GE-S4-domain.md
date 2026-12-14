---
id: GE-S4-domain
kind: step
status: audited
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:13-22"
package: currents
statement_inputs: [GE-D4-intersection, GE-D1-metric, GE-D4-current]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.intersectionFundamentalDomain
lean_module: GrassmannianYangyang.Frozen.Paper.IntersectionFundamentalDomain
provider_target: GrassmannianYangyang.Provider.intersectionFundamentalDomain
provider_module: GrassmannianYangyang.Provider.Paper.IntersectionFundamentalDomain
layer: paper
lean_fingerprint: n1:00000000936a4c3f
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S4-domain: Fundamental domains on linked pairs

## Statement

Choose a domain via the unique hyperbolic crossing. Deck invariance makes the product mass independent of the domain and counts two orders at a transverse self-crossing.

For all α,β the defining product mass is finite and independent of the Borel transversal. Use a relatively compact base domain for the finiteness assertion.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. Identify the ordered linked-pair space with pairs of crossing hyperbolic lines in the auxiliary disk. Choose one crossing point above each point of the base, then compare all Borel transversals using countable deck invariance. This expands paper/sections/04-currents.tex:13–22.

### Step 1: Define the continuous deck-equivariant crossing point

Justification: Use the Klein coordinate $zmapsto 2z/(1+|z|^2)$. It fixes the ideal circle and sends the auxiliary hyperbolic lines to straight chords. For diameters this follows directly. Every other auxiliary line is the image of a diameter by a disk Möbius automorphism. Its circle meets the ideal circle orthogonally, and writing the circle equation as $2operatorname{Re}(overline q z)=1+|z|^2$ gives the straight line in Klein coordinates. The determinant sign in the frozen linked condition means that the endpoints of the second chord are in opposite open half-planes determined by the first. By convexity of the disk the chords have exactly one interior meeting point. Conversely an interior crossing of two distinct chords gives opposite signs and linked endpoints. For local continuity label each distinct pair of circle points in disjoint neighborhoods. The coefficient parametrization is locally invertible there: converging coefficients force converging unordered root sets, by compactness of the circle and uniqueness of the two roots. The crossing is the solution of a planar linear system of nonzero determinant and is continuous in these labeled endpoints. It is independent of either labeling, so the crossing map is continuous on the linked-pair space. Each deck transformation is an isometry for the auxiliary distance inherited from the cover. It sends each auxiliary line to the auxiliary line with the corresponding translated ends and sends the crossing to the translated crossing. This proves equivariance.

### Step 2: Construct a Borel transversal with relatively compact crossing points

Justification: Around each point of the base choose an open injective sheet neighborhood in the disk with compact closure. Its image under the covering projection is open. Take finitely many such images $U_i$ covering the compact base, with the corresponding sheets $V_i$. Partition by $A_i=U_isetminusigcup_{j<i}U_j$ and take $W=igcup_i(V_icap p^{-1}(A_i))$. This is Borel, meets every projection fiber once, and is contained in the compact union of the sheet closures. Pull it back by the crossing map to obtain a Borel set of linked pairs. The fibers of the universal covering projection are exactly the deck orbits. By equivariance each ordered linked-pair orbit has a representative crossing over $W$. If two translates of the same pair cross over $W$, their crossing points coincide. Deck freeness on points then gives equality of the translates and shows the diagonal action on linked pairs is free.

### Step 3: Prove independence of the Borel transversal

Justification: The deck group is countable: it injects into a discrete covering fiber in the second-countable disk by evaluation at one point. The endpoint homeomorphisms are measurable bijections and preserve each invariant current. Consequently their diagonal action preserves the product measure. For Borel transversals $D,D'$ partition $D$ by the sets $Dcapgamma^{-1}D'$ indexed by deck transformations $gamma$. Each point belongs to exactly one piece by the transversal condition and freeness. Translating each piece by its index gives exactly a disjoint Borel partition of $D'$. Countable additivity and invariance give equal extended nonnegative masses.

### Step 4: Prove finiteness and respect the ordering convention

Justification: All auxiliary lines meeting the compact set of Step 2 have endpoint pairs in a compact subset $K$ of the endpoint space. Indeed, choose any meeting point as a center and a direction in the unit circle. For centers in that compact set the two limits of the Möbius diameter formula depend continuously on the center and direction and are distinct. Taking unordered coefficients gives the compact image of the product with the circle. Hence the crossing transversal is contained in $K	imes K$. The regular current measures are finite on $K$ and their product is finite there. By Step 3 all Borel transversals have this finite mass. The construction uses ordered pairs throughout. Exchanging the two distinct lines gives the other ordered pair at a transverse self-crossing, with the same choice of crossing point representative.

## Lean correspondence

`GrassmannianYangyang.Provider.intersectionFundamentalDomain` constructs the crossing directly from the unordered endpoint coefficients in Klein coordinates. The boundary distance ratio identifies the chord condition and is preserved by the supplied disk isometries, giving deck equivariance in Poincaré coordinates. The provider pulls back a Borel section of the universal cover obtained from finitely many relatively compact injective sheets. For the product measure restricted to linked pairs, countability and freeness make each transversal a fundamental domain in Mathlib's sense, so all transversals have equal mass. The compact incidence space of boundary pairs whose chords meet the compact crossing set gives the finite product bound.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
- 2026-12-13 | reviewer: ctx_df5ab130845d | scope: expansion | verdict: pass | campaign/reviews/currents-measure-and-crofton-expansion.md
- 2026-12-14 | reviewer: ctx_6edc8a8c29d1 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-domain-acceptance.md
