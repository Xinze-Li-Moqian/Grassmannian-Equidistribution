---
id: GE-S3-project
kind: step
status: scaffold
source: "§3 thm:rigidity (overleaf/sections/01-introduction.tex:97) · paper/sections/03-conjugate-points.tex:347-360"
package: density
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D1-projected, GE-D1-law]
proof_inputs: [GE-S3-cluster]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-project: Unique cluster gives all line tests

## Statement

At a metric with unique admissible probability every base sequence has cumulative symmetrized laws converging to Liouville. Projection identifies the two orientations and gives every line test.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-law](GE-D1-law.md).

## Proof

Outline. Use [GE-S3-cluster](GE-S3-cluster.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:347-360.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.projectedEquidistributed_of_unique_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/Equidistribution.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.cumulative_tendsto_of_unique_admissible` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_3/WeakLimits.lean:61` at `836d63c`.

## Open issues



## Review log
