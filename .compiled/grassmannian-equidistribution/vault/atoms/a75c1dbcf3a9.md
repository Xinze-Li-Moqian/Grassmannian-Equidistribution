---
ref:
  - a75c1dbcf3a9
record:
  source: tex
  sort: claim
  title: Compactness and closed graph of 𝒫g (2.1)
  content: Write $\mathcal P_g$ for the probabilities satisfying \entryref{9554f1ebe292}{(1.4)}. These form a compact set containing $m_g$, and the assignment $g\mapsto\mathcal P_g$ has closed graph.
  commentary: Running text of Section 2.1. Not numbered in the paper.
  proof: |-
    Indeed, projection and reversal pass to weak limits. For invariance, if $g_j\to g$ smoothly and finite measures $\mu_j$ of bounded mass converge weakly to $\mu$, uniform convergence of $X_{g_j}\phi$ gives

    $$
    \int_Y X_{g_j}\phi\,d\mu_j=0\quad\Longrightarrow\quad
    \int_Y X_g\phi\,d\mu=0
    \qquad (\phi\in C^\infty(Y)). \tag{2.1}
    $$

    Indeed, the derivative of $\int_Y\phi\circ\varphi_t^g\,d\mu$ is $\int_Y X_g(\phi\circ\varphi_t^g)\,d\mu$, so vanishing for every test is equivalent to flow invariance.
---
