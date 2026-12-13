---
id: GE-S2-Fourier
kind: step
status: scaffold
source: "§2 eq:fourier (overleaf/sections/02-preliminaries.tex:158) · overleaf/sections/02-preliminaries.tex:146-165 · paper/sections/02-preliminaries.tex:89-100"
package: fourier
statement_inputs: [GE-D2-mode, GE-D1-flow]
proof_inputs: [GE-S2-frame, GE-X-blpSmoothProjection, GE-X-blpExpansion]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-Fourier: Raising and lowering transport

## Statement

With η±=(X∓iH)/2, η± maps degree k to k±1 and (Xu)ₖ=η₊uₖ₋₁+η₋uₖ₊₁ for every integer k. Test the bracket identity against single modes.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Use [GE-S2-frame](GE-S2-frame.md), [GE-X-blpSmoothProjection](GE-X-blpSmoothProjection.md), [GE-X-blpExpansion](GE-X-blpExpansion.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:89-100.

## Lean correspondence

The convention is the one used for the direct reconstruction step GE-S2-Szego, including degree zero.

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.Surface.dualMode_turn` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Projection.lean:51` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Surface.flowDerivative` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Fourier/Transport.lean:56` at `836d63c`.

## Open issues

- [doubt] The general mode recurrence needs its own interface. The positive-mode proof uses the registered Szegő specialization.

## Review log
