---
id: GE-S3-action
kind: step
status: statement-frozen
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:219-231"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: [GE-S3-resonance]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.zeroMeanDisplacement
lean_module: GrassmannianYangyang.Frozen.Paper.ZeroMeanDisplacement
lean_fingerprint: n1:0000000058beb428
---

# GE-S3-action: Radial displacement has a periodic primitive

## Statement

The area primitive extends over the disk. Exactness telescopes along all q steps, so the radial displacement on the closing graph has mean zero.

For every sufficiently large q and the resonance graph h, δ(θ)=S(θ,h(θ))−h(θ) has integral zero over one angular period.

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

Use [GE-S3-resonance](GE-S3-resonance.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:219-231.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.Elliptic.disk_primitive` from `formalization/GrassmannianEquidistribution/Analysis/Calculus/AreaPrimitive.lean:51` at `836d63c`.
- Import `GrassmannianEquidistribution.Elliptic.action_iterate` from `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Action.lean:28` at `836d63c`.
- Import `GrassmannianEquidistribution.Elliptic.action_derivative` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Action.lean:40` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_7b1d96c37203 | scope: statement | verdict: pass | campaign/reviews/cycles-bridges-statement-v1.md
