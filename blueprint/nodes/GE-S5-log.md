---
id: GE-S5-log
kind: step
status: audited
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:143-154"
package: selection
statement_inputs: [GE-D5-conformal, GE-D4-length, GE-D4-curve, GE-D4-L, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-L5.1, GE-S4-crofton, GE-S5-exist, GE-D1-area, GE-D5-class]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.conformalLogComparison
lean_module: GrassmannianYangyang.Frozen.Paper.ConformalLogComparison
lean_fingerprint: n1:0000000059e26eac
provider_target: GrassmannianYangyang.Provider.conformalLogComparison
provider_module: GrassmannianYangyang.Provider.Paper.ConformalLogComparison
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S5-log: Log comparison in a fixed conformal family

## Statement

For positive weighted single-class lengths in a closed conformal ball in O, abs(log Fₙ(g_t)−log Fₙ(g_a))≤‖Σ(tᵢ−aᵢ)fᵢ‖∞ by testing each minimizer at the other metric.

The bound holds for all n and t,a in the ball, with constant one independent of class and weight.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-conformal](GE-D5-conformal.md), [GE-D4-length](GE-D4-length.md).

## Proof

Outline. Write $g_a := \operatorname{conformalFamily}(g, f, a)$ and $g_t := \operatorname{conformalFamily}(g, f, t)$ inside $\mathcal{O}$, and let $u := \sum_{i=1}^m (t_i - a_i) f_i \in C^\infty(M, \mathbb{R})$ and $K := \sup_{x \in M} |u(x)|$. Using [GE-S5-exist](GE-S5-exist.md) and [GE-S4-crofton](GE-S4-crofton.md), obtain marked closed-geodesic minimizers $\gamma_a, \gamma_t$ in class $\delta$ whose positive periods equal `currentLength` at $g_a, g_t$. Express $g_t = g_a.\mathrm{conformal}(u)$ and $g_a = g_t.\mathrm{conformal}(-u)$, test each minimizer's unit-interval traversal in the other metric using [GE-L5.1](GE-L5.1.md) and the conformal length formula, and take logarithms after multiplying by $b > 0$ so the common factor $b$ cancels. Source argument: `paper/sections/05-selection.tex:143-154`.

### Step 1: Identify both current lengths with marked periods of class representatives

There exist marked orbits $\gamma_a : \mathrm{MarkedOrbit}\, g_a$ with $g_a.\mathrm{represents}\, \delta\, \gamma_a$ and $\gamma_t : \mathrm{MarkedOrbit}\, g_t$ with $g_t.\mathrm{represents}\, \delta\, \gamma_t$ such that
$$
 \operatorname{currentLength}(g_a, \alpha, C_a) = \gamma_a.\mathrm{period} > 0, \qquad
 \operatorname{currentLength}(g_t, \alpha, C_t) = \gamma_t.\mathrm{period} > 0.
$$

Justification: Because $\delta \neq 1$, [GE-S5-exist](GE-S5-exist.md) (`GrassmannianYangyang.classMinimizer`) provides marked orbits $\gamma_a : \mathrm{MarkedOrbit}\, g_a$ with $g_a.\mathrm{represents}\, \delta\, \gamma_a$ and $\gamma_t : \mathrm{MarkedOrbit}\, g_t$ with $g_t.\mathrm{represents}\, \delta\, \gamma_t$. By definition of `Represents` (`Or.inl`) and `closedCurveCurrent` (whose class predicate depends only on $\delta$ and `boundary`), the hypothesis `(closedCurveCurrent g o boundary).1 δ α.val` implies both `(closedCurveCurrent g_a o boundary).2 γ_a α.val` and `(closedCurveCurrent g_t o boundary).2 γ_t α.val`. Since $g_a, g_t \in \mathcal{O} \subseteq \{k \mid \mathrm{NoConjugatePoints}\, k\}$, applying [GE-S4-crofton](GE-S4-crofton.md) (`GrassmannianYangyang.crofton`) at $g_a$ with $C_a$ and at $g_t$ with $C_t$ yields `currentLength g_a ... α Ca hCa = γ_a.period` and `currentLength g_t ... α Ct hCt = γ_t.period`, both strictly positive by `MarkedOrbit.period_pos`.

### Step 2: Conformal relation between $g_a$ and $g_t$ and length of a fixed traversal

For $u := \sum_{i=1}^m (t_i - a_i) f_i \in C^\infty(M, \mathbb{R})$ and $K := \sup_{x \in M} |u(x)|$ (finite by compactness of $M$ and continuity of $u$, with $K \ge 0$), we have $g_t = g_a.\mathrm{conformal}(u)$ and $g_a = g_t.\mathrm{conformal}(-u)$. Moreover,
$$
 g_t.\mathrm{loopLength}(g_a.\mathrm{traversal}\, \gamma_a) \le \mathrm{ENNReal.ofReal}(\gamma_a.\mathrm{period} \cdot e^K),
$$
and symmetrically
$$
 g_a.\mathrm{loopLength}(g_t.\mathrm{traversal}\, \gamma_t) \le \mathrm{ENNReal.ofReal}(\gamma_t.\mathrm{period} \cdot e^K).
$$

Justification: From `conformalFamily` ($g_s = g.\mathrm{conformal}(\sum_i s_i f_i)$ with inner product scaling $e^{2 \sum_i s_i f_i(x)}$) and $e^{2 \sum t_i f_i} = e^{2 u} e^{2 \sum a_i f_i}$, extensionality of `SmoothMetric` gives $g_t = g_a.\mathrm{conformal}(u)$ and $g_a = g_t.\mathrm{conformal}(-u)$. Since $g_a.\mathrm{traversal}\, \gamma_a$ has constant $g_a$-speed $\gamma_a.\mathrm{period}$, the conformal traversal-length identity (adapting `SmoothMetric.conformal_traversal_length`) gives
$$
 (g_a.\mathrm{conformal}\, u).\mathrm{loopLength}(g_a.\mathrm{traversal}\, \gamma_a)
  = \mathrm{ENNReal.ofReal}\!\left(\gamma_a.\mathrm{period} \int_0^1 e^{u(g_a.\mathrm{traversal}\, \gamma_a(s))}\,ds\right).
$$
Since $u(x) \le |u(x)| \le K$ for all $x \in M$ (using `le_ciSup` on compact $M$, which is nonempty because $\gamma_a.\mathrm{point}.\mathrm{val}.\mathrm{proj} \in M$), monotonicity of $\exp$ and integration over $[0, 1]$ yields $\int_0^1 e^{u(g_a.\mathrm{traversal}\, \gamma_a(s))}\,ds \le e^K$, hence the first inequality. Repeating with $(g_a, g_t, -u, \gamma_t)$ and noting $|-u(x)| = |u(x)| \le K$ yields the second inequality.

### Step 3: Two-sided minimization via [GE-L5.1](GE-L5.1.md) and logarithmic comparison

For every $b > 0$,
$$
 \bigl|\log(b \cdot \operatorname{currentLength}(g_t, \alpha, C_t)) - \log(b \cdot \operatorname{currentLength}(g_a, \alpha, C_a))\bigr| \le K.
$$

Justification: The smooth traversal $g_a.\mathrm{traversal}\, \gamma_a$ is piecewise $C^1$ on $[0, 1]$ (`IsPiecewiseContMDiffOn.of_contMDiffOn`) and has monodromy $\delta$ by $g_a.\mathrm{represents}\, \delta\, \gamma_a$. Applying [GE-L5.1](GE-L5.1.md) (`GrassmannianYangyang.minimizingPeriod`) to $g_t$, $\gamma_t$, and the competitor $g_a.\mathrm{traversal}\, \gamma_a$ gives
$$
 \mathrm{ENNReal.ofReal}(\gamma_t.\mathrm{period}) \le g_t.\mathrm{loopLength}(g_a.\mathrm{traversal}\, \gamma_a) \le \mathrm{ENNReal.ofReal}(\gamma_a.\mathrm{period} \cdot e^K),
$$
so $\gamma_t.\mathrm{period} \le \gamma_a.\mathrm{period} \cdot e^K$ because both sides are positive. Symmetrically, testing $g_t.\mathrm{traversal}\, \gamma_t$ in $g_a$ via [GE-L5.1](GE-L5.1.md) gives $\gamma_a.\mathrm{period} \le \gamma_t.\mathrm{period} \cdot e^K$. Multiplying both inequalities by $b > 0$, taking `Real.log` (valid since $b \cdot \gamma_a.\mathrm{period} > 0$ and $b \cdot \gamma_t.\mathrm{period} > 0$), and applying `Real.log_mul` and `Real.log_exp` gives
$$
 \log(b \cdot \gamma_t.\mathrm{period}) - \log(b \cdot \gamma_a.\mathrm{period}) \le K \qquad \text{and} \qquad
 \log(b \cdot \gamma_a.\mathrm{period}) - \log(b \cdot \gamma_t.\mathrm{period}) \le K.
$$
Substituting the Step 1 period identities and combining with `abs_le` yields the exact inequality of `GrassmannianYangyang.conformalLogComparison`.

## Lean correspondence

The provider `GrassmannianYangyang.Provider.conformalLogComparison` uses the same auxiliary hyperbolic model as the frozen target. It applies `classMinimizer` at each metric and takes the marked-period equality from the fixed-coefficient clause of `crofton`. The traversal comparison then applies `minimizingPeriod` in each direction and takes logarithms with the same positive weight.

- The traversal-length estimate adapts `GrassmannianEquidistribution.SmoothMetric.conformal_traversal_length` in `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Length.lean:73` to marked orbits, with the exponential uniformly bounded along the traversal.
- The minimization step adapts `GrassmannianEquidistribution.SmoothMetric.period_le_of_represents` in `formalization/GrassmannianEquidistribution/Paper/Section05/Lemma_5_2/Preserve.lean:62` to compare a marked period with a traversal measured in the other conformal metric.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_808f85e254ba | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v3.md
- 2026-12-14 | reviewer: ctx_b8539e93bca6 | scope: acceptance | verdict: pass | campaign/reviews/selection-log-acceptance-v1.md
