---
id: ff8866cee5b8
type: lemma
rigor: stated
---

# Lemma 5.2 — In 𝒪: uniqueness and nondegeneracy of closed geodesics

In 𝒪: uniqueness and nondegeneracy of closed geodesics.

## Statement

> [!lemma] Lemma 5.2
> For every $g\in\mathcal O$, each nontrivial free homotopy class has a unique closed geodesic, up to reparametrization. Every closed geodesic and every iterate is nondegenerate modulo reparametrization.


## Proof

> [!note]- Proof (click to expand)
> Existence: length minimization in the class.
>
> Uniqueness: suppose two representatives have different traces. By [[lem-5-1|Lemma 5.1]] they have the same length. Choose $f\ge0$ supported near a point of the first trace, away from the whole second trace, with positive integral on the first. For small $\varepsilon>0$, $g_\varepsilon=e^{-2\varepsilon f}g\in\mathcal O$ (openness). The second curve is still a geodesic of unchanged length, while the first trace is a strictly shorter competitor in the same class, contradicting Lemma 5.1 for $g_\varepsilon$. Representatives with identical traces differ by shift, reversal or iteration; the class fixes the traversal multiplicity, and reversal is identified for unoriented classes.
>
> Nondegeneracy: a primitive closed geodesic has finitely many self-intersections, all transverse (equal tangents would give a shorter period; opposite tangents would, by uniqueness for the geodesic equation, force zero velocity at a midpoint; transverse self-pairs are isolated, and compactness away from the diagonal makes them finite). So there is an embedded arc whose small coordinate box meets no other part of the trace. In Fermi coordinates $(s,r)$ take $f$ supported in the box with $f=-r^2\chi(s)/2$ near the trace, $\chi\ge0$, $\chi\ne0$: on the trace $f=df=0$ and $\Delta_gf=-\chi$. For $g_\varepsilon=e^{2\varepsilon f}g$ the curve remains a geodesic with the same arclength and connection along it, and its curvature becomes $K_g+\varepsilon\chi$ on the arc. If some iterate had a nonzero periodic normal Jacobi field $J$ (periodic index $0$),
> $$
> I_{g_\varepsilon}(J,J)=-\varepsilon\int\chi|J|^2ds<0,\tag{5.1}
> $$
>
> since a nonzero Jacobi field cannot vanish on an interval. For small $\varepsilon$, $g_\varepsilon\in\mathcal O$, and a negative periodic index variation contradicts free-class minimization. Tangential periodic Jacobi fields are the reparametrization direction. The construction is local and applies to one-sided geodesics.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 11.
> - Rests on: [[def-nco|No-conjugate set, its complement and its interior (1.3)]], [[lem-5-1|Lemma 5.1]], [[std-conformal|Conformal curvature]], [[std-variation|First and second variation]], [[def-index|Normal index form along a complete geodesic (2.2)]].
