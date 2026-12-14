---
id: GE-S3-trace
kind: step
status: statement-frozen
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:233-246"
package: cycles
statement_inputs: [GE-D2-return]
proof_inputs: [GE-S3-scale, GE-S3-iterate, GE-S3-resonance, GE-S3-action]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.positiveTrace
lean_module: GrassmannianYangyang.Frozen.Paper.PositiveTrace
lean_fingerprint: n1:000000004aa55092
---

# GE-S3-trace: Sign of a nondegenerate crossing

## Statement

The determinant of the iterate minus identity is −Θₛδ′. At a crossing with negative determinant the trace exceeds two. Nondegeneracy and a signed extremum of the primitive supply this sign. Hyperbolicity descends to the least period.

For every sufficiently large q there exists a closing point with trace greater than two for the qth derivative return, and all points of its cycle have radius O(q^(−1/2)).

## Conventions

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Reference argument (paper/sections/02-preliminaries.tex:233–246).

~~~tex
At a zero of $\delta$ the iterate fixes the point modulo $2\pi$.
Differentiating along the graph gives
$\Theta_\theta-1=-\Theta_s h'$ and
$\delta'=S_\theta+(S_s-1)h'$. Since the iterate preserves $ds\wedge d\theta$,
\[
 2-\operatorname{tr}(D \Phi_q^q)=\det(D \Phi_q^q-I)
     =-\Theta_s\,\delta'(\theta).
\]
Nondegeneracy excludes $\delta\equiv0$ and makes every zero simple.
The mean-zero identity therefore gives crossings of both signs.
Since $\Theta_s$ has constant sign, at one crossing the determinant
is negative and the trace exceeds two. The least-period return is
hyperbolic as well, since a power of its derivative is hyperbolic.
The entire cycle lies at distance $O(q^{-1/2})$ from the origin.
~~~

Use [GE-S3-action](GE-S3-action.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:233-246.

## Lean correspondence

Adapt `crossing_identity` and `action_minimum` from radii to the lifted angular equation and the periodic primitive of signed area displacement. `derivative_hyperbolic` excludes unit-modulus multipliers. Here the conclusion requires trace strictly above two for every sufficiently large q.

- Adapt `GrassmannianEquidistribution.Elliptic.crossing_identity` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:47` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.action_minimum` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Action.lean:51` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.derivative_hyperbolic` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:28` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_82d0d730fc0b | scope: statement | verdict: pass | campaign/reviews/cycles-estimates-statement-v1.md
