---
id: GE-S6-dense
kind: step
status: scaffold
source: "§6 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/06-conclusion.tex:42-45"
package: conclusion
statement_inputs: [GE-D1-law, GE-D1-projected, GE-D1-line]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S6-dense: Full support forces density of the same lifts

## Statement

Every cumulative line-equidistributed sequence has dense union of its tangent-line images by a nonnegative continuous test in any nonempty open set and full support of the target.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-law](GE-D1-law.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md).

## Proof

Outline. The source argument is located at paper/sections/06-conclusion.tex:42-45. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.SmoothMetric.grassmannian_open_pos` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Liouville.lean:72` at `836d63c`.
- Import `GrassmannianEquidistribution.ProjectedEquidistributed.dense` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Density.lean:23` at `836d63c`.

## Open issues

- [note] The full-support proof itself only needs the uniform frame law and surjectivity, not the displayed half-circle integral.

## Review log
