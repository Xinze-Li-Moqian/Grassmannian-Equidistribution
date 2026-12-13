---
id: GE-S2-Szego
kind: step
status: scaffold
source: "§2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:205-220 · paper/sections/02-preliminaries.tex:118-134"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-liouville]
proof_inputs: [GE-X-blpSmoothProjection, GE-X-blpExpansion, GE-X-blpSzego, GE-X-liouville]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-Szego: Reconstruction and invariant positive part

## Statement

A real invariant u with modes 1 and 0 in degrees 0 and 1 respectively admits F=1+2Σₖ₊uₖ with Re F=u, XF=0 and the same low modes. Use u₋₁=0 and the invariant constant term.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Use [GE-X-blpSmoothProjection](GE-X-blpSmoothProjection.md), [GE-X-blpExpansion](GE-X-blpExpansion.md), [GE-X-blpSzego](GE-X-blpSzego.md), [GE-X-liouville](GE-X-liouville.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:118-134.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.SmoothMetric.positive_modes` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Proof.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.negative_first_zero` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Szego.lean:51` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.IsSzego.reconstruct` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Szego.lean:79` at `836d63c`.

## Open issues



## Review log
