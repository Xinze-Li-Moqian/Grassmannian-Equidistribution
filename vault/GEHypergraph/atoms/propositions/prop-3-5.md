---
id: a6ad8258fad2
type: proposition
rigor: stated
---

# Proposition 3.5 — Rigid metrics are dense in 𝒞

Rigid metrics are dense in 𝒞.

## Statement

> [!proposition] Proposition 3.5
> The set $\{g\in\mathcal C:\mathcal P_g=\{m_g\}\}$ is dense in $\mathcal C$.


## Proof

> [!note]- Proof (click to expand)
> Let $\mathcal U\subset\mathcal C$ be nonempty and open.
>
> 1. Choose $g_0\in\mathcal U$ [[w1-bumpy|bumpy]] and in the [[w11-thm11|Li–Staffa residual set]] (the intersection of two residual sets is residual, hence meets $\mathcal U$). By [[cor-3-2|Corollary 3.2]], $g_0$ has a closed geodesic with conjugate points, i.e. (index characterization) a nondegenerate periodic orbit with a negative compact index variation.
>
> 2. $\mathcal U$ contains all smooth metrics in some $C^k$-ball about $g_0$. Choose a finite $r\ge\max(5,k)$ and a small $C^r$-ball $B$ about $g_0$ on which the orbit continues and keeps its strict negative index inequality (both persist on a fixed compact time interval); every smooth metric of $B$ lies in $\mathcal U$.
>
> 3. Choose $g_1\in B$ of class $C^r$ that is Kupka–Smale with nonzero twist at every elliptic orbit [[w6-thmA|Contreras–Oliveira, Thm A]]. The continued orbit is hyperbolic or elliptic. If elliptic, hyperbolic orbits accumulate on it [6], and a nearby hyperbolic orbit has the same negative compact index property by openness on the fixed interval.
>
> 4. Homoclinic. If $M$ is oriented, [6] gives a transverse homoclinic to this hyperbolic orbit. If not, lift $g_1$ to the [[step-double-cover|orientation double cover]]: the lift is Kupka–Smale, the orbit lifts to a hyperbolic orbit (perhaps of twice the period) with its negative variation, and [6] on the cover gives a transverse homoclinic.
>
> 5. Analytic approximation. Take the compatible analytic structure and embedding $\iota:M\hookrightarrow\mathbb R^N$ of [[w16-thm1|Whitney, Thm 1]]. With $P_x:\mathbb R^N\to T_xM$ orthogonal projection, the $C^r$ functions $a_{jk}(x)=g_1(P_xe_j,P_xe_k)$ satisfy $g_1=\sum_{j,k}a_{jk}\,d\iota_j\otimes d\iota_k$. Approximate the finitely many $a_{jk}$ in $C^r$ by symmetric analytic coefficients [[w16-thm2|Whitney, Thm 2(a),(d)]]; the resulting analytic tensor $g_2$ is a metric when close enough, lies in $B$ (hence in $\mathcal U$), and keeps hyperbolicity, the transverse homoclinic and the strict index inequality. In the nonorientable case the approximation is made downstairs and pulled back.
>
> 6. Rigidity. [[prop-3-4|Proposition 3.4]] applies to $g_2$, or to its orientation lift; in the latter case every $\mu\in\mathcal P_{g_2}$ has the equal-sheet lift in $\mathcal P_{\hat g_2}=\{m_{\hat g_2}\}$, so rigidity descends. Thus $g_2\in\mathcal U$ and $\mathcal P_{g_2}=\{m_{g_2}\}$.


## Notes

> [!note]- Notes (click to expand)
> - Stated in the draft; p. 6–7.
> - Rests on: [[def-p|Invariant, reversal-symmetric probabilities with area projection (1.4)]], [[def-nco|No-conjugate set, its complement and its interior (1.3)]], [[cor-3-2|Corollary 3.2]], [[prop-3-4|Proposition 3.4]], [[w1-bumpy|Generic metrics are bumpy (Anosov)]], [[w11-thm11|Generic metrics have base-equidistributed closed geodesics (Li–Staffa)]], [[w6-thmA|Kupka–Smale with twist is generic in Cr (Contreras–Oliveira)]], [[w6-accum|Hyperbolic orbits accumulate on elliptic twist orbits (Contreras–Oliveira)]], [[w6-homoclinic|Every hyperbolic closed geodesic has a transverse homoclinic (Contreras–Oliveira)]], [[w16-thm1|Compatible analytic structure and embedding (Whitney)]], [[w16-thm2|Cr functions are Cr-close to analytic ones (Whitney)]], [[step-conj-open|Index characterization of conjugate points]], [[step-double-cover|Reduction of the nonorientable case]], [[std-ift|Continuation of periodic orbits]], [[std-baire|Baire category]].
