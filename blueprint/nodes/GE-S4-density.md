---
id: GE-S4-density
kind: step
status: statement-frozen
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:31-52"
package: currents
statement_inputs: [GE-D4-curve, GE-D2-cover, GE-D1-metric, GE-D1-orbit, GE-D1-sphere, GE-D4-current]
proof_inputs: [GE-S4-Bonahon, GE-S4-axes]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orientationCoverCurveDensity
lean_module: GrassmannianYangyang.Frozen.Paper.OrientationCoverCurveDensity
lean_fingerprint: n1:00000000c9dea17b
---

# GE-S4-density: Single-curve density downstairs

## Statement

Approximate Jα by wₙĉₙ upstairs. Averaging its deck translate gives (wₙ/2)cₙ→α downstairs with positive weights and individual classes.

For each current α on nonorientable M, the projected individual curves satisfy (w_n/2)c_n→α with w_n>0.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-curve](GE-D4-curve.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Obtain a sequence of weighted single classes upstairs in the common vague topology. Average the deck translate and use the exact full-period projection law. This expands paper/sections/04-currents.tex:31–52.

### Step 1: Interpret the oriented-cover approximation on the shared endpoint carrier

Justification: The connected orientation cover is oriented and has twice the Euler characteristic of the base, so the lifted auxiliary metric supplies the closed hyperbolic case of [GE-S4-Bonahon](GE-S4-Bonahon.md). The common universal disk has the upstairs subgroup action. Restrict the downstairs invariant current to this subgroup without changing the endpoint measure. Lift each small transverse chart of the oriented geodesic foliation to the disk. The map from a line in the chart to its unordered ideal ends identifies the transverse chart with an open endpoint-pair chart. The endpoint measure gives the transverse law on each chart, with the changes of chart given by holonomy and deck action. Cover compact supports by finitely many charts and transfer continuous tests by a partition of unity. Thus the weak transverse convergence in the Bonahon statement has the same tests as vague convergence on the shared endpoint carrier. The transverse count of one closed orbit gives counting on the distinct translates of its primitive axis, with the full traversal multiplicity.

### Step 2: Choose a sequence of positive single-curve weights

Justification: The locally compact second-countable endpoint space admits a compact exhaustion with interiors covering it. Choose continuous compactly supported cutoffs that are one on the exhaustion sets. For each compact support choose countably many continuous compactly supported functions uniformly dense among the tests supported there. Include the cutoffs in one countable list. Use the single-curve density of Proposition 4.4 to choose at stage $n$ a positive weight and one individual upstairs class whose first $n$ tests are within $1/n$ of the corresponding tests of the restricted current. The cutoffs bound the masses of the sequence on every compact set. Uniform approximation by the listed tests now gives convergence of all compactly supported continuous tests. This proves the required sequential vague convergence without imposing an abstract metrizability premise on the cone.

### Step 3: Symmetrize and project the full marked class

Justification: The second-coset action is a homeomorphism on the endpoint carrier, so it sends compactly supported continuous tests to tests of the same kind. Therefore the pushforward of the upstairs sequence converges to the same restricted current, since the limit is invariant under the full downstairs group. Addition of measures and positive scaling preserve coordinatewise convergence of these finite test integrals. Average the original sequence and its translate. By [GE-S4-axes](GE-S4-axes.md), each sum of the two class measures is exactly the class current of the projected parametrized curve under the induced based map. This includes the double multiplicity when the two translates agree. The averaged sequence is therefore the one projected class at each stage, with its original weight divided by two, and converges vaguely to the downstairs current.

## Lean correspondence

The candidate gives positive weights and an approximating sequence of individual closed classes on the connected orientation double cover. The same endpoint measures, acted on through the fundamental-group map of the frozen projection, give the projected closed classes. Each downstairs measure includes the second-sheet translate and its weight is halved. Vague convergence of both sequences uses the frozen current topology on the single endpoint space.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_cbc90a4da3ad | scope: statement | verdict: pass | campaign/reviews/currents-orientation-cover-statement-v1.md
- 2026-12-14 | reviewer: ctx_2a5b18e63140 | scope: expansion | verdict: pass | campaign/reviews/currents-orientation-cover-expansion-v1.md
