---
ref:
  - 2cefb6efc784
record:
  source: tex
  sort: proposition
  title: Proposition 5.3 — Approximation by orbital measures of nearby metrics
  content: For every $g\in\mathcal O$ there exist metrics $h_j\in\mathcal O$ and closed $h_j$-geodesics $\gamma_j$ with $h_j\to g$ smoothly and $\eta_{\gamma_j}\rightharpoonup m_g$.
  commentary: |-
    - Stated in the draft; p. 11–12.
    - Rests on: \entryref{e25d105fc087}{No-conjugate set, its complement and its interior (1.3)}, \entryref{6ddb6c6cd378}{Symmetrized orbital measure and probability (1.5)}, \entryref{94b4be7ebbad}{Weighted closed curves approximating C_g (5.4)–(5.5)}, \entryref{e835e08bb7c1}{log F_n is uniformly Lipschitz in t (5.6)}, \entryref{ef18f8079283}{Q has a unique maximum at 0 (5.7)}, \entryref{504df7b4735f}{Critical points give prescribed base moments (5.8)}, \entryref{52c92c16a03e}{Metrics h_m → g with prescribed base projection (5.9)}, \entryref{57fa2a1d43ef}{𝒫g is closed under limits of metrics (2.1)}, \entryref{b4650a59bb83}{Lemma 4.1}, \entryref{d82b8e776c6a}{Proposition 4.3}.
  proof: |-
    Approximate the Liouville current by weighted single curves \entryref{94b4be7ebbad}{(5.4)}, turn the lengths into functions of a finite conformal parameter, and maximize $Q_n$ \entryref{ef18f8079283}{(5.7)}: the critical-point equations \entryref{504df7b4735f}{(5.8)} say that the orbital measures of the continued curves have the right base moments. A diagonal choice \entryref{52c92c16a03e}{(5.9)} gives $h_m\to g$ and $\nu_m$ with $\pi_*\nu_m\rightharpoonup dA_g$ and $C_{h_m}(\nu_m)\to C_g$.

    Let $\nu$ be any weak subsequential limit of $\nu_m$. It is $g$-invariant by \entryref{57fa2a1d43ef}{(2.1)}, reversal-symmetric, and has base projection $dA_g$. By \entryref{b4650a59bb83}{Lemma 4.1}, $C_g(\nu)=\lim C_{h_m}(\nu_m)=C_g$. By \entryref{d82b8e776c6a}{Proposition 4.3}, $\nu=L_g$. Every subsequential limit is the same, so $\nu_m\rightharpoonup L_g$; normalizing by total mass cancels the weights $w_{n(m)}$ and gives $\eta_{\gamma_m}\rightharpoonup m_g$.
---
