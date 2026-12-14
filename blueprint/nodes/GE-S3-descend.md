---
id: GE-S3-descend
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:324-329"
package: density
statement_inputs: [GE-D1-admissible, GE-D1-liouville, GE-D2-cover, GE-D1-metric, GE-D1-orbit, GE-D2-return, GE-D2-index, GE-D2-KS, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-P3.4, GE-L2.2]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.descendUniqueness
lean_module: GrassmannianYangyang.Frozen.Paper.DescendUniqueness
lean_fingerprint: n1:00000000d2882bf1
---

# GE-S3-descend: Analytic rigidity descends

## Statement

For a metric analytic on the chosen model with the marked property upstairs, push the unique lifted admissible probability back to obtain uniqueness downstairs.

If the induced analytic metric has a hyperbolic orbit with a negative test and a transverse homoclinic point off it, then P_g={m_g}.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-admissible](GE-D1-admissible.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D2-cover](GE-D2-cover.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:324–328).

~~~tex
Proposition~\ref{prop:analytic} gives uniqueness on the oriented
surface. In the double cover case, the probability lift of every
$\mu\in\mathcal P_g$ from Section~\ref{sec:measures} must therefore
equal $m_{\widehat g}$. Pushing down gives $\mu=m_g$. Thus
$g\in\mathcal U$ and $\mathcal P_g=\{m_g\}$.
~~~

Use [GE-P3.4](GE-P3.4.md), [GE-L2.2](GE-L2.2.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:324-329.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.rigidity_of_marked` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Analytic.lean:37` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_630f15fb4d26 | scope: statement | verdict: pass | campaign/reviews/density-statement-v1.md
