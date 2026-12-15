---
id: ee58b4f2c1e4
type: lemma
---

# Lemma 5.2

## Statement

> [!lemma] Lemma 5.2
> For every $g\in\mathcal O$, each nontrivial free homotopy class has a unique closed geodesic up to reparametrization. Every closed geodesic and every iterate is nondegenerate modulo reparametrization.

## Proof

> [!note]- Proof (click to expand)
> Existence follows by length minimization. A minimizing sequence parametrized at constant speed has a uniformly convergent subsequence by compactness. Sufficiently close loops are freely homotopic via short joining segments. The limit thus remains in the class, minimizes length by lower semicontinuity, and after arclength parametrization is a geodesic by local shortening.
>
> Two geodesic representatives have the same length by [[lem-minimizing|Lemma 5.1]]. If their traces differ, relabel them so that a point of the first trace lies off the second. Take a smooth $f\ge0$ positive there and supported away from the second trace. For small $\varepsilon>0$ the metric $e^{-2\varepsilon f}g$ still lies in $\mathcal O$. The second curve remains a geodesic of unchanged length, while the first is now a shorter competitor, contradicting [[lem-minimizing|Lemma 5.1]] for the perturbed metric.
>
> A primitive closed geodesic has only finitely many self-intersections, all transverse. Equal tangent vectors at two distinct parameters modulo the period would give a shorter period. Opposite vectors would force the two parametrizations running toward each other to agree, giving zero velocity at the midpoint. Thus self-pairs are isolated by transversality, and they stay away from the diagonal by local embeddedness and compactness. On identical traces one can therefore match tangent vectors at a regular point after a shift and possibly reversal. Uniqueness of the geodesic equation gives the same primitive orbit and equality of lengths fixes the traversal multiplicity.
>
> For nondegeneracy, take a Fermi coordinate box $(s,r)$ meeting the primitive trace in a single embedded arc. Choose a smooth function supported in the box with $f(s,r)=-r^2\chi(s)/2$ near the trace, where $\chi\ge0$ is nonzero and compactly supported inside the arc. Along the entire curve $f=df=0$, and $\Delta_g f=-\chi$ on the arc, using $\Delta_g=\operatorname{div}_g\nabla$. Thus for $g_\varepsilon=e^{2\varepsilon f}g$ the arclength and connection on the curve are unchanged. The curvature formula
>
> $$
> K_{g_\varepsilon}
> =e^{-2\varepsilon f}\bigl(K_g-\varepsilon\Delta_g f\bigr)
> $$
>
> increases the curvature there by $\varepsilon\chi$, extended by zero elsewhere on the trace.
>
> If some iterate were degenerate, it would carry a nonzero periodic normal Jacobi field $J$. Indeed the normal initial data of such fields are the fixed vectors of the linearized return, and the only periodic tangential Jacobi fields generate reparametrization. The periodic index form on $J$ is zero by integration by parts. The boundary terms cancel also on a one-sided geodesic, where the scalar coefficient in a parallel normal frame and its derivative are both antiperiodic. For the new metric the same periodic field satisfies
>
> $$
> I_{g_\varepsilon}(J,J)=-\varepsilon\int\chi\,|J|^2\,ds<0 , \tag{5.1}
> $$
>
> with the integral over all traversals. A nonzero Jacobi field cannot vanish on an interval. For sufficiently small positive $\varepsilon$ we still have $g_\varepsilon\in\mathcal O$, and the curve is still a geodesic. Its length minimality in the class precludes negative second variation along a periodic normal field. This proves the assertion for every iterate.
