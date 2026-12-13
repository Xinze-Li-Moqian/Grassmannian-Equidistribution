---
id: GE-D2-mode
kind: definition
status: statement-specified
source: "§2 eq:fourier (overleaf/sections/02-preliminaries.tex:158) · overleaf/sections/02-preliminaries.tex:141-158 · overleaf/sections/02-preliminaries.tex:242-243 · paper/sections/02-preliminaries.tex:89-104"
package: fourier
statement_inputs: [GE-D1-liouville, GE-D1-flow, GE-D1-angle]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-D2-mode: Vertical modes and scalar distributions

## Statement

Use scalar distributions relative to Liouville probability. Modes satisfy Vuₖ=ik uₖ. Bilinear pairing sends k to −k on tests. Singular support is the complement of the largest smooth locus.

For each k∈ℤ project a smooth f by (2π)⁻¹∫₀²π f(R_θ z)e^(−ikθ)dθ. For distributions set ⟨u_k,φ⟩=⟨u,φ_{−k}⟩. Relative to m_g a measure ν acts by φ↦∫φ dν.

## Conventions

In the angular setting M is oriented and V generates positive rotation. In analytic charts take covectors in the punctured real cotangent bundle.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-angle](GE-D1-angle.md).

## Proof

Outline. Definition only. Check the stated convention and its consumer operations before freezing.

## Lean correspondence

Definition available in the existing library.

- Import `GrassmannianEquidistribution.Surface.HasMode` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:42` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.IsDistribution` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Functional.lean:52` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.WeakFirstIntegral` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:64` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.dualMode` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean:41` at `836d63c`.
- Import `GrassmannianEquidistribution.Surface.singularSupport` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:78` at `836d63c`.

## Open issues



## Review log
