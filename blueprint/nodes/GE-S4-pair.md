---
id: GE-S4-pair
kind: step
status: statement-specified
source: "§4 sec:currents (overleaf/sections/04-currents.tex:1) · paper/sections/04-currents.tex:52-57"
package: currents
statement_inputs: [GE-D4-intersection, GE-D2-cover]
proof_inputs: [GE-S4-domain, GE-S4-Bonahon]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S4-pair: Intersection descends

## Statement

The two translates of a domain give i_up(Jα,Jβ)=2i_down(α,β), so joint continuity, symmetry and bilinearity descend.

Thus i_M is jointly continuous, symmetric and bilinear for all downstairs currents, with J retaining the same measure on E.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-intersection](GE-D4-intersection.md), [GE-D2-cover](GE-D2-cover.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:52–57).

~~~tex
Thus $(w_n/2)c_n\to\alpha$. Also
\begin{equation}\label{eq:double-intersection}
 i_{\widehat M}(J\alpha,J\beta)=2i_M(\alpha,\beta)
\end{equation}
by taking two translates of a fundamental domain. This gives the
assertions about the pairing downstairs.
~~~

Use [GE-S4-domain](GE-S4-domain.md), [GE-S4-Bonahon](GE-S4-Bonahon.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:52-57.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
