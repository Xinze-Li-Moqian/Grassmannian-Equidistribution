# Cycles readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Blueprint snapshot at `dd8ae4c9e05d50cc0d49db6d1796cdd770c6d786`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. The live checker queue was compared with the committed node metadata. This packet covers the whole package, including later dependent nodes. Ready entries show the checker stage, including sketch or proof work on frozen statements. Review and formal freeze remain separate.

**Ready (0/6)**  none

**Package blockers reported by checker**  GE-D2-jet, GE-D2-return

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

The strict disk theorem asks for nondegeneracy at the closing iterate, including nonprime returns, and controls every prefix within the chart. Its complex twist parameter is in radians per squared radius. The metric jet definition includes 2π in the phase. Check that conversion and the passage from the smooth local germ to the strict planar assumptions. Tau Ceti’s two-form predicate is related background. Equivalence to the planar determinant condition is unchecked.

The cross-package line includes both statement and proof inputs at frozen or later status. A frozen proof input can still lack a proof. Strict adaptations are leads for comparison. The declaration index also includes existing frozen targets where located.

Shared API for the package  1, 3, 8, 6, 32, 31

## GE-S3-action: Radial displacement has a periodic primitive

**statement-specified · v1 · off queue**

The area primitive extends over the disk. Exactness telescopes along all q steps, so the radial displacement on the closing graph has mean zero.

- Source  §3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:219-231
- Statement inputs  GE-D2-jet (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-jet
- Proof inputs  GE-S3-resonance (statement-specified, cycles)
- Frozen or accepted elsewhere  none
- External obligations  none
- API  2, 5, 21, 18, 19, 20

## GE-S3-iterate: Uniform control of all prefixes

**statement-specified · v1 · off queue**

From s∈[π/abs(b),5π/abs(b)] all prefixes up to q stay in a larger compact annulus. The q-step map differs in C¹ from (θ+qα+bs,s) by O(q^(-1/2)) for large q.

- Source  §3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:199-213
- Statement inputs  GE-D2-jet (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-jet
- Proof inputs  GE-S3-scale (statement-specified, cycles)
- Frozen or accepted elsewhere  none
- External obligations  none
- API  10, 11, 29, 18, 19, 20
- Node note  Use the quantitative argument here when claiming the source rate. Qualitative convergence suffices for the cycle application.

## GE-S3-resonance: Periodic angular closing graph

**statement-specified · v1 · off queue**

Choose p with signed phase error in [2π,4π]. The angular displacement equation has one smooth periodic graph h since the derivative in s has sign b and the endpoint values have opposite signs.

- Source  §3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:215-220
- Statement inputs  GE-D2-jet (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-jet
- Proof inputs  GE-S3-iterate (statement-specified, cycles)
- Frozen or accepted elsewhere  none
- External obligations  none
- API  4, 26, 30, 29, 18, 19, 20

## GE-S3-scale: Cubic normal form and rescaling

**statement-specified · v1 · off queue**

For nonzero twist b the map on a fixed positive s-annulus in z=√(2s/q) exp(iθ) is (θ+α+bs/q,s) up to a C¹ error O(q^(-3/2)), uniformly on the annulus.

- Source  §3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:183-197
- Statement inputs  GE-D2-jet (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-jet
- Proof inputs  none
- Frozen or accepted elsewhere  none
- External obligations  none
- API  7, 9, 29, 18, 19, 20
- Node note  The quantitative estimate requires this smooth Taylor step beyond qualitative jet flatness.

## GE-S3-trace: Sign of a nondegenerate crossing

**statement-specified · v1 · off queue**

The determinant of the iterate minus identity is −Θₛδ′. At a crossing with negative determinant the trace exceeds two. Nondegeneracy and a signed extremum of the primitive supply this sign. Hyperbolicity descends to the least period.

- Source  §3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:233-246
- Statement inputs  GE-D2-return (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-return
- Proof inputs  GE-S3-action (statement-specified, cycles)
- Frozen or accepted elsewhere  none
- External obligations  none
- API  25, 22, 24, 13, 14, 15, 16, 17, 12, 23

## GE-L3-local: Local lemma · Hyperbolic cycles near an elliptic point

**statement-specified · v1 · off queue**

Let $\Phi$ be a smooth area-preserving local diffeomorphism of a
surface with an irrational elliptic fixed point and nonzero first
Birkhoff coefficient there. Suppose that whenever $\Phi^q(w)=w$
with $q\ge1$ and the cycle stays in the chart, $D_w\Phi^q$ has no
eigenvalue $1$. Then every neighborhood of the fixed point contains
an entire hyperbolic cycle of $\Phi$ distinct from the fixed point.

- Source  §3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · overleaf/sections/03-conjugate-points.tex:101-109 · paper/sections/02-preliminaries.tex:168-171 · paper/sections/02-preliminaries.tex:173-247
- Statement inputs  GE-D2-jet (statement-specified, dynamics), GE-D2-return (statement-specified, dynamics)
- Direct freeze blockers  GE-D2-jet, GE-D2-return
- Proof inputs  GE-S3-trace (statement-specified, cycles)
- Frozen or accepted elsewhere  none
- External obligations  none
- API  28, 27, 18, 19, 20, 13, 14, 15, 16, 17, 12, 23
- Node note  The generic jet supplier must deliver this chart convention. No independent normal-form theorem is assumed inside the local argument.

## Declaration index

1. `GrassmannianEquidistribution.Elliptic.PreservesAreaAt` — `formalization/GrassmannianEquidistribution/Analysis/Calculus/AreaPrimitive.lean:26`
2. `GrassmannianEquidistribution.Elliptic.disk_primitive` — `formalization/GrassmannianEquidistribution/Analysis/Calculus/AreaPrimitive.lean:51`
3. `GrassmannianEquidistribution.FlatJetThree` — `formalization/GrassmannianEquidistribution/Analysis/Calculus/FlatJet.lean:20`
4. `GrassmannianEquidistribution.periodic_zero_graph` — `formalization/GrassmannianEquidistribution/Analysis/Calculus/PeriodicImplicit.lean:42`
5. `GrassmannianEquidistribution.Elliptic.action_iterate` — `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Action.lean:28`
6. `GrassmannianEquidistribution.Elliptic.unit` — `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Polar.lean:24`
7. `GrassmannianEquidistribution.scaled_tangent_error` — `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Rescaling.lean:48`
8. `GrassmannianEquidistribution.Elliptic.twist` — `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Twist.lean:19`
9. `GrassmannianEquidistribution.Elliptic.rescaled_twist` — `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Twist.lean:64`
10. `GrassmannianEquidistribution.Elliptic.twist_estimate` — `formalization/GrassmannianEquidistribution/Dynamics/Iteration/TwistEstimate.lean:52`
11. `GrassmannianEquidistribution.uniform_iteration` — `formalization/GrassmannianEquidistribution/Dynamics/Iteration/Uniform.lean:20`
12. `GrassmannianEquidistribution.Planar.Multiplier` — `formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Multipliers.lean:26`
13. `GrassmannianEquidistribution.SmoothMetric.ReturnChart` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:35`
14. `GrassmannianEquidistribution.SmoothMetric.HasMultiplier` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:38`
15. `GrassmannianEquidistribution.SmoothMetric.HyperbolicReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:42`
16. `GrassmannianEquidistribution.SmoothMetric.NondegenerateReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:45`
17. `GrassmannianEquidistribution.SmoothMetric.IrrationalElliptic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:47`
18. `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:37`
19. `GrassmannianEquidistribution.SmoothMetric.TwistJet` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:47`
20. `GrassmannianEquidistribution.SmoothMetric.GenericJets` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:55`
21. `GrassmannianEquidistribution.Elliptic.action_derivative` — `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Action.lean:40`
22. `GrassmannianEquidistribution.Elliptic.action_minimum` — `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Action.lean:51`
23. `GrassmannianEquidistribution.Elliptic.planarDerivative` — `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:25`
24. `GrassmannianEquidistribution.Elliptic.derivative_hyperbolic` — `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:28`
25. `GrassmannianEquidistribution.Elliptic.crossing_identity` — `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Crossing.lean:47`
26. `GrassmannianEquidistribution.Elliptic.fixed_point_in_band` — `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Graph.lean:41`
27. `GrassmannianEquidistribution.Elliptic.small_cycle` — `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:25`
28. `GrassmannianEquidistribution.Elliptic.hyperbolic_cycles` — `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Proof.lean:89`
29. `GrassmannianEquidistribution.Elliptic.profile` — `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Resonance.lean:51`
30. `GrassmannianEquidistribution.Elliptic.profile_has_twist` — `formalization/GrassmannianEquidistribution/Paper/Section03/HyperbolicCycles/Resonance.lean:71`
31. `TauCeti.SmoothTwoForm.IsSymplecticMap` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Symplectic/Manifold/SymplecticMap.lean:96`
32. `Function.IsPeriodicPt` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/PeriodicPts/Defs.lean:61`

## Source lines

### `overleaf/sections/03-conjugate-points.tex:101-109`

~~~tex
\begin{locallemma}[Hyperbolic cycles near an elliptic point]
\phantomsection\label{lem:hyperbolic-cycles}
Let $\Phi$ be a smooth area-preserving local diffeomorphism of a
surface with an irrational elliptic fixed point and nonzero first
Birkhoff coefficient there. Suppose that whenever $\Phi^q(w)=w$
with $q\ge1$ and the cycle stays in the chart, $D_w\Phi^q$ has no
eigenvalue $1$. Then every neighborhood of the fixed point contains
an entire hyperbolic cycle of $\Phi$ distinct from the fixed point.
\end{locallemma}
~~~

### `paper/sections/02-preliminaries.tex:168-171`

~~~tex
The proof of \cite[Theorem~C, p.~770]{Contreras} considers orbits
near a prescribed nonhyperbolic point. We give the local argument
needed here on a surface. The location matters because we must
preserve a strict index inequality.
~~~

### `paper/sections/02-preliminaries.tex:173-247`

~~~tex
\begin{locallemma}[Hyperbolic cycles near an elliptic point]
Let $\Phi$ be a smooth area-preserving local diffeomorphism of a
surface with an irrational elliptic fixed point and nonzero first
Birkhoff coefficient there. Suppose that whenever $\Phi^q(w)=w$
with $q\ge1$ and the cycle stays in the chart, $D_w\Phi^q$ has no
eigenvalue $1$. Then every neighborhood of the fixed point contains
an entire hyperbolic cycle of $\Phi$ distinct from the fixed point.
\end{locallemma}

\begin{proof}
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
\end{proof}
~~~

## Action and ownership

The checker has no ready cycle statement. Dynamics must supply the jet and return inputs. The coordinator owns their freezes. The cycles lead can then check the normal form, prefix bounds and the nondegeneracy quantifier before submitting the local lemma. An empty external list here describes the local graph only.