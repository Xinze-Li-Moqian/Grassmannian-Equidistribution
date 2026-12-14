---
id: GE-S6-O
kind: step
status: accepted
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
provider_target: GrassmannianYangyang.Provider.residualLineEquidistributedOnInterior
provider_module: GrassmannianYangyang.Provider.Paper.ResidualLineEquidistributedOnInterior
layer: paper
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

Outline. For a metric in the relative residual event of [GE-T1.4](GE-T1.4.md), take its individual sequence. Apply [GE-S6-average](GE-S6-average.md) to each continuous line test and identify the weighted averages with the cumulative projected integrals. This implements paper/sections/06-conclusion.tex:25–34.

### Step 1: The individual sequence gives convergence of each line test

Justification: Fix $g$ in the residual event on $\mathcal O=\operatorname{int}\mathcal N$ supplied by GE-T1.4. Take its sequence $\gamma_j$ of marked periodic trajectories for the flow of this single $g$. Let $T_j$ be their positive periods, $\eta_j$ their symmetrized probabilities, $m_g$ Liouville probability, $q$ tangent-line projection, and $\Lambda_g=q_*m_g$. For every continuous real $H$ on the line space, $H\circ q$ is continuous on the compact unit tangent bundle of $g$. Therefore weak convergence $\eta_j\to m_g$ gives $a_j=\int H\circ q\,d\eta_j\to\int H\,d\Lambda_g$ by change of variables under the pushforward.

### Step 2: Period-weighted convergence gives the cumulative law

Justification: [GE-S6-sum](GE-S6-sum.md) for the same fixed metric and same marked sequence gives $\sum_{j<n}T_j\to+\infty$. Together with $T_j>0$ this meets all assumptions of GE-S6-average, so $\sum_{j\le n}T_j a_j/\sum_{j\le n}T_j\to\int H\,d\Lambda_g$. The tangent-line projection identifies a unit vector with its reversal. Thus the two halves of [GE-D1-sym](GE-D1-sym.md) integrate $H\circ q$ equally, and $T_ja_j$ is the time integral of $H$ along the projected trajectory over its full marked period. Both the numerator and denominator use the nonempty prefix through $n$. Hence the limit is the required cumulative line test. The witness sequence came from GE-T1.4 before choosing $H$, so it works simultaneously for all tests. Its distinct traces are available but impose no additional requirement on the cumulative conclusion.

## Lean correspondence

The provider `GrassmannianYangyang.Provider.residualLineEquidistributedOnInterior` unpacks the frozen Theorem 1.4 witness and applies the frozen period-sum and weighted-average results. It proves the projected summand identity directly by pushing forward the two halves of the symmetrized orbital measure, identifying their line projections, and cancelling Haar normalization by the marked period. The deduction awaits the proof of Theorem 1.4.

- Adapt `GrassmannianEquidistribution.projectedEquidistributed_of_individual` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Proof.lean:23` at `836d63c`.
- Adapt `GrassmannianEquidistribution.lengthEquidistributed_of_tendsto` from `formalization/GrassmannianEquidistribution/Paper/Section06/WeightedAverages/Proof.lean:50` at `836d63c`.
- Adapt `GrassmannianEquidistribution.period_mul_integral_projection` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:73`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
- 2026-12-14 | reviewer: ctx_480f218956ec | scope: acceptance | verdict: pass | campaign/reviews/lead1-interior-lines-acceptance-v1.md
