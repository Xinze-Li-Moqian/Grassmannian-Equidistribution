---
id: GE-X-swOperator
kind: theorem
status: statement-frozen
source: "paper/references.tex SW · arXiv 2302.02709v2 App. C p. 35"
package: literature
statement_inputs: [GE-D2-wave]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
external: true
lean_target: GrassmannianYangyang.externalWaveOperator
lean_module: GrassmannianYangyang.Frozen.Paper.ExternalWaveOperator
lean_fingerprint: n1:0000000080453d90
---

# GE-X-swOperator: Analytic differential operators

## Statement

> “If $P$ is a partial differential operator on $M$ with analytic coefficients and $Pu=f$, then $\mathrm{WF}_a(u)\subseteq\mathrm{WF}_a(f)\cup\mathrm{char}(P)$, where $\mathrm{char}(P)\subset T^*M\setminus0$ is the characteristic set of $P$, i.e. the zero set of the principal symbol of $P$.”

[Strohmaier–Witten, arXiv 2302.02709v2, Appendix C pp. 34–35, unnumbered differential-operator rule](https://arxiv.org/pdf/2302.02709v2#page=35). On every real-analytic manifold M, for any finite-order linear scalar differential operator P with analytic coefficients and u,f∈D′(M) satisfying Pu=f, WFₐ(u)⊆WFₐ(f)∪{(x,ξ)∈T*M∖0 : σₘ(P)(x,ξ)=0}, where m is the order of P.

## Conventions

Work in each analytic chart with scalar readings relative to coordinate volume. Write each multi-index as a word of constant coordinate directions. Transpose a summand by multiplying the test by its coefficient and then applying the negatives of the directional derivatives. The top-order symbol uses one factor i〈ξ,v〉 per letter. Upon changing chart, cotangent components transform by inverse transpose. Derivatives landing on the coordinate change below top order do not affect the characteristic set (Appendix C, pp. 34–35).

Use the analytic wavefront and real nonzero cotangent directions. In coordinates for P=∑a_α(x)∂^α the principal symbol is the homogeneous degree m sum ∑_{|α|=m}a_α(x)(iξ)^α. A common nonzero factor does not affect its zero set.

**Project application outside the stub.** Use GE-X-swCriterion to match local conventions. For f=0 the zero sequence gives empty analytic wavefront. For a vector field the characteristic equation reduces to ξ(Xₓ)=0.

Checked PDF SHA-256 `b04fe2d6e7f7b01f89daca0b2f125878fb6493dd25fb1e7919c09eafec1947cb`.

## Proof

Outline. This is a cited result with no proof in the campaign yet.

## Lean correspondence

New external obligation. No unconditional project declaration has been identified for the full statement.

## Open issues

None concerning the cited statement. The project application remains to be verified separately.

## Review log
- 2026-12-13 | reviewer: ctx_29d951274ecd | scope: statement | verdict: pass | campaign/reviews/literature-seven-statement-v2.md
