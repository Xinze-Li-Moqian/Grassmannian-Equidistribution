---
id: GE-S2-spectrum
kind: step
status: accepted
source: "§2 lem:kupka-smale (overleaf/sections/02-preliminaries.tex:331) · overleaf/sections/02-preliminaries.tex:331-335 · paper/sections/02-preliminaries.tex:153-159"
package: dynamics
statement_inputs: [GE-D2-return, GE-D1-metric, GE-D1-orbit]
proof_inputs: [GE-X-symplecticReturn]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.simpleReturns_spectrum
lean_module: GrassmannianYangyang.Frozen.Paper.SimpleSpectrum
lean_fingerprint: n1:00000000ccf6b36b
provider_target: GrassmannianYangyang.Provider.simpleReturns_spectrum
provider_module: GrassmannianYangyang.Provider.Paper.SimpleSpectrum
layer: paper
---

# GE-S2-spectrum: Simple iterates rule out roots of unity

## Statement

A root of unity gives a power with a repeated multiplier 1 since the two multipliers have product one. The remaining real or nonreal reciprocal pair gives hyperbolicity or irrational ellipticity.

For a real symplectic plane map with simple spectrum for every positive power, no power has eigenvalue one. The original map is hyperbolic or irrationally elliptic.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Derive area preservation of the linearized Poincaré return on the two-dimensional transverse slice from [GE-X-symplecticReturn](GE-X-symplecticReturn.md) via the Option B flow-box bridge, deduce that distinct Floquet multipliers of any marked periodic orbit have product $1$, rule out the eigenvalue $1$ and hence every root of unity from simplicity at all positive iterates, and conclude the hyperbolic vs. irrationally elliptic dichotomy for every marked periodic orbit.

### Step 1: Reciprocal Floquet multipliers via area preservation

For any marked periodic orbit $\gamma$ of $g$ and any two distinct complex Floquet multipliers $z \neq w$ of $\gamma$, show $z w = 1$.

Justification: Combine the frozen external symplectic return [GE-X-symplecticReturn](GE-X-symplecticReturn.md) with the internal flow-box bridge (`Library.Dynamics.symplecticReturn_of_external`) to obtain a return chart $e$ at $(\gamma.\mathrm{point}, \gamma.\mathrm{period})$ whose linearized Poincaré return has determinant $1$ (`SmoothMetric.exists_area_return`), transfer `HasMultiplier` to `Planar.Multiplier` via `SmoothMetric.hasMultiplier_iff`, and apply `Planar.Multiplier.product` (`Provider.multiplier_product_eq_one`).

### Step 2: Simplicity excludes the eigenvalue $1$ and every root of unity

From simplicity (`hsim`) at every marked periodic orbit $\gamma$, deduce first that $1$ is never a multiplier of $\gamma$, and second that no multiplier $z$ of any $\gamma$ satisfies $z^n = 1$ for any $n > 0$.

Justification: If $1$ were a multiplier of $\gamma$, every multiplier $z \neq 1$ would satisfy $z \cdot 1 = 1$, a contradiction, forcing all multipliers to equal $1$ and contradicting the existence of two distinct multipliers $a \neq b$ (`Provider.nondegenerate_of_simple_orbit`). If $z^n = 1$ for some $n > 0$, the $n$-fold iterate $\gamma.\mathrm{iterate}(n)$ has multiplier $z^n = 1$ by `FlowCoordinates.return_power` and `Planar.Multiplier.pow` (`Provider.hasMultiplier_iterate`), contradicting nondegeneracy of $\gamma.\mathrm{iterate}(n)$ (`Provider.nonresonant_of_simple_returns`).

### Step 3: Hyperbolic vs. irrationally elliptic dichotomy

For each marked periodic orbit $\gamma$, show that either every multiplier satisfies $\|z\| \neq 1$ (hyperbolic), or every multiplier satisfies $\operatorname{Im}(z) \neq 0$, $\|z\| = 1$, and $z^n \neq 1$ for all $n > 0$ (irrationally elliptic).

Justification: If $\gamma$ is not hyperbolic, some multiplier $z$ has $\|z\| = 1$. Every multiplier $w$ then has $\|w\| = 1$ (trivially if $w = z$, and from $\|z\| \|w\| = \|z w\| = 1$ by Step 1 if $w \neq z$). Moreover $\operatorname{Im}(w) \neq 0$: otherwise $w \in \mathbb{R}$ and $\|w\| = 1$ would give $w^2 = 1$, contradicting Step 2 at $n = 2$ (`Provider.dichotomy_of_nonresonant`).

## Lean correspondence

Frozen statement `GrassmannianYangyang.simpleReturns_spectrum` in `GrassmannianYangyang.Frozen.Paper.SimpleSpectrum` (surface dimension hypothesis `[Fact (Module.finrank ℝ B = 2)]` per GE-D2-return advisory A1, quantifying over `MarkedOrbit g` per advisory A2), proved natively by `GrassmannianYangyang.Provider.simpleReturns_spectrum` in `GrassmannianYangyang.Provider.Paper.SimpleSpectrum` using `GrassmannianYangyang.Library.Dynamics.SymplecticFlowBox`, conditional only on the frozen external stub `GE-X-symplecticReturn` (`GrassmannianYangyang.externalSymplecticReturn`).

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_e16f155b6c8f | scope: statement | verdict: pass | campaign/reviews/dynamics-wave4-statement-v1.md
- 2026-12-13 | reviewer: ctx_8c1b23e801fc | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v1.md
- 2026-12-13 | reviewer: ctx_b12fab379210 | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v2.md
