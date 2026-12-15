---
id: GE-L4.1
kind: lemma
status: audited
source: "§4 lem:current-continuity (overleaf/sections/04-currents.tex:44) · overleaf/sections/04-currents.tex:44-52 · paper/sections/04-currents.tex:162-170 · paper/sections/04-currents.tex:172-205"
package: currents
statement_inputs: [GE-D4-push, GE-D4-L, GE-D2-radial, GE-D1-region, GE-D1-flow, GE-D1-metric, GE-D1-reverse, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S2-weak, GE-S2-cont, GE-S4-test, GE-S4-local, GE-D1-area, GE-D1-base, GE-D1-liouville, GE-D1-normal, GE-D4-mass]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
lean_target: GrassmannianYangyang.endpointCurrentContinuity
lean_module: GrassmannianYangyang.Frozen.Paper.EndpointCurrentContinuity
provider_target: GrassmannianYangyang.Provider.endpointCurrentContinuity
provider_module: GrassmannianYangyang.Provider.Paper.EndpointCurrentContinuity
layer: paper
lean_fingerprint: n1:00000000b59f2af5
audited_by: 20261215T0519Z-ddfa5701
---

# GE-L4.1: Lemma 4.1 · Continuity of the endpoint current

## Statement

Suppose $g_j\to g$ smoothly in $\mathcal N$ and the finite measures
$\nu_j$ on $S_{g_j}M$, invariant under the corresponding flows and
reversal, converge weakly to $\nu$ after radial identification. Then
$$
 \mathcal C_{g_j}(\nu_j)\longrightarrow\mathcal C_g(\nu).
$$
In particular $C_{g_j}\to C_g$.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D4-L](GE-D4-L.md), [GE-D2-radial](GE-D2-radial.md), [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Pass invariance to the radial weak limit, express every current test through a common cutoff, and use weak convergence of local lifts with varying integrands. For the Liouville application, apply the same result to the radially transported unnormalized finite measures (paper/sections/04-currents.tex:172–205).

### Step 1: Recover the invariance of the limit measure

Justification: Use the limit metric $g$ as reference. Under the radial identification the pushforward of each finite input is invariant under the conjugate flow. This follows by mapping its original flow-invariance equation and applying associativity of pushforward and the inverse radial identification. Positive normalization at a fixed base point commutes with reversal, so the transported input is invariant under the reference reversal too. Apply [GE-S2-weak](GE-S2-weak.md) to the smoothly converging metrics and this weakly converging sequence of finite measures. Both invariances pass to the limit, and the conjugate flow at $g$ is the original flow because its radial self-identification is the identity. This gives both invariance conclusions of the frozen theorem before using any endpoint representatives.

### Step 2: Express all endpoint integrals on the same reference bundle

Justification: Fix a compactly supported continuous endpoint test. [GE-S4-test](GE-S4-test.md) provides the same cutoff for all metrics and the limit in the chosen disk. Its output includes continuous integrands on the reference sphere over the disk, a common compact support, uniform convergence there and the corresponding local-lift integral identities. For each given representative of the endpoint graph, extract the local lift from its transverse disintegration. Do this also for the limit representative. The formula applies to these lifts, including the zero-denominator convention. The theorem of the cutoff uses the actual oriented line law and its endpoint push, so this step does not require an inverse endpoint map or uniqueness of a geodesic with given ends.

### Step 3: Pass to the limit in the local-lift integrals

Justification: Push each local lift to the common product of the disk and the reference unit sphere by keeping the disk point and applying the radial identification to its vector. Each pushforward of a lift has the same integral of a test as the corresponding integral of its radial pullback. The map is continuous and therefore measurable. The integrands are integrable because their common compact support has finite lifted mass and their continuous restrictions to it are bounded. [GE-S4-local](GE-S4-local.md) gives uniform compact mass bounds and convergence for the uniformly varying tests on that support. Invoke it with the finite weak convergence downstairs. Substituting the identities from Step 2 yields convergence of the original integrals for the chosen endpoint test. This applies to every compactly supported continuous real test. The frozen vague topology is induced by the map sending a measure to the vector of all such integrals, so coordinatewise convergence gives the stated vague convergence.

### Step 4: Apply the argument to the Liouville representatives

Justification: The two measure continuity clauses of [GE-S2-cont](GE-S2-cont.md) for area and radially transported Liouville probability give weak continuity of their unnormalized product. Indeed, the area mass converges by testing area against the constant function one. For each bounded continuous reference-sphere test, its integral against the unnormalized measure is the real area mass times its integral against the transported probability. Both factors converge. The unnormalized measure is exactly the input of the frozen Liouville current graph. Each provided sequence representative therefore supplies the corresponding flow and reversal invariances by the endpoint graph. Apply Steps 1–3 to the unnormalized measures and the given sequence and limit representatives. This proves the second convergence clause with area mass $A_g$.

## Lean correspondence

The candidate uses finite measures on the varying unit spheres and weak convergence after the frozen radial identifications to the limit sphere. Flow and reversal invariance are premises for the sequence and conclusions for the limit. The first convergence clause compares representatives of the frozen endpoint graph in a single auxiliary disk using its vague topology. The second compares representatives of the frozen unnormalized Liouville current graph.

## Open issues

- [filled] The varying-test passage uses uniform compact mass bounds and convergence on the actual radially transported lifts.
- [filled] The sketch uses the frozen cutoff and local-lift statements and checks convergence by the coordinates of the frozen vague topology.

## Review log
- 2026-12-13 | reviewer: ctx_214295c735f2 | scope: statement | verdict: pass | campaign/reviews/currents-continuity-length-orbit-statement-v1.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: pass | campaign/reviews/currents-tracking-and-comparison-expansion.md
- 2026-12-14 | reviewer: ctx_886d67fa06c9 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-endpoint-current-acceptance.md
