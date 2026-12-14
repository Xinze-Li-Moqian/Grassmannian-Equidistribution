---
id: GE-S4-bigon
kind: step
status: statement-frozen
source: "§4 prop:angular (overleaf/sections/04-currents.tex:67) · paper/sections/04-currents.tex:266-272"
package: angular
statement_inputs: [GE-D1-region, GE-D1-flow, GE-D1-metric, GE-D1-sphere, GE-D1-base, GE-D4-chi]
proof_inputs: [GE-S4-min]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.uniqueCrossing
lean_module: GrassmannianYangyang.Frozen.Paper.UniqueCrossing
lean_fingerprint: n1:00000000f74043b0
---

# GE-S4-bigon: Uniqueness of a short crossing

## Statement

For 0<s<inj_g(M)/3 two forward s-segments have at most one transverse crossing by the normal-ball bigon argument. It determines the pair of lifts up to common deck action.

The assertion concerns interior transverse crossings of the two parametrized segments and excludes coincident tangential pieces.

## Conventions

For the crossing estimates let g∈N with χ(M)<0, ν finite, flow and reversal invariant with π∗ν=dA_g, and ν_x its conditional probabilities. Put J=∫_M∬|sin(θ−φ)|dν_x(θ)dν_x(φ)dA_g(x). Use 0<s<inj_g(M)/3 and K_ε=1_{d(x,y)<ε}/(πε²).

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D1-region](GE-D1-region.md).

## Proof

Outline. Reference argument (paper/sections/04-currents.tex:266–272).

~~~tex
Fix $0<s<\inj_g(M)/3$. Two forward geodesic segments of length
$s$ have at most one transverse crossing. Two crossings would give
a bigon of perimeter at most $2s$ contained in a normal ball and
hence lifting to a bigon in $\widetilde M$, contrary to uniqueness
of segments. Also, each segment is embedded. A crossing therefore
specifies a unique pair of intersecting lifts of the two segments
up to a common deck transformation, by lifting both at the crossing.
~~~

Use [GE-S4-min](GE-S4-min.md) for this implication. The detailed argument is located at paper/sections/04-currents.tex:266-272.

## Lean correspondence

Open. No complete provider identified for this scope.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_534e4deb1cf6 | scope: statement | verdict: fail | campaign/reviews/angular-statement-v1.md
- 2026-12-13 | reviewer: ctx_5850d6ea4704 | scope: statement | verdict: pass | campaign/reviews/angular-statement-v2.md
