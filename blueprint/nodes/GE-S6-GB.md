---
id: GE-S6-GB
kind: theorem
status: statement-frozen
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
lean_fingerprint: n1:00000000393dccdc
---

# GE-S6-GB: Gauss–Bonnet with the surface convention

## Statement

[Burrin, Theorem 6, p. 11](https://user.math.uzh.ch/burrin/download/spectral.pdf#page=11). “Let $M$ be a compact Riemannian surface. Then $\int_M K\,dA=2\pi\chi(M)$, where $\chi(M)$ is the Euler characteristic of $M$.”

For every closed connected smooth Riemannian surface (M,g), possibly nonorientable, ∫_M K_g(x) dA_g(x)=2πχ(M), with K_g(x)=g.scalarCurvature(x)/2 and the integer Euler characteristic mapped into ℝ.

## Conventions

Burrin’s Definition 11 (p. 9) uses second countable connected Hausdorff manifolds locally modeled on open subsets of Euclidean space. Definition 14 (p. 10) adds a smooth atlas and the discussion immediately following includes the Klein bottle. Neither definition requires orientability. Theorem 6 (§1.5, p. 11) assumes a compact Riemannian surface. Theorem 7 on the same page explicitly restricts its classification to orientable surfaces. Thus Theorem 6 applies directly to either orientation type.

**Project normalization.** Use unnormalized Riemannian area and the intrinsic Gaussian curvature convention of GE-S6-Hopf, K_g(x)=g.scalarCurvature(x)/2. This gives curvature −1 on the hyperbolic plane of Example 16 (p. 11). The Euler characteristic is that of GE-D4-chi.

Checked PDF SHA-256 `df67fa9ff240385e832440847b021e16254867ea85cac49da106ef063555c49a`.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-area](GE-D1-area.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Apply Burrin, Theorem 6, p. 11, directly. For the normalization, the two diagonal terms in the scalar curvature trace vanish and each off-diagonal term equals Gaussian curvature by the curvature symmetries in an orthonormal frame. Euler–Poincaré identifies ordinary Euler characteristic with the alternating cell count of the finite CW model.

## Lean correspondence

New external obligation in the campaign. This extends the registry used by the older reductions.

## Open issues

- [note] The cited orientation-free formula requires no double-cover reduction. The scalar-curvature and finite CW conventions are project identifications.

## Review log
- 2026-12-13 | reviewer: ctx_e3df3afe28c6 | scope: statement | verdict: pass | campaign/reviews/conclusion-gauss-bonnet-statement.md
