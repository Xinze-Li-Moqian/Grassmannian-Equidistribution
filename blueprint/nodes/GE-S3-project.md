---
id: GE-S3-project
kind: step
status: audited
source: "§3 thm:rigidity (overleaf/sections/01-introduction.tex:97) · paper/sections/03-conjugate-points.tex:347-360"
package: density
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D1-projected, GE-D1-law, GE-D1-metric, GE-D1-sphere, GE-D1-orbit, GE-D1-base, GE-D1-normal, GE-D1-sym, GE-D1-reverse, GE-D1-line, GE-D1-flow, GE-D1-lines]
proof_inputs: [GE-S3-cluster]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.projectUnique
lean_module: GrassmannianYangyang.Frozen.Paper.ProjectUnique
provider_target: GrassmannianYangyang.Provider.projectUnique
provider_module: GrassmannianYangyang.Provider.Paper.ProjectUnique
layer: paper
lean_fingerprint: n1:00000000b4042405
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-project: Unique cluster gives all line tests

## Statement

At a metric with unique admissible probability every base sequence has cumulative symmetrized laws converging to Liouville. Projection identifies the two orientations and gives every line test.

For every base-equidistributed sequence at that metric the cumulative symmetrized laws converge weakly to m_g and their line projections to Λ_g.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-law](GE-D1-law.md).

## Proof

Outline. Identify every subsequential limit of the length-weighted symmetrized laws, get convergence of the whole sequence and push the same averages to unoriented lines.

### Step 1: Every subsequential limit of the actual cumulative laws equals Liouville

Justification: Use the given marked sequence unchanged. At index $n$ let $A_n$ be the finite probability average over `Finset.range (n+1)` of its symmetrized laws, using each marked period as weight. Each weight is positive and at least the zeroth mark is present, so the sum is positive. For any strictly increasing natural-number subsequence along which these exact averages converge, [GE-S3-cluster](GE-S3-cluster.md) applies to the given base-equidistribution hypothesis and puts the limit in the admissible fibre. The assumed singleton equality identifies the limit with $m_g$.

### Step 2: The whole sequence tends weakly to that limit

Justification: The weak probability space of the compact metrizable unit sphere bundle is compact and metrizable. Thus each filter cluster point of the sequence is the limit of a strictly increasing subsequence, by first countability. By Step 1 every cluster point is $m_g$, so compactness gives convergence of the full sequence. Equivalently, failure of convergence yields a subsequence avoiding an open neighborhood of $m_g$, then a convergent subsubsequence in the closed complement, contradicting Step 1.

### Step 3: Pushforward gives the requested projected law for the same sequence

Justification: Apply continuity of probability pushforward along the continuous line projection to the convergence in Step 2. The target pushforward is `lineProbability g` by definition. The pushforward of each finite weighted average is the finite weighted average of the individual pushforwards. A vector and its reversal determine the same line, so for each marked period the projected symmetrized orbital probability equals the projected orbital probability. The characterization of `ProjectedEquidistributed` by cumulative weak averages now gives the second conjunct. This uses the same full periods, denominator and sequence indices as in Step 1.

## Lean correspondence

Port the compactness argument from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean:53–74` and the pushforward calculation from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean:34–39`. The provider uses the frozen cluster theorem for Step 1 and the existing `map_cumulative` and `projectedEquidistributed_iff` for Step 3.

## Open issues
- [filled] The frozen child expresses subsequential limits, so first countability converts the compactness criterion's filter cluster points to the same limits.

## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
- 2026-12-13 | reviewer: ctx_df98eff1c1fb | scope: expansion | verdict: pass | campaign/reviews/density-expansion-ports-v1.md
- 2026-12-14 | reviewer: ctx_c4b77b032e2e | scope: acceptance | verdict: pass | campaign/reviews/lead-3-project-unique-acceptance.md
