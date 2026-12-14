---
id: GE-R6.2
kind: remark
status: statement-frozen
source: "§6 rem:torus (overleaf/sections/06-conclusion.tex:16) · overleaf/sections/06-conclusion.tex:16-19 · paper/sections/06-conclusion.tex:130-140"
package: special
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D4-chi, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S6-parallel]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.torusCounterexample
lean_module: GrassmannianYangyang.Frozen.Paper.TorusCounterexample
lean_fingerprint: n1:000000003c248652
---

# GE-R6.2: Remark 6.2 · Flat torus

## Statement

On a flat torus $(M,g)$, there exists $\mu\in\mathcal P_g$
with $\mu\ne \mathfrak{m}_{g}$.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:131–139).

~~~tex
On a flat torus, take normalized area times the probability giving
mass $1/2$ to each of two fixed opposite directions in a parallel
frame. This measure satisfies \eqref{eq:conditions} and differs from
$m_g$. Thus uniform base projection alone need not determine a
reversal-symmetric invariant probability. In negative Euler
characteristic, Proposition~\ref{prop:angular} uses both the base
projection and the endpoint current. This distinction is why the
selection argument for Theorem~\ref{thm:individual} seeks a
particular sequence.
~~~

Use [GE-S6-parallel](GE-S6-parallel.md) for this implication. The detailed argument is located at paper/sections/06-conclusion.tex:130-140.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_9540dcaf6b52 | scope: statement | verdict: pass | campaign/reviews/special-rigidity-statement-v1.md
