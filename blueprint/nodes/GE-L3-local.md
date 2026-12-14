---
id: GE-L3-local
kind: lemma
status: statement-frozen
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · overleaf/sections/03-conjugate-points.tex:101-109 · paper/sections/02-preliminaries.tex:168-171 · paper/sections/02-preliminaries.tex:173-247"
package: cycles
statement_inputs: [GE-D2-jet, GE-D2-return]
proof_inputs: [GE-S3-trace]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.localHyperbolicCycle
lean_module: GrassmannianYangyang.Frozen.Paper.LocalHyperbolicCycle
lean_fingerprint: n1:00000000bd02de50
---

# GE-L3-local: Local lemma · Hyperbolic cycles near an elliptic point

## Statement

Let $\Phi$ be a smooth area-preserving local diffeomorphism of a
surface with an irrational elliptic fixed point and nonzero first
Birkhoff coefficient there. Suppose that whenever $\Phi^q(w)=w$
with $q\ge1$ and the cycle stays in the chart, $D_w\Phi^q$ has no
eigenvalue $1$. Then every neighborhood of the fixed point contains
an entire hyperbolic cycle of $\Phi$ distinct from the fixed point.

## Conventions

Use exactly the elliptic normal-form clause of GE-D2-jet, in a smooth area chart with Φ(z)=exp(i(α+b|z|²/2))z+E(z), b≠0, and vanishing Taylor coefficients of E through order three. Irrationality implies the required order-four nonresonance.

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md), [GE-D2-return](GE-D2-return.md).

## Proof

Outline. Shrink the area chart about zero so the map is defined there and takes values in the coordinate patch. Evaluating Φ* (dx∧dy)=dx∧dy on the coordinate basis gives det DΦ=1 throughout this disk. For Contreras’s cubic normal form in turns a+β|z|² (via GE-D2-jet) the planar phase is α+(b/2)|z|² with α=2πa and b=4πβ. Subtract the smooth exponential model and apply Taylor bounds on a smaller closed disk to the remainder and its first derivative. Require Φʲ(w) inside the disk for 0≤j<q and test DΦᑫ at the given q even for repeated cycles (paper/sections/02-preliminaries.tex:173–197 and Contreras (3)–(4), p. 768).

The chart and remainder are supplied by that clause. For each large q choose p as in the source. The mean-zero identity ∫₀²π δ(θ)dθ=0 from GE-S3-action, used through GE-S3-trace, makes A(θ)=∫₀^θ δ(t)dt periodic. Minimize sgn(b)A on the circle. At the minimum δ=0 and sgn(b)δ′≥0. Nondegeneracy makes the inequality strict by the determinant identity, so Θₛδ′>0. The cycle shrinks by GE-S3-trace.

Reference argument (paper/sections/02-preliminaries.tex:183–246).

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

Start with $s\in J=[\pi/|b|,5\pi/|b|]$ and take the estimate on a
slightly larger compact interval in $(0,\infty)$. Up to a first
exit and for at most $q$ steps, the total change of $s$ is bounded
by $Cq^{-1/2}$, precluding exit for large $q$. On the starting strip,
\[
 (\Theta,S)=\Phi_q^q(\theta,s)
     =(\theta+q\alpha+bs,s)+O_{C^1}(q^{-1/2}).
\]
In fact the affine part has constant derivative
$A=\left(\begin{smallmatrix}1&b/q\\0&1\end{smallmatrix}\right)$.
Products of up to $q$ step derivatives and the corresponding powers
of $A$ have norm at most $(1+C/q)^q$. Summing the step errors
transported by powers of $A$ gives the bound on values. Telescoping
the derivative product against $A^q$ gives the same bound on
derivatives.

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

Apply the signed primitive argument to produce a cycle in a shrinking annulus. The strict trace inequality gives hyperbolicity, and the prefix bounds keep the whole cycle in the chosen chart.

## Lean correspondence

The uniform radius estimate for every sufficiently large q and the strict signed trace bound replace the limiting phase argument and the multiplier conclusion. Pass to the absolute trace in the frozen target.

- Adapt `GrassmannianEquidistribution.Elliptic.hyperbolic_cycles` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:89` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Elliptic.small_cycle` from `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:25` at `836d63c`.

## Open issues

The generic jet supplier must deliver this chart convention. No independent normal-form theorem is assumed inside the local argument.

## Review log
- 2026-12-13 | reviewer: ctx_7b1d96c37203 | scope: statement | verdict: pass | campaign/reviews/cycles-bridges-statement-v1.md
