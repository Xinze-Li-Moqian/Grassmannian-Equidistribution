---
id: GE-S2-abel
kind: step
status: scaffold
source: "§2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:222-233 · paper/sections/03-conjugate-points.tex:22-32"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-admissible]
proof_inputs: [GE-S2-disint]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-abel: Abel integral and limit

## Statement

For each probability conditional and 0<r<1 sum the geometric series under the integral. Rapid decay on tests yields distributional convergence as r tends up to one.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-admissible](GE-D1-admissible.md).

## Proof

Outline. Use [GE-S2-disint](GE-S2-disint.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:22-32.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.angular_abel_eq` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:67` at `836d63c`.
- Import `GrassmannianEquidistribution.angular_abel_pairing` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:76` at `836d63c`.
- Import `GrassmannianEquidistribution.angular_abel_limit` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Abel.lean:103` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.angular_abel_limit` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_7/Pairing.lean:68` at `836d63c`.

## Open issues



## Review log
