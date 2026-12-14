---
id: GE-S3-resonance
kind: step
status: statement-frozen
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:215-220"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: [GE-S3-iterate]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.resonanceGraph
lean_module: GrassmannianYangyang.Frozen.Paper.ResonanceGraph
lean_fingerprint: n1:00000000e60fc31a
---

# GE-S3-resonance: Periodic angular closing graph

## Statement

Choose p with signed phase error in [2π,4π]. The angular displacement equation has one smooth periodic graph h since the derivative in s has sign b and the endpoint values have opposite signs.

For each large q choose an integer p with 2π≤sgn(b)(2πp−qα)≤4π. The entire zero set of Θ−θ−2πp on ℝ×J is a single smooth periodic graph h, with Θ_s of sign b throughout.

## Conventions

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Reference argument (paper/sections/02-preliminaries.tex:215–231).

~~~tex
Choose $p\in\mathbb Z$ with
$2\pi\le\operatorname{sgn}(b)(2\pi p-q\alpha)\le4\pi$.
Then $\Theta-\theta-2\pi p$ has opposite signs at the endpoints of
$J$, and $\Theta_s=b+o(1)$. Its zero set in the strip is a smooth
$2\pi$-periodic graph $s=h(\theta)$. The radial displacement
$\delta(\theta)=S(\theta,h(\theta))-h(\theta)$ satisfies
\[
 \int_0^{2\pi}\delta(\theta)\,d\theta=0 .
\]
To see this, write $z=x+iy$. The form
$\lambda_q=s\,d\theta=q(x\,dy-y\,dx)/2$ extends over zero with
differential $q\,dx\wedge dy$. On a small disk mapped into the
chart by $\Phi$, the difference $\Phi^*\lambda_q-\lambda_q$ is closed by
area preservation and hence exact. All $q$ steps stay in this disk
for large $q$. Summing the pullbacks gives exactness for the
iterate on the annulus. On the graph the angle advances by $2\pi p$,
so the pullback difference there is $\delta(\theta)\,d\theta$.
~~~

Use [GE-S3-iterate](GE-S3-iterate.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:215-220.

## Lean correspondence

`periodic_zero_graph` assumes global periodicity and gives differentiability. Here periodicity holds on the strip and the graph must be smooth and unique. Adapt the radial arguments of `fixed_point_in_band` and `profile_has_twist` to the signed lifted angle in area coordinates.

- Adapt `GrassmannianEquidistribution.periodic_zero_graph` from `formalization/GrassmannianEquidistribution/Analysis/Calculus/PeriodicImplicit.lean:42` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.fixed_point_in_band` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Graph.lean:41` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.profile_has_twist` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Resonance.lean:71` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_82d0d730fc0b | scope: statement | verdict: pass | campaign/reviews/cycles-estimates-statement-v1.md
