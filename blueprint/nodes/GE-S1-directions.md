---
id: GE-S1-directions
kind: step
status: statement-frozen
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · paper/sections/01-introduction.tex:83-91 · audit/CLOSING_LEMMA.md:39-47"
package: closing
statement_inputs: [GE-D1-line, GE-D1-flow, GE-D1-reverse, GE-D1-metric, GE-D1-sphere, GE-D1-lines]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.denseDirections
lean_module: GrassmannianYangyang.Frozen.Paper.DenseDirections
lean_fingerprint: n1:000000002e62cc64
---

# GE-S1-directions: Density of periodic vectors

## Statement

Dense periodic lines imply dense periodic vectors, since the line projection is open and the reverse of a periodic vector is periodic.

At any fixed g, if the union of tangent line lifts of periodic orbits is dense in G₁(M), the periodic vectors are dense in S_gM.

## Conventions

These are auxiliary steps for the Overleaf closing corollary. Convergence of metrics and diffeomorphisms is smooth, and marked vectors converge in TM. A marked period is any positive return time.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-line](GE-D1-line.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-reverse](GE-D1-reverse.md).

## Proof

Outline. Map an arbitrary open set to the line quotient. Its inverse image is the union of the set and its reversal, and reversing a periodic vector preserves periodicity.

The source argument is located at audit/CLOSING_LEMMA.md:39-47.

## Lean correspondence

The hypothesis is density of the projected set of all periodic vectors. The proof must work without a chosen sequence or equidistribution.

- Adapt `GrassmannianEquidistribution.dense_periodic_of_dense_lines` from `formalization/GrassmannianEquidistribution/Paper/Section01/Corollary_1_2/Directions.lean:36` at `836d63c`.
- Adapt `GrassmannianEquidistribution.periodic_directions_of_grassmannian` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_1/Surfaces.lean:72` at `836d63c`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_f507c956cec4 | scope: statement | verdict: pass | campaign/reviews/closing-helpers-statement-v1.md
