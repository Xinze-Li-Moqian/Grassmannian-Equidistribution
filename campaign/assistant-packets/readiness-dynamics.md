# Dynamics readiness · 13 December 2026

Preparation assistant for paper coordinator `run_cef001381d97`. Working tree at `dea23c71cc865e7012dffd44c532a928cd4922b2`. No candidate or review verdict. Tau Ceti `c7c4564a2d2b` and Mathlib `a7bad5ae42e3`.

From `formalization_Yangyang`, `check_blueprint.py --root ../blueprint --ready packages --json` exited 0. Warnings concern two historical reviewer configurations and open doubts on GE-S5-move and GE-T1.4. This packet covers the whole package, including later dependent nodes. Readiness means statement work can start. Review and formal freeze remain separate.

**Ready (1/10)**  GE-D2-return

**Package blockers reported by checker**  GE-D2-cover, GE-X-contrerasOliveira, GE-X-symplecticReturn

## Reading the evidence

The node entries distinguish direct freeze blockers from proof dependencies. External lists follow both input fields transitively and include the node itself when external. A frozen external statement still carries a proof obligation. Source spans refer to the verbatim appendix, with overlapping ranges merged. Nonlocal literature text is unchecked. API numbers refer to the declaration index. Entries include supporting results and input types. File and declaration lines were inspected without building. Elaboration, exact type compatibility and completeness of coverage remain unchecked.

The strict multiplier uses the derivative at zero of a regular section’s Poincaré map. The section change theorem assumes a return at the specified time. Preserve every positive marked period. Tau Ceti’s normal derivative is related background, with a separate section function argument.

Shared API for the package  21, 20, 37, 34

## GE-D2-return: Return multipliers and nondegeneracy

**statement-specified · v1 · statement**

Use the derivative of a transverse return near the marked period. Nondegenerate excludes eigenvalue 1, hyperbolic excludes unit modulus and irrational elliptic excludes roots of unity on the nonreal unit pair.

- Source  §2 sec:dynamics (overleaf/sections/02-preliminaries.tex:297) · overleaf/sections/02-preliminaries.tex:299-305 · paper/sections/02-preliminaries.tex:151-159

- Statement inputs  GE-D1-flow (accepted, geometry), GE-D1-orbit (accepted, geometry)

- Direct freeze blockers  none

- Proof inputs  none

- External obligations  none

- API  12, 10, 9, 11, 38, 39, 13, 14, 1, 35, 36


## GE-D2-KS: Weak branches and Kupka–Smale condition

**statement-specified · v1 · waiting**

Require nonresonance at every period and transverse intersection of all weak stable and unstable immersed branches for hyperbolic orbits, including the same orbit. Homoclinic points lie off the orbit.

- Source  §2 sec:dynamics (overleaf/sections/02-preliminaries.tex:297) · overleaf/sections/02-preliminaries.tex:307-316 · paper/sections/02-preliminaries.tex:140-166

- Statement inputs  GE-D2-return (statement-specified, dynamics), GE-D1-flow (accepted, geometry)

- Direct freeze blockers  GE-D2-return

- Proof inputs  none

- External obligations  none

- API  8, 7, 3, 38, 6, 2, 9, 10, 11, 12, 13, 14, 1, 35, 36


## GE-D2-jet: Elliptic twist and simple spectra

**statement-specified · v1 · waiting**

Require simple spectra for all iterates, and in the elliptic case a nonzero cubic Birkhoff twist coefficient in a symplectic disk chart with the order-four nonresonance.

- Source  §2 thm:generic-dynamics (overleaf/sections/02-preliminaries.tex:318) · overleaf/sections/02-preliminaries.tex:318-329 · paper/sections/02-preliminaries.tex:148-159 · paper/sections/02-preliminaries.tex:183-188

- Statement inputs  GE-D2-return (statement-specified, dynamics)

- Direct freeze blockers  GE-D2-return

- Proof inputs  none

- External obligations  none

- API  17, 16, 15, 5, 9, 10, 11, 12, 13, 14, 1, 35, 36


## GE-S2-cross: Homoclinic transversality

**statement-specified · v1 · waiting**

The off-orbit point belongs to both weak branches. Taking the same orbit twice in the Kupka–Smale condition gives a transverse intersection.

- Source  §2 thm:homoclinic (overleaf/sections/02-preliminaries.tex:350) · overleaf/sections/02-preliminaries.tex:356-358 · paper/sections/02-preliminaries.tex:161-166 · paper/sections/03-conjugate-points.tex:261-265

- Statement inputs  GE-D2-KS (statement-specified, dynamics)

- Direct freeze blockers  GE-D2-KS

- Proof inputs  GE-T2.14

- External obligations  GE-X-contrerasOliveira (statement-specified, literature)

- API  33, 6, 7, 8, 2, 3


## GE-S2-period: Prime periods upstairs

**statement-specified · v1 · waiting**

A prime T downstairs gives two T-orbits or one 2T-orbit by the action on the two lifts. Every lifted orbit projects and returns conjugate locally to the first or second power.

- Source  §2 lem:lifted-kupka-smale (overleaf/sections/02-preliminaries.tex:338) · overleaf/sections/02-preliminaries.tex:338-346 · paper/sections/03-conjugate-points.tex:245-251

- Statement inputs  GE-D2-cover (statement-specified, measures), GE-D1-orbit (accepted, geometry)

- Direct freeze blockers  GE-D2-cover

- Proof inputs  none

- External obligations  none

- API  28, 29, 32, 39, 18, 19


## GE-S2-spectrum: Simple iterates rule out roots of unity

**statement-specified · v1 · waiting**

A root of unity gives a power with a repeated multiplier 1 since the two multipliers have product one. The remaining real or nonreal reciprocal pair gives hyperbolicity or irrational ellipticity.

- Source  §2 lem:kupka-smale (overleaf/sections/02-preliminaries.tex:331) · overleaf/sections/02-preliminaries.tex:331-335 · paper/sections/02-preliminaries.tex:153-159

- Statement inputs  GE-D2-return (statement-specified, dynamics)

- Direct freeze blockers  GE-D2-return

- Proof inputs  GE-X-symplecticReturn

- External obligations  GE-X-symplecticReturn (statement-specified, literature)

- API  4, 23, 24, 9, 10, 11, 12, 13, 14, 1, 35, 36


## GE-T2.14: Theorem 2.14 · Homoclinic point

**statement-specified · v1 · waiting**

For a smooth Kupka--Smale metric on a closed oriented surface,
every hyperbolic periodic orbit $\Gamma$ has a homoclinic point
outside $\Gamma$.

- Source  §2 thm:homoclinic (overleaf/sections/02-preliminaries.tex:350) · overleaf/sections/02-preliminaries.tex:349-354 · paper/sections/02-preliminaries.tex:161-166

- Statement inputs  GE-D2-KS (statement-specified, dynamics), GE-D1-orbit (accepted, geometry)

- Direct freeze blockers  GE-D2-KS

- Proof inputs  GE-X-contrerasOliveira

- External obligations  GE-X-contrerasOliveira (statement-specified, literature)

- API  33, 39, 6, 7, 8, 2, 3

- Node note  [note] The registered strong-phase assertion implies the stated weak homoclinic existence. Transversality follows separately from the diagonal condition.


## GE-L2.12: Lemma 2.12 · Generic metrics are Kupka–Smale

**statement-specified · v1 · waiting**

The metrics in the residual set of Theorem `thm:generic-dynamics` are Kupka--Smale.
Every periodic orbit is hyperbolic or irrationally elliptic, and every
iterate is nondegenerate.

- Source  §2 lem:kupka-smale (overleaf/sections/02-preliminaries.tex:331) · overleaf/sections/02-preliminaries.tex:331-335 · paper/sections/02-preliminaries.tex:148-166

- Statement inputs  GE-D2-KS (statement-specified, dynamics), GE-D2-jet (statement-specified, dynamics)

- Direct freeze blockers  GE-D2-KS, GE-D2-jet

- Proof inputs  GE-S2-spectrum

- External obligations  GE-X-symplecticReturn (statement-specified, literature)

- API  25, 22, 6, 7, 8, 2, 3, 5, 16, 17

- Node note  [note] Apply pointwise to the properties of the set in Theorem 2.11. Its residuality is used at metric selection.


## GE-L2.13: Lemma 2.13 · Lifting periodic orbits

**statement-specified · v1 · waiting**

On a nonorientable surface the orientation lift of a Kupka--Smale
metric is Kupka--Smale, including transversality between distinct
lifts of the same hyperbolic orbit. A prime orbit of period $T$ lifts
to two prime orbits of period $T$ or one of period $2T$ according as
the time-$T$ map fixes or exchanges the lifts of a marked point.
The return germs are conjugate to $\Phi$ or $\Phi^2$, respectively,
and hyperbolicity is preserved.

- Source  §2 lem:lifted-kupka-smale (overleaf/sections/02-preliminaries.tex:338) · overleaf/sections/02-preliminaries.tex:338-346 · paper/sections/03-conjugate-points.tex:245-259

- Statement inputs  GE-D2-cover (statement-specified, measures), GE-D2-KS (statement-specified, dynamics)

- Direct freeze blockers  GE-D2-cover, GE-D2-KS

- Proof inputs  GE-S2-period, GE-S2-lift

- External obligations  GE-X-symplecticReturn (statement-specified, literature)

- API  30, 32, 29, 18, 19, 6, 7, 8, 2, 3


## GE-S2-lift: Lifted spectra and transversality

**statement-specified · v1 · waiting**

Nonresonance and hyperbolicity pass through the return covering and powers. Project immersed branches locally and apply downstairs transversality even for two lifts of one orbit.

- Source  §2 lem:lifted-kupka-smale (overleaf/sections/02-preliminaries.tex:338) · overleaf/sections/02-preliminaries.tex:338-346 · paper/sections/03-conjugate-points.tex:251-259

- Statement inputs  GE-D2-cover (statement-specified, measures), GE-D2-KS (statement-specified, dynamics)

- Direct freeze blockers  GE-D2-cover, GE-D2-KS

- Proof inputs  GE-S2-period, GE-X-symplecticReturn

- External obligations  GE-X-symplecticReturn (statement-specified, literature)

- API  26, 31, 27, 18, 19, 6, 7, 8, 2, 3


## Declaration index

1. `GrassmannianEquidistribution.Planar.Multiplier` — `formalization/GrassmannianEquidistribution/LinearAlgebra/Planar/Multipliers.lean:26`

2. `GrassmannianEquidistribution.SmoothMetric.transverse` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:30`

3. `GrassmannianEquidistribution.SmoothMetric.HasTransverseHomoclinic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Homoclinic.lean:33`

4. `GrassmannianEquidistribution.SmoothMetric.multiplier_power` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Iteration.lean:27`

5. `GrassmannianEquidistribution.SmoothMetric.SimpleReturns` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:33`

6. `GrassmannianEquidistribution.SmoothMetric.Nonresonant` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:37`

7. `GrassmannianEquidistribution.SmoothMetric.TransverseIntersections` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:42`

8. `GrassmannianEquidistribution.SmoothMetric.KupkaSmale` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/KupkaSmale.lean:48`

9. `GrassmannianEquidistribution.SmoothMetric.ReturnChart` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:35`

10. `GrassmannianEquidistribution.SmoothMetric.HasMultiplier` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:38`

11. `GrassmannianEquidistribution.SmoothMetric.HyperbolicReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:42`

12. `GrassmannianEquidistribution.SmoothMetric.NondegenerateReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:45`

13. `GrassmannianEquidistribution.SmoothMetric.IrrationalElliptic` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:47`

14. `GrassmannianEquidistribution.SmoothMetric.hasMultiplier_iff` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:52`

15. `GrassmannianEquidistribution.SmoothMetric.SymplecticDiskReturn` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:37`

16. `GrassmannianEquidistribution.SmoothMetric.TwistJet` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:47`

17. `GrassmannianEquidistribution.SmoothMetric.GenericJets` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Twist.lean:55`

18. `GrassmannianEquidistribution.OrientationLift.sphereProjection` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:103`

19. `GrassmannianEquidistribution.OrientationLift.sphereDeck` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/OrientationLift.lean:108`

20. `GrassmannianEquidistribution.SmoothMetric.Sphere` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:37`

21. `GrassmannianEquidistribution.SmoothMetric.flow` — `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:104`

22. `GrassmannianEquidistribution.SmoothMetric.nondegenerate_of_simple` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:38`

23. `GrassmannianEquidistribution.SmoothMetric.nonresonant_of_simple` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:51`

24. `GrassmannianEquidistribution.SmoothMetric.return_dichotomy` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:59`

25. `GrassmannianEquidistribution.SmoothMetric.lemma212` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_12/Proof.lean:82`

26. `GrassmannianEquidistribution.OrientationLift.transverse_lift` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Branches.lean:33`

27. `GrassmannianEquidistribution.SmoothMetric.hyperbolic_iterate_iff` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Iteration.lean:26`

28. `GrassmannianEquidistribution.OrientationLift.period_deck` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Periods.lean:50`

29. `GrassmannianEquidistribution.OrientationLift.prime_period` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Periods.lean:83`

30. `GrassmannianEquidistribution.OrientationLift.lemma213` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Proof.lean:38`

31. `GrassmannianEquidistribution.OrientationLift.hyperbolic_lift` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Proof.lean:63`

32. `GrassmannianEquidistribution.OrientationLift.lifted_return` — `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_13/Returns.lean:35`

33. `GrassmannianEquidistribution.SmoothMetric.transverse_homoclinic` — `formalization/GrassmannianEquidistribution/Paper/Section02/Theorem_2_14/Proof.lean:24`

34. `Flow.PeriodicTrajectory` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Dynamics/Flow/ClosedOrbit.lean:320`

35. `TauCeti.returnDerivative` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Flow/ReturnDerivative.lean:158`

36. `TauCeti.normalReturnDerivative` — `formalization_Yangyang/.lake/packages/TauCeti/TauCeti/Geometry/Manifold/Flow/ReturnDerivative.lean:174`

37. `Flow` — `formalization_Yangyang/.lake/packages/mathlib/Mathlib/Dynamics/Flow.lean:84`

38. `GrassmannianYangyang.geodesicFlow` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/GeodesicFlow.lean:17`

39. `GrassmannianYangyang.MarkedOrbit` — `formalization_Yangyang/GrassmannianYangyang/Frozen/Geometry/MarkedOrbit.lean:17`

## Source lines

### `overleaf/sections/02-preliminaries.tex:297-297`

~~~tex
\subsection{Generic dynamics and homoclinic orbits}\label{sec:dynamics}
~~~

### `overleaf/sections/02-preliminaries.tex:299-305`

~~~tex
The first return germ $\Phi$ on a disk transverse to a prime orbit
preserves the area form induced by the differential of the geodesic
contact form. The multipliers of the $q$th iterate are the eigenvalues
of $D\Phi^q$ at the fixed point. A return is nondegenerate if neither
multiplier is $1$, hyperbolic if both lie off the unit circle, and
elliptic if they are nonreal and lie on it. In the elliptic case
irrationality means that neither multiplier is a root of unity.
~~~

### `overleaf/sections/02-preliminaries.tex:307-316`

~~~tex
For a hyperbolic periodic orbit $\Gamma$, write $W^s(\Gamma)$ and
$W^u(\Gamma)$ for the sets of points approaching $\Gamma$ in forward
and backward time, respectively. A transverse homoclinic to $\Gamma$
is a transverse intersection in $S_gM$ of these weak stable and
unstable manifolds outside $\Gamma$.

Following \cite[p.~2]{CO}, we call $g$ \emph{Kupka--Smale} if no
multiplier of a periodic orbit is a root of unity and $W^s(\Gamma)$
and $W^u(\Delta)$ meet transversely wherever they intersect for all
hyperbolic periodic orbits $\Gamma,\Delta$, including $\Gamma=\Delta$.
~~~

### `overleaf/sections/02-preliminaries.tex:318-329`

~~~tex
\begin{theorem}[Contreras]\label{thm:generic-dynamics}
On any closed surface, possibly nonorientable, a $C^\infty$-residual
set of metrics satisfies the above transversality condition. Every
closed geodesic and all its iterates have simple multipliers. At
elliptic returns each multiplier $\lambda$ satisfies $\lambda^j\ne1$
for $1\le j\le4$ and the first Birkhoff coefficient is nonzero.
\end{theorem}

Here we use \cite[Theorem~C(i), p.~764]{Contreras} with $k=\infty$.
The $3$-jet conditions defining $\mathcal G_0$ on pp.~768--770 use
the twist matrix in normal form~(4), a scalar for surfaces. The
convention on p.~763 includes homoclinic intersections.
~~~

### `overleaf/sections/02-preliminaries.tex:331-335`

~~~tex
\begin{lemma}\label{lem:kupka-smale}
The metrics in the residual set of Theorem~\ref{thm:generic-dynamics} are Kupka--Smale.
Every periodic orbit is hyperbolic or irrationally elliptic, and every
iterate is nondegenerate.
\end{lemma}
~~~

### `overleaf/sections/02-preliminaries.tex:338-346`

~~~tex
\begin{lemma}[Lifting periodic orbits]\label{lem:lifted-kupka-smale}
On a nonorientable surface the orientation lift of a Kupka--Smale
metric is Kupka--Smale, including transversality between distinct
lifts of the same hyperbolic orbit. A prime orbit of period $T$ lifts
to two prime orbits of period $T$ or one of period $2T$ according as
the time-$T$ map fixes or exchanges the lifts of a marked point.
The return germs are conjugate to $\Phi$ or $\Phi^2$, respectively,
and hyperbolicity is preserved.
\end{lemma}
~~~

### `overleaf/sections/02-preliminaries.tex:349-354`

~~~tex
\begin{theorem}[Contreras--Oliveira {\cite[Theorem~A]{CO}}]
\label{thm:homoclinic}
For a smooth Kupka--Smale metric on a closed oriented surface,
every hyperbolic periodic orbit $\Gamma$ has a homoclinic point
outside $\Gamma$.
\end{theorem}
~~~

### `overleaf/sections/02-preliminaries.tex:356-358`

~~~tex
The Kupka--Smale condition with $\Delta=\Gamma$ gives transversality.
For the elliptic case see \emph{\nameref{lem:hyperbolic-cycles}}
before Proposition~\ref{prop:density}.
~~~

### `paper/sections/02-preliminaries.tex:140-166`

~~~tex
On any closed surface, possibly nonorientable, there is a residual
subset of $\Met^\infty(M)$ with the following properties. Each
periodic orbit is hyperbolic or irrationally elliptic, and in the
elliptic case the first Birkhoff coefficient is nonzero. For any
hyperbolic periodic orbits $\Gamma,\Delta$, including $\Gamma=\Delta$,
the weak manifolds $W^s(\Gamma)$ and $W^u(\Delta)$ meet transversely
wherever they intersect.

Indeed, apply Contreras \cite[Theorem~C(i), p.~764]{Contreras}
with $k=\infty$. By the convention on p.~763, heteroclinic
intersections include homoclinic ones. The set $\mathcal G_0$
defined on pp.~769--770 imposes transversality and a condition on
the return jet of each closed geodesic and all its multiples.
The latter is a condition on the $3$-jet, read by truncation as
on p.~768. In particular the multipliers are simple for every
iterate. The linearized return is symplectic of dimension two, so
its multipliers are reciprocal. A root of unity would give a
repeated eigenvalue $1$ for some power. In the elliptic
case the nonsingular twist matrix of \cite[(4)]{Contreras} is a
nonzero scalar.

The exclusion of roots of unity and the intersection condition give
the Kupka--Smale property of Contreras and Oliveira
\cite[p.~2]{CO}. For a smooth Kupka--Smale metric on a closed
oriented surface, their Theorem~A gives a homoclinic point off each
hyperbolic periodic orbit. The transversality of this intersection
follows from the case $\Gamma=\Delta$ above.
~~~

### `paper/sections/02-preliminaries.tex:183-188`

~~~tex
In area coordinates centered at the fixed point the cubic Birkhoff
normal form \cite[(3)--(4)]{Contreras} reads
\[
 \Phi(z)=e^{i(\alpha+b|z|^2/2)}z+E(z),\qquad
 b\ne0,\qquad E(z)=O(|z|^4),\quad DE(z)=O(|z|^3).
\]
~~~

### `paper/sections/03-conjugate-points.tex:245-259`

~~~tex
If $M$ is nonorientable, pass to its connected orientation double
cover with the pullback of $g_0$. We check the Kupka--Smale property
for this particular metric. Over a prime orbit of period $T$ the
time-$T$ map permutes the two points above a mark. Thus there are
two lifts of prime period $T$ or one of prime period $2T$, and every
periodic orbit upstairs arises this way. The lifted return germs
are conjugate to the downstairs return or its square. No multiplier
upstairs is a root of unity, and hyperbolicity is preserved in both
directions. A hyperbolic return and its square have the same local
stable and unstable germs. Transport by the flow therefore identifies
the corresponding tangent planes under the covering on the global
manifolds. Transversality follows from Section~\ref{sec:inputs} even
for distinct lifts projecting to the same orbit. Choose a lift of
$\Gamma$ through a lift of its mark. Its index test is unchanged
by local isometry.
~~~

### `paper/sections/03-conjugate-points.tex:261-265`

~~~tex
On the resulting oriented surface, which is $M$ itself if orientable,
the metric is smooth and Kupka--Smale. Contreras and Oliveira
\cite[Theorem~A]{CO} give a homoclinic point off the chosen orbit.
The intersection is transverse by the equal-orbit case of the
Kupka--Smale condition.
~~~

## Action and ownership

The dynamics lead can prepare GE-D2-return for review, checking section independence and all multiples. Its freeze releases KS, jet and spectrum statements. The measures lead supplies GE-D2-cover for upstairs periods. The coordinator owns the freezes and literature assignments for the listed external inputs.
