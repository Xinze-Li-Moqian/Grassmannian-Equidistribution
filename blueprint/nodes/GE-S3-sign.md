---
id: GE-S3-sign
kind: step
status: scaffold
source: "§3 lem:support (overleaf/sections/03-conjugate-points.tex:3) · paper/sections/03-conjugate-points.tex:40-50"
package: support
statement_inputs: [GE-D2-mode]
proof_inputs: [GE-S3-regular, GE-S3-gap]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-sign: Pointwise vertical sign

## Statement

The imaginary derivative is at most −1/2 because csc²≥1 and the conditional mass is one. Extend to the entire smooth gap by positivity on tests.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Use [GE-S3-regular](GE-S3-regular.md), [GE-S3-gap](GE-S3-gap.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:40-50.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.vertical_im_le_on_gap` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/Vertical.lean:76` at `836d63c`.
- Import `GrassmannianEquidistribution.im_herglotz_derivative_le` from `formalization/GrassmannianEquidistribution/Paper/Section03/Lemma_3_1/GapDerivative.lean:95` at `836d63c`.

## Open issues



## Review log
