---
id: GE-L2.12
kind: lemma
status: scaffold
source: "§2 lem:kupka-smale (overleaf/sections/02-preliminaries.tex:331) · overleaf/sections/02-preliminaries.tex:331-335 · paper/sections/02-preliminaries.tex:148-166"
package: dynamics
statement_inputs: [GE-D2-KS, GE-D2-jet]
proof_inputs: [GE-S2-spectrum]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-L2.12: Lemma 2.12 · Generic metrics are Kupka–Smale

## Statement

The metrics in the residual set of Theorem `thm:generic-dynamics` are Kupka--Smale.
Every periodic orbit is hyperbolic or irrationally elliptic, and every
iterate is nondegenerate.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-KS](GE-D2-KS.md), [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Use [GE-S2-spectrum](GE-S2-spectrum.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:148-166.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.lemma212` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:82` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.nondegenerate_of_simple` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:38` at `836d63c`.

## Open issues

- [note] Apply pointwise to the properties of the set in Theorem 2.11. Its residuality is used at metric selection.

## Review log
