---
id: GE-S1-generic
kind: step
status: scaffold
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/01-introduction.tex:5-8 · paper/sections/03-conjugate-points.tex:209-215 · paper/sections/06-conclusion.tex:19-23"
package: main
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-base, GE-D1-normal]
proof_inputs: [GE-X-liStaffa, GE-S1-smooth, GE-S1-curves]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S1-generic: Generic base sequence for continuous tests

## Statement

On a residual set of smooth metrics on M a single sequence is base-equidistributed.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-base](GE-D1-base.md), [GE-D1-normal](GE-D1-normal.md).

## Proof

Outline. Use [GE-X-liStaffa](GE-X-liStaffa.md), [GE-S1-smooth](GE-S1-smooth.md), [GE-S1-curves](GE-S1-curves.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:19-23.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.generic_base_of_liStaffa` from `formalization/GrassmannianEquidistribution/Paper/External/LiStaffa.lean:46` at `836d63c`.
- Adapt `ExternalInputs.generic_base` from `formalization/ExternalInputs/Applications.lean:37` at `836d63c`.

## Open issues



## Review log
