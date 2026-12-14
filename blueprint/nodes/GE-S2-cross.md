---
id: GE-S2-cross
kind: step
status: formalized
source: "§2 thm:homoclinic (overleaf/sections/02-preliminaries.tex:350) · overleaf/sections/02-preliminaries.tex:356-358 · paper/sections/02-preliminaries.tex:161-166 · paper/sections/03-conjugate-points.tex:261-265"
package: dynamics
statement_inputs: [GE-D2-KS, GE-D1-metric, GE-D1-orbit]
proof_inputs: [GE-T2.14, GE-D1-flow, GE-D1-sphere]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.homoclinicTransversality
lean_module: GrassmannianYangyang.Frozen.Paper.HomoclinicTransversality
lean_fingerprint: n1:00000000bbef2c6a
provider_target: GrassmannianYangyang.Provider.homoclinicTransversality
provider_module: GrassmannianYangyang.Provider.Paper.HomoclinicTransversality
layer: paper
---

# GE-S2-cross: Homoclinic transversality

## Statement

The off-orbit point belongs to both weak branches. Taking the same orbit twice in the Kupka–Smale condition gives a transverse intersection.

For a smooth Kupka–Smale metric on a closed oriented surface each hyperbolic periodic orbit has a transverse homoclinic point off the orbit.

## Conventions

A transverse return is taken near the prescribed period, including every positive multiple. Kupka–Smale requires no root-of-unity multipliers and transverse weak stable and unstable intersections even for the same hyperbolic orbit.

For surface statements take M closed, connected and smooth of real dimension two. All positive multiples count. Transversality includes the same hyperbolic orbit twice.

See [GE-D2-KS](GE-D2-KS.md).

## Proof

Outline. Apply Theorem 2.14 ([GE-T2.14](GE-T2.14.md)) to produce an off-orbit homoclinic point $q$ for the hyperbolic periodic orbit $\gamma$, and invoke the equal-orbit ($\Gamma = \Delta$) case of the Kupka–Smale transversality condition (`hk.2`) to conclude that the weak stable and unstable branches meet transversely at $q$.

### Step 1: Homoclinic point off the periodic orbit

Apply [GE-T2.14](GE-T2.14.md) (`GrassmannianYangyang.homoclinicPoint o g hk γ hh`) to obtain a point $q \in S^1 M \setminus \Phi.\mathrm{orbit}(\gamma.\mathrm{point})$ satisfying `Approaches g.flow γ.point q atTop` and `Approaches g.flow γ.point q atBot`.

Justification: All ambient and metric hypotheses of `GE-T2.14` match those of `GE-S2-cross` (`o`, `g`, `hk : KupkaSmale g`, `γ`, `hh : g.HyperbolicReturn γ.point γ.period`).

### Step 2: Transversality from the diagonal Kupka–Smale clause

Apply `hk.2 γ γ hh hh q hs hu` to obtain `g.transverse γ.point γ.point q`, and package `(q, hq, hs, hu, htrans)` as `g.HasTransverseHomoclinic γ.point`.

Justification: By [GE-D2-KS](GE-D2-KS.md), `KupkaSmale g` includes `g.TransverseIntersections` for every ordered pair of hyperbolic periodic orbits, including the diagonal pair $(\gamma, \gamma)$, and `g.HasTransverseHomoclinic γ.point` is the conjunction of off-orbit membership, forward/backward approach, and `g.transverse γ.point γ.point q`.

## Lean correspondence

Frozen statement `GrassmannianYangyang.homoclinicTransversality` in `GrassmannianYangyang.Frozen.Paper.HomoclinicTransversality` (with `[Fact (finrank ℝ B = 2)]` per GE-D2-return advisory A1 and `g.flow.PeriodicTrajectory` defeq to `MarkedOrbit g` per advisory A2), proved natively by `GrassmannianYangyang.Provider.homoclinicTransversality` in `GrassmannianYangyang.Provider.Paper.HomoclinicTransversality` directly from frozen `GE-T2.14` (`GrassmannianYangyang.homoclinicPoint`).

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_e16f155b6c8f | scope: statement | verdict: pass | campaign/reviews/dynamics-wave4-statement-v1.md
- 2026-12-13 | reviewer: ctx_8c1b23e801fc | scope: acceptance | verdict: pass | campaign/reviews/dynamics-acceptance-v1.md
