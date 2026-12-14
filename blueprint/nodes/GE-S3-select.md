---
id: GE-S3-select
kind: step
status: statement-frozen
source: "§3 prop:density (overleaf/sections/03-conjugate-points.tex:112) · paper/sections/03-conjugate-points.tex:208-227"
package: density
statement_inputs: [GE-D1-region, GE-D2-index, GE-D2-KS, GE-D2-jet, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D2-radial]
proof_inputs: [GE-S3-baire, GE-S1-generic, GE-C3.2, GE-T2.11, GE-L2.12, GE-L2.3, GE-S2-closed, GE-S3-selectJets]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.selectPrimeMark
lean_module: GrassmannianYangyang.Frozen.Paper.SelectPrimeMark
lean_fingerprint: n1:0000000030ecbc6e
---

# GE-S3-select: Smooth generic selection with a fixed test

## Statement

In every nonempty relatively open set in C select a smooth metric with generic jets and transversality and a prime orbit with a negative compact test. Keep that test even when its support spans several periods.

The selected metric, periodic mark and single test can be chosen together in each such open set, with strict negativity stable in a C² neighborhood.

## Conventions

Write C for the open set of metrics with some conjugate points. The designated oriented surface is M when oriented and the connected orientation cover otherwise, always with the induced metric. A negative test means one fixed compactly supported smooth normal variation with strictly negative index.

For surface statements take M closed, connected and smooth of real dimension two. Select generic data on the original smooth surface. On the connected orientation cover use only the prescribed pullback.

See [GE-D1-region](GE-D1-region.md), [GE-D2-index](GE-D2-index.md), [GE-D2-KS](GE-D2-KS.md), [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:209–227).

~~~tex
Let $\mathcal U$ be a nonempty relatively open subset of $\mathcal C$.
By Section~\ref{sec:measures} it is open in $\Met^\infty(M)$,
a Baire space since it is an open subset of the Fr\'echet space of
smooth symmetric two-tensors. Choose $g_0\in\mathcal U$ in both the
residual set of Section~\ref{sec:inputs} and that of
\cite[Theorem~1.1]{LiStaffa}. The latter supplies a base-equidistributed
sequence, also for continuous tests by uniform approximation.

By Corollary~\ref{cor:negative} and \eqref{eq:index}, there are a
periodic unit vector $z$, a compact interval $[a,b]$ and
$f\in C_c^\infty((a,b))$ such that
\[
 \int_a^b\bigl(|f'(t)|^2-K_{g_0}(\gamma_z(t))f(t)^2\bigr)\,dt<0 .
\]
Keep $[a,b]$ and $f$ fixed. The inequality holds throughout a
neighborhood of $(g_0,z)$ in the $C^2$ metric and initial vector
topologies by Section~\ref{sec:measures}. The interval may span
several periods, and a parallel unit normal along it suffices even
for a one-sided geodesic.
~~~

Use [GE-S3-baire](GE-S3-baire.md), [GE-S1-generic](GE-S1-generic.md), [GE-C3.2](GE-C3.2.md), [GE-T2.11](GE-T2.11.md), [GE-L2.12](GE-L2.12.md), [GE-L2.3](GE-L2.3.md), [GE-S2-closed](GE-S2-closed.md) for this implication. The detailed argument is located at paper/sections/03-conjugate-points.tex:208-227.

## Lean correspondence

Relative to registered literature inputs.

- Import `GrassmannianEquidistribution.generic_negative_orbit` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Selection.lean:34` at `836d63c`.
- Import `GrassmannianEquidistribution.select_negative_orbit` from `formalization/GrassmannianEquidistribution/Paper/Section03/Proposition_3_5/Selection.lean:56` at `836d63c`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_139ee486ebd4 | scope: statement | verdict: pass | campaign/reviews/density-statement-v2.md
