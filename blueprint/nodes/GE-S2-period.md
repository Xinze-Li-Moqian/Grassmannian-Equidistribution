---
id: GE-S2-period
kind: step
status: scaffold
source: "§2 lem:lifted-kupka-smale (overleaf/sections/02-preliminaries.tex:338) · overleaf/sections/02-preliminaries.tex:338-346 · paper/sections/03-conjugate-points.tex:245-251"
package: dynamics
statement_inputs: [GE-D2-cover, GE-D1-orbit]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-period: Prime periods upstairs

## Statement

A prime T downstairs gives two T-orbits or one 2T-orbit by the action on the two lifts. Every lifted orbit projects and returns conjugate locally to the first or second power.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-cover](GE-D2-cover.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. The source argument is located at paper/sections/03-conjugate-points.tex:245-251. Expansion is pending.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.OrientationLift.period_deck` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Periods.lean:50` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.prime_period` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Periods.lean:83` at `836d63c`.
- Import `GrassmannianEquidistribution.OrientationLift.lifted_return` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Returns.lean:35` at `836d63c`.

## Open issues



## Review log
