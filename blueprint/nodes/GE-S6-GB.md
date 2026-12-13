---
id: GE-S6-GB
kind: theorem
status: statement-specified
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

In the surface normalization this is ∫_M K_g dA_g=2πχ(M) for every smooth g, including nonorientable M by passage to the double cover.

## Conventions

Use Gaussian curvature K=⟨R(e₁,e₂)e₂,e₁⟩ in an orthonormal frame with positive sphere curvature. Scalar curvature is the double trace in this convention. Ordinary χ is the alternating sum of rational Betti numbers, equal by Euler–Poincaré to the alternating cell count of any finite CW model in GE-D4-chi.

In the metric-space application N is the closed locus without conjugate points, C its complement and O its interior. Residual means having meagre complement relative to the indicated space.

Checked PDF SHA-256 `df67fa9ff240385e832440847b021e16254867ea85cac49da106ef063555c49a`.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-area](GE-D1-area.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. In the double trace the two diagonal terms vanish and the two off-diagonal terms equal K by curvature symmetries. For the cover calculation lift a finite cell decomposition, or pull the covering back along a finite CW homotopy equivalence and use homotopy invariance. Each cell lifts twice.

On the orientation cover both total curvature and Euler characteristic double, so the oriented identity descends after division by two.

Substitute external input. The source invokes Gauss–Bonnet without a bibliography entry. Use the closed case, K = Scal/2 and the Euler characteristic from the finite CW model. The pinned libraries contain local ingredients, with no global bridge identified.

## Lean correspondence

New external obligation in the campaign. This extends the registry used by the older reductions.

## Open issues

The cited theorem supplies only the Gaussian curvature identity. Derive the two convention conversions internally and obtain the finite CW model independently of this theorem.

## Review log
