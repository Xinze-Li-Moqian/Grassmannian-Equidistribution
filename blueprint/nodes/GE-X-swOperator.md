---
id: GE-X-swOperator
kind: theorem
status: statement-specified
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
---

# GE-X-swOperator: Analytic differential operators

## Statement

> “If $P$ is a partial differential operator on $M$ with analytic coefficients and $Pu=f$, then $\mathrm{WF}_a(u)\subseteq\mathrm{WF}_a(f)\cup\mathrm{char}(P)$, where $\mathrm{char}(P)\subset T^*M\setminus0$ is the characteristic set of $P$, i.e. the zero set of the principal symbol of $P$.”

For analytic coefficients and $Pu=f$ the [Appendix C rule](https://arxiv.org/pdf/2302.02709v2#page=35) is
$$\mathrm{WF}_A(u)\subseteq\mathrm{WF}_A(f)\cup\operatorname{char}(P),\qquad
\operatorname{char}(P)=\{(x,\xi)\in T^*M\setminus0:\sigma_P(x,\xi)=0\}.$$
Take $f=0$ for the general homogeneous clause. The strict GE-S2-WF-X proof already handles transport.

## Conventions

Checked PDF SHA-256 `b04fe2d6e7f7b01f89daca0b2f125878fb6493dd25fb1e7919c09eafec1947cb`.

Use the stated source normalization. Any application to the surface is a separate step.

## Proof

Outline. This is a cited result with no proof in the campaign yet.

## Lean correspondence

New external obligation. No unconditional project declaration has been identified for the full statement.

## Open issues

## Review log
