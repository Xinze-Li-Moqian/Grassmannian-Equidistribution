---
id: GE-S6-GB
kind: theorem
status: scaffold
source: "paper/sections/06-conclusion.tex:7-9 · substitute Claire Burrin, Spectral theory of hyperbolic surfaces, ETH Spring 2021, §1.5 Theorem 6 p. 11"
package: conclusion
statement_inputs: [GE-D4-chi, GE-D1-area, GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
---

# GE-S6-GB: Gauss–Bonnet with the surface convention

## Statement

[Burrin, Theorem 6, p. 11](https://user.math.uzh.ch/burrin/download/spectral.pdf#page=11). “Let $M$ be a compact Riemannian surface. Then $\int_M K\,dA=2\pi\chi(M)$, where $\chi(M)$ is the Euler characteristic of $M$.”

For every smooth metric on M the integral of scalar curvature divided by two is 2πχ(M). Use an orientation cover or an unoriented form as necessary.

## Conventions

Checked PDF SHA-256 `df67fa9ff240385e832440847b021e16254867ea85cac49da106ef063555c49a`.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-area](GE-D1-area.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Substitute external input. The source invokes Gauss–Bonnet without a bibliography entry. Use the closed case, K = Scal/2 and the Euler characteristic from the finite CW model. The pinned libraries contain local ingredients, with no global bridge identified.

## Lean correspondence

New external obligation in the campaign. This extends the registry used by the older reductions.

## Open issues

- [doubt] Review the identification of the ordinary Euler characteristic with the chosen integer CW model and K with half the scalar curvature. The source invokes the theorem without a bibliography entry.

## Review log
