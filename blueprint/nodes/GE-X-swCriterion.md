---
id: GE-X-swCriterion
kind: theorem
status: statement-frozen
source: "paper/references.tex SW · arXiv 2302.02709v2 §2.3 p. 9 and Prop. B.2 p. 33"
package: literature
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalWaveCriterion
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalWaveCriterion
lean_fingerprint: n1:00000000a69ac771
---

# GE-X-swCriterion: Analytic wavefront criterion

## Statement

> “A vector $(x_0,\xi_0)\in\mathbb R^d\times\mathbb R^d\setminus\{0\}$ is not in the analytic wavefront set if and only if the following holds: there exists an open neighborhood $O$ of $x_0$, an open conic neighborhood $\Gamma$ of $\xi_0$, and a bounded sequence $u_n$ of distributions with compact support that equals to $u$ in $O$ such that for some $C>0$ we have $|\xi|^n\|\widehat u_n(\xi)\|\le C(C(n+1))^n$, for all $\xi\in\Gamma$.”

[Strohmaier–Witten, arXiv 2302.02709v2, Appendix B pp. 32–33, Proposition B.2](https://arxiv.org/pdf/2302.02709v2#page=33). For any Hilbert space H, u∈D′(ℝᵈ;H), x₀∈ℝᵈ and nonzero ξ₀, (x₀,ξ₀)∉WFₐ(u) iff there exist an open O containing x₀, an open cone Γ in the punctured frequency space containing ξ₀ and invariant under all positive dilations, a bounded sequence uₙ∈E′(ℝᵈ;H) and C>0 such that for every integer n≥1, uₙ|O=u|O and |ξ|ⁿ‖ûₙ(ξ)‖≤C(C(n+1))ⁿ for all ξ∈Γ.

## Conventions

For a test of the source wavefront independent of the Fourier sequence, use Proposition B.1 (p. 32). Localize by χ=1 near x₀ and pair against χ(y) exp(−|ξ||x−y|²/2−i〈y−x,ξ〉). Require a bound C exp(−δ|ξ|) uniformly in a product of an open base neighborhood and an open frequency cone. Such products form a neighborhood basis after positive dilation. This is the regular-direction side of the comparison with Proposition B.2 (p. 33).

Use the analytic wavefront defined by the nonzero microsupport of the constant family (p. 32). Boundedness in E′ uses common compact support and uniform finite-order estimates. The Fourier transform on p. 4 has phase exp(−ix·ξ) and factor (2π)^(−d/2).

**Project application outside the stub.** Take H=ℂ and localize in an analytic chart. Absorb fixed Fourier constants into C. GE-D2-wave uses the criterion itself as a definition, so check equivalence before importing rules for the source wavefront.

Checked PDF SHA-256 `b04fe2d6e7f7b01f89daca0b2f125878fb6493dd25fb1e7919c09eafec1947cb`.

## Proof

Outline. This is a cited result with no proof in the campaign yet.

## Lean correspondence

New external obligation. No unconditional project declaration has been identified for the full statement.

## Open issues

The additional cutoff derivative display on p. 33 gives no explicit range for β. Do not import an all-orders bound for fixed n. Only the equivalence above is requested.

## Review log
- 2026-12-13 | reviewer: ctx_29d951274ecd | scope: statement | verdict: pass | campaign/reviews/literature-seven-statement-v2.md
