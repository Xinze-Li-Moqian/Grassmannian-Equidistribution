---
id: GE-S1-nonpositive
kind: step
status: statement-specified
source: "§1 sec:intro (overleaf/sections/01-introduction.tex:1) · paper/sections/01-introduction.tex:102-113"
package: special
statement_inputs: [GE-D1-admissible, GE-D4-chi, GE-D1-projected]
proof_inputs: [GE-L2.2, GE-S3-project]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
---

# GE-S1-nonpositive: Base rigidity from ergodicity in nonpositive curvature

## Statement

On a closed nonpositively curved surface of negative Euler characteristic, apply RHW ergodicity and Han uniqueness on the oriented surface. Lift when necessary and deduce the cumulative assertion.

For every such metric, P_g={m_g} and every base-equidistributed sequence is Grassmannian-equidistributed.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D4-chi](GE-D4-chi.md), [GE-D1-projected](GE-D1-projected.md).

## Proof

Outline. Reference argument (paper/sections/01-introduction.tex:102–117).

~~~tex
Katok, Knieper and Weiss \cite[Conjecture~3]{KKW} asked whether
Liouville measure is the only invariant probability projecting to
normalized volume on a compact negatively curved manifold.
Han \cite[Theorem~1.1]{Han} proved this in dimension two, more
generally on connected complete oriented surfaces of finite area
with ergodic Liouville measure. No symmetry under velocity reversal
is needed in his theorem. Together with the ergodicity theorem of
Rodriguez Hertz, Rodriguez Hertz and Wu \cite[Theorem~1.1]{RHW}, this
gives uniqueness on closed surfaces of nonpositive curvature and
negative Euler characteristic, by passage to the orientation cover
when necessary. In these cases every base-equidistributed sequence
satisfies \eqref{eq:grassmannian}. Theorem~\ref{thm:rigidity} below
uses reversal symmetry, automatic for the measures associated with
tangent lines. It makes the first angular Fourier mode vanish, a
property we use in the transport equation. We make no ergodicity
assumption.
~~~

Use [GE-L2.2](GE-L2.2.md), [GE-S3-project](GE-S3-project.md) for this implication. The detailed argument is located at paper/sections/01-introduction.tex:102-113.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues

- [doubt] The two introductory literature inputs Han and RHW are unregistered. This route addresses only the stated curvature case.

## Review log
