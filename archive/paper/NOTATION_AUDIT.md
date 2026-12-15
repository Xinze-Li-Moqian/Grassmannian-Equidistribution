# Notation audit

**12 December 2026 · 20-page manuscript.** I compared the [draft](draft.pdf), the [revision](main.pdf) and [Marques–Neves–Song, arXiv:1712.06238v2](https://arxiv.org/pdf/1712.06238v2) (MNS). The guiding distinction is between displaying the geometric weight and naming an object that the proof subsequently manipulates.

## Matched passages

I reran `python3 -B audit/scripts/notation_cost.py` and supplied the additional transcriptions to the same calculator. The [benchmark](../audit/NOTATION_BENCHMARK.md) counts visible tokens, including indices, operators, differentials, delimiters, internal commas and the fraction bar. Uses follow the definition. A formula that remains in place without its left side is charged on both sides. “Named” includes the definition, with one token for an implicit equality. Each row compares two renderings of the same passage. “Hyp.” marks a name absent from the source. The examples overlap and provide no whole-paper score.

| Passage and candidate name | Uses | Definition | Direct | Named | Direct / named | Decision |
|---|---:|---:|---:|---:|---:|---|
| MNS pp. 1–2, (1)–(2), $S_q$ (hyp.) | 2 | 14 | 22 | 18 | 1.22 | Both denominators explicit |
| Draft p. 1, (1.2), $L_j$ (hyp.) | 2 | 9 | 12 | 13 | 0.92 | Length explicit |
| [Revision p. 1, (1.2)](sections/01-introduction.tex#L35), $L_j$ (hyp.) | 2 | 9 | 12 | 13 | 0.92 | Same |
| MNS p. 3, measure reformulation, $A_q$ (hyp.) | 0 | 23 | 20 | 23 | 0.87 | Average displayed once |
| Draft p. 7, (3.4), $\mu_N$ | 0 | 29 | 26 | 29 | 0.90 | Delete name |
| [Revision p. 10, (3.4)](sections/03-conjugate-points.tex#L349), $\mu_N$ (hyp.) | 0 | 29 | 26 | 29 | 0.90 | Average retained |
| MNS pp. 14–15, (13) through first bound, $X_{N,i}$ | 4 | 23 | 90 | 45 | 2.00 | List entry |
| Draft pp. 11–12, (5.5)–(5.7), $F_n$ | 5 | 14 | 43 | 42 | 1.02 | Function of a metric |
| [Revision p. 17, (5.5)–(5.7)](sections/05-selection.tex#L134), $F_n$ | 5 | 14 | 43 | 42 | 1.02 | Keep |
| Draft pp. 11–12 to revision p. 17, (5.4), (5.9), $\alpha_n$ | 1 | 7 | 14 | 12 | 1.17 | Expose selected indices |
| Draft p. 12 to revision p. 17, (5.7) and its limit, $S(t)$ | 2 | 17 | 24 | 25 | 0.96 | Show integral |
| Draft p. 12 to revision p. 17, left side of (5.8), $\nu_n$ | 1 | 14 | 18 | 25 | 0.72 | Use (1.5) directly |

**Theorem 1.1.** MNS print $\sum_{j=1}^q\operatorname{vol}_g(\Sigma_j)$ in both displays. A name would save four tokens over two pages. Keeping the sum lets readers see the weighting in either formula alone. Here the unchanged pair in lines 37 and 39 is $\int_0^{\ell_g(\gamma_j)}$ and $\sum_{j=1}^N\ell_g(\gamma_j)$. Replacing both lengths by $L_j$ costs $9+2+2$ against $6+6$ and obscures the common metric. The local $\ell$ in (1.5) belongs to one fixed orbit. Its two appearances tie the mass of $\nu_\gamma$ to the normalization $\eta_\gamma=\ell^{-1}\nu_\gamma$.

**End of Theorem 1.2.** MNS write $\frac{\sum_{j=1}^q\mu_{\Sigma_j}}{\sum_{j=1}^q\mu_{\Sigma_j}(M)}\to\frac{\mu}{\mu(M)}$ with no subsequent use for an aggregate name. The left side costs $8+1+11$. Our change is
$$
\mu_N=\frac{\sum_{j=1}^N\ell_g(\gamma_j)\eta_{\gamma_j}}
                 {\sum_{j=1}^N\ell_g(\gamma_j)}
\quad\longmapsto\quad
\frac{\sum_{j=1}^N\ell_g(\gamma_j)\eta_{\gamma_j}}
     {\sum_{j=1}^N\ell_g(\gamma_j)}.
$$
The proof operates on each average and its weak limits in words. Both the pushforward here and the tail estimate in §6 refer to (3.4) directly.

**Proposition 5.3.** MNS name $X_{N,i}=\int_{\Sigma_{N,i}}\operatorname{Tr}_{\Sigma_{N,i}}(h)\,d\Sigma_{N,i}$. Count the unbarred entry in (13), the sentence introducing two sequences, $Y_j=X_{N(j),i(j)}$ and the first bound on $|X_{N,i}|$. The changed subscript occurs three times in the expanded integral. Our $F_n(h)=w_n\ell_h(c_n)$ is unchanged. The five arguments are $h,g_t,g_a,g,g_t$ (lines 136, 151 twice, 154 and 162). The costs are $8+9+9+8+9$ and $14+5+6+6+5+6$. The saving is only one token. The name makes clear that (5.6) compares the same function at two metrics.

Three changes in [the same proof](sections/05-selection.tex#L128) make the selection easier to follow.

- In (5.4) and (5.9), $\alpha_n=w_nc_n\to C_g$ and $\alpha_{n(m)}\to C_g$ become $w_nc_n\to C_g$ and $w_{n(m)}c_{n(m)}\to C_g$. The extra two tokens ($4+10$ versus $7+5$) display the same index on the weight and class.
- $S(t)=\int_M e^{\sum_i t_i f_i}\,dA_g$ and $Q_n(t)=F_n(g_t)-S(t)-|t|^2$ become $Q_n(t)=F_n(g_t)-\int_M e^{\sum_i t_i f_i}\,dA_g-|t|^2$. The same substitution in $Q$ makes (4.8) visible twice.
- $\nu_n=w_n\nu_{\gamma_{c_n}(g_{t_n})}$ followed by $\int_M f_i\,d(\pi_*\nu_n)$ becomes $w_n\int_{\gamma_{c_n}(g_{t_n})}f_i\,ds_{g_{t_n}}$. This count uses the identity on base tests in (1.5), with $14+11$ against $2+1+8+2+5$. The weighted measure $\nu_m=w_{n(m)}\nu_{\gamma_m}$ is first named after diagonal selection (line 186), when its mass, projection, current and weak limits all matter.

## Scope checks across the six sections

- **§§1–2.** Use $H(x,[v])$ for line tests and $\phi(x,v)$ for bundle tests. The conventional frame field $H=[V,X]$ is local to the transport calculation. In [the local lemma](sections/02-preliminaries.tex#L173) the formula in [G1](G1.md), $F(z)=e^{i(\alpha+b|z|^2/2)}z+R(z)$, became $\Phi(z)=e^{i(\alpha+b|z|^2/2)}z+E(z)$. This keeps $F=1+2u$ and reversal $R$ available throughout the argument.
- **§3.** Draft p. 6 introduces $H=u|_{\rm section}-c$ and $H(x,y)=y^mB(x,y)$. [Line 184](sections/03-conjugate-points.tex#L184) gives $u|_\Sigma(x,y)-c=y^mB(x,y)$ directly. The crossing points appear as $(x_n,0)$ without a second label $q_n$. Retain $B_n$ on p. 10 even with one symbolic reuse. It isolates exactly the closed set needed for the category argument.
- **§4.** In [(4.6)](sections/04-currents.tex#L190), $\mathcal C_h(\nu_h)$ and $\widetilde\nu_h$ become $\mathcal C_h(\rho)$ and $\widetilde\rho$ with $(h,\rho)=(g_j,\nu_j)$ or $(g,\nu)$. The same metric can occur with different measures. The map $\mathcal C_g$, its value $C_g=\mathcal C_g(L_g)$ and $L_g=A_gm_g$ have distinct roles. Draft p. 10 uses $a_k(x)=\int e^{ik\theta}d\nu_x$. [Line 347](sections/04-currents.tex#L347) uses $\widehat\nu_x(k)=\int e^{-ik\theta}d\nu_x$, matching (2.5) and indicating the measure. Conjugation preserves the squared modulus in (4.13).
- **§§5–6.** Keep $E_k$ for openness, density and intersection in $\mathcal O$. In §6, $\mathcal R$ again denotes the set in Theorem 1.1, now constructed in the full metric space. [The tail argument](sections/06-conclusion.tex#L25) uses (1.6) and (3.4) without a new partial sum. Corollary 6.1 resets $u=\mu-m_g$ locally for the full distribution, distinct from the positive modes in (2.6).

I checked all six inputs against the rendered pages for unused names, single uses, duplicate names, local reuse and distance to first use. I included prose references, shifted indices and macro expansions. All seven declared mathematical operators occur. The single-use `\Int` and `\inj` typeset standard operators. No unused mathematical definition surfaced in this reading. Scope and the choice to count a substitution as one use remain editorial judgments.
