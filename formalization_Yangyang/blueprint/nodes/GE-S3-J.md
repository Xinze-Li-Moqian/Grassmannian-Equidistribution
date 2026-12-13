---
id: GE-S3-J
kind: step
status: scaffold
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:52-61"
package: support
statement_inputs: [GE-D2-index, GE-D1-admissible, GE-D2-mode]
proof_inputs: [GE-S3-sign, GE-L2.5, GE-L2.4]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-J: Positive global Jacobi contradiction

## Statement

The negative vertical derivative of Im F along the entire orbit solves the scalar Jacobi equation and is at least 1/2, contradicting the negative compact test.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-index](GE-D2-index.md), [GE-D1-admissible](GE-D1-admissible.md), [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Use [GE-S3-sign](GE-S3-sign.md), [GE-L2.5](GE-L2.5.md), [GE-L2.4](GE-L2.4.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:52-61.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.Surface.jacobi_on_regular_locus` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/StrongTransport.lean:78` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.lemma31_oriented` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Oriented.lean:38` at `836d63c`.

## Open issues



## Review log
