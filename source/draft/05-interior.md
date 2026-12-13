# 5. The interior of the no-conjugate set
@page 10

We continue to assume $\chi(M)<0$ and use the notation $\mathcal O$ from (1.3).

::: lemma 5.1
For a metric without conjugate points, every closed geodesic minimizes length in its free homotopy class.
:::

::: proof 5.1
Lift a period-$T$ geodesic to an axis of a deck transformation $\delta$, and let $x$ be a point on that axis. If a competitor of length $B$ lifts from $y$ to $\delta y$, global minimization gives
$$
nT=d_g(x,\delta^n x)\le 2d_g(x,y)+nB.
$$
Divide by $n$ and let $n\to\infty$. The argument includes iterates and orientation-reversing deck transformations.
:::

@page 11

::: lemma 5.2
For every $g\in\mathcal O$, each nontrivial free homotopy class has a unique closed geodesic, up to reparametrization. Every closed geodesic and every iterate is nondegenerate modulo reparametrization.
:::

::: proof 5.2
Existence follows by length minimization. Suppose two representatives have different traces. By Lemma 5.1 they have the same length. Choose $f\ge 0$ supported near a point of the first trace and away from the entire second trace, with positive integral on the first. For small $\varepsilon>0$, the metric $g_\varepsilon=e^{-2\varepsilon f}g$ remains in $\mathcal O$. The second curve remains a geodesic of unchanged length, while the first trace is a shorter competitor in the same class. This contradicts Lemma 5.1 for $g_\varepsilon$. Representatives with identical traces differ by shift, reversal, or iteration; the class fixes their traversal multiplicity, and reversal is identified for unoriented classes.

To prove nondegeneracy, first choose an embedded arc of the primitive trace whose small coordinate box meets no other part of the trace. Such an arc exists: a primitive closed geodesic has only finitely many self-intersections, all transverse. Indeed, identical tangent vectors imply a shorter period; opposite tangent vectors would, by uniqueness of the geodesic equation, force zero velocity at a midpoint. Transverse self-pairs are isolated, and compactness away from the diagonal makes them finite.

Choose local Fermi coordinates $(s,r)$ and a smooth function supported in this box, with $f(s,r)=-r^2\chi(s)/2$ near the trace, where $\chi\ge 0$ is nonzero. On the entire trace $f=df=0$, and $\Delta_g f=-\chi$ on the chosen arc. If an iterate had a nonzero periodic normal Jacobi field $J$, then its periodic index would be zero. For $g_\varepsilon=e^{2\varepsilon f}g$, the curve remains geodesic with the same arclength and connection along it, while its curvature becomes $K_g+\varepsilon\chi$ on the chosen arc. Consequently,
$$
I_{g_\varepsilon}(J,J)=-\varepsilon\int\chi|J|^2\,ds<0.\tag{5.1}
$$
A nonzero Jacobi field cannot vanish on an interval. For small $\varepsilon$, the perturbed metric is still in $\mathcal O$, and (5.1) contradicts free-class minimization. This excludes normal degeneracy on every iterate. Tangential periodic Jacobi fields are precisely the reparametrization direction. The construction uses only a local normal coordinate and therefore also applies to one-sided geodesics.
:::

By the implicit function theorem for Poincaré maps, each marked geodesic continues smoothly in a finite-dimensional smooth family contained in $\mathcal O$. Uniqueness makes the local branches agree. In particular, for
$$
g_t=e^{2\sum_{i=1}^m t_i f_i}g\tag{5.2}
$$
and a closed-curve current $c$, the first variation is
$$
\partial_{t_i}\ell_{g_t}(c)=\int_{\gamma_c(g_t)}f_i\,ds_{g_t}.\tag{5.3}
$$
No common continuation neighborhood for infinitely many curves is asserted.

::: proposition 5.3
For every $g\in\mathcal O$, there exist metrics $h_j\in\mathcal O$ and closed $h_j$-geodesics $\gamma_j$ such that
$$
h_j\longrightarrow g\text{ smoothly},\qquad\eta_{\gamma_j}\rightharpoonup m_g.
$$
:::

::: proof 5.3
By single-curve density, choose
$$
\alpha_n=w_n c_n\longrightarrow C_g,\qquad w_n>0,\tag{5.4}
$$
where each $c_n$ is an individual closed-curve current. Put $F_n(h)=w_n\ell_h(c_n)$. Intersection continuity gives
$$
F_n(h)\longrightarrow\ell_h(C_g)\tag{5.5}
$$
for every nearby metric without conjugate points.

@page 12

Fix smooth functions $f_1,\dots,f_m$, including the constant function. On a small closed ball $B_r\subset\mathbb R^m$, arrange that the family (5.2) is contained in $\mathcal O$. The convergence in (5.5) is uniform on this ball. Indeed, free-class minimization and pointwise metric comparison imply
$$
|\log F_n(g_t)-\log F_n(g_a)|\le\left\|\sum_i(t_i-a_i)f_i\right\|_\infty.\tag{5.6}
$$
Since $F_n(g)\to A_g$, this gives uniform boundedness and equicontinuity; pointwise convergence on the compact ball yields uniform convergence.

Set
$$
S(t)=\int_M e^{\sum_i t_i f_i}\,dA_g,\qquad Q_n(t)=F_n(g_t)-S(t)-|t|^2.\tag{5.7}
$$
By Lemma 4.2, the uniform limit $Q$ satisfies
$$
Q(t)=\ell_{g_t}(C_g)-S(t)-|t|^2\le -|t|^2,\qquad Q(0)=0.
$$
Thus $Q$ has its unique maximum at zero. Maximizers $t_n$ of $Q_n$ on $B_r$ tend to zero and are interior for large $n$. Write
$$
\nu_n=w_n\nu_{\gamma_{c_n}(g_{t_n})}.
$$
Differentiating at the maximum and using (5.3), we obtain simultaneously for $1\le i\le m$,
$$
\int_M f_i\,d(\pi_*\nu_n)=\int_M f_i e^{\sum_j(t_n)_j f_j}\,dA_g+2(t_n)_i\longrightarrow\int_M f_i\,dA_g.\tag{5.8}
$$

Choose a countable uniformly dense family of smooth base tests, with the constant function first. Apply the preceding construction to its first $m$ members, choosing the parameter ball so that every metric in it is within $1/m$ of $g$ in the first $m$ smooth seminorms and belongs to $\mathcal O$. Choose an increasing current index $n(m)$ so that the first $m$ moment errors are at most $1/m$. We obtain metrics $h_m\to g$ smoothly and weighted individual orbital measures $\nu_m$ satisfying
$$
\pi_*\nu_m\rightharpoonup dA_g,\qquad\mathscr C_{h_m}(\nu_m)=\alpha_{n(m)}\longrightarrow C_g.\tag{5.9}
$$
The constant test gives $\nu_m(Y)\to A_g$.

Let $\nu$ be any weak subsequential limit. It is invariant for $g$ by (2.1), is reversal symmetric, and has base projection $dA_g$. Lemma 4.1 and (5.9) give $\mathscr C_g(\nu)=C_g$. Proposition 4.3 implies $\nu=L_g$. Every subsequential limit is therefore the same, and $\nu_m\rightharpoonup L_g$. Normalizing by total mass cancels the weights $w_{n(m)}$ and gives $\eta_{\gamma_m}\rightharpoonup m_g$.
:::

::: proof 1.3 | Proof of Theorem 1.3 when $\chi(M)<0$
For $k\ge 1$, define
$$
E_k=\{h\in\mathcal O:\text{there is a closed }h\text{-geodesic }\gamma\text{ with }d_w(\eta_\gamma,m_h)<1/k\}.
$$
Each $E_k$ is open in $\mathcal O$: a witnessing geodesic is nondegenerate by Lemma 5.2, and its continuation and orbital probability depend continuously on the metric. Each $E_k$ is dense by Proposition 5.3 and continuity of $m_h$. Thus $\bigcap_k E_k$ is residual in $\mathcal O$.

For a fixed metric in this intersection, choose one witnessing orbit for each $k$. Their probabilities converge to $m_g$. Since $m_g$ is not a periodic orbit measure, a subsequence can be chosen with geometrically distinct images. Passing to primitive representatives does not change the probabilities. This proves (1.6).
:::
