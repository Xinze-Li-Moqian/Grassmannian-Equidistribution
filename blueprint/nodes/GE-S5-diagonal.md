---
id: GE-S5-diagonal
kind: step
status: accepted
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:179-193"
package: selection
statement_inputs: [GE-D4-L, GE-D4-push, GE-D1-area, GE-D1-sym, GE-D4-curve, GE-D2-radial, GE-D4-current, GE-D4-intersection, GE-D4-length, GE-D1-metric, GE-D1-region, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D1-base, GE-D1-reverse]
proof_inputs: [GE-S5-moments, GE-S5-penalty, GE-S5-exist, GE-S4-orbit, GE-S4-crofton, GE-S4-radon, GE-S2-liouville, GE-D1-admissible, GE-D1-liouville, GE-D4-mass, GE-D5-class, GE-D5-conformal]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.diagonalSelection
lean_module: GrassmannianYangyang.Frozen.Paper.DiagonalSelection
lean_fingerprint: n1:00000000318ea4c5
provider_target: GrassmannianYangyang.Provider.diagonalSelection
provider_module: GrassmannianYangyang.Provider.Paper.DiagonalSelection
layer: paper
---

# GE-S5-diagonal: Diagonal selection of metrics and orbits

## Statement

Use a countable dense smooth family starting with 1, smooth seminorm bounds and strictly increasing indices. The same weighted measures have mass tending to A_g, base laws tending to area and endpoint currents tending to C_g.

There exist n(m) strictly increasing and h_m∈O tending smoothly to g with ν_m=w_{n(m)}ν_{γ_{c_{n(m)}}(h_m)}, π∗ν_m ⇀ dA_g and 𝒞_{h_m}(ν_m)→C_g simultaneously.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D4-L](GE-D4-L.md), [GE-D4-push](GE-D4-push.md), [GE-D1-area](GE-D1-area.md), [GE-D1-sym](GE-D1-sym.md).

## Proof

Outline. Fix a countable uniformly dense family $\{\phi_j\}_{j \in \mathbb{N}} \subset C^\infty(M, \mathbb{R})$ with $\phi_0 \equiv 1$ and a decreasing countable neighborhood basis $\{U_m\}_{m \in \mathbb{N}}$ of $g$ inside $\mathcal{O}$ for the completely metrizable $C^\infty$ metric topology (`GrassmannianEquidistribution.smoothMetric_completelyMetrizable`). For each $m$, use `GrassmannianEquidistribution.SmoothMetric.continuous_conformal` to shrink a closed ball $K_m = \overline{B}_{R_m}(0) \subset \mathbb{R}^{m+1}$ so that the conformal family for $(\phi_0, \dots, \phi_m)$ maps $K_m$ into $U_m \subseteq \mathcal{O}$. Establish existence of Liouville currents on $K_m$ via [GE-S2-liouville](GE-S2-liouville.md) and [GE-S4-radon](GE-S4-radon.md) and metric-independent well-definedness of $F_n^{(m)}$ via [GE-S5-exist](GE-S5-exist.md) and [GE-S4-crofton](GE-S4-crofton.md), then apply [GE-S5-penalty](GE-S5-penalty.md), [GE-S5-exist](GE-S5-exist.md), and [GE-S5-moments](GE-S5-moments.md) on $K_m$ to choose $N_m$ beyond which all $m + 1$ weighted moment errors are strictly less than $1/(m + 1)$ at a common penalty maximizer. Recursively pick strictly increasing indices $i(m) \ge N_m$ and set $h_m$, $a_m$, and $\nu_m$ from the $m$-th stage at index $i(m)$. Then $h_m \in U_m \to g$, $w_{i(m)} c_{i(m)} \to C_g$, [GE-S4-orbit](GE-S4-orbit.md) (scaled by $w_{i(m)} > 0$) identifies the endpoint current $\mathcal{C}_{h_m}(\nu_m) = w_{i(m)} c_{i(m)}$, and the constant test $\phi_0 \equiv 1$ gives uniform mass bounds upgrading convergence on the uniformly dense set $\{\phi_j\}$ to $(\nu_m)_*(\pi_{h_m}) \to \operatorname{area}(g)$ in $\mathrm{FiniteMeasure}(M)$. Source argument: `paper/sections/05-selection.tex:179-193`.

### Step 1: Countable uniformly dense smooth tests starting with $1$ and a countable smooth-topology basis at $g$

There exist a sequence $\phi : \mathbb{N} \to C^\infty(M, \mathbb{R})$ with $\phi_0 \equiv 1$ whose image is uniformly dense in $C(M, \mathbb{R})$, and a decreasing sequence of open neighborhoods $U_0 \supseteq U_1 \supseteq \cdots$ of $g$ in `SmoothMetric B M` with $U_0 \subseteq \mathcal{O} := \operatorname{interior}\{k \mid \mathrm{NoConjugatePoints}\, k\}$ forming a neighborhood basis of $g$.

Justification: Because $M$ is compact, T2, and second countable, $C(M, \mathbb{R})$ is separable (`TopologicalSpace.SeparableSpace C(M, ℝ)`). Fix a countable dense sequence $(u_k)_{k \in \mathbb{N}}$ in $C(M, \mathbb{R})$. By smooth approximation on compact manifolds (`Continuous.exists_contMDiff_approx`), for every $k, q \in \mathbb{N}$ there exists $v_{k,q} \in C^\infty(M, \mathbb{R})$ with $\sup_{x \in M} |v_{k,q}(x) - u_k(x)| < (q + 1)^{-1}$. Enumerating the countable family $\{v_{k,q}\}_{k,q \in \mathbb{N}}$ and prepending the constant function $\phi_0 \equiv 1$ yields $\phi : \mathbb{N} \to C^\infty(M, \mathbb{R})$ uniformly dense in $C(M, \mathbb{R})$. For the metric topology, `GrassmannianEquidistribution.smoothMetric_completelyMetrizable B M` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Topology.lean:32`, which identifies `chartCInftyTopology` with `frameTopology` via `Bundle.ContMDiffRiemannianMetric.chartCInftyTopology_eq_frameTopology` and applies `Bundle.ContMDiffRiemannianMetric.isCompletelyMetrizableSpace_frameTopology`) gives `IsCompletelyMetrizableSpace (SmoothMetric B M)`, and hence `FirstCountableTopology (SmoothMetric B M)`. Choosing an antitone countable neighborhood basis at $g$ (`Filter.exists_antitone_basis`) and intersecting each member with the open set $\mathcal{O}$ (`isOpen_interior`) produces open sets $U_0 \supseteq U_1 \supseteq \cdots$ with $g \in U_m \subseteq \mathcal{O}$ forming a neighborhood basis of $g$.

### Step 2: Per-stage conformal ball inside $U_m$, Liouville-current existence, and simultaneous moment threshold $N_m$

For every $m \in \mathbb{N}$, define $f^{(m)} : \operatorname{Fin}(m + 1) \to C^\infty(M, \mathbb{R})$ by $f^{(m)}_j := \phi_j$. There exist $R_m > 0$, a sequence of maximizers $t^{(m)} : \mathbb{N} \to K_m := \overline{B}_{R_m}(0) \subset \mathrm{EuclideanSpace}\,\mathbb{R}\,(\operatorname{Fin}(m + 1))$ with $\operatorname{conformalFamily}(g, f^{(m)}, t^{(m)}_n) \in U_m \subseteq \mathcal{O}$, marked orbits $a^{(m)}_n : \mathrm{MarkedOrbit}(\operatorname{conformalFamily}(g, f^{(m)}, t^{(m)}_n))$ with `Represents ... (δ n) (a^{(m)}_n)`, and an index $N_m \in \mathbb{N}$ such that for all $n \ge N_m$ and all $j : \operatorname{Fin}(m + 1)$,
$$
 \left|w_n \int_0^{(a^{(m)}_n).\mathrm{period}} \phi_j\bigl(\pi_{h^{(m)}_n}(\varphi^{h^{(m)}_n}_u((a^{(m)}_n).\mathrm{point}))\bigr)\,du - \int_M \phi_j\,dA_g\right| < \frac{1}{m + 1},
$$
where $h^{(m)}_n := \operatorname{conformalFamily}(g, f^{(m)}, t^{(m)}_n)$.

Justification: Fix $m \in \mathbb{N}$.
1. **Continuity of the conformal family and ball $K_m$.** Let $P := \mathrm{EuclideanSpace}\,\mathbb{R}\,(\operatorname{Fin}(m + 1))$ and $u(t) := \sum_{j : \operatorname{Fin}(m+1)} t_j \cdot f^{(m)}_j \in C^\infty(M, \mathbb{R})$. The map $(t, x) \mapsto u(t)(x) = \sum_j t_j f^{(m)}_j(x)$ is `ContMDiff (𝓘(ℝ, P).prod 𝓘(ℝ, B)) 𝓘(ℝ) ∞` as a finite sum of products of smooth coordinate projections and smooth functions $f^{(m)}_j$. Applying `GrassmannianEquidistribution.SmoothMetric.continuous_conformal` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/Conformal.lean:53`) proves continuity of $t \mapsto \operatorname{conformalFamily}(g, f^{(m)}, \mathrm{fun}\, j \mapsto t\, j) = g.\mathrm{conformal}(u(t))$ into `SmoothMetric B M`. Since $t = 0$ maps to $g.\mathrm{conformal}(0) = g \in U_m$ and $U_m$ is open, there exists $R_m > 0$ such that $\operatorname{conformalFamily}(g, f^{(m)}, \mathrm{fun}\, j \mapsto t\, j) \in U_m \subseteq \mathcal{O}$ for every $t \in K_m := \overline{B}_{R_m}(0)$.
2. **Existence of Liouville currents on $K_m$ and well-definedness of $F^{(m)}_n$.** Fix $t \in K_m$ and write $g_t := \operatorname{conformalFamily}(g, f^{(m)}, \mathrm{fun}\, j \mapsto t\, j) \in \mathcal{O} \subseteq \{k \mid \mathrm{NoConjugatePoints}\, k\}$. By [GE-S2-liouville](GE-S2-liouville.md) (`GrassmannianYangyang.liouvilleMemAdmissible g_t`), `liouville g_t` is invariant under `reversal g_t` and `geodesicFlow g_t s` for all $s \in \mathbb{R}$. Since `unnormalizedLiouville g_t = (area g_t).mass • (liouville g_t).toFiniteMeasure`, pushing forward by `Measure.map_smul` and `ProbabilityMeasure.toMeasure_map` shows that `(unnormalizedLiouville g_t : Measure (UnitSphere g_t))` is also invariant under `reversal g_t` and `geodesicFlow g_t s` for every $s \in \mathbb{R}$. Applying the second clause of [GE-S4-radon](GE-S4-radon.md) (`GrassmannianYangyang.endpointCurrentRadon g_t hAux (interior_subset _) o ...`) to `unnormalizedLiouville g_t` yields a measure $\alpha_t$ satisfying `(endpointCurrent g_t p hp).2.2 (unnormalizedLiouville g_t) α_t` (which is definitionally `liouvilleCurrent g_t p hp α_t`) and $\alpha_t \in (\mathrm{geodesicCurrents}\,\mathrm{action}).1$, giving $C_t \in (\mathrm{geodesicCurrents}\,\mathrm{action}).1$ with `liouvilleCurrent g_t p hp C_t.val`. Moreover, for each $n \in \mathbb{N}$ since $\delta_n \neq 1$, [GE-S5-exist](GE-S5-exist.md) (`classMinimizer g_t (δ n)`) gives a marked orbit $\gamma$ with `Represents g_t (δ n) γ`, and [GE-S4-crofton](GE-S4-crofton.md) (`crofton g_t hAux ...`) gives `currentLength g_t p hp action D (c n) Ct hCt = γ.period` for every Liouville current `Ct` of $g_t$. Defining $F^{(m)}_n(t) := w_n \cdot \gamma.\mathrm{period}$ (or picking a witness `Ct` on $K_m$) therefore satisfies $F^{(m)}_n(t) = w_n \cdot \operatorname{currentLength}(g_t, p, hp, \mathrm{action}, D, c_n, C_t, hC_t)$ for every choice of `Ct` and `hCt`.
3. **Maximizers and simultaneous moment threshold.** Because $f^{(m)}_0 = \phi_0 \equiv 1$ supplies `h1`, the existence clause of [GE-S5-penalty](GE-S5-penalty.md) (`GrassmannianYangyang.penaltyMaximizers`) on $K_m$ selects maximizers $t^{(m)}_n \in K_m$ of $Q^{(m)}_n$ for all $n$. For each $n$, [GE-S5-exist](GE-S5-exist.md) (`classMinimizer`) yields a marked orbit $a^{(m)}_n : \mathrm{MarkedOrbit}(h^{(m)}_n)$ with $h^{(m)}_n.\mathrm{represents}\, \delta_n\, a^{(m)}_n$, hence `Represents (h^{(m)}_n) (δ n) (a^{(m)}_n)` (`Or.inl`). Applying [GE-S5-moments](GE-S5-moments.md) (`GrassmannianYangyang.simultaneousMoments`) gives convergence of the weighted integral $I^{(m)}_n(j)$ to $\int_M \phi_j\,dA_g$ for every $j : \operatorname{Fin}(m + 1)$. Taking the maximum threshold over the finite set $\operatorname{Fin}(m + 1)$ yields $N_m \in \mathbb{N}$ with all $m + 1$ errors strictly less than $1/(m + 1)$ for every $n \ge N_m$.

### Step 3: Diagonal extraction of strictly increasing $i(m)$, metrics $h_m \to g$, and vague current limit

Define $i : \mathbb{N} \to \mathbb{N}$ recursively by $i(0) := N_0$ and $i(m + 1) := \max(i(m) + 1, N_{m + 1})$, and set $h_m := h^{(m)}_{i(m)} \in U_m \subseteq \mathcal{O}$ and $a_m := a^{(m)}_{i(m)} : \mathrm{MarkedOrbit}(h_m)$. Then `StrictMono i`, $h_m \in \mathcal{O}$ for all $m$, `Tendsto h atTop (𝓝 g)`, and `Tendsto (fun m ↦ ENNReal.ofReal (w (i m)) • (c (i m)).val) atTop (𝓝 Cg.val)`.

Justification: By induction, $i(m) < i(m + 1)$ for all $m$ (`strictMono_nat_of_lt_succ`) and $i(m) \ge N_m$ for all $m$. By Step 2, $h_m \in U_m \subseteq \mathcal{O}$. Because $\{U_m\}$ is an antitone neighborhood basis of $g$ (Step 1) and $h_k \in U_k \subseteq U_m$ for all $k \ge m$, `Tendsto h atTop (𝓝 g)` follows immediately. Since `StrictMono i` implies `Tendsto i atTop atTop` (`StrictMono.tendsto_atTop`), composing the hypothesis `Tendsto (fun n ↦ ENNReal.ofReal (w n) • (c n).val) atTop (𝓝 Cg.val)` with $i$ yields `Tendsto (fun m ↦ ENNReal.ofReal (w (i m)) • (c (i m)).val) atTop (𝓝 Cg.val)`.

### Step 4: Endpoint-current identity via [GE-S4-orbit](GE-S4-orbit.md) and base weak convergence $(\nu_m)_*(\pi_{h_m}) \to \operatorname{area}(g)$

For $\nu_m := \mathrm{Real.toNNReal}(w_{i(m)} \cdot (a_m).\mathrm{period}) \cdot (\mathrm{symmetrizedOrbit}\,(\mathrm{reversal}\, h_m)\, a_m).\mathrm{toFiniteMeasure}$, we have `(endpointCurrent (h m) p hp).2.2 (ν m) (ENNReal.ofReal (w (i m)) • (c (i m)).val)` for all $m$, and `Tendsto (fun m ↦ (ν m).map (baseProjection (h m))) atTop (𝓝 (area g))`.

Justification:
1. **Endpoint current:** Fix $m$. By Step 2, `Represents (h m) (δ (i m)) (a m)`, and by hypothesis `(closedCurveCurrent g o boundary).1 (δ (i m)) (c (i m)).val`, so `(closedCurveCurrent (h m) o boundary).2 (a m) (c (i m)).val` holds. Applying [GE-S4-orbit](GE-S4-orbit.md) (`GrassmannianYangyang.orbitalCurrent`) at $h_m \in \mathcal{O}$ (`interior_subset`) gives `(endpointCurrent (h m) p hp).2.2 (Real.toNNReal (a m).period • (symmetrizedOrbit (reversal (h m)) (a m)).toFiniteMeasure) (c (i m)).val`. Since $w_{i(m)} > 0$ and $(a_m).\mathrm{period} > 0$, we have $\mathrm{Real.toNNReal}(w_{i(m)} \cdot (a_m).\mathrm{period}) = \mathrm{Real.toNNReal}(w_{i(m)}) \cdot \mathrm{Real.toNNReal}((a_m).\mathrm{period})$. Unfolding `endpointCurrent`, scaling the finite measure $\nu$ and its witnessing transverse measure $\tau$ by the finite positive scalar $\mathrm{ENNReal.ofReal}(w_{i(m)})$ preserves `SigmaFinite`, `lifted`, flow/reversal invariance, and scales `τ.map ends` by $\mathrm{ENNReal.ofReal}(w_{i(m)})$, giving `(endpointCurrent (h m) p hp).2.2 (ν m) (ENNReal.ofReal (w (i m)) • (c (i m)).val)`.
2. **Base weak convergence:** By `GrassmannianEquidistribution.SmoothMetric.base_reverse` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:53`), `baseProjection (h m) (reversal (h m) z) = baseProjection (h m) z` holds for every $z : \mathrm{UnitSphere}(h_m)$. Therefore `GrassmannianEquidistribution.period_mul_integral_projection` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:86`) gives for every continuous $F : C(M, \mathbb{R})$,
$$
 \int_M F\,d\bigl((\nu_m).\mathrm{map}\,(\mathrm{baseProjection}\, h_m)\bigr)
  = w_{i(m)} \int_0^{(a_m).\mathrm{period}} F\bigl(\pi_{h_m}(\varphi^{h_m}_u((a_m).\mathrm{point}))\bigr)\,du.
$$
   For any fixed $j \in \mathbb{N}$ and all $m \ge j$, $j < m + 1$ and $i(m) \ge N_m$, so Step 2 gives $|\int_M \phi_j\,d((\nu_m)_*\pi_{h_m}) - \int_M \phi_j\,dA_g| < (m + 1)^{-1} \to 0$. At $j = 0$ ($\phi_0 \equiv 1$), this yields $((\nu_m)_*\pi_{h_m}).\mathrm{mass} = \int_M 1\,d((\nu_m)_*\pi_{h_m}) \to (\operatorname{area}\, g).\mathrm{mass}$, so the total masses are uniformly bounded by some $M_0 \ge 0$. Now fix any $F : \mathrm{BoundedContinuousFunction}\, M\, \mathbb{R}$ and $\varepsilon > 0$. By uniform density of $\{\phi_j\}$ (Step 1), pick $j$ with $\sup_{x \in M} |F(x) - \phi_j(x)| < \delta := \varepsilon / (3 (M_0 + (\operatorname{area}\, g).\mathrm{mass} + 1))$. Then for every $m$, $|\int (F - \phi_j)\,d((\nu_m)_*\pi_{h_m})| \le M_0 \delta < \varepsilon / 3$ and $|\int (F - \phi_j)\,dA_g| \le (\operatorname{area}\, g).\mathrm{mass} \cdot \delta < \varepsilon / 3$, while $|\int \phi_j\,d((\nu_m)_*\pi_{h_m}) - \int \phi_j\,dA_g| < \varepsilon / 3$ for all sufficiently large $m$. By the triangle inequality, $\int_M F\,d((\nu_m)_*\pi_{h_m}) \to \int_M F\,dA_g$. By `FiniteMeasure.tendsto_iff_forall_integral_tendsto`, `Tendsto (fun m ↦ (ν m).map (baseProjection (h m))) atTop (𝓝 (area g))`.

## Lean correspondence

Frozen target `GrassmannianYangyang.diagonalSelection` in `GrassmannianYangyang.Frozen.Paper.DiagonalSelection`, proved sorry-free by `GrassmannianYangyang.Provider.diagonalSelection` in `GrassmannianYangyang.Provider.Paper.DiagonalSelection` (conditional on the frozen upstream theorem inputs `GE-S5-moments`, `GE-S5-penalty`, `GE-S5-exist`, `GE-S4-orbit`, `GE-S4-crofton`, `GE-S4-radon`, and `GE-S2-liouville`). Selects strictly increasing `i : ℕ → ℕ`, smooth interior metrics `h m → g`, and marked orbits `a m` whose weighted symmetrized measures `ν m` plug directly into `GE-S5-limit` (`diagonalMeasureLimit`) and `GE-S5-normalize` (`normalizeWeightedOrbits`).

## Open issues

- [rewritten] Step 1 replaces the paper's "first $m$ seminorms less than $1/m$" (`paper/sections/05-selection.tex:182`) with an antitone countable neighborhood basis $U_m \subseteq \mathcal{O}$ of $g$ obtained from `GrassmannianEquidistribution.smoothMetric_completelyMetrizable B M`.
- [filled] Step 2 supplies the continuity of the finite-dimensional conformal family into `SmoothMetric B M` via `GrassmannianEquidistribution.SmoothMetric.continuous_conformal`, which the paper uses implicitly when shrinking $K_m$ into $U_m$.
- [filled] Step 2 establishes existence of Liouville currents at every $g_t \in K_m$ via `GE-S2-liouville` (`liouvilleMemAdmissible`) and `GE-S4-radon` (`endpointCurrentRadon`), and metric-independent well-definedness of $F^{(m)}_n(t)$ across choices of Liouville current via `GE-S5-exist` (`classMinimizer`) and `GE-S4-crofton` (`crofton`), which the paper takes for granted.



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_4a8fd70c09f9 | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v4.md
- 2026-12-13 | reviewer: ctx_7bce2a557c92 | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v5.md
- 2026-12-14 | reviewer: ctx_8b173712bce9 | scope: acceptance | verdict: pass | campaign/reviews/lead1-diagonal-acceptance-v1.md
