---
id: GE-D2-wave
kind: definition
status: statement-specified
source: "§2 lem:analytic-wavefront (overleaf/sections/02-preliminaries.tex:260) · overleaf/sections/02-preliminaries.tex:254-259 · paper/sections/02-preliminaries.tex:249-258"
package: fourier
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-D2-wave: Analytic wavefront convention

## Statement

Use nonzero cotangent directions, the negative Fourier phase and the bounded local sequence convention of SW B.2.

A pair (x,ξ), ξ≠0, is absent if there exist a neighborhood U of x, an open cone Γ containing ξ, a constant C>0 and a bounded sequence u_N in compactly supported distributions agreeing with u on U such that |η|ᴺ |û_N(η)|≤C(C(N+1))ᴺ for all η∈Γ and integers N≥1.

## Conventions

In the angular setting M is oriented and V generates positive rotation. In analytic charts take covectors in the punctured real cotangent bundle.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.Microlocal.IsAnalyticDirection` from `formalization/GrassmannianEquidistribution/Analysis/Distribution/WaveFrontSet/Analytic/Basic.lean:57` at `836d63c`.

## Open issues



## Review log
