---
id: GE-S4-count
kind: step
status: audited
source: "§4 lem:length-bound (overleaf/sections/04-currents.tex:55) · paper/sections/04-currents.tex:227-238"
package: currents
statement_inputs: [GE-D4-L, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-sphere, GE-D4-current, GE-D4-mass]
proof_inputs: [GE-S4-tangent, GE-S4-densityAngle, GE-S4-lift, GE-D1-base, GE-D1-flow, GE-D1-reverse, GE-D2-radial, GE-D4-push]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.mixedIntersectionBound
lean_module: GrassmannianYangyang.Frozen.Paper.MixedIntersectionBound
provider_target: GrassmannianYangyang.Provider.mixedIntersectionBound
provider_module: GrassmannianYangyang.Provider.Paper.MixedIntersectionBound
layer: paper
lean_fingerprint: n1:0000000042d6ab68
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S4-count: Mixed intersection bound

## Statement

Count all transverse crossing triples modulo deck maps. Forgetting the point costs at least one crossing per linked pair almost everywhere. Tonelli gives density 2‖v‖_h/π per g-arclength.

For every g,h∈N this gives i(C_g,C_h)≤(2/π)∫_{S_gM}‖v‖_h dL_g(v).

## Conventions

Use counting measure on the transverse intersection points of each ordered pair of actual lifted lines. Permit countably many and infinite total multiplicity.

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-L](GE-D4-L.md), [GE-D4-intersection](GE-D4-intersection.md).

## Proof

Outline. Count transverse crossing triples with their two oriented lines and two time parameters. Compare two Borel fundamental domains on linked triples, then apply the target Crofton density to all triples. This expands paper/sections/04-currents.tex:219–238.

### Step 1: Construct the measurable transverse crossing count

Justification: Extract the actual oriented transverse representatives of both Liouville currents from their endpoint graphs. On each centered line use its Borel initial phase vector as coordinates in the lifted sphere bundle, as in [GE-S4-lift](GE-S4-lift.md). The equation that the lifted $g$ flow at $s$ and the lifted $h$ flow at $t$ meet is smooth in the unrestricted initial phase vectors and times. In a local chart at a transverse crossing its derivative in $(s,t)$ has as columns the two nonparallel velocities with the second sign reversed. The implicit function theorem then writes each nearby solution as a graph over the initial phase pair, with unique parameters in a neighborhood. Choose countably many such graphs because the lifted phase bundles and parameter product are second countable. Restrict to centered initial vectors and remove earlier graphs. Each remaining Borel graph has Borel image under projection to the initial phase pair, by its continuous inverse parametrization before the Borel restriction. Thus the fiber count of transverse parameter pairs in any Borel triple set is the sum of measurable indicators, with infinite values allowed. Integrating this count against the two oriented transverse laws defines the triple measure. Each line is injectively parametrized, so a transverse crossing point corresponds to one pair of times for that ordered pair of lines.

### Step 2: Bound the current pairing by the linked triple mass

Justification: Restrict both line spaces to invariant Borel full-measure supports on which their endpoint maps agree with the genuine endpoints. Such supports are obtained by taking the intersection of the full-measure sets over the countable deck group, using the transverse invariance from GE-S4-lift. Pushing the two measures by the endpoint maps gives the current product on the chosen ordered endpoint domain $D$. The regular endpoint currents are sigma-finite on the endpoint space, so the product pushforward identity identifies $i(C_g,C_h)$ with the measure of its preimage. By [GE-S4-tangent](GE-S4-tangent.md), for each first line almost every target line with linked endpoints meets it transversely. Measurability from Step 1 and Tonelli then give a transverse count at least one on almost every pair in that preimage. This bounds the intersection by the linked triple mass based on $D$.

### Step 3: Change to the crossing-point domain

Justification: Choose a Borel covering section $W$ using a finite covering by open sheets on the compact base and their successive disjoint Borel base pieces, as in [GE-S4-domain](GE-S4-domain.md). On linked triples the preimage of $D$ is a transversal, since the action on ordered linked endpoint pairs is free. This freeness follows from equivariance of their unique auxiliary hyperbolic crossing, whose stabilizer is trivial on the cover. The condition that the actual crossing point belongs to $W$ defines a second transversal, using the actual crossing retained in the triple. Deck transformations act on the two centered lines and translate their time parameters by the corresponding centering shifts. This preserves the number of transverse crossings, and the transverse product is deck invariant, so the triple measure is invariant. Partition the first transversal by the unique deck map taking its triples to the second. Countable additivity gives equal extended masses. Dropping the linked condition at the crossing-point transversal can only increase the mass.

### Step 4: Compute the full transverse count on the crossing-point domain

Justification: Fix one oriented $g$-line and cover its arclength parameter by countably many intervals on which its oriented $h$-arclength is a smooth coordinate. The change of parameter has derivative $|c'(s)|_h>0$. On such intervals the oriented target short-arc law of [GE-S4-densityAngle](GE-S4-densityAngle.md) counts all transverse parameter pairs, including repeat visits, with density $|sin	heta|/(2pi)$ in angle and $h$-arclength. Restrict its arclength to the Borel preimage of $W$ and make the intervals disjoint on that set by partitioning. Integrating both oriented contributions gives $2/pi$ per $h$-arclength, hence $2|c'(s)|_h/pi$ per $g$-arclength. Tonelli integrates this nonnegative function over the first transverse law. By its frozen product formula this is the integral of the target speed against the local lift of $L_g$ restricted to phase points over $W$, times $2/pi$.

The open-sheet pushforward identity for the lift can be tested on each Borel base piece in the section construction. Incidence identifies the piece condition on the sheet with the corresponding downstairs footpoint condition almost everywhere. The sum of the restricted pushforwards is $L_g$. Thus the full count is $2/pi$ times the downstairs integral of the target norm. This norm is nonnegative and continuous on the compact source unit sphere, so the integral against $L_g$ is finite. Convert this last value to the extended nonnegative range and combine with Steps 2–3 to obtain the frozen bound.

## Lean correspondence

The candidate compares the ordered intersection mass in the extended nonnegative range with the real speed integral embedded there. It uses the target norm of a source unit vector, the unnormalized source Liouville measure, and the factor $2/\pi$. Both endpoints and the diagonal action use the same auxiliary disk.

Provider implementation: `GrassmannianYangyang.Provider.mixedIntersectionBound` in `GrassmannianYangyang.Provider.Paper.MixedIntersectionBound` (with helper modules `GrassmannianYangyang.Provider.Paper.MixedIntersectionBound.DeckFreeness` and `GrassmannianYangyang.Provider.Paper.MixedIntersectionBound.ArcDensity`) proves the bound from the frozen inputs:
- Measurable crossing detection and sheet gluing (`closedMeet`, `measurableMeet`, `openSheets`, `sectionPieces`, `glueSheets`, `sourceSheet`, `targetSpeedIntegral`) construct the Borel covering section `W` and reduce the bound to a sectionwise crossing estimate integrated against the lifted source Liouville measure.
- Deck transport (`transportMeet`, `transportEnds`, `GrassmannianYangyang.transverseDisintegration`, `GrassmannianYangyang.mixedTangenciesNull`, and freeness of the diagonal boundary action on linked endpoint pairs in `MixedIntersectionBound.action_free_on_linked`) bounds `(C.val.prod K.val) D.val` by the product transverse mass of pairs meeting inside `W`.
- For a.e. source line `c`, `MixedIntersectionBound.exists_arclength_reparametrization` and `MixedIntersectionBound.exists_local_unit_normal_cover` globally reparametrize `c` by `h`-arclength and cover `ℝ` by local `h`-unit normal frames; applying the folded angle law of `GrassmannianYangyang.liouvilleCrossingDensity` together with `GrassmannianYangyang.mixedTangenciesNull`, `MixedIntersectionBound.exists_angle_of_not_collinear`, `reparametrizeDensity`, and `sumArcCounts` yields the sectionwise `2/π` speed bound.

## Open issues

None at statement level. The proof obligations above remain.

## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
- 2026-12-13 | reviewer: ctx_373ec3301142 | scope: expansion | verdict: pass | campaign/reviews/currents-cutoff-and-crossing-count-expansion.md
- 2026-12-14 | reviewer: ctx_aab93ff7210e | scope: acceptance | verdict: pass | campaign/reviews/lead2-count-acceptance-v1.md
