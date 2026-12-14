---
id: GE-S6-convex
kind: step
status: statement-frozen
source: "§6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · paper/sections/06-conclusion.tex:79-88"
package: special
statement_inputs: [GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.orbitBlocks
lean_module: GrassmannianYangyang.Frozen.Paper.OrbitBlocks
lean_fingerprint: n1:00000000b4ca8332
---

# GE-S6-convex: Equally weighted orbit blocks

## Statement

For any finite list of continuous tests on the compact quotient, invariance and finite convex approximation give a mean of k≥3 length-L time averages, allowing repetitions, within any prescribed positive tolerance.

For each L>0 and ε>0 one can choose k≥3 and k points with the mean of the L-time averages within ε of the invariant integral for each test.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:79–88).

~~~tex
By \cite[Section~6.1, Corollary~6.4]{GR} the quotient has periodic
specification. We explain why this gives approximation of the image
of $m_g$ by single periodic probabilities. Fix finitely many
continuous tests, a shadowing tolerance $\delta$ and a corresponding
transition time $T>\delta$. By invariance the desired integrals
are the mean of the vectors of time averages over intervals of
length $L$, with initial point distributed according to the image
of $m_g$. Approximate this mean by an equally weighted average of
$k\ge3$ such vectors, using compactness and rational approximation
of finite convex weights, with repetitions allowed.
~~~

The source argument is located at paper/sections/06-conclusion.tex:79-88.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_b81aa6c7ee1f | scope: statement | verdict: pass | campaign/reviews/special-leaves-statement-v1.md
