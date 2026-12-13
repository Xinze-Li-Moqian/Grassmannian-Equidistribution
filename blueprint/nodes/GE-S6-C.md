---
id: GE-S6-C
kind: step
status: statement-frozen
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:19-23"
package: conclusion
statement_inputs: [GE-D1-region, GE-D1-projected, GE-D1-law, GE-D1-orbit, GE-D1-metric, GE-D1-line, GE-D1-flow, GE-D1-lines, GE-D1-sphere]
proof_inputs: [GE-T1.3, GE-S1-generic, GE-S2-closed]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.residualLineEquidistributedOnComplement
lean_module: GrassmannianYangyang.Frozen.Paper.ResidualLineEquidistributedOnComplement
lean_fingerprint: n1:00000000a063a957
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

Outline. Reference argument (paper/sections/06-conclusion.tex:19–23).

~~~tex
On $\mathcal C$, intersect the residual set of
Theorem~\ref{thm:rigidity} with the residual set of Li and Staffa
\cite[Theorem~1.1]{LiStaffa}. For every metric in the intersection
the resulting base-equidistributed sequence satisfies
\eqref{eq:grassmannian}.
~~~

Use [GE-T1.3](GE-T1.3.md), [GE-S1-generic](GE-S1-generic.md), [GE-S2-closed](GE-S2-closed.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:19-23.

## Lean correspondence

Reduction. The remaining manuscript premises are open.

- Adapt `GrassmannianEquidistribution.residual_on_open` from `formalization/GrassmannianEquidistribution/Paper/Section06/ResidualSets/Proof.lean:21` at `836d63c`.
- Adapt `GrassmannianEquidistribution.surface_main_reduction` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean:33` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
