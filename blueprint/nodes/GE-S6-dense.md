---
id: GE-S6-dense
kind: step
status: accepted
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:42-45"
package: conclusion
statement_inputs: [GE-D1-law, GE-D1-projected, GE-D1-line, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-lines, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.denseLineLifts
lean_module: GrassmannianYangyang.Frozen.Paper.DenseLineLifts
lean_fingerprint: n1:00000000a5718e1e
provider_target: GrassmannianYangyang.Provider.denseLineLifts
provider_module: GrassmannianYangyang.Provider.Paper.DenseLineLifts
layer: paper
audited_by: 20261213T2340Z-9b63d6d6
---

# GE-S6-dense: Full support forces density of the same lifts

## Statement

Every cumulative line-equidistributed sequence has dense union of its tangent-line images by a nonnegative continuous test in any nonempty open set and full support of the target.

Equivalently every nonempty open set of G₁(M) meets at least one tangent-line lift.

## Conventions

In the metric-space application N is the closed locus without conjugate points, C its complement and O its interior. Residual means having meagre complement relative to the indicated space.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-law](GE-D1-law.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md).

## Proof

Outline. Use full support of the line law and one continuous nonnegative test to show that the given lifts meet each nonempty open set, as in paper/sections/06-conclusion.tex:42–45.

### Step 1: A nonempty open set detects a positive limiting integral

Justification: Fix a nonempty open subset $U$ of the line space and choose $x\in U$. The line bundle of a compact smooth surface is compact Hausdorff, so the disjoint closed sets $U^\complement$ and $\{x\}$ admit a continuous real test $H$ valued in $[0,1]$, zero on $U^\complement$ and one at $x$. The line law has full support because Liouville probability has full support and line projection is continuous and surjective. In particular the nonempty open set $\{H>1/2\}$ has positive line mass. Hence the integral of $H$ against the line law is positive.

### Step 2: The same sequence meets the given open set

Justification: If none of the given projected orbits meets $U$, the integrand of the test $H$ vanishes for every time on each orbit. Every cumulative average for $H$ is therefore zero. Equidistribution gives the positive integral of Step 1 as its limit, contradicting uniqueness of the real limit. This holds for every nonempty open set, so the union of the projected trajectory images is dense.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.grassmannian_open_pos` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:72` at `836d63c`.
- Import `GrassmannianEquidistribution.ProjectedEquidistributed.dense` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Density.lean:23` at `836d63c`.

## Open issues

- [note] The full-support proof itself only needs the uniform frame law and surjectivity, not the displayed half-circle integral.

## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
- 2026-12-13 | reviewer: ctx_ddebb33b4bd6 | scope: acceptance | verdict: pass | campaign/reviews/conclusion-four-proofs-acceptance.md
