---
id: GE-S5-uniform
kind: step
status: audited
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:143-156"
package: selection
statement_inputs: [GE-D5-conformal, GE-D4-length, GE-D4-curve, GE-D4-L, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S5-log, GE-S5-exist, GE-S4-crofton, GE-D1-area, GE-D5-class]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.uniformLengthConvergence
lean_module: GrassmannianYangyang.Frozen.Paper.UniformLengthConvergence
lean_fingerprint: n1:000000006b1ddb73
provider_target: GrassmannianYangyang.Provider.uniformLengthConvergence
provider_module: GrassmannianYangyang.Provider.Paper.UniformLengthConvergence
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S5-uniform: Uniform convergence on compact parameter balls

## Statement

With f₁=1 choose a closed ball having a neighborhood in O. The comparison and convergence at zero to positive A_g imply uniform boundedness and equicontinuity, hence uniform convergence on the ball.

For every such finite family there exists r>0 with sup_{t∈B_r}|F_n(g_t)−ℓ_{g_t}(C_g)|→0.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-conformal](GE-D5-conformal.md), [GE-D4-length](GE-D4-length.md).

## Proof

Outline. Fix a closed ball $K := \overline{B}_R(0) \subset \mathrm{EuclideanSpace}\,\mathbb{R}\,(\operatorname{Fin} m)$ whose conformal image lies in $\mathcal{O}$. Using [GE-S5-exist](GE-S5-exist.md) and [GE-S4-crofton](GE-S4-crofton.md), each $F_n(t)$ is strictly positive on $K$. Applying [GE-S5-log](GE-S5-log.md) yields a uniform Lipschitz bound on $\log F_n$ with constant $M_f := \sum_i \|f_i\|_\infty$ independent of $n$. Since $F_n(0) \to L(0)$ is bounded above, $F_n$ is uniformly bounded on $\mathbb{N} \times K$ by some $B \ge 0$, upgrading the log-Lipschitz bound to a uniform Lipschitz bound $|F_n(t) - F_n(a)| \le B M_f \|t - a\|$ for all $n$ and all $a, t \in K$. In particular each $F_n$ is continuous on $K$, the pointwise limit $L$ inherits the same Lipschitz bound, and a finite $\delta$-net on compact $K$ upgrades pointwise convergence $F_n(t) \to L(t)$ to `TendstoUniformlyOn F L atTop K`. Source argument: `paper/sections/05-selection.tex:143-156`.

### Step 1: Positivity of $F_n$ on $K$ and uniform log-Lipschitz bound via [GE-S5-log](GE-S5-log.md)

Set $K := \overline{B}_R(0) \subset \mathrm{EuclideanSpace}\,\mathbb{R}\,(\operatorname{Fin} m)$ and $M_f := \sum_{i \in \operatorname{Fin} m} \sup_{x \in M} |f_i(x)| \ge 0$. For every $n \in \mathbb{N}$ and every $a, t \in K$, we have $0 < F_n(t)$ and
$$
 \bigl|\log(F_n(t)) - \log(F_n(a))\bigr| \le M_f \cdot \|t - a\|.
$$

Justification: Because $M$ is compact and each $f_i$ is continuous, $\sup_{x \in M} |f_i(x)|$ is finite and nonnegative, so $M_f \ge 0$. Fix $n \in \mathbb{N}$ and $t \in K$. By `hBall t ht`, $g_t := \operatorname{conformalFamily}(g, f, t) \in \mathcal{O}$ has no conjugate points (`interior_subset`), and by hypothesis there exists a Liouville current $C_t$ of $g_t$ with $F_n(t) = w_n \cdot \operatorname{currentLength}(g_t, p, hp, \mathrm{action}, D, c_n, C_t, hC_t)$. Since $\delta_n \neq 1$, [GE-S5-exist](GE-S5-exist.md) (`classMinimizer`) yields a marked orbit $\gamma$ of $g_t$ representing $\delta_n$, whence `(closedCurveCurrent g_t o boundary).2 γ (c n).val` holds, and [GE-S4-crofton](GE-S4-crofton.md) (`crofton`) gives $\operatorname{currentLength}(g_t, \dots, c_n, C_t, hC_t) = \gamma.\mathrm{period} > 0$. Since $w_n > 0$, we obtain $0 < F_n(t)$. Next, for any $a, t \in K$ with Liouville currents $C_a, C_t$, applying [GE-S5-log](GE-S5-log.md) (`GrassmannianYangyang.conformalLogComparison`) with weight $b = w_n > 0$ gives
$$
 \bigl|\log(F_n(t)) - \log(F_n(a))\bigr|
  \le \sup_{x \in M} \left|\sum_{i \in \operatorname{Fin} m} (t_i - a_i) f_i(x)\right|.
$$
For every $x \in M$ and every $i \in \operatorname{Fin} m$, $|t_i - a_i| \le \|t - a\|$ in `EuclideanSpace ℝ (Fin m)` (`PiLp.norm_apply_le`), so
$$
 \left|\sum_{i \in \operatorname{Fin} m} (t_i - a_i) f_i(x)\right|
  \le \sum_{i \in \operatorname{Fin} m} |t_i - a_i| \cdot |f_i(x)|
  \le \|t - a\| \cdot \sum_{i \in \operatorname{Fin} m} \sup_{y \in M} |f_i(y)|
  = M_f \cdot \|t - a\|.
$$
Taking `ciSup_le` over $x \in M$ (nonempty by `ConnectedSpace M`) gives $|\log(F_n(t)) - \log(F_n(a))| \le M_f \cdot \|t - a\|$.

### Step 2: Uniform upper bound and uniform Lipschitz continuity of $F_n$ on $K$

There exists $B \ge 0$ such that $0 < F_n(t) \le B$ for every $n \in \mathbb{N}$ and every $t \in K$, and
$$
 |F_n(t) - F_n(a)| \le (B \cdot M_f) \cdot \|t - a\| \qquad \forall n \in \mathbb{N},\; \forall a, t \in K.
$$
In particular, `ContinuousOn (F n) K` holds for every $n \in \mathbb{N}$.

Justification: Since $0 < R$, $0 \in K$ and $\operatorname{conformalFamily}(g, f, 0) = g$. Taking $C_0 = C_g$ (`hCg`) in the length-limit hypothesis shows `Tendsto (fun n ↦ F n 0) atTop (𝓝 (L 0))`. Because every convergent real sequence is bounded above, there exists $B_0 \ge 0$ such that $F_n(0) \le B_0$ for all $n \in \mathbb{N}$. For any $n \in \mathbb{N}$ and any $t \in K$ ($\|t\| \le R$), Step 1 at $a = 0$ gives $\log(F_n(t)) \le \log(F_n(0)) + M_f R$. Since $F_n(t) > 0$ and $F_n(0) > 0$, exponentiating (`Real.exp_log`, `Real.exp_add`, `Real.exp_le_exp`) yields
$$
 F_n(t) \le F_n(0) \cdot e^{M_f R} \le B := B_0 \cdot e^{M_f R}.
$$
Now for any $n \in \mathbb{N}$ and any $a, t \in K$, write $y_1 := \log(F_n(t))$ and $y_2 := \log(F_n(a))$, so $F_n(t) = e^{y_1} \le B$ and $F_n(a) = e^{y_2} \le B$. By the mean value theorem for `Real.exp` on the closed interval between $y_1$ and $y_2$ (where $e^\xi \le \max(e^{y_1}, e^{y_2}) \le B$), we have $|e^{y_1} - e^{y_2}| \le B \cdot |y_1 - y_2|$. Combining with Step 1 gives $|F_n(t) - F_n(a)| \le (B \cdot M_f) \cdot \|t - a\|$. Thus each $F_n$ is Lipschitz on $K$ (`LipschitzOnWith`), hence `ContinuousOn (F n) K`.

### Step 3: Pointwise convergence $F_n(t) \to L(t)$ and Lipschitz bound for $L$ on $K$

For every $t \in K$, `Tendsto (fun n ↦ F n t) atTop (𝓝 (L t))`, and for all $a, t \in K$,
$$
 |L(t) - L(a)| \le (B \cdot M_f) \cdot \|t - a\|.
$$

Justification: Fix $t \in K$. By `hBall t ht`, $g_t := \operatorname{conformalFamily}(g, f, t)$ satisfies `NoConjugatePoints g_t`, and by hypothesis there exists a Liouville current $C_t$ of $g_t$ with $F_n(t) = w_n \cdot \operatorname{currentLength}(g_t, \dots, c_n, C_t, hC_t)$ and $L(t) = \operatorname{currentLength}(g_t, \dots, C_g, C_t, hC_t)$. The length-limit hypothesis at $h = g_t$ directly yields `Tendsto (fun n ↦ F n t) atTop (𝓝 (L t))`. For any $a, t \in K$, passing to the limit $n \to \infty$ (`le_of_tendsto`) in $|F_n(t) - F_n(a)| \le (B \cdot M_f) \cdot \|t - a\|$ from Step 2 yields $|L(t) - L(a)| \le (B \cdot M_f) \cdot \|t - a\|$.

### Step 4: Finite $\delta$-net on compact $K$ yields `TendstoUniformlyOn F L atTop K`

We have `TendstoUniformlyOn F L atTop K`.

Justification: By `Metric.tendstoUniformlyOn_iff`, fix any $\varepsilon > 0$. Set $C := B \cdot M_f + 1 > 0$ and $\delta := \varepsilon / (3 C) > 0$. Because $K = \overline{B}_R(0)$ in finite-dimensional `EuclideanSpace ℝ (Fin m)` is compact (`isCompact_closedBall`), it is totally bounded (`IsCompact.totallyBounded`), so there exists a finite set $S \subseteq K$ such that $K \subseteq \bigcup_{a \in S} B_\delta(a)$. By Step 3, for each $a \in S$ there is $N_a \in \mathbb{N}$ such that $|F_n(a) - L(a)| < \varepsilon / 3$ for all $n \ge N_a$. Since $S$ is finite, taking $N := \sup_{a \in S} N_a$ gives $|F_n(a) - L(a)| < \varepsilon / 3$ for all $n \ge N$ and all $a \in S$. Now for any $n \ge N$ and any $t \in K$, choose $a \in S$ with $\|t - a\| < \delta$. By the triangle inequality and Steps 2–3,
$$
 |F_n(t) - L(t)|
  \le |F_n(t) - F_n(a)| + |F_n(a) - L(a)| + |L(a) - L(t)|
  < (B \cdot M_f)\delta + \frac{\varepsilon}{3} + (B \cdot M_f)\delta
  < \varepsilon,
$$
since $(B \cdot M_f) \delta < C \delta = \varepsilon / 3$. This establishes `TendstoUniformlyOn F L atTop K`.

## Lean correspondence

Frozen target `GrassmannianYangyang.uniformLengthConvergence` in `GrassmannianYangyang.Frozen.Paper.UniformLengthConvergence`; provider sketch `GrassmannianYangyang.Provider.uniformLengthConvergence` in `GrassmannianYangyang.Provider.Paper.UniformLengthConvergence`, stating uniform convergence `TendstoUniformlyOn` on a closed Euclidean ball `B_R ⊆ ℝ^m` inside `O` using `GE-D5-conformal`, `GE-D4-length`, `GE-D4-curve`, `GE-D4-L`, and `GE-D4-current`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: fail | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_4f2036011393 | scope: statement | verdict: pass | campaign/reviews/selection-uniform-statement-v2.md
- 2026-12-13 | reviewer: ctx_4a8fd70c09f9 | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v4.md
- 2026-12-14 | reviewer: ctx_167170952c2e | scope: acceptance | verdict: pass | campaign/reviews/lead-3-uniform-length-acceptance.md
