---
id: GE-S6-flat
kind: step
status: statement-frozen
source: "§6 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/06-conclusion.tex:8-13"
package: conclusion
statement_inputs: [GE-D1-metric]
proof_inputs: [GE-D5-conformal]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.existsNonflatMetricInNeighborhood
lean_module: GrassmannianYangyang.Frozen.Paper.NonflatMetricInNeighborhood
lean_fingerprint: n1:00000000b9092cac
---

# GE-S6-flat: Flat metrics have empty smooth interior

## Statement

Conformally perturb a flat metric by a smooth nonconstant f. The curvature is −ε exp(−2εf)Δf with Δ=div grad. Compact connectedness implies Δf is not identically zero and the perturbations tend smoothly to the original.

For every flat g and every neighborhood of g in the smooth topology there is a nonflat metric in that neighborhood.

## Conventions

In the metric-space application N is the closed locus without conjugate points, C its complement and O its interior. Residual means having meagre complement relative to the indicated space.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D5-conformal](GE-D5-conformal.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Reference argument (paper/sections/06-conclusion.tex:4–15).

~~~tex
Hopf's theorem \cite[p.~47]{Hopf} states that a closed surface
without conjugate points has nonpositive total curvature, with
equality only if its Gaussian curvature vanishes identically.
The nonorientable case also follows on the orientation cover.
By Gauss--Bonnet, $\mathcal N$ is empty if $\chi(M)>0$ and consists
of the flat metrics if $\chi(M)=0$. Flat metrics have empty smooth
interior. Indeed, for a smooth nonconstant $f$ and flat $g$, the
curvature of $e^{2\varepsilon f}g$ is
$-\varepsilon e^{-2\varepsilon f}\Delta_g f$, which is nonzero
somewhere for every $\varepsilon\ne0$. Thus $\mathcal O$ is empty
if $\chi(M)\ge0$. Section~\ref{sec:selection} proves the theorem in
all remaining cases.
~~~

The source argument is located at paper/sections/06-conclusion.tex:8-13.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.SmoothMetric.continuous_conformal_ray` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:68` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_602d5f6d18ac | scope: statement | verdict: pass | campaign/reviews/conclusion-eight-statements.md
