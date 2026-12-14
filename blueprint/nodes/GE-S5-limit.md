---
id: GE-S5-limit
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:195-200"
package: selection
statement_inputs: [GE-D4-L, GE-D4-push, GE-D4-mass, GE-D2-radial, GE-D4-current, GE-D1-metric, GE-D1-region, GE-D1-sphere, GE-D1-base, GE-D1-area, GE-D1-flow, GE-D1-reverse]
proof_inputs: [GE-S5-diagonal, GE-L2.1, GE-L4.1, GE-P4.3]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.diagonalMeasureLimit
lean_module: GrassmannianYangyang.Frozen.Paper.DiagonalMeasureLimit
lean_fingerprint: n1:00000000022134dd
---

# GE-S5-limit: Every cluster equals unnormalized Liouville

## Statement

Bounded finite mass on the compact reference bundle gives weak subsequential compactness. Each limit inherits invariances, base area and C_g, forcing L_g by angular rigidity. Hence the full sequence converges.

Under the two simultaneous limits of the diagonal step, ν_m ⇀ L_g on the radially identified bundle.

## Conventions

Fix one reference metric r = g_* of paper/sections/02-preliminaries.tex:4 throughout. Push ν_m to S_rM by (x,v)↦(x,v/|v|_r), with no time change or Jacobian factor in this pushforward. Read the limit L_g on S_rM by the same rule. For current continuity use the actual h_m-laws before transport and test invariance by conjugating the flows on S_rM. Only after identifying the finite limit divide by the masses tending to A_g>0 to obtain the symmetrized probabilities (paper/sections/02-preliminaries.tex:4–24 and paper/sections/05-selection.tex:185–202).

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D4-L](GE-D4-L.md), [GE-D4-push](GE-D4-push.md), [GE-D4-mass](GE-D4-mass.md).

## Proof

Outline. Reference argument (paper/sections/05-selection.tex:195–200).

~~~tex
The bounded masses give weak subsequential compactness on $Y$.
Any limit $\nu$ is invariant for $g$ by \eqref{eq:invariance-limit},
is reversal symmetric and projects to $dA_g$.
Lemma~\ref{lem:current-continuity} and \eqref{eq:diagonal} give
$\mathcal C_g(\nu)=C_g$. Proposition~\ref{prop:angular} now forces
$\nu=L_g$. Thus the whole sequence converges to $L_g$.
~~~

Use GE-S5-diagonal and the finite-measure clause of GE-L2.1 to pass both invariances to the limit. Identify its current by GE-L4.1 and then the measure by GE-P4.3.

## Lean correspondence

Statement candidate `GrassmannianYangyang.diagonalMeasureLimit` in `GrassmannianYangyang.Frozen.Paper.DiagonalMeasureLimit`, aligning directly with frozen `GE-D4-push`, `GE-D4-L`, `GE-D4-mass`, `GE-D4-current`, `GE-L4.1`, and `GE-S5-normalize` (`FiniteMeasure` weak convergence on `UnitSphere r` and `(geodesicCurrents action).2` vague convergence on `Measure E`).

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
