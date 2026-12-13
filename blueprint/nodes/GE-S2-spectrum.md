---
id: GE-S2-spectrum
kind: step
status: scaffold
source: "§2 lem:kupka-smale (overleaf/sections/02-preliminaries.tex:331) · overleaf/sections/02-preliminaries.tex:331-335 · paper/sections/02-preliminaries.tex:153-159"
package: dynamics
statement_inputs: [GE-D2-return]
proof_inputs: [GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-spectrum: Simple iterates rule out roots of unity

## Statement

A root of unity gives a power with a repeated multiplier 1 since the two multipliers have product one. The remaining real or nonreal reciprocal pair gives hyperbolicity or irrational ellipticity.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Use [GE-X-symplecticReturn](GE-X-symplecticReturn.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:153-159.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.multiplier_power` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Iteration.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.nonresonant_of_simple` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:51` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.return_dichotomy` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:59` at `836d63c`.

## Open issues



## Review log
