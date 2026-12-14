---
id: GE-S3-scale
kind: step
status: statement-frozen
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:183-197"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.annularScaling
lean_module: GrassmannianYangyang.Frozen.Paper.AnnularScaling
lean_fingerprint: n1:000000002eff427d
---

# GE-S3-scale: Cubic normal form and rescaling

## Statement

For nonzero twist b the map on a fixed positive s-annulus in z=√(2s/q) exp(iθ) is (θ+α+bs/q,s) up to a C¹ error O(q^(-3/2)), uniformly on the annulus.

For each fixed compact interval of positive s the lifted map is (θ+α+bs/q,s)+O_{C¹}(q^(−3/2)).

## Conventions

Use the smooth source germ. The C¹ norm includes both real derivatives in (θ,s), with the lift fixed by proximity to θ+α.

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Bound the fourth derivative on a closed disk and apply Taylor to E and DE. On a fixed w-annulus, √q E(w/√q) and its derivative DE(w/√q) are bounded by Cq^(−3/2). Divide by the nonvanishing model output before taking the local argument near 1. The argument and squared-radius maps have bounded first and second derivatives there on compact sets, giving the same C¹ order.

Reference argument (paper/sections/02-preliminaries.tex:183–197).

~~~tex
In area coordinates centered at the fixed point the cubic Birkhoff
normal form \cite[(3)--(4)]{Contreras} reads
\[
 \Phi(z)=e^{i(\alpha+b|z|^2/2)}z+E(z),\qquad
 b\ne0,\qquad E(z)=O(|z|^4),\quad DE(z)=O(|z|^3).
\]
For a large positive integer $q$ write $z=\sqrt{2s/q}\,e^{i\theta}$.
On a fixed compact interval of positive $s$, choose the angular lift
close to $\theta+\alpha$. The map in these coordinates satisfies
\[
 \Phi_q(\theta,s)=(\theta+\alpha+bs/q,s)+O_{C^1}(q^{-3/2}).
\]
Indeed, in $w=\sqrt q\,z$ the remainder $\sqrt q\,E(w/\sqrt q)$
and its first derivatives are of this order. The polar coordinate
change now takes place on a fixed annulus away from zero.
~~~

The source argument is located at paper/sections/02-preliminaries.tex:183-197.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.scaled_tangent_error` from `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Rescaling.lean:48` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.rescaled_twist` from `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Twist.lean:64` at `836d63c`.

## Open issues

The quantitative estimate requires this smooth Taylor step beyond qualitative jet flatness.

## Review log
- 2026-12-13 | reviewer: ctx_82d0d730fc0b | scope: statement | verdict: pass | campaign/reviews/cycles-estimates-statement-v1.md
