---
id: f62db0cb4907
type: proposition
---

# Proposition 4.3

## Statement

> [!proposition] Proposition 4.3
> Let $g$ have no conjugate points. Suppose $\nu$ is a finite measure on $S_gM$ invariant under the flow and reversal, with $\pi_*\nu=dA_g$. Write $d\nu=dA_g(x)\,d\nu_x(\theta)$, where $\nu_x$ is a probability. Then
>
> $$
> \begin{aligned}
> i(\mathcal C_g(\nu),\mathcal C_g(\nu))
> &\le\int_M\iint|\sin(\theta-\phi)|\,
> d\nu_x(\theta)\,d\nu_x(\phi)\,dA_g(x)\\
> &\le\frac{2}{\pi}A_g .
> \end{aligned} \tag{4.9}
> $$
>
> If $\mathcal C_g(\nu)=C_g$, then $\nu=L_g$.

## Proof

> [!note]- Proof (click to expand)
> Fix $0<s<\operatorname{inj}_g(M)/3$. Two forward geodesic segments of length $s$ have at most one transverse crossing. Two crossings would give a bigon of perimeter at most $2s$ contained in a normal ball and hence lifting to a bigon in $\widetilde M$, contrary to uniqueness of segments. Also, each segment is embedded. A crossing therefore specifies a unique pair of intersecting lifts of the two segments up to a common deck transformation, by lifting both at the crossing.
>
> Let $P_s$ be the $\nu\otimes\nu$ mass of ordered pairs of vectors whose forward length-$s$ segments cross transversely in their interiors. Disintegrate the lifted measures along lines. For each ordered pair of crossing unoriented lines modulo the deck group, and either orientation of each, the starting times placing the crossing in the two segments range over intervals of length $s$. Reversal symmetry gives weight $1/4$ to each of the four orientation choices. Endpoint times have zero mass by arclength disintegration. Since every pair of representatives of linked endpoints crosses once and the lifted crossing is unique, we obtain
>
> $$
> P_s=s^2 i(\mathcal C_g(\nu),\mathcal C_g(\nu)). \tag{4.10}
> $$
>
> To estimate $P_s$, for small $\varepsilon>0$ put
>
> $$
> K_\varepsilon(x,y)
> =\frac{\mathbf 1_{\{d_g(x,y)<\varepsilon\}}}{\pi\varepsilon^2}.
> $$
>
> Let $P_{y\to x}$ denote parallel transport along the short joining geodesic. For $v,w\in S_gM$ put
>
> $$
> I_\varepsilon(v,w)=\int_{(0,s)^2}
> K_\varepsilon(\gamma_v(t),\gamma_w(a))
> \bigl|\sin\angle\bigl(\dot\gamma_v(t),
> P_{\gamma_w(a)\to\gamma_v(t)}\dot\gamma_w(a)\bigr)\bigr|\,dt\,da ,
> $$
>
> with integrand zero outside the support of the kernel. At an interior transverse crossing the displacement
>
> $$
> (t,a)\longmapsto\exp_{\gamma_v(t)}^{-1}\bigl(\gamma_w(a)\bigr)
> $$
>
> in a local orthonormal frame has derivative with columns $-\dot\gamma_v(t)$ and $\dot\gamma_w(a)$. Its absolute Jacobian there equals the nonzero absolute sine of the crossing angle. Changing variables near the crossing thus gives a contribution tending to one, since the ratio of the sine factor to the absolute Jacobian tends to one at the origin. Hence
>
> $$
> \mathbf 1_{\{\text{interior transverse crossing}\}}
> \le\liminf_{\varepsilon\downarrow0} I_\varepsilon(v,w).
> $$
>
> Applying Fatou’s lemma along any sequence $\varepsilon\downarrow0$ and using flow invariance for the independent shifts $t$ and $a$ gives
>
> $$
> P_s\le s^2\liminf_{\varepsilon\downarrow0}
> \iint K_\varepsilon(x,y)
> |\sin\angle(v,P_{y\to x}w)|\,d\nu(x,v)\,d\nu(y,w). \tag{4.11}
> $$
>
> We compute the limit also for singular conditional measures. By the area expansion in normal coordinates, uniformly in $x$,
>
> $$
> \int_M K_\varepsilon(x,y)\,dA_g(y)
> =\frac{\operatorname{Area}_g(B_g(x,\varepsilon))}{\pi\varepsilon^2}
> =1+O(\varepsilon^2).
> $$
>
> Take a partition of unity in $x$ subordinate to finitely many orthonormal frame charts, with each support compactly inside its chart. Take $\varepsilon$ less than a Lebesgue number of this cover and less than the distance from each support to the complement of its chart. Thus the joining segment stays in the chosen chart. Parallel transport changes the angular difference in this frame by $O(\varepsilon)$. The resulting error in (4.11) tends to zero since $\pi_*\nu=dA_g$ and the displayed masses are uniformly bounded.
>
> Use the absolutely convergent Fourier expansion
>
> $$
> |\sin t|=\frac{2}{\pi}
> -\frac{4}{\pi}\sum_{n\ge1}\frac{\cos(2nt)}{4n^2-1}. \tag{4.12}
> $$
>
> With $\widehat\nu_x(k)=\int e^{-ik\theta}\,d\nu_x(\theta)$ in a frame, each cosine term integrates in the two angles to $\operatorname{Re}\bigl(\widehat\nu_x(2n) \overline{\widehat\nu_y(2n)}\bigr)$. The $K_\varepsilon$ averages in $y$ of each bounded measurable coefficient converge to its value at $x$ almost everywhere by Lebesgue differentiation and the mass estimate above. Dominated convergence in $x$ and absolute summability justify the limit through the series. Thus the limit in (4.11) is the first integral in (4.9). Together with (4.10) this gives the first inequality.
>
> Finally, at almost every $x$, (4.12) gives
>
> $$
> \iint|\sin(\theta-\phi)|\,d\nu_x(\theta)\,d\nu_x(\phi)
> =\frac{2}{\pi}
> -\frac{4}{\pi}\sum_{n\ge1}
> \frac{|\widehat\nu_x(2n)|^2}{4n^2-1}. \tag{4.13}
> $$
>
> This proves the second inequality. If $\mathcal C_g(\nu)=C_g$, [[liouville-current|(4.4)]] forces equality throughout. Hence all nonconstant even coefficients vanish almost everywhere. Reversal symmetry kills the odd modes, so almost every $\nu_x$ is uniform by Fourier uniqueness. Thus $\nu=L_g$.
