---
id: GE-S3-iterate
kind: step
status: statement-specified
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:199-213"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: [GE-S3-scale]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
---

# GE-S3-iterate: Uniform control of all prefixes

## Statement

From s∈[π/abs(b),5π/abs(b)] all prefixes up to q stay in a larger compact annulus. The q-step map differs in C¹ from (θ+qα+bs,s) by O(q^(-1/2)) for large q.

On ℝ×J, Φ_q^q=(θ+qα+bs,s)+O_{C¹}(q^(−1/2)), with every prefix in a fixed slightly larger annulus for sufficiently large q.|Reference argument (paper/sections/02-preliminaries.tex:199–213).@@@@~~~tex@@Start with $s\in J=[\pi/|b|,5\pi/|b

## Conventions

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. ]$ and take the estimate on a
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
~~~

Use [GE-S3-scale](GE-S3-scale.md) for this implication. The detailed argument is located at paper/sections/02-preliminaries.tex:199-213.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.Elliptic.twist_estimate` from `formalization/GrassmannianEquidistribution/Dynamics/Iteration/TwistEstimate.lean:52` at `836d63c`.
- Adapt `GrassmannianEquidistribution.uniform_iteration` from `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Uniform.lean:20` at `836d63c`.

## Open issues

- [doubt] The library proves sufficient uniform convergence via tangent steps, without requiring this particular rate.

## Review log
