---
id: GE-S6-quotient
kind: step
status: statement-specified
source: "§6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · paper/sections/06-conclusion.tex:48-61"
package: special
statement_inputs: [GE-D4-chi, GE-D1-flow]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
---

# GE-S6-quotient: No-focal-points quotient

## Statement

For a fixed oriented no-focal-points surface with χ<0 use a compact time-preserving expansive mixing quotient with local product structure. Its fibres arise from transverse intervals of parallel vectors in maximal flat strips, or are singletons.

For each such metric there exists a continuous surjection q from the unit bundle to this compact metric flow, intertwining all times.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:50–61).

~~~tex
We justify the assertion in Section~\ref{sec:previous} for a fixed
metric without focal points on a closed surface with $\chi(M)<0$.
Assume first that $M$ is oriented, so its genus is greater than one.
Gelfert and Ruggiero \cite[Theorem~A and Theorem~5.1(i),(iv),(vii)]{GR}
construct a time-preserving quotient of the geodesic flow which is
expansive and topologically mixing and has local product structure
on a compact metric space.

The fibers of the quotient are singletons or compact intervals.
Indeed, by \cite[Theorem~3.2, Lemmas~3.4--3.5 and Definition~4.1]{GR}
a nontrivial fiber is the projection of a transverse interval of
parallel vectors cut out by a horosphere in a maximal flat strip.
~~~

The source argument is located at paper/sections/06-conclusion.tex:48-61.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [doubt] GR arXiv 1703.07455v2, Thm. A, 5.1(i),(iv),(vii), 3.2, Lemmas 3.4–3.5 and Def. 4.1 are unregistered.

## Review log
