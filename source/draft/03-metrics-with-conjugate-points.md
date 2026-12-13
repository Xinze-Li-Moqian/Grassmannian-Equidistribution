# 3. Metrics with conjugate points
@page 4
::: lemma 3.1
Let $g$ be a smooth metric on a closed connected surface and let $\mu\in\mathcal P_g$. Every direction whose complete geodesic has conjugate points belongs to $\operatorname{supp}\mu$.
:::

::: proof 3.1
First assume that $M$ is oriented, and form $F$ as in (2.7). Suppose that a conjugate direction $z$ is outside $\operatorname{supp}\mu$. The complement of the support is open and invariant. By the regularity result in Section 2.2, $F$ is smooth near every point of the orbit of $z$.

Choose a product chart $U\times J$ disjoint from the support. For almost every $x\in U$, the probability $\mu_x$ gives zero mass to $J$. On each smaller angular interval, the boundary value of the Herglotz kernel gives
$$
F(x,\theta)=i\int\cot\left(\frac{\theta-\phi}{2}\right)\,d\mu_x(\phi),\qquad V\operatorname{Im}F(x,\theta)=-\frac{1}{2}\int\csc^2\left(\frac{\theta-\phi}{2}\right)\,d\mu_x(\phi)\le-\frac{1}{2}.\tag{3.1}
$$
These identities follow first by taking radial Abel limits. The kernel and its angular derivatives converge uniformly on smaller support gaps. On the smooth conjugate-direction locus, the inequality holds everywhere by continuity.

@page 5
Set $h=\operatorname{Im}F$. Since $Xh=0$, the covector $dh$ is transported by the cotangent geodesic flow and annihilates $X$. The linearized geodesic equations imply that
$$
j(t)=-dh_{\varphi^g_t z}(V)
$$
solves $j''+K_g(\gamma_z(t))j=0$. Equation (3.1) gives $j(t)\ge 1/2$ for all $t$, contradicting (2.3) and the existence of a negative compact index variation.

If $M$ is nonorientable, lift $g$ and $\mu$ to the connected orientation double cover, assigning equal probability to the two sheets. The lifted measure has normalized area projection and the required invariances. The oriented argument applies, and its conclusion descends.
:::

::: corollary 3.2
If $g\in\mathcal C$ admits a base-equidistributed sequence of closed geodesics, then one member of that sequence has conjugate points along its complete geodesic.
:::

::: proof 3.2
Otherwise all symmetrized cumulative measures are supported on the closed invariant set of directions without conjugate points. Any weak limit has the same support restriction and belongs to $\mathcal P_g$, contradicting Lemma 3.1.
:::

## 3.1. Analytic rigidity

::: lemma 3.3
Let $g$ be a real-analytic metric on a closed oriented surface. Suppose that $Xu=0$ and that in every local analytic angular chart
$$
u(x,\theta)=\sum_{k\ge 1}a_k(x)e^{ik\theta},\qquad\sup_k\|a_k\|_{L^\infty_{\mathrm{loc}}}<\infty.
$$
Then
$$
\mathrm{WF}_A(u)\subset\{(z,\xi):\xi(X_z)=0,\ \xi(V_z)>0\}.\tag{3.2}
$$
Moreover, $u$ is analytic near every direction with a negative compact index variation.
:::

::: proof 3.3
We first prove $\mathrm{WF}_A(u)\subset\{\xi(V)\ge 0\}$. Fix a compactly supported base cutoff $\chi$ equal to one near the point under consideration. Choose angular cutoffs $\psi_N$ with a common support and plateau, uniformly bounded derivatives through order two, and
$$
\|\psi_N^{(N+2)}\|_\infty\le C(CN)^N.
$$
For example, convolve a fixed smooth cutoff with $N$ mollifiers of scale $N^{-1}$, keeping the total support enlargement fixed. Apply two derivatives to the fixed cutoff and one to each mollifier. The distributions $u_N=\chi\psi_N u$ form a bounded set in $\mathcal E'$: two angular integrations by parts give a bound by $\sum_{k\ge 1}k^{-2}$.

In a cone $\xi_\theta\le -c|\xi|$, the base Fourier transforms of $\chi a_k$ are uniformly bounded. Angular integration by parts therefore gives
$$
\begin{aligned}
|\widehat u_N(\xi_x,\xi_\theta)|&\le C(CN)^N\sum_{k\ge 1}(1+|\xi_\theta-k|)^{-N-2}\\
&\le C'(C'N)^N(1+|\xi|)^{-N}.
\end{aligned}\tag{3.3}
$$
The analytic-wavefront criterion proves the claimed half-cone inclusion. The fixed base cutoff creates no problem, since only its $L^1$ bound against the bounded coefficients is used.

Analytic elliptic regularity for $X$ gives $\mathrm{WF}_A(u)\subset\{\xi(X)=0\}$. Since $Xu=0$, this wavefront set is invariant under cotangent transport. If $(z,\xi)\in\mathrm{WF}_A(u)$, put
$$
\xi_t=(D\varphi^g_t(z)^{-1})^*\xi,\qquad j(t)=\xi_t(V_{\varphi^g_t z}).
$$
Then $j''+K_g(\gamma_z(t))j=0$ and $j(t)\ge 0$ for all $t$. The solution is nonzero: if $j=j'=0$ at one time, then $\xi_t$ annihilates the frame $X,V,[V,X]$. A nonzero nonnegative Jacobi solution is strictly positive. This proves (3.2).

@page 6
If $z$ has a negative compact index variation, the positive solution $j$ contradicts (2.3). Hence there is no analytic wavefront covector over $z$. The projection of the analytic wavefront set is the analytic singular support, so $u$ is analytic near $z$.
:::

::: proposition 3.4
Let $g$ be a real-analytic metric on a closed connected oriented surface. Suppose its geodesic flow has a hyperbolic periodic orbit $\Gamma$ which admits a negative compact index variation and a transverse homoclinic. Then $\mathcal P_g=\{m_g\}$.
:::

::: proof 3.4
For $\mu\in\mathcal P_g$, form $u$ as in (2.6). Lemma 3.3 makes $u$ analytic near $\Gamma$. Analyticity propagates along flow images, since $u$ is flow invariant and each flow map is analytic.

Take an analytic transverse section through $p\in\Gamma$. The Poincaré map is analytic and hyperbolic. Its local stable curve is analytic; choose analytic coordinates in which it is $y=0$ and $p=(0,0)$. Write $c=u(p)$. Invariance and convergence to $\Gamma$ imply $u=c$ on the local stable curve and on every global unstable arc meeting this analytic neighborhood. For the latter assertion, follow a point backward until it remains in the analytic neighborhood of $\Gamma$ and then take the limit.

Let $H=u|_{\mathrm{section}}-c$. If its analytic germ were nonzero, then
$$
H(x,y)=y^mB(x,y),\qquad m\ge 1,\qquad B(x,0)\not\equiv 0.
$$
Forward iterates of a transverse homoclinic give distinct points $q_n=(x_n,0)\to(0,0)$, with $x_n\ne 0$, where global unstable arcs cross the stable curve transversely. Since $H$ vanishes on those arcs, division by $y^m$ away from $y=0$ and passage to the crossing give $B(x_n,0)=0$. This contradicts the one-variable analytic identity theorem. Hence $u=c$ on a nonempty open flow box.

By (3.2), $\mathrm{WF}_A(u-c)\cap(-\mathrm{WF}_A(u-c))=\varnothing$. The analytic unique continuation theorem stated in Section 2.3 gives $u\equiv c$ on the connected manifold $S_gM$. Since $u_0=0$, we have $c=0$. The negative modes of $\mu-m_g$ are the conjugates of the positive ones, and the odd and zeroth modes vanish. Therefore $\mu=m_g$.
:::

## 3.2. Density and the category argument

::: proposition 3.5
The set $\{g\in\mathcal C:\mathcal P_g=\{m_g\}\}$ is dense in $\mathcal C$.
:::

::: proof 3.5
Let $\mathcal U\subset\mathcal C$ be a nonempty smooth open set. Choose a smooth metric $g_0\in\mathcal U$ which is bumpy and belongs to the Li–Staffa residual set. By Corollary 3.2, it has a nondegenerate periodic orbit with a negative compact index variation.

Choose a finite $r\ge 5$ and a sufficiently small $C^r$ ball about $g_0$ such that the orbit and its strict negative index inequality persist, and every smooth metric in this ball belongs to $\mathcal U$. Choose a $C^r$ metric $g_1$ in the ball which is Kupka–Smale and has nonzero twist at all elliptic orbits. The continued orbit is hyperbolic or elliptic. In the latter case, a nearby hyperbolic periodic orbit has the same negative compact index property, by openness on the fixed time interval.

If $M$ is oriented, Contreras–Oliveira supplies a transverse homoclinic to this hyperbolic orbit. If $M$ is nonorientable, first lift $g_1$ to the orientation double cover. The lifted metric is Kupka–Smale: return maps of lifted periodic orbits are iterates of downstairs return maps, and covering maps preserve stable/unstable transversality. The selected orbit lifts to a hyperbolic periodic orbit, possibly with twice the period, and its negative variation lifts. Apply Contreras–Oliveira on the cover to obtain a transverse homoclinic there.

Choose the compatible real-analytic structure and embedding $\iota:M\hookrightarrow\mathbb R^N$ supplied by [16, Section 8, Theorem 1]. If $P_x:\mathbb R^N\to T_xM$ is Euclidean orthogonal projection, then the $C^r$ functions $a_{jk}(x)=g_1(P_xe_j,P_xe_k)$ satisfy
$$
g_1=\sum_{j,k}a_{jk}\,d\iota_j\otimes d\iota_k.
$$
Approximate these finitely many coefficients by symmetric analytic coefficients in $C^r$, using [16, Section 8, Theorem 2(a), (d)]. The resulting analytic tensor $g_2$ is a metric when the approximation is sufficiently close. Hyperbolicity, the chosen transverse homoclinic, and the strict index inequality persist. In the nonorientable case the approximation is made downstairs and pulled back. Proposition 3.4 gives rigidity for $g_2$ or its orientation lift. In the latter case every measure in $\mathcal P_{g_2}$ has the equal-sheet probability lift used in Lemma 3.1, so rigidity descends. Thus $g_2\in\mathcal U$ has the desired property.
:::

@page 7
::: proof 1.2 | Proof of Theorem 1.2
For $n\ge 1$, set
$$
B_n=\{g\in\mathrm{Met}^\infty(M):\text{some }\mu\in\mathcal P_g\text{ satisfies }d_w(\mu,m_g)\ge 1/n\}.
$$
Compactness of $\mathrm{Prob}(Y)$ and (2.1) imply that $B_n$ is closed. Hence the uniqueness set
$$
\{g:\mathcal P_g=\{m_g\}\}=\bigcap_{n\ge 1}(\mathrm{Met}^\infty(M)\setminus B_n)
$$
is a $G_\delta$. Proposition 3.5 makes it residual in $\mathcal C$.

Now let $g$ have this uniqueness property and let $\{\gamma_j\}$ be base-equidistributed. Every weak subsequential limit of
$$
\mu_N=\frac{\sum_{j=1}^N\ell_g(\gamma_j)\eta_{\gamma_j}}{\sum_{j=1}^N\ell_g(\gamma_j)}\tag{3.4}
$$
belongs to $\mathcal P_g$, and therefore equals $m_g$. Compactness gives convergence of the whole sequence. Pushing forward to $G_1(M)$ proves (1.2).
:::
