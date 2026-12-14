---
id: GE-S3-project
kind: step
status: statement-frozen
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
lean_fingerprint: n1:00000000b4042405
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

Outline. Reference argument (paper/sections/03-conjugate-points.tex:347–359).

~~~tex
At any such metric, let $\{\gamma_j\}$ be base-equidistributed.
Form the length-weighted averages
\begin{equation}\label{eq:averages}
 \frac{\sum_{j=1}^N\ell_g(\gamma_j)\,\eta_{\gamma_j}}
      {\sum_{j=1}^N\ell_g(\gamma_j)} .
\end{equation}
Each average is invariant under the geodesic flow and reversal.
Its projection to $M$ converges to normalized area by base
equidistribution. Thus every weak subsequential limit satisfies
\eqref{eq:conditions} and equals $m_g$. Compactness gives convergence
of the whole sequence. Under $(x,v)\mapsto(x,[v])$ the two
directions in \eqref{eq:orbital} have the same image. Pushing
\eqref{eq:averages} forward therefore proves \eqref{eq:grassmannian}.
~~~

Use [GE-S3-cluster](GE-S3-cluster.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:347-360.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.projectedEquidistributed_of_unique_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.cumulative_tendsto_of_unique_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean:61` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
