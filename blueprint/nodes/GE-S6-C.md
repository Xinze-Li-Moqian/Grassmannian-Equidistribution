---
id: GE-S6-C
kind: step
status: accepted
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:19-23"
package: conclusion
statement_inputs: [GE-D1-region, GE-D1-projected, GE-D1-law, GE-D1-orbit, GE-D1-metric, GE-D1-line, GE-D1-flow, GE-D1-lines, GE-D1-sphere]
proof_inputs: [GE-T1.3, GE-S1-generic, GE-S2-closed, GE-D1-admissible, GE-D1-base, GE-D1-liouville, GE-D1-normal]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.residualLineEquidistributedOnComplement
lean_module: GrassmannianYangyang.Frozen.Paper.ResidualLineEquidistributedOnComplement
lean_fingerprint: n1:00000000a063a957
provider_target: GrassmannianYangyang.Provider.residualLineEquidistributedOnComplement
provider_module: GrassmannianYangyang.Provider.Paper.ResidualLineEquidistributedOnComplement
layer: paper
---

# GE-S6-C: Residual line equidistribution on C

## Statement

Restrict generic base equidistribution to the open complement of N and intersect with the relative rigidity set. Every resulting metric admits a cumulative line-equidistributed sequence.

For residually many g in C there exists a Grassmannian-equidistributed sequence of closed g-geodesics.

## Conventions

In the metric-space application N is the closed locus without conjugate points, C its complement and O its interior. Residual means having meagre complement relative to the indicated space.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-region](GE-D1-region.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-law](GE-D1-law.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. On the complement of the no-conjugate-points locus, intersect the restrictions of the base-equidistribution and rigidity events. Use the witness supplied by the base event, as in paper/sections/06-conclusion.tex:19–23.

### Step 1: Base equidistribution holds residually on the complement

Justification: Set $\mathcal N=\{g:\operatorname{NoConjugatePoints}(g)\}$ and $\mathcal C=\mathcal N^\complement$ in the all-orders smooth metric topology. By [GE-S2-closed](GE-S2-closed.md), $\mathcal N$ is closed, so $\mathcal C$ is open. The inclusion of the subtype $\mathcal C$ into the metric space is continuous and open. Pulling back an ambient residual event along this inclusion gives a residual event in the subtype. Apply this to [GE-S1-generic](GE-S1-generic.md), whose ambient residual event says that there is a single marked sequence equidistributed under base projection to normalized metric area on $M$.

### Step 2: The same marked sequence has the cumulative line limit

Justification: Intersect the residual event of Step 1 with the relative residual event of [GE-T1.3](GE-T1.3.md) on the very same subtype $\mathcal C$. For a metric in the intersection, take its sequence of marked positive periods from Step 1 and apply the universal implication in GE-T1.3. It gives cumulative projected equidistribution for the tangent-line projection, with target the pushforward of Liouville probability. The witnesses and marked periods remain fixed while the test ranges over all continuous real functions on the line bundle. The empty complement is covered by the same residual-filter argument.

## Lean correspondence

The provider adapts the open-subtype argument of `GrassmannianEquidistribution.residual_on_open` in `formalization/GrassmannianEquidistribution/Paper/Section06/ResidualSets/Proof.lean:21`. It applies the underlying Mathlib open-map lemma to the complement of the closed no-conjugate-points locus, intersects the result with the frozen rigidity event, and uses the marked sequence supplied by the frozen generic base event.

## Open issues

- [note] The provider compiles against the frozen statements of GE-S1-generic and GE-T1.3. Their proofs remain open.


## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
- 2026-12-14 | reviewer: ctx_d90fc993736d | scope: acceptance | verdict: pass | campaign/reviews/conclusion-c-acceptance-v1.md
