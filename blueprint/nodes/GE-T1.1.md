---
id: GE-T1.1
kind: theorem
status: statement-frozen
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · overleaf/sections/01-introduction.tex:28-43 · paper/sections/01-introduction.tex:30-45 · paper/sections/06-conclusion.tex:18-46"
package: main
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-line, GE-D1-law, GE-D1-lines, GE-D1-liouville, GE-D1-sphere]
proof_inputs: [GE-S6-C, GE-S6-O, GE-S6-glue, GE-S6-dense, GE-S1-curves, GE-S2-closed, GE-D1-region]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.theorem11
lean_module: GrassmannianYangyang.Frozen.Paper.Theorem11
lean_fingerprint: n1:000000003c2782d0
---

# GE-T1.1: Theorem 1.1 · Grassmannian equidistribution

## Statement

Let $M$ be a closed connected smooth surface, possibly nonorientable.
There exists a residual subset $\mathcal R\subset\mathrm{Met}^\infty(M)$
such that for every $g\in\mathcal R$ there is a sequence of nonconstant
closed $g$-geodesics $\{\gamma_j\}_{j\ge1}$ satisfying
$$
 \lim_{N\to\infty}
 \frac{\displaystyle\sum_{j=1}^N\int_0^{\ell_g(\gamma_j)}
   H\bigl(\gamma_j(s),[\dot\gamma_j(s)]\bigr)\,ds}
      {\displaystyle\sum_{j=1}^N\ell_g(\gamma_j)}
 =\int_{G_1(M)}H\,d\Lambda_{g}
 \qquad \text{for every } H\in C(G_1(M)).
$$
Here each geodesic is parametrized by $g$-arclength. In particular,
the tangent-line lifts of closed geodesics are dense in $G_1(M)$.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity. A single sequence for each good metric works simultaneously for every test. Repetition and self-intersection are allowed. Identify the first N terms with range (n+1), N=n+1.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-lines](GE-D1-lines.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Use the same good metric and sequence for all tests. Glue the two residual conclusions and apply full support to that sequence.

## Lean correspondence

Project representation. The metric fixes a projective frame model for the bundle of unoriented lines. The identification with the metric-independent bundle sends each line to itself in its tangent space. Projective changes of frame give continuous inverse maps in local trivializations. Transport the tests and pushforward law by this identification.

Draft `GrassmannianYangyang.theorem11` in `GrassmannianYangyang.Frozen.Paper.Theorem11`. Source statement adapted from the conclusion alone. The trajectory form retains the full arclength period, with the curve conversion supplied by `arclength_conclusion`. Project strengthening of the density clause specifies the same witnessing sequence.

- Adapt `GrassmannianEquidistribution.surface_main_reduction` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean:33` at `836d63c`.
- Adapt `GrassmannianEquidistribution.arclength_conclusion` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean:51` at `836d63c`.
- Adapt `ExternalInputs.main_of_individual` from `formalization/ExternalInputs/DensityApplications.lean:93` at `836d63c`.

## Open issues

- [note] The existing reduction still assumes individual convergence on O. Its witness gives the displayed arclength statement via the trajectory bridge.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
