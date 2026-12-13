---
id: GE-S2-Szego
kind: step
status: scaffold
source: "§2 lem:positive-modes (overleaf/sections/02-preliminaries.tex:167) · overleaf/sections/02-preliminaries.tex:205-220 · paper/sections/02-preliminaries.tex:118-134"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-liouville]
proof_inputs: [GE-S2-Fourier, GE-X-blpSmoothProjection, GE-X-blpExpansion, GE-X-liouville]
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

Outline. Follow Overleaf §2 lines 210–219. Reality gives $u_{-1}=0$ and $2u=F+\bar F$. By GE-S2-Fourier the constant mode of $F$ differentiates to zero and $F_1=0$, so $XF$ has only strictly positive modes. Its conjugate has only strictly negative modes. Their sum is zero by invariance, hence both vanish by uniqueness of the expansion.

## Lean correspondence

The older proof uses the optional Szegő input. Reuse its reconstruction lemmas and supply the mode argument above for invariance.

The direct proof uses smooth projection, Fourier reconstruction and invariance of the background density.

- Import `GrassmannianEquidistribution.SmoothMetric.positive_modes` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Proof.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.negative_first_zero` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Szego.lean:51` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.IsSzego.reconstruct` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Szego.lean:79` at `836d63c`.

## Open issues



## Review log
