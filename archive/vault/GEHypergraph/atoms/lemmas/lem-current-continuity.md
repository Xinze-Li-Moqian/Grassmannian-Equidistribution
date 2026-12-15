---
id: 832bbca3901c
type: lemma
---

# Lemma 4.1

## Statement

> [!lemma] Lemma 4.1
> Suppose $g_j\to g$ smoothly in $\mathcal N$ and the finite measures $\nu_j$ on $S_{g_j}M$, invariant under the corresponding flows and reversal, converge weakly to $\nu$ after radial identification. Then
>
> $$
> \mathcal C_{g_j}(\nu_j)\longrightarrow\mathcal C_g(\nu).
> $$
>
> In particular $C_{g_j}\to C_g$.

## Proof

> [!note]- Proof (click to expand)
> The limit is invariant by [[pg|(2.1)]] and reversal symmetry passes to the limit. Let $\psi$ be continuous with compact support on endpoint pairs. Hyperbolic lines with endpoint pairs in a compact neighborhood of $\operatorname{supp}\psi$ meet a fixed compact ball. Uniform tracking puts all corresponding lines for $g$ and the $g_j$ through a common larger ball. Take $\chi\in C_c^\infty(\widetilde M)$ nonnegative and equal to one on a still larger ball. For $(h,\rho)$ equal to $(g_j,\nu_j)$ or $(g,\nu)$, put
>
> $$
> T_h(v)=\int_{\mathbb R}\chi(\gamma_v^h(t))\,dt .
> $$
>
> This is uniformly bounded below by a positive constant on the relevant lines. For starting points in $\operatorname{supp}\chi$, all visits to $\operatorname{supp}\chi$ occur in a common bounded time interval by minimization. Hence $T_h(v)$ varies continuously there with $h$ and $v$. If $\widetilde\rho$ denotes the local lift of $\rho$, disintegration gives
>
> $$
> \int\psi\,d\mathcal C_h(\rho)
> =\int_{S_h\widetilde M}
> \frac{\chi(\pi v)\psi(v_h^-,v_h^+)}{T_h(v)}\,d\widetilde\rho(v). \tag{4.6}
> $$
>
> The factor $\chi/T_h$ integrates to one along each relevant line. Define the quotient in (4.6) to be zero wherever $T_h=0$. At such a point either the base point lies outside $\operatorname{supp}\chi$ or the endpoint pair lies outside the chosen neighborhood of $\operatorname{supp}\psi$. Thus the numerator vanishes on a neighborhood there. Joint continuity and the common compact support give uniform convergence of the integrands under radial identification. The lifted measures converge on compactly supported tests by a partition of unity in finitely many covering charts. This proves the assertion, including its application to $L_{g_j}\to L_g$.
