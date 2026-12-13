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
lean_target: GrassmannianYangyang.gaussBonnet
lean_module: GrassmannianYangyang.Frozen.Paper.GaussBonnet
---

# GE-S6-GB: Gauss–Bonnet with the surface convention

## Statement

[Burrin, Theorem 6, p. 11](https://user.math.uzh.ch/burrin/download/spectral.pdf#page=11). “Let $M$ be a compact Riemannian surface. Then $\int_M K\,dA=2\pi\chi(M)$, where $\chi(M)$ is the Euler characteristic of $M$.”

For every compact smooth Riemannian surface (M,g) without boundary, ∫_M K_g(x) dA_g(x)=2πχ(M), with the integer Euler characteristic mapped into ℝ.

## Conventions

Burrin §1.5, Theorem 6, p. 11, in the setting of closed surfaces. K_g is intrinsic Gaussian curvature with the hyperbolic plane of Example 16 having curvature −1. The measure is Riemannian area, without normalization. No curvature sign or constant-curvature hypothesis occurs in Theorem 6.

**Project application outside the stub.** Identify K_g with half the scalar curvature by the double trace in an orthonormal frame and identify ordinary χ with the finite CW count by Euler–Poincaré. If using only the oriented case, divide the formula on the orientation double cover by two after proving both scaling laws.

Checked PDF SHA-256 `df67fa9ff240385e832440847b021e16254867ea85cac49da106ef063555c49a`.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-area](GE-D1-area.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. In the double trace the two diagonal terms vanish and the two off-diagonal terms equal K by curvature symmetries. For the cover calculation lift a finite cell decomposition, or pull the covering back along a finite CW homotopy equivalence and use homotopy invariance. Each cell lifts twice.

On the orientation cover both total curvature and Euler characteristic double, so the oriented identity descends after division by two.

Substitute external input. The source invokes Gauss–Bonnet without a bibliography entry. Use the closed case, K = Scal/2 and the Euler characteristic from the finite CW model. The pinned libraries contain local ingredients, with no global bridge identified.

## Lean correspondence

New external obligation in the campaign. This extends the registry used by the older reductions.

## Open issues

The theorem is stated for compact Riemannian surfaces without specifying a CW model or scalar-curvature convention. Both identifications and existence of the finite CW model remain internal.

## Review log
