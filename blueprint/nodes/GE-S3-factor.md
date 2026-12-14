---
id: GE-S3-factor
kind: step
status: statement-frozen
source: "§3 prop:analytic (overleaf/sections/03-conjugate-points.tex:93) · paper/sections/03-conjugate-points.tex:181-193"
package: analytic
statement_inputs: []
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.zeroGerm
lean_module: GrassmannianYangyang.Frozen.Paper.ZeroGerm
lean_fingerprint: n1:00000000acb4f919
---

# GE-S3-factor: Analytic germ vanishes at accumulating crossings

## Statement

An analytic function vanishing on y=0 and on arcs crossing that axis transversely at distinct points tending to zero has zero germ. Divide by the least power of y and apply one-variable uniqueness to the remaining restriction.

For a complex-valued real-analytic germ at zero in ℝ², vanishing along y=0 and along arcs transverse at distinct (x_n,0)→0 implies the germ is zero.

## Conventions

Use analytic oriented angular charts on the closed real-analytic surface, V=∂θ and X the geodesic generator. For the wavefront bound u is invariant with expansion ∑_{k≥1}a_k(x)e^{ikθ} and coefficients uniformly bounded in L∞ on each compact base patch. WF_A excludes zero covectors.

Work in a real-analytic section with possibly complex values.

## Proof

Outline. Reference argument (paper/sections/03-conjugate-points.tex:176–192).

~~~tex
Take an analytic transverse section $\Sigma$ through $p\in\Gamma$.
Its local return is analytic by the implicit function theorem.
By the analytic stable manifold theorem
\cite[Theorem~3.1]{AbbondandoloMajer}, choose analytic coordinates
on $\Sigma$ with $p=(0,0)$ and the local stable curve given by
$y=0$. If the germ of $u|_\Sigma-c$ at $p$ is nonzero, its
convergent power series gives
\[
 u|_\Sigma(x,y)-c=y^m B(x,y),\qquad m\ge1,\qquad B(x,0)\not\equiv0 .
\]
Successive returns of the forward tail of the transverse homoclinic
give distinct points $(x_n,0)\to(0,0)$, $x_n\ne0$, at which global
unstable arcs cross the local stable curve transversely. Along each
arc $u=c$. Dividing by $y^m$ off the stable curve and taking the
limit at the crossing gives $B(x_n,0)=0$. This contradicts the
one-variable analytic identity theorem. The argument allows negative
multipliers and complex-valued $u$.
~~~

The source argument is located at paper/sections/03-conjugate-points.tex:181-193.

## Lean correspondence

Strict library implementation for the indicated claim or its stated specialization.

- Import `GrassmannianEquidistribution.analytic_constant_at_crossings` from `formalization/GrassmannianEquidistribution/Analysis/Analytic/TransverseZeros.lean:112` at `836d63c`.
- Import `GrassmannianEquidistribution.analytic_constant_at_graph` from `formalization/GrassmannianEquidistribution/Analysis/Analytic/GraphCrossings.lean:16` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_c76aff2037d2 | scope: statement | verdict: pass | campaign/reviews/analytic-bridges-statement-v1.md
