---
id: GE-S5-penalty
kind: step
status: audited
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:158-170"
package: selection
statement_inputs: [GE-D5-conformal, GE-D4-length, GE-D1-area, GE-D4-curve, GE-D4-L, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-uniform, GE-L4.2, GE-S4-crofton, GE-D4-mass]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.penaltyMaximizers
lean_module: GrassmannianYangyang.Frozen.Paper.PenaltyMaximizers
lean_fingerprint: n1:0000000066987d79
provider_target: GrassmannianYangyang.Provider.penaltyMaximizers
provider_module: GrassmannianYangyang.Provider.Paper.PenaltyMaximizers
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S5-penalty: Interior maximizing parameters tend to zero

## Statement

Subtract ∫exp(Σ tᵢfᵢ)dA_g and ‖t‖² from Fₙ(g_t). The limiting function is at most −‖t‖² and equals zero at zero. Any maximizers converge to zero and eventually lie in the interior.

On the fixed closed ball maximizers exist, every choice t_n tends to zero and all such choices are eventually interior.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-conformal](GE-D5-conformal.md), [GE-D4-length](GE-D4-length.md), [GE-D1-area](GE-D1-area.md).

## Proof

Outline. On the closed ball $K := \overline{B}_R(0) \subset \mathbb{R}^m$, define the limiting length function $L(t) := \ell_{g_t}(C_g)$ (shown independent of the choice of Liouville current $C_t$ by [GE-S4-crofton](GE-S4-crofton.md) and uniqueness of limits in $\mathbb{R}$). Apply [GE-S5-uniform](GE-S5-uniform.md) to obtain continuity of each $F_n$ on $K$ and uniform convergence $F_n \to L$ on $K$. Continuity of the area-exponential integral and of $\|t\|^2$ yields continuity of each $Q_n$ on compact nonempty $K$ (hence existence of maximizers) and uniform convergence $Q_n \to Q_{\lim}$ on $K$. By [GE-L4.2](GE-L4.2.md) and [GE-S4-crofton](GE-S4-crofton.md), $Q_{\lim}(t) \le -\|t\|^2$ on $K$ with $Q_{\lim}(0) = 0$. Uniform convergence forces $\|t_n\|^2 \le 2 \sup_{x \in K} |Q_n(x) - Q_{\lim}(x)| \to 0$ for every sequence of maximizers $t_n \in K$, whence $t_n \to 0$ and eventually $\|t_n\| < R$. Source argument: `paper/sections/05-selection.tex:158-170`.

### Step 1: Well-definedness of $L$ on $K$, continuity of $F_n$, and uniform convergence $F_n \to L$ via [GE-S5-uniform](GE-S5-uniform.md)

There exists a function $L : \mathrm{EuclideanSpace}\,\mathbb{R}\,(\operatorname{Fin} m) \to \mathbb{R}$ such that for every $t \in K := \overline{B}_R(0)$ and every Liouville current $C_t$ (`hCt : liouvilleCurrent g_t p hp Ct.val`), $L(t) = \operatorname{currentLength}(g_t, p, hp, \mathrm{action}, D, C_g, C_t, hC_t)$. Moreover, `ContinuousOn (F n) K` holds for every $n \in \mathbb{N}$ and `TendstoUniformlyOn F L atTop K`.

Justification: Fix $t \in K$ and let $g_t := \operatorname{conformalFamily}(g, f, t) \in \mathcal{O}$ (`hBall t ht`). By hypothesis there exists at least one Liouville current $C_t^{(0)}$ for $g_t$; define $L(t) := \operatorname{currentLength}(g_t, p, hp, \mathrm{action}, D, C_g, C_t^{(0)}, hC_t^{(0)})$ on $K$ (and $0$ off $K$). To see that $L(t)$ agrees with $\operatorname{currentLength}(g_t, p, hp, \mathrm{action}, D, C_g, C_t, hC_t)$ for every Liouville current $C_t$ of $g_t$, note that for each $n$ the fixed curve current $c_n$ represents $\delta_n \neq 1$, and by hypothesis $F_n(t) = w_n \cdot \operatorname{currentLength}(g_t, \dots, c_n, C_t, hC_t)$ for every choice of $C_t$ (so both sequences $n \mapsto w_n \cdot \operatorname{currentLength}(g_t, \dots, c_n, C_t^{(0)}, hC_t^{(0)})$ and $n \mapsto w_n \cdot \operatorname{currentLength}(g_t, \dots, c_n, C_t, hC_t)$ coincide with $n \mapsto F_n(t)$). Since the length-limit hypothesis at $h = g_t$ (`interior_subset (hBall t ht)`) implies $F_n(t) \to \operatorname{currentLength}(g_t, \dots, C_g, C_t, hC_t)$ for every $C_t$, uniqueness of limits in the Hausdorff space $\mathbb{R}$ (`tendsto_nhds_unique`) gives $L(t) = \operatorname{currentLength}(g_t, \dots, C_g, C_t, hC_t)$ for all $C_t$. Applying [GE-S5-uniform](GE-S5-uniform.md) (`GrassmannianYangyang.uniformLengthConvergence`) to $R$, $hR$, `hBall`, $F$, and $L$ directly gives `(∀ n, ContinuousOn (F n) K)` and `TendstoUniformlyOn F L atTop K`.

### Step 2: Continuity of $Q_n$, existence of maximizers on $K$, and uniform convergence $Q_n \to Q_{\lim}$

Set $E_{\mathrm{area}}(t) := \int_M \exp(\sum_{i=1}^m t_i f_i(x))\,dA_g(x)$ and $Q_{\lim}(t) := L(t) - E_{\mathrm{area}}(t) - \|t\|^2$. Then `ContinuousOn (Q n) K` for every $n \in \mathbb{N}$, every $Q_n$ attains a maximum on $K$ (`∃ x ∈ K, IsMaxOn (Q n) K x`), and `TendstoUniformlyOn Q Q_lim atTop K`.

Justification: Because $M$ is compact and each $f_i$ is continuous, the map $(t, x) \mapsto \exp(\sum_i t_i f_i(x))$ is jointly continuous on $\mathbb{R}^m \times M$ and uniformly bounded on every bounded set of $t$, while $\operatorname{area}(g)$ is a finite Borel measure on $M$. By dominated convergence (`continuous_of_dominated`, or compactness of $M$ via the tube lemma), $t \mapsto E_{\mathrm{area}}(t)$ is continuous on $\mathrm{EuclideanSpace}\,\mathbb{R}\,(\operatorname{Fin} m)$, and $t \mapsto \|t\|^2$ is continuous. Combining with `ContinuousOn (F n) K` from Step 1 gives `ContinuousOn (Q n) K`. Because $K = \overline{B}_R(0)$ in finite-dimensional `EuclideanSpace ℝ (Fin m)` is compact (`isCompact_closedBall`) and nonempty ($0 \in K$ since $0 < R$), `IsCompact.exists_isMaxOn` yields `∃ x ∈ K, IsMaxOn (Q n) K x` for every $n \in \mathbb{N}$. Since $Q_n(t) - Q_{\lim}(t) = F_n(t) - L(t)$ for all $t \in K$, `TendstoUniformlyOn F L atTop K` from Step 1 implies `TendstoUniformlyOn Q Q_lim atTop K`.

### Step 3: Strict quadratic upper bound $Q_{\lim}(t) \le -\|t\|^2$ on $K$ with $Q_{\lim}(0) = 0$

We have $Q_{\lim}(t) \le -\|t\|^2$ for every $t \in K$, and $Q_{\lim}(0) = 0$.

Justification:
- For any $t \in K$, let $g_t := \operatorname{conformalFamily}(g, f, t) = g.\mathrm{conformal}(\sum_i t_i \cdot f_i)$. Both $g$ and $g_t$ have no conjugate points (`interior_subset hg`, `interior_subset (hBall t ht)`), and $g_t$ admits a Liouville current $C_t$. Applying the conformal clause of [GE-L4.2](GE-L4.2.md) (`GrassmannianYangyang.currentLengthBound`) to $g$, $g_t$, $u := \sum_i t_i \cdot f_i$, $C_g$, and $C_t$ gives
$$
 L(t) = \operatorname{currentLength}(g_t, p, hp, \mathrm{action}, D, C_g, C_t, hC_t)
  \le \int_M \exp\!\left(\sum_{i=1}^m t_i f_i(x)\right)\,dA_g(x) = E_{\mathrm{area}}(t),
$$
  hence $Q_{\lim}(t) = L(t) - E_{\mathrm{area}}(t) - \|t\|^2 \le -\|t\|^2$.
- At $t = 0 \in K$, $\sum_i 0 \cdot f_i = 0$ so $g_0 = \operatorname{conformalFamily}(g, f, 0) = g$ (using `conformal_zero` / extensionality of `SmoothMetric`). Taking $C_0 = C_g$ (`hCg`) in Step 1 and applying the area clause of [GE-S4-crofton](GE-S4-crofton.md) (`GrassmannianYangyang.crofton`) at $g$ gives $L(0) = \operatorname{currentLength}(g, p, hp, \mathrm{action}, D, C_g, C_g, hC_g) = ((\operatorname{area}\, g).\mathrm{mass} : \mathbb{R})$. Meanwhile $E_{\mathrm{area}}(0) = \int_M 1\,dA_g = ((\operatorname{area}\, g).\mathrm{mass} : \mathbb{R})$ and $\|0\|^2 = 0$, so $Q_{\lim}(0) = 0$.

### Step 4: Convergence $t_n \to 0$ and eventual interiority $\|t_n\| < R$ for every sequence of maximizers

For every sequence $t : \mathbb{N} \to \mathrm{EuclideanSpace}\,\mathbb{R}\,(\operatorname{Fin} m)$ with $t_n \in K$ and `IsMaxOn (Q n) K (t n)` for all $n$, we have `Tendsto t atTop (𝓝 0)` and `∀ᶠ n in atTop, ‖t n‖ < R`.

Justification: Fix any $\varepsilon > 0$. By `TendstoUniformlyOn Q Q_lim atTop K` (Step 2), for all sufficiently large $n$ we have $|Q_n(x) - Q_{\lim}(x)| < \varepsilon^2 / 2$ for every $x \in K$. Since $0 \in K$, $t_n \in K$, and `IsMaxOn (Q n) K (t n)` gives $Q_n(0) \le Q_n(t_n)$, Step 3 implies for all sufficiently large $n$:
$$
 0 = Q_{\lim}(0) < Q_n(0) + \frac{\varepsilon^2}{2} \le Q_n(t_n) + \frac{\varepsilon^2}{2} < Q_{\lim}(t_n) + \varepsilon^2 \le -\|t_n\|^2 + \varepsilon^2,
$$
hence $\|t_n\|^2 < \varepsilon^2$ and therefore $\|t_n\| < \varepsilon$ (since $\|t_n\| \ge 0$ and $\varepsilon > 0$). Because $\varepsilon > 0$ is arbitrary, `Metric.tendsto_atTop` yields `Tendsto t atTop (𝓝 0)`. Specializing to $\varepsilon = R > 0$ (`hR`) immediately gives `∀ᶠ n in atTop, ‖t n‖ < R`.

## Lean correspondence

Frozen target `GrassmannianYangyang.penaltyMaximizers` in `GrassmannianYangyang.Frozen.Paper.PenaltyMaximizers`; provider sketch `GrassmannianYangyang.Provider.penaltyMaximizers` in `GrassmannianYangyang.Provider.Paper.PenaltyMaximizers`, stating existence of maximizers on `Metric.closedBall (0 : EuclideanSpace ℝ (Fin m)) R`, convergence to `0`, and eventual interiority `‖t n‖ < R`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_808f85e254ba | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v3.md
- 2026-12-14 | reviewer: ctx_fbd9d7ed40bc | scope: acceptance | verdict: pass | campaign/reviews/lead1-penalty-acceptance-v1.md
