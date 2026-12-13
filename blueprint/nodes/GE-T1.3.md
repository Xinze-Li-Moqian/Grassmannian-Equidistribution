---
id: GE-T1.3
kind: theorem
status: statement-frozen
source: "§1 thm:rigidity (overleaf/sections/01-introduction.tex:97) · overleaf/sections/01-introduction.tex:97-102 · paper/sections/01-introduction.tex:142-152 · paper/sections/03-conjugate-points.tex:331-360"
package: main
statement_inputs: [GE-D1-region, GE-D1-admissible, GE-D1-liouville, GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-line, GE-D1-law, GE-D1-base, GE-D1-normal, GE-D1-lines, GE-D1-sphere]
proof_inputs: [GE-P3.5, GE-S3-Gdelta, GE-S3-project]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.theorem13
lean_module: GrassmannianYangyang.Frozen.Paper.Theorem13
lean_fingerprint: n1:000000000fe2dab4
---

# GE-T1.3: Theorem 1.3 · Generic rigidity on C

## Statement

There is a residual subset of $\mathcal C$ such that for every metric
$g$ in this subset, $\mathcal P_g=\{\mathfrak{m}_{g}\}$.
Consequently, for such a metric every base-equidistributed sequence
of closed geodesics satisfies the Overleaf §1 lines 28–43 limit for every $H\in C(G_1(M))$,
$$
\lim_{N\to\infty}
\frac{\sum_{j=1}^N\int_0^{\ell_g(\gamma_j)}H(\gamma_j(s),[\dot\gamma_j(s)])\,ds}
{\sum_{j=1}^N\ell_g(\gamma_j)}
=\int_{G_1(M)} H\,d\Lambda_g .
$$

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. No orientability hypothesis. Residual means a meagre complement in the indicated smooth metric space. Use real continuous tests, or equivalently their complexifications by real and imaginary parts. All marked periods are positive, with full multiplicity.

See [GE-D1-region](GE-D1-region.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-base](GE-D1-base.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Intersect the singleton locus with C and apply the unique-cluster argument to every base sequence.

## Lean correspondence

Draft `GrassmannianYangyang.theorem13` in `GrassmannianYangyang.Frozen.Paper.Theorem13`. Source conclusion. Density is a proof obligation. Both cumulative tests use the same sequence and the same total length.

- Import `GrassmannianEquidistribution.theorem13_of_density` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Surfaces.lean:60` at `836d63c`.
- Import `GrassmannianEquidistribution.theorem13` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Rigidity.lean:34` at `836d63c`.
- Adapt `ExternalInputs.theorem13` from `formalization/ExternalInputs/DensityApplications.lean:64` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
