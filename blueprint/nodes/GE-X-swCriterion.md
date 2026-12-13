---
id: GE-X-swCriterion
kind: theorem
status: statement-specified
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
---

# GE-X-swCriterion: Analytic wavefront criterion

## Statement

> “A vector $(x_0,\xi_0)\in\mathbb R^d\times\mathbb R^d\setminus\{0\}$ is not in the analytic wavefront set if and only if the following holds: there exists an open neighborhood $O$ of $x_0$, an open conic neighborhood $\Gamma$ of $\xi_0$, and a bounded sequence $u_n$ of distributions with compact support that equals to $u$ in $O$ such that for some $C>0$ we have $|\xi|^n\|\widehat u_n(\xi)\|\le C(C(n+1))^n$, for all $\xi\in\Gamma$.”

In a chart, $(x_0,\xi_0)$ with $\xi_0\ne0$ is outside the analytic wavefront exactly if some neighborhood $O$ of $x_0$, conic open neighborhood $\Gamma$ of $\xi_0$ and bounded sequence $u_n\in\mathcal E'$ with $u_n=u$ on $O$ satisfy
$$|\xi|^n\|\widehat u_n(\xi)\|\le C(C(n+1))^n\quad(\xi\in\Gamma,\ n\ge1).$$
One may choose $u_n=\chi_nu$ with $\chi_n=1$ on $O$ and $|\partial^{\alpha+\beta}\chi_n|\le C_\alpha(C_\alpha(n+1))^{|\beta|}$. See [SW, Prop. B.2](https://arxiv.org/pdf/2302.02709v2#page=33).

## Conventions

Checked PDF SHA-256 `b04fe2d6e7f7b01f89daca0b2f125878fb6493dd25fb1e7919c09eafec1947cb`.

Use the stated source normalization. Any application to the surface is a separate step.

## Proof

Outline. This is a cited result with no proof in the campaign yet.

## Lean correspondence

New external obligation. No unconditional project declaration has been identified for the full statement.

## Open issues

## Review log
