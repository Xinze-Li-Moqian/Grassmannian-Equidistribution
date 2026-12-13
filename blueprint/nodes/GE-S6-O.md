---
id: GE-S6-O
kind: step
status: statement-frozen
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:25-34"
package: conclusion
statement_inputs: [GE-D1-region, GE-D1-projected, GE-D1-law, GE-D1-metric, GE-D1-line, GE-D1-orbit, GE-D1-flow, GE-D1-lines, GE-D1-sphere]
proof_inputs: [GE-T1.4, GE-S6-sum, GE-S6-average, GE-D1-sym, GE-D1-base, GE-D1-liouville, GE-D1-reverse]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.residualLineEquidistributedOnInterior
lean_module: GrassmannianYangyang.Frozen.Paper.ResidualLineEquidistributedOnInterior
lean_fingerprint: n1:00000000c803fc51
---

# GE-S6-O: Residual line equidistribution on O

## Statement

For each individual sequence on the residual subset of O, apply the weighted limit to every projected continuous test and use invariance of the line map under reversal.

Consequently for residually many g in O there exists a Grassmannian-equidistributed sequence of closed g-geodesics.

## Conventions

In the metric-space application N is the closed locus without conjugate points, C its complement and O its interior. Residual means having meagre complement relative to the indicated space.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-region](GE-D1-region.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-law](GE-D1-law.md), [GE-D1-sym](GE-D1-sym.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:25–34).

~~~tex
On $\mathcal O$, Theorem~\ref{thm:individual} gives a residual set
of metrics with individual convergence \eqref{eq:individual}.
Fix one of these metrics. The sum of the lengths tends to infinity
since a nonconstant closed geodesic of a fixed compact metric has
a positive length lower bound given by the injectivity radius.
For each continuous test, split the average \eqref{eq:averages}
into a fixed finite initial part and a tail on which the normalized
orbit errors are uniformly small. The initial part has vanishing
relative weight, so the averages converge to $m_g$. Projection to
$G_1(M)$ gives \eqref{eq:grassmannian}.
~~~

Use [GE-T1.4](GE-T1.4.md), [GE-S6-sum](GE-S6-sum.md), [GE-S6-average](GE-S6-average.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:25-34.

## Lean correspondence

Reduction. The remaining manuscript premises are open.

- Adapt `GrassmannianEquidistribution.projectedEquidistributed_of_individual` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Proof.lean:23` at `836d63c`.
- Adapt `GrassmannianEquidistribution.lengthEquidistributed_of_tendsto` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:50` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
