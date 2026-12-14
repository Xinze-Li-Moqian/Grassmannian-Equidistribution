---
id: GE-S5-variation
kind: step
status: accepted
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:105-116"
package: selection
statement_inputs: [GE-D5-class, GE-D5-conformal, GE-D4-length, GE-D1-metric, GE-D1-region, GE-D4-curve, GE-D4-L, GE-D4-current, GE-D4-intersection, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D1-base]
proof_inputs: [GE-S5-continue, GE-S4-crofton, GE-S5-exist, GE-D1-area, GE-D2-radial]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.conformalLengthVariation
lean_module: GrassmannianYangyang.Frozen.Paper.ConformalLengthVariation
lean_fingerprint: n1:000000000fce1db2
provider_target: GrassmannianYangyang.Provider.conformalLengthVariation
provider_module: GrassmannianYangyang.Provider.Paper.ConformalLengthVariation
layer: paper
---

# GE-S5-variation: Conformal first variation of marked length

## Statement

For each class separately on a conformal ball in O, ∂ᵢℓ_{g_t}(c)=∫_{γ_c(g_t)} fᵢ ds. The closed curve variation vanishes and the metric variation contributes fᵢ per unit arclength.

For every t with g_t∈O, every i and every nontrivial closed class c the derivative is the integral over the full marked period, with no normalization by length.

## Conventions

At each parameter t₀ continue c locally and parametrize γₜ on [0,1] with constant speed equal to its marked length.

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D5-conformal](GE-D5-conformal.md), [GE-D4-length](GE-D4-length.md), [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Fix $t \in \mathbb{R}^m$ with $g_t := \operatorname{conformalFamily}(g, f, t) \in \mathcal{O}$ and coordinate $i \in \operatorname{Fin} m$, and set $g_s := \operatorname{conformalFamily}(g, f, \operatorname{update}(t, i, t_i + s)) = g_t.\mathrm{conformal}(s \cdot f_i)$. Continue $\gamma$ locally along the ray $s \mapsto g_s$ via [GE-S5-continue](GE-S5-continue.md) to obtain continuous marked orbits $\gamma_s$ representing $\delta$ with $\gamma_0 = \gamma$. Using [GE-S4-crofton](GE-S4-crofton.md) and [GE-S5-exist](GE-S5-exist.md), identify $L(s) = \gamma_s.\mathrm{period}$ and show $\gamma_s$ minimizes `loopLength` in its monodromy class for all small $s$. Sandwich $L(s) - L(0)$ from above by testing the fixed curve $\gamma_0$ in $g_s = g_t.\mathrm{conformal}(s \cdot f_i)$ and from below by testing the continued curve $\gamma_s$ in $g_t = g_s.\mathrm{conformal}(-s \cdot f_i)$ via the conformal traversal-length identity; dividing by $s$ and taking $s \to 0$ (using continuity of $\gamma_s$ and the envelope squeeze) yields $\mathrm{HasDerivAt}\, L\, (\int_0^{\gamma.\mathrm{period}} f_i(\pi(\varphi^{g_t}_u(\gamma.\mathrm{point})))\,du)\, 0$. Source argument: `paper/sections/05-selection.tex:105-116`.

### Step 1: Local continuation along the conformal coordinate ray and period identification

Write $g_t := \operatorname{conformalFamily}(g, f, t)$ and $g_s := \operatorname{conformalFamily}(g, f, \operatorname{update}(t, i, t_i + s))$. There exist $\eta > 0$ and a local family of marked orbits $\gamma_s : \mathrm{MarkedOrbit}\, g_s$ for $|s| < \eta$ such that $g_s \in \mathcal{O}$, `Represents g_s δ (γ_s)`, $\gamma_0 = \gamma$, $s \mapsto \gamma_s.\mathrm{period}$ and $s \mapsto \operatorname{radial}(g_s, g_t)(\gamma_s.\mathrm{point})$ are continuous near $0$, $g_s = g_t.\mathrm{conformal}(s \cdot f_i)$, $g_t = g_s.\mathrm{conformal}(-s \cdot f_i)$, and $L(s) = \gamma_s.\mathrm{period}$ for all $|s| < \eta$.

Justification: Apply [GE-S5-continue](GE-S5-continue.md) (`GrassmannianYangyang.orbitContinuation`) at $g_t \in \mathcal{O}$, $\delta \neq 1$, and $\gamma$ (`Represents g_t δ γ`) to obtain an open neighborhood $U \subseteq \mathcal{O}$ of $g_t$ and a continuous branch $b : \forall k : U,\, \mathrm{MarkedOrbit}\, k.\mathrm{val}$ with `Represents k.val δ (b k)`, $(e \triangleright b(k)) = \gamma$ at $k = g_t$, continuous period, and continuous radial transport to $S_{g_t} M$. Because the conformal ray $s \mapsto g_s = g_t.\mathrm{conformal}(s \cdot f_i)$ is continuous in the $C^\infty$ metric topology with $g_0 = g_t \in U$, there is $\eta > 0$ such that $g_s \in U$ and the hypotheses on $L(s)$ and Liouville-current existence $C_s$ hold for all $|s| < \eta$. Setting $\gamma_s := b(\langle g_s, \cdot \rangle)$ gives `Represents g_s δ γ_s`, hence `(closedCurveCurrent g_s o boundary).2 γ_s α.val` by definition of `closedCurveCurrent` and hypothesis `(closedCurveCurrent g o boundary).1 δ α.val`. Applying [GE-S4-crofton](GE-S4-crofton.md) (`GrassmannianYangyang.crofton`) at $g_s$ with a Liouville current $C_s$ yields $L(s) = \operatorname{currentLength}(g_s, \alpha, C_s) = \gamma_s.\mathrm{period}$ for all $|s| < \eta$ (and at $s = 0$, $L(0) = \gamma.\mathrm{period}$). The conformal identities $g_s = g_t.\mathrm{conformal}(s \cdot f_i)$ and $g_t = g_s.\mathrm{conformal}(-s \cdot f_i)$ follow directly from `conformalFamily` and `Function.update`.

### Step 2: Minimality of $\gamma_s$ in its monodromy class and two-sided conformal envelope bounds

For every $|s| < \eta$,
$$
 L(s) \le L(0) \int_0^1 e^{s \cdot f_i(g_t.\mathrm{traversal}\, \gamma(u))}\,du
 \qquad \text{and} \qquad
 L(0) \le L(s) \int_0^1 e^{-s \cdot f_i(g_s.\mathrm{traversal}\, \gamma_s(u))}\,du.
$$

Justification: For any metric $h \in \mathcal{O}$ admitting a Liouville current $C_h$ and any $\varepsilon \in \{\delta, \delta^{-1}\}$, note $\varepsilon \neq 1$, and `(closedCurveCurrent g o boundary).1 δ α.val` implies `(closedCurveCurrent g o boundary).1 ε α.val` because the class predicate is symmetric under $\delta \leftrightarrow \delta^{-1}$. Applying [GE-S5-exist](GE-S5-exist.md) (`GrassmannianYangyang.classMinimizer h ε`) yields a marked orbit $\beta$ with $h.\mathrm{represents}\, \varepsilon\, \beta$ minimizing `h.loopLength` over all piecewise $C^1$ loops with monodromy $\varepsilon$. Since `Represents h δ β` holds, [GE-S4-crofton](GE-S4-crofton.md) forces $\beta.\mathrm{period} = \operatorname{currentLength}(h, \alpha, C_h)$. Applying this at $h = g_s$ with the orientation $\varepsilon_0 \in \{\delta, \delta^{-1}\}$ of $\gamma$ (so $g_t.\mathrm{traversal}\, \gamma$ is piecewise $C^1$ with monodromy $\varepsilon_0$) and evaluating $g_s.\mathrm{loopLength}(g_t.\mathrm{traversal}\, \gamma)$ by the conformal traversal-length identity for $g_s = g_t.\mathrm{conformal}(s \cdot f_i)$ gives
$$
 \mathrm{ENNReal.ofReal}(L(s)) \le (g_t.\mathrm{conformal}(s \cdot f_i)).\mathrm{loopLength}(g_t.\mathrm{traversal}\, \gamma)
  = \mathrm{ENNReal.ofReal}\!\left(L(0) \int_0^1 e^{s \cdot f_i(g_t.\mathrm{traversal}\, \gamma(u))}\,du\right),
$$
yielding the first real inequality. Symmetrically, applying the same minimality at $h = g_t$ with the orientation $\varepsilon_s \in \{\delta, \delta^{-1}\}$ of $\gamma_s$ and evaluating $g_t.\mathrm{loopLength}(g_s.\mathrm{traversal}\, \gamma_s)$ for $g_t = g_s.\mathrm{conformal}(-s \cdot f_i)$ yields the second real inequality.

### Step 3: Uniform first-order expansion of both bounds as $s \to 0$ and squeeze for `HasDerivAt`

Set $I := \int_0^1 f_i(g_t.\mathrm{traversal}\, \gamma(u))\,du$. As $s \to 0$,
$$
 \frac{L(0)}{s} \int_0^1 \bigl(e^{s \cdot f_i(g_t.\mathrm{traversal}\, \gamma(u))} - 1\bigr)\,du \longrightarrow L(0) \cdot I
$$
and
$$
 \frac{L(s)}{s} \int_0^1 \bigl(1 - e^{-s \cdot f_i(g_s.\mathrm{traversal}\, \gamma_s(u))}\bigr)\,du \longrightarrow L(0) \cdot I,
$$
and hence `HasDerivAt L (L 0 * I) 0`.

Justification: Because $M$ is compact and $f_i$ is continuous, there is $C \ge 0$ with $|f_i(x)| \le C$ for all $x \in M$. By Taylor's bound for the exponential on $[-C, C]$ (for $|s| \le 1$), there is $C_1 \ge 0$ such that $|e^{s y} - 1 - s y| \le C_1 s^2$ and $|1 - e^{-s y} - s y| \le C_1 s^2$ whenever $|y| \le C$ and $|s| \le 1$.
- For the upper bound, $|(e^{s f_i(\gamma(u))} - 1)/s - f_i(\gamma(u))| \le C_1 |s|$ uniformly in $u \in [0, 1]$, so integrating over $u \in [0, 1]$ and multiplying by $L(0)$ gives convergence to $L(0) \cdot I$ as $s \to 0$ ($s \neq 0$).
- For the lower bound, $s \mapsto L(s) = \gamma_s.\mathrm{period} \to L(0)$ by Step 1, and $(s, u) \mapsto g_s.\mathrm{traversal}\, \gamma_s(u) = \mathrm{baseProjection}\, g_s\, (\varphi^{g_s}_{u \cdot \gamma_s.\mathrm{period}}(\gamma_s.\mathrm{point}))$ is jointly continuous in $(s, u)$ near $\{0\} \times [0, 1]$ by Step 1 and joint continuity of the radially transported geodesic flow (`Library.Measures.continuous_geodesic_from_reference`). By compactness of $[0, 1]$, $\int_0^1 f_i(g_s.\mathrm{traversal}\, \gamma_s(u))\,du \to I$ as $s \to 0$, and combining with $|(1 - e^{-s f_i(\gamma_s(u))})/s - f_i(\gamma_s(u))| \le C_1 |s|$ gives convergence of the lower quotient to $L(0) \cdot I$ as $s \to 0$ ($s \neq 0$).

By Step 2, for $0 < s < \eta$ we have $\text{lower}(s) \le (L(s) - L(0))/s \le \text{upper}(s)$, while for $-\eta < s < 0$ dividing by $s < 0$ reverses both inequalities to $\text{upper}(s) \le (L(s) - L(0))/s \le \text{lower}(s)$. Applying the squeeze theorem (`tendsto_of_tendsto_of_tendsto_of_le_of_le'`) on $\mathcal{N}[>] 0$ and $\mathcal{N}[<] 0$ and combining via `nhdsLT_sup_nhdsGT` yields `Tendsto (fun s ↦ (L s - L 0) / s) (𝓝[≠] 0) (𝓝 (L 0 * I))`, which is `HasDerivAt L (L 0 * I) 0` (`hasDerivAt_iff_tendsto_slope_zero`).

### Step 4: Change of variables to the unnormalized full-period arclength integral

We have
$$
 L(0) \cdot I = \int_0^{\gamma.\mathrm{period}} f_i\bigl(\mathrm{baseProjection}\, g_t\, (\varphi^{g_t}_u(\gamma.\mathrm{point}))\bigr)\,du.
$$

Justification: Since $L(0) = \gamma.\mathrm{period} > 0$ and $g_t.\mathrm{traversal}\, \gamma(u) = \mathrm{baseProjection}\, g_t\, (\varphi^{g_t}_{u \cdot \gamma.\mathrm{period}}(\gamma.\mathrm{point}))$, applying `intervalIntegral.integral_comp_mul_right` with $c = \gamma.\mathrm{period} \neq 0$ gives
$$
 \gamma.\mathrm{period} \int_0^1 f_i\bigl(\mathrm{baseProjection}\, g_t\, (\varphi^{g_t}_{u \cdot \gamma.\mathrm{period}}(\gamma.\mathrm{point}))\bigr)\,du
  = \int_0^{\gamma.\mathrm{period}} f_i\bigl(\mathrm{baseProjection}\, g_t\, (\varphi^{g_t}_\tau(\gamma.\mathrm{point}))\bigr)\,d\tau,
$$
completing `GrassmannianYangyang.conformalLengthVariation`.

## Lean correspondence

Frozen target `GrassmannianYangyang.conformalLengthVariation` in `GrassmannianYangyang.Frozen.Paper.ConformalLengthVariation`; provider sketch `GrassmannianYangyang.Provider.conformalLengthVariation` in `GrassmannianYangyang.Provider.Paper.ConformalLengthVariation`, using the frozen auxiliary hyperbolic model signature matching `GE-S4-crofton`, `GE-D4-length`, `GE-D4-curve`, `GE-D5-conformal`, and `GE-D5-class`.

- Adapt `GrassmannianEquidistribution.SmoothMetric.conformal_traversal_length` from `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Length.lean:73` at `836d63c`.

## Open issues

None at statement level. The proof obligations above remain.

## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_808f85e254ba | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v3.md
- 2026-12-14 | reviewer: ctx_fb39f42fff76 | scope: acceptance | verdict: pass | campaign/reviews/lead1-variation-acceptance-v1.md
