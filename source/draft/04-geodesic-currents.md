# 4. Geodesic currents without conjugate points
@page 7
Throughout this section, assume $\chi(M)<0$. Fix an auxiliary hyperbolic metric and identify the ideal boundary of $\widetilde M$ with a circle. A geodesic current is a $\pi_1(M)$-invariant Radon measure on the space of unordered pairs of distinct boundary points. We write $i$ for the continuous symmetric bilinear intersection pairing. Its convention is the mass of ordered pairs of crossing unoriented lines modulo deck transformations; a transverse self-crossing of a closed curve is counted twice.

We use Bonahon’s density theorem and intersection pairing [3, Propositions 2–3]: positive multiples of individual closed-curve currents are dense in the space of currents. We include traversal multiplicities in closed-curve currents.

For completeness, these statements pass to a nonorientable surface without changing their form. Let $\widehat M\to M$ be its orientation cover, with deck involution $\tau$. Regard a downstairs current $C$ as an upstairs current $JC$ on the same boundary-pair space. If $w_n\widehat c_n\to JC$ is a single-curve approximation upstairs, then
$$
\frac{w_n}{2}(\widehat c_n+\tau_*\widehat c_n)\longrightarrow JC.
$$
For the projected parametrized curve $c_n$, one has $Jc_n=\widehat c_n+\tau_*\widehat c_n$. This identity includes one-sided curves and their multiplicities. Thus $(w_n/2)c_n\to C$ downstairs. Moreover,
$$
i_{\widehat M}(J\alpha,J\beta)=2i_M(\alpha,\beta),\tag{4.1}
$$
as follows by taking deck fundamental domains. Continuity and bilinearity therefore descend as well.

@page 8
## 4.1. The current associated with an invariant measure
For a metric $g$ without conjugate points, complete lifted geodesics are globally minimizing [5, Corollary 2.5], are uniform quasi-geodesics for the auxiliary hyperbolic metric, and have ideal endpoints [5, Proposition 2.6 and the following boundary discussion]. Distinct rays from the same point diverge uniformly [13, Proposition A.1 in the published version]. In particular, distinct lifted $g$-geodesics meet at most once, and they cross precisely when their endpoints alternate. These properties also hold on a nonorientable surface by passage to the orientation cover.

Let $\nu$ be a finite invariant reversal-symmetric measure on $S_gM$. Lift it to $S_g\widetilde M$, disintegrate along oriented flow lines with respect to arclength, and add the transverse measures of the two orientations. Pushing this measure on actual unoriented $g$-geodesics to endpoint pairs gives a current, denoted by $\mathscr C_g(\nu)$. Local finiteness follows from uniform tracking and the time-normalizing cutoff formula (4.6), which bounds the mass of every compact endpoint set. We do not choose an inverse to the endpoint map. In particular, different geodesics with the same endpoints are allowed.

Set
$$
dL_g=dA_g\frac{d\theta}{2\pi},\qquad C_g=\mathscr C_g(L_g).\tag{4.2}
$$
The local transverse density for actual unoriented lines crossing a geodesic arc is
$$
\frac{1}{\pi}\sin\theta\,d\theta\,ds,\qquad 0<\theta<\pi.\tag{4.3}
$$
Thus $C_g$ is $2/\pi$ times the customary Liouville current whose intersection with a curve is its marked length. The Crofton identities are
$$
i(c,C_g)=\frac{2}{\pi}\ell_g(c),\qquad i(C_g,C_g)=\frac{2}{\pi}A_g.\tag{4.4}
$$
The construction and the marked-length identity in the no-conjugate setting are given in [5, Proposition 4.1, Definition 4.2, and Proposition 4.4]. The factors in (4.4) follow from (4.3); the second identity counts all crossings against the measure $L_g$. Define
$$
\ell_g(\alpha)=\frac{\pi}{2}i(\alpha,C_g).\tag{4.5}
$$
This agrees with ordinary marked length on curve currents, and $\ell_g(C_g)=A_g$. Also $\mathscr C_g(\nu_\gamma)=c$ when $c$ is the current of $\gamma$.

::: lemma 4.1
Suppose $g_j\to g$ smoothly, all these metrics have no conjugate points, and invariant reversal-symmetric finite measures $\nu_j$ converge weakly to $\nu$ after radial identification. Then
$$
\mathscr C_{g_j}(\nu_j)\longrightarrow\mathscr C_g(\nu).
$$
In particular, $C_{g_j}\to C_g$.
:::

::: proof 4.1
Uniform metric comparison and global minimization make all lifted geodesics uniform quasi-geodesics for the fixed hyperbolic metric. The Morse lemma therefore gives uniform tracking and continuous dependence of ideal endpoints under local convergence of geodesics and metrics.

Let $\psi$ be continuous with compact support on endpoint pairs. The corresponding hyperbolic lines meet a fixed compact ball. Uniform tracking implies that all corresponding actual $g_j$-lines, and the $g$-lines, meet a common larger ball. Choose a compactly supported smooth base function $\chi\ge 0$ which is one on a still larger ball. For a nearby metric $h$ put
$$
T_h(v)=\int_{\mathbb R}\chi(\gamma_v^h(t))\,dt.
$$
On the relevant lines this quantity is bounded below uniformly. For starting vectors based in $\operatorname{supp}\chi$, global minimization bounds all times at which the line is again in $\operatorname{supp}\chi$ by a common constant. Thus the integral uses a fixed finite time interval and varies continuously with $h$ and $v$.

@page 9
Flow disintegration gives
$$
\int\psi\,d\mathscr C_h(\nu_h)=\int_{S_h\widetilde M}\frac{\chi(\pi v)\psi(v_h^-,v_h^+)}{T_h(v)}\,d\widetilde\nu_h(v).\tag{4.6}
$$
Choose the preceding balls for a compact endpoint neighborhood of $\operatorname{supp}\psi$. The integrand is defined to be zero where the numerator vanishes and the denominator is not controlled. It is continuous, is supported over a common compact base set, and converges uniformly as $h\to g$. The lifted measures converge weakly on compact sets, by using finitely many covering charts. Equation (4.6) proves the conclusion.
:::

::: lemma 4.2
If $g$ and $h$ have no conjugate points, then
$$
\ell_h(C_g)\le\int_{S_gM}|v|_h\,dL_g(v).\tag{4.7}
$$
In particular,
$$
\ell_{e^{2f}g}(C_g)\le\int_M e^f\,dA_g\tag{4.8}
$$
whenever $g$ and $e^{2f}g$ have no conjugate points.
:::

::: proof 4.2
Consider pairs of an actual lifted $g$-line and an actual lifted $h$-line. Alternating endpoints force at least one intersection. For a fixed $g$-line, the tangent $h$-lines form a Liouville-null family: in each flow box they are the image of a one-dimensional smooth family in the two-dimensional transverse space. After discarding them, every linked pair contributes at least one transverse crossing.

The local Crofton formula for $h$ along the $g$-line counts all crossings with density $2|v|_h/\pi$. Integrating against the transverse $g$-Liouville measure, and using deck fundamental domains, gives
$$
i(C_g,C_h)\le\frac{2}{\pi}\int_{S_gM}|v|_h\,dL_g.
$$
Multiplication by $\pi/2$ proves (4.7). For conformal metrics $|v|_{e^{2f}g}=e^f$ on $S_gM$, which gives (4.8).
:::

## 4.2. A sharp angular inequality

::: proposition 4.3
Let $g$ have no conjugate points. Suppose $\nu$ is a finite invariant reversal-symmetric measure on $S_gM$ with $\pi_*\nu=dA_g$. Write $d\nu=dA_g(x)\,d\nu_x(\theta)$, where $\nu_x$ is a probability. Then
$$
\begin{aligned}
i(\mathscr C_g(\nu),\mathscr C_g(\nu))&\le\int_M\iint|\sin(\theta-\phi)|\,d\nu_x(\theta)\,d\nu_x(\phi)\,dA_g(x)\\
&\le\frac{2}{\pi}A_g.
\end{aligned}\tag{4.9}
$$
If $\mathscr C_g(\nu)=C_g$, then $\nu=L_g$.
:::

::: proof 4.3
Fix $0<s<\mathrm{inj}_g(M)/3$. Two forward geodesic segments of length $s$ have at most one transverse intersection. Otherwise they form a short contractible bigon, contrary to uniqueness of a lifted geodesic between two points. Let $P_s$ be the $\nu\otimes\nu$ mass of pairs of vectors whose forward length-$s$ segments cross transversely.

Disintegrate the lifted invariant measures into transverse line measures and arclength. For each ordered pair of crossing unoriented lines, each starting time which places the crossing in the forward segment varies over an interval of length $s$. The four choices of orientation each have weight $1/4$. Hence
$$
P_s=s^2i(\mathscr C_g(\nu),\mathscr C_g(\nu)).\tag{4.10}
$$
The endpoint pairing counts precisely these crossings, even if several actual lines have the same endpoints: for any two alternating endpoint pairs, every pair of representatives crosses once. Crossings at segment endpoints have zero product measure because of the arclength factors.

@page 10
For $\varepsilon>0$ small, put
$$
K_\varepsilon(x,y)=\frac{\mathbf 1_{\{d_g(x,y)<\varepsilon\}}}{\pi\varepsilon^2}.
$$
Use parallel transport $P_{y\to x}$ along the short joining geodesic to compare angles. For a fixed pair $(v,w)$ set
$$
I_\varepsilon(v,w)=\int_0^s\int_0^s K_\varepsilon(\gamma_v(t),\gamma_w(a))\left|\sin\angle(\dot\gamma_v(t),P_{\gamma_w(a)\to\gamma_v(t)}\dot\gamma_w(a))\right|\,dt\,da.
$$
At an interior transverse crossing, the displacement map in $(t,a)$ has Jacobian equal to the absolute sine of the crossing angle. The inverse function theorem gives a contribution tending to one. Therefore
$$
\mathbf 1_{\{\text{transverse crossing}\}}\le\liminf_{\varepsilon\downarrow 0}I_\varepsilon(v,w).
$$
Fatou’s lemma and flow invariance give
$$
P_s\le s^2\liminf_{\varepsilon\downarrow 0}\iint K_\varepsilon(x,y)|\sin\angle(v,P_{y\to x}w)|\,d\nu(x,v)\,d\nu(y,w).\tag{4.11}
$$

The last limit is the first integral on the right-hand side of (4.9). Here is the justification when the conditional measures are singular. Work in local orthonormal frames and use a base partition of unity. Parallel transport changes the angular difference by $O(\varepsilon)$. The absolutely convergent Fourier expansion
$$
|\sin t|=\frac{2}{\pi}-\frac{4}{\pi}\sum_{n\ge 1}\frac{\cos(2nt)}{4n^2-1}\tag{4.12}
$$
reduces each term to ball averages of the bounded measurable functions $a_k(x)=\int e^{ik\theta}\,d\nu_x(\theta)$. Lebesgue differentiation gives almost-everywhere convergence, boundedness gives dominated convergence, and absolute summability permits passage through the series. The normalized local base-pair masses are uniformly bounded because $\pi_*\nu=dA_g$, so the $O(\varepsilon)$ transport error vanishes. Equations (4.10) and (4.11) prove the first inequality.

Finally, (4.12) gives
$$
\iint|\sin(\theta-\phi)|\,d\nu_x(\theta)\,d\nu_x(\phi)=\frac{2}{\pi}-\frac{4}{\pi}\sum_{n\ge 1}\frac{|a_{2n}(x)|^2}{4n^2-1}.\tag{4.13}
$$
This proves the second inequality. If $\mathscr C_g(\nu)=C_g$, (4.4) forces equality throughout. Thus every nonzero even Fourier coefficient vanishes almost everywhere. Reversal kills the odd coefficients, and hence $\nu_x=d\theta/(2\pi)$ almost everywhere. This proves $\nu=L_g$.
:::
