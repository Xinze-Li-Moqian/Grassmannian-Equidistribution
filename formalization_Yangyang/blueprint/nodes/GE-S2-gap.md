---
id: GE-S2-gap
kind: step
status: scaffold
source: "§2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:233-237 · paper/sections/03-conjugate-points.tex:32-39"
package: fourier
statement_inputs: [GE-D2-mode]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
---

# GE-S2-gap: Kernel convergence away from the pole

## Statement

For J′ compactly inside J all angular derivatives converge uniformly on J′ times the complement of J by compact separation from the pole.

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. The source argument is located at paper/sections/03-conjugate-points.tex:32-39. Expansion is pending.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.uniform_herglotz_on_gap` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean:137` at `836d63c`.
- Adapt `GrassmannianEquidistribution.continuousAt_angularHerglotzDerivative` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean:107` at `836d63c`.

## Open issues

- [doubt] Check the full all-derivatives assertion separately from the first derivative needed in §3.

## Review log
