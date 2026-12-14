---
id: GE-X-blpSzego
kind: theorem
status: statement-specified
source: "BLP Def. 2.3, (2.8), (4.1), arXiv 2301.07391v3 pp. 9, 16 · optional project input for the positive-mode argument"
package: literature
statement_inputs: [GE-D2-mode, GE-D1-liouville, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
external: true
lean_target: GrassmannianYangyang.externalSzegoCommutator
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalSzegoCommutator
---

# GE-X-blpSzego: BLP Def. 2.3, (2.8), (4.1), arXiv 2301.07391v3 pp. 9, 16

## Statement

[BLP, 2301.07391v3, Definition 2.3 and (2.8), p. 9, also (4.1), p. 16](https://arxiv.org/pdf/2301.07391v3#page=9)

> “The Szegő projector $S:L^2(SM)\to L^2(SM)$ is the $L^2$-orthogonal projector onto holomorphic functions, namely $S(\sum_k u_k)=\sum_{k\ge0}u_k$. We have the commutation formula: $[S,X]f=\eta_+ f_{-1}-\eta_- f_0$.”

Let (M,g) be a smooth closed oriented Riemannian surface, SM its unit tangent bundle, V the positive rotation generator and Ωₖ(x)=ker(V−ik) on smooth complex functions on SₓM (BLP pp. 7–8). Identify sections with their fibre evaluations on SM. For S the orthogonal projection onto the closed sum of degrees k≥0, every smooth f satisfies (SX−XS)f=η₊f₋₁−η₋f₀. In the distributional setting of Theorem 4.1, p. 16, if φ∈C∞(M), u∈D′(SM), every mode of u is smooth, and $(X+\pi^*\phi)u$ is smooth, [equation (4.1)](https://arxiv.org/pdf/2301.07391v3#page=16) gives $(X+\pi^*\phi)Su=S((X+\pi^*\phi)u)+\eta_-u_0-\eta_+u_{-1}$.

## Conventions

In bilinear test coordinates relative to Liouville probability read (X+π*φ)u on f as −u(Xf)+u((φ∘π)f). There is no complex conjugation of φ. Use [S,X]=SX−XS, so commuting X to the left gives η₋u₀−η₊u₋₁. The distributional draft requires smoothness of every mode and of (X+π*φ)u as in the application of (4.1) on p. 16. The smooth identity is (2.8) on p. 9.

Here X is the geodesic generator, H=[V,X], η±=(X∓iH)/2 and $\pi^*\phi$ denotes multiplication by the pullback from the base. The nonnegative-mode sum includes degree zero. In the proof of (4.1) all modes are smooth under condition (ii).

**Project application outside the stub.** GE-S2-Szego uses GE-S2-Fourier directly. The proof at overleaf/sections/02-preliminaries.tex:210–219 uses Fourier support. For an alternative derivation when Xu=0 and only u₀,u₁,u₋₁ are known smooth, use GE-S2-Fourier at index k to write η₋uₖ₊₁=−η₊uₖ₋₁. Propagate smoothness upward by elliptic regularity of η₋ on each mode and downward by that of η₊, starting with the known modes (BLP p. 8 after (2.6), p. 16 proof of Theorem 4.1, (iii)⇒(ii)). Only then use (4.1) with φ=0. Subtract u₀ to pass to strictly positive modes and transpose X with a minus sign on bilinear tests.

Checked PDF SHA-256 `897afa2d1b5176f5194d1662d98d43592178cf92311795536bd84e382e2cb774`.

See [GE-D2-mode](GE-D2-mode.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Keep this theorem as a separate open literature obligation. Check the cited scope and its precise application independently.

## Lean correspondence

The target for the distributional assertion requires smoothness of every mode and of the transport expression, as in the proof of (4.1). The historical predicate `External.BLPSzego` in `formalization/GrassmannianEquidistribution/Paper/External/BLP.lean:63` at `836d63c` assumes smoothness only in degrees 0 and ±1. It is a separate project consequence requiring the regularity argument above.

## Open issues

- [note] No current consumer. The implication from the low-mode hypotheses to all-mode regularity lies outside this stub.

## Review log
