---
id: a6ad8258fad2
type: proposition
references:
  - "[[ref-li-staffa|Theorem 1.1]]"
  - "[[ref-contreras|pp. 766–767]]"
  - "[[ref-co|Theorem A]]"
  - "[[ref-abbondandolo-majer|Sections 2–3]]"
  - "[[ref-whitney|Section 8, Theorem 1]]"
  - "[[ref-whitney|Section 8, Theorem 2(a),(d)]]"
---

# Proposition 3.5

## Statement

> [!proposition] Proposition 3.5
> The set $\{g\in\mathcal C:\mathcal P_g=\{m_g\}\}$ is dense in $\mathcal C$.

## Proof

> [!note]- Proof (click to expand)
> Let $\mathcal U$ be a nonempty relatively open subset of $\mathcal C$. By [[index-form|Section 2.1]] it is open in $\operatorname{Met}^\infty(M)$, a Baire space since it is an open subset of the Fréchet space of smooth symmetric two-tensors. Choose $g_0\in\mathcal U$ in both the residual set of [[residual-set|Section 2.3]] and that of [⁠[[ref-li-staffa|18]], Theorem 1.1]. The latter supplies a base-equidistributed sequence, also for continuous tests by uniform approximation.
>
> By [[cor-negative|Corollary 3.2]] and [[index-form|(2.2)]], there are a periodic unit vector $z$, a compact interval $[a,b]$ and $f\in C_c^\infty((a,b))$ such that
>
> $$
> \int_a^b\bigl(|f'(t)|^2-K_{g_0}(\gamma_z(t))f(t)^2\bigr)\,dt<0 .
> $$
>
> Keep $[a,b]$ and $f$ fixed. The inequality holds throughout a neighborhood of $(g_0,z)$ in the $C^2$ metric and initial vector topologies by [[index-form|Section 2.1]]. The interval may span several periods, and a parallel unit normal along it suffices even for a one-sided geodesic.
>
> If $z$ is hyperbolic, mark it on its orbit. Otherwise take a small transverse disk through $z$ and the local return near the prime period. The return preserves the area given by the restriction of $d\lambda$ for the geodesic contact form $\lambda$ [⁠[[ref-contreras|5]], pp. 766–767]. Indeed, the variable return time contributes only a flow-direction term, annihilated by $d\lambda$. At any cycle the derivative of a closing iterate represents the linearized flow modulo the flow direction at the sum of the return times. This sum is a positive multiple of the prime period of the resulting closed orbit. Thus [[residual-set|Section 2.3]] gives nondegeneracy for every closing iterate, and a hyperbolic cycle gives a hyperbolic flow orbit. By the [[local-lemma|local lemma]] in that section choose a hyperbolic periodic point on the disk close enough to $z$ for the same index inequality to hold. Mark this point on its orbit. In either case let $\Gamma$ be the marked hyperbolic orbit.
>
> If $M$ is nonorientable, pass to its connected orientation double cover with the pullback of $g_0$. We check the Kupka–Smale property for this particular metric. Over a prime orbit of period $T$ the time-$T$ map permutes the two points above a mark. Thus there are two lifts of prime period $T$ or one of prime period $2T$, and every periodic orbit upstairs arises this way. The lifted return germs are conjugate to the downstairs return or its square. No multiplier upstairs is a root of unity, and hyperbolicity is preserved in both directions. A hyperbolic return and its square have the same local stable and unstable germs. Transport by the flow therefore identifies the corresponding tangent planes under the covering on the global manifolds. Transversality follows from [[residual-set|Section 2.3]] even for distinct lifts projecting to the same orbit. Choose a lift of $\Gamma$ through a lift of its mark. Its index test is unchanged by local isometry.
>
> On the resulting oriented surface, which is $M$ itself if orientable, the metric is smooth and Kupka–Smale. Contreras and Oliveira [⁠[[ref-co|7]], Theorem A] give a homoclinic point off the chosen orbit. The intersection is transverse by the equal-orbit case of the Kupka–Smale condition.
>
> Only the marked hyperbolic orbit, its strict index inequality and this transverse intersection are needed from now on. All three persist under sufficiently small $C^2$ perturbations downstairs. Pullback to the fixed cover is continuous. By the geodesic equation the vector fields vary in $C^1$, and so do the return maps on fixed transverse sections by the implicit function theorem. On a section at the mark the hyperbolic fixed point continues, retaining the strict inequality.
>
> For continuity of the stable arcs in the $C^1$ topology, we use the sequence construction of [⁠[[ref-abbondandolo-majer|1]], Sections 2–3]. Recenter each return $\Phi$ at the continued fixed point. Write $c_0$ for the space of null sequences $x=(x_j)_{j\ge0}$ in the section coordinates, with the supremum norm.
>
> On a neighborhood of zero in $c_0$ consider the map
>
> $$
> x\longmapsto\bigl(\operatorname{pr}^s x_0,\,
> (x_{j+1}-\Phi(x_j))_{j\ge0}\bigr)
> $$
>
> where $\operatorname{pr}^s$ projects onto the original stable space $E^s$ along the unstable space. The map into $E^s\times c_0$ is $C^1$ jointly in $x$ and the $C^1$ map $\Phi$ fixing zero, by uniform continuity of $D\Phi$ on a closed disk. At the original return and the zero sequence the derivative in $x$ is invertible. One solves the stable recurrence forward from the prescribed stable component and the unstable recurrence backward from infinity, with geometrically summable bounds in both directions. Setting the sequence component of the image to zero, the implicit function theorem gives the local stable arc of initial points, varying continuously in $C^1$. Apply the same argument to inverse returns for the unstable arc.
>
> In a section through the homoclinic point disjoint from the orbit, the two crossing arcs are obtained by following pieces of these local manifolds for finite forward and backward times and projecting along the flow. Their transverse crossing persists away from the continued orbit.
>
> Since $M$ is compact, a basic smooth neighborhood imposes only finitely many derivative bounds. Choose a finite $r\ge2$ and a $C^r$ ball about $g_0$ small enough for the preceding persistence and with all its smooth metrics in $\mathcal U$. By Whitney [⁠[[ref-whitney|24]], Section 8, Theorem 1] choose a compatible analytic structure and analytic embedding $\iota:M\hookrightarrow\mathbb R^N$. Identify $T_xM$ with its image and let $P_x$ be orthogonal projection onto it. Since $v=\sum_j d\iota_j(v)P_xe_j$ for a tangent vector $v$,
>
> $$
> g_0=\sum_{j,k}a_{jk}\,d\iota_j\otimes d\iota_k,\qquad
> a_{jk}(x)=g_0(P_xe_j,P_xe_k).
> $$
>
> Approximate the coefficients for $j\le k$ in $C^r$ by analytic functions [⁠[[ref-whitney|24]], Section 8, Theorem 2(a),(d)] and extend by symmetry. For a sufficiently close approximation the resulting tensor $g$ is positive definite and lies in the ball. Its pullback, when needed, is analytic in the lifted atlas.
>
> [[prop-analytic|Proposition 3.4]] gives uniqueness on the oriented surface. In the double cover case, the probability lift of every $\mu\in\mathcal P_g$ from [[lift|Section 2.1]] must therefore equal $m_{\widehat g}$. Pushing down gives $\mu=m_g$. Thus $g\in\mathcal U$ and $\mathcal P_g=\{m_g\}$.
