---
id: GE-S5-moments
kind: step
status: accepted
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · paper/sections/05-selection.tex:171-177"
package: selection
statement_inputs: [GE-D1-area, GE-D5-class, GE-D5-conformal, GE-D1-region, GE-D4-length, GE-D4-curve, GE-D4-L, GE-D4-current, GE-D4-intersection, GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D1-base]
proof_inputs: [GE-S5-variation, GE-S5-penalty]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.simultaneousMoments
lean_module: GrassmannianYangyang.Frozen.Paper.SimultaneousMoments
lean_fingerprint: n1:00000000373e23df
provider_target: GrassmannianYangyang.Provider.simultaneousMoments
provider_module: GrassmannianYangyang.Provider.Paper.SimultaneousMoments
layer: paper
---

# GE-S5-moments: Simultaneous weighted moments

## Statement

For the same maximizer tₙ and every chosen i, the weighted orbit integral equals ∫fᵢ exp(Σ(tₙ)ⱼfⱼ)dA_g+2(tₙ)ᵢ and converges to ∫fᵢ dA_g.

For every sufficiently large n and all i≤m the weighted integral equals ∫fᵢexp(Σ(t_n)ⱼfⱼ)dA_g+2(t_n)ᵢ and tends to ∫fᵢdA_g.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-area](GE-D1-area.md), [GE-D5-class](GE-D5-class.md), [GE-D5-conformal](GE-D5-conformal.md).

## Proof

Outline. Apply [GE-S5-penalty](GE-S5-penalty.md) to obtain $t_n \to 0$ and eventual interiority $\|t_n\| < R$. For every sufficiently large $n$ and every coordinate $i \in \operatorname{Fin} m$, differentiate the coordinate ray $s \mapsto Q_n(\operatorname{update}(t_n, i, (t_n)_i + s))$ at $s = 0$ using [GE-S5-variation](GE-S5-variation.md) for $F_n$, dominated differentiation under the integral sign for $\int_M \exp(\sum_j u_j f_j)\,dA_g$, and the Euclidean squared-norm derivative $2(t_n)_i$. Because $t_n$ is an interior maximizer on $K$, Fermat's theorem (`IsLocalMax.hasDerivAt_eq_zero`) yields the simultaneous moment identities $I_n(i) = \int_M f_i e^{\sum_j (t_n)_j f_j}\,dA_g + 2(t_n)_i$. Passing $t_n \to 0$ under the finite-measure integral by dominated convergence yields $I_n(i) \to \int_M f_i\,dA_g$ for every $i$. Source argument: `paper/sections/05-selection.tex:171-177`.

### Step 1: Convergence $t_n \to 0$ and eventual interiority via [GE-S5-penalty](GE-S5-penalty.md)

The maximizer sequence $t : \mathbb{N} \to \mathrm{EuclideanSpace}\,\mathbb{R}\,(\operatorname{Fin} m)$ satisfies `Tendsto t atTop (𝓝 0)` and `∀ᶠ n in atTop, ‖t n‖ < R`.

Justification: All hypotheses of [GE-S5-penalty](GE-S5-penalty.md) (`GrassmannianYangyang.penaltyMaximizers`) are present verbatim in `simultaneousMoments`. Applying the second clause of [GE-S5-penalty](GE-S5-penalty.md) to the given sequence `t` with `∀ n, t n ∈ K ∧ IsMaxOn (Q n) K (t n)` immediately yields `Tendsto t atTop (𝓝 0)` and `∀ᶠ n in atTop, ‖t n‖ < R`.

### Step 2: Coordinate-ray derivative of $Q_n$ at every interior maximizer $t_n$

For every $n \in \mathbb{N}$ with $\|t_n\| < R$ and every $i \in \operatorname{Fin} m$, let $u_{n,i}(s) := \operatorname{update}(t_n, i, (t_n)_i + s) \in \mathrm{EuclideanSpace}\,\mathbb{R}\,(\operatorname{Fin} m)$. Then
$$
 \mathrm{HasDerivAt}\bigl(s \mapsto Q_n(u_{n,i}(s))\bigr)\;\left(I_n(i) - \int_M f_i(x)\,e^{\sum_j (t_n)_j f_j(x)}\,dA_g(x) - 2(t_n)_i\right)\;0.
$$

Justification: Since $\|t_n\| < R$, continuity of $s \mapsto u_{n,i}(s)$ with $u_{n,i}(0) = t_n$ implies $u_{n,i}(s) \in \overline{B}_R(0) = K$ for all sufficiently small $s$ (in fact for $|s| \le R - \|t_n\|$). We differentiate the three summands of $Q_n(u_{n,i}(s))$ at $s = 0$:
1. **Weighted length term $s \mapsto F_n(u_{n,i}(s))$:** Set $L_{n,i}(s) := (w_n)^{-1} F_n(u_{n,i}(s))$. For all sufficiently small $s$ we have $u_{n,i}(s) \in K$, so by hypothesis a Liouville current $C_s$ exists at $\operatorname{conformalFamily}(g, f, u_{n,i}(s))$ and $L_{n,i}(s) = \operatorname{currentLength}(\operatorname{conformalFamily}(g, f, u_{n,i}(s)), \dots, c_n, C_s, hC_s)$ (since $w_n > 0$). Applying [GE-S5-variation](GE-S5-variation.md) (`GrassmannianYangyang.conformalLengthVariation`) at $t := \mathrm{fun}\, j \mapsto t_n\, j$ (`hBall (t n) (ht_mem n)`), coordinate $i$, $\delta_n \neq 1$, $c_n$, and $a_n$ (`Represents ... (δ n) (a n)`) gives `HasDerivAt L_{n,i} (∫ u in 0..(a n).period, f i (...)) 0`. Multiplying by the constant $w_n$ (`HasDerivAt.const_mul`) gives `HasDerivAt (fun s ↦ F n (u_{n,i} s)) (I n i) 0`.
2. **Conformal area-exponential term $s \mapsto \int_M \exp(\sum_j (u_{n,i}(s))_j f_j(x))\,dA_g(x)$:** Note $\sum_j (u_{n,i}(s))_j f_j(x) = (\sum_j (t_n)_j f_j(x)) + s \cdot f_i(x)$. For each $x \in M$, `HasDerivAt (fun s ↦ Real.exp ((∑ j, t n j * f j x) + s * f i x)) (f i x * Real.exp (∑ j, t n j * f j x)) 0`. Because $M$ is compact and each $f_j$ is continuous, the derivative $|f_i(x) \exp((\sum_j (t_n)_j f_j(x)) + s f_i(x))|$ is uniformly bounded on $|s| \le 1$, $x \in M$ by a constant integrable against the finite measure $\operatorname{area}(g)$. By `hasDerivAt_integral_of_dominated_loc_of_deriv_le`, the integral has derivative $\int_M f_i(x) e^{\sum_j (t_n)_j f_j(x)}\,dA_g(x)$ at $s = 0$.
3. **Quadratic penalty term $s \mapsto \|u_{n,i}(s)\|^2$:** In `EuclideanSpace ℝ (Fin m)`, $\|u_{n,i}(s)\|^2 = \sum_{j \in \operatorname{Fin} m} (u_{n,i}(s)_j)^2 = (\sum_{j \neq i} (t_n)_j^2) + ((t_n)_i + s)^2$, whose derivative at $s = 0$ is $2(t_n)_i$.

Subtracting (2) and (3) from (1) (`HasDerivAt.sub`) yields the stated `HasDerivAt` for $s \mapsto Q_n(u_{n,i}(s))$ at $s = 0$.

### Step 3: Simultaneous moment identities by Fermat's theorem at interior maximizers

For all sufficiently large $n \in \mathbb{N}$ and every $i \in \operatorname{Fin} m$,
$$
 I_n(i) = \left(\int_M f_i(x)\,e^{\sum_j (t_n)_j f_j(x)}\,dA_g(x)\right) + 2(t_n)_i.
$$

Justification: By Step 1, `∀ᶠ n in atTop, ‖t n‖ < R`. For any such $n$ and any $i \in \operatorname{Fin} m$, we have $u_{n,i}(s) \in K$ for all $s$ in a neighborhood of $0$ (`|s| ≤ R - ‖t n‖`), and since `IsMaxOn (Q n) K (t n)` holds with $u_{n,i}(0) = t_n$, the scalar function $s \mapsto Q_n(u_{n,i}(s))$ attains a local maximum at $s = 0$ (`IsLocalMax`). Applying `IsLocalMax.hasDerivAt_eq_zero` to the derivative from Step 2 gives $I_n(i) - \int_M f_i e^{\sum_j (t_n)_j f_j}\,dA_g - 2(t_n)_i = 0$, i.e. the simultaneous identity for all $i \in \operatorname{Fin} m$ at the same $t_n$.

### Step 4: Convergence of every weighted moment $I_n(i)$ to $\int_M f_i\,dA_g$

For every $i \in \operatorname{Fin} m$,
$$
 \operatorname{Tendsto}\bigl(\lambda n \mapsto I_n(i)\bigr)\;\mathrm{atTop}\;\left(\mathcal{N}\!\left(\int_M f_i(x)\,dA_g(x)\right)\right).
$$

Justification: Fix $i \in \operatorname{Fin} m$. Since `Tendsto t atTop (𝓝 0)` (Step 1), for every $j \in \operatorname{Fin} m$ we have $(t_n)_j \to 0$, so for every $x \in M$, $f_i(x) \exp(\sum_j (t_n)_j f_j(x)) \to f_i(x) \exp(0) = f_i(x)$. Because $\|t_n\| \le R$ for all $n$ (`t n ∈ K`) and each $f_j$ is continuous on compact $M$, there is a uniform constant $C$ bounding $|f_i(x) \exp(\sum_j (t_n)_j f_j(x))| \le C$ for all $n$ and $x \in M$, and the constant $C$ is integrable on the finite measure space $(M, \operatorname{area}\, g)$. By dominated convergence (`tendsto_integral_of_dominated_convergence`),
$$
 \int_M f_i(x)\,e^{\sum_j (t_n)_j f_j(x)}\,dA_g(x) \longrightarrow \int_M f_i(x)\,dA_g(x).
$$
Since $2(t_n)_i \to 0$ and $I_n(i)$ eventually equals $\int_M f_i e^{\sum_j (t_n)_j f_j}\,dA_g + 2(t_n)_i$ (Step 3), `Tendsto.congr'` yields `Tendsto (fun n ↦ I n i) atTop (𝓝 (∫ x, f i x ∂(area g : Measure M)))`.

## Lean correspondence

Frozen target `GrassmannianYangyang.simultaneousMoments` in `GrassmannianYangyang.Frozen.Paper.SimultaneousMoments`; provider sketch `GrassmannianYangyang.Provider.simultaneousMoments` in `GrassmannianYangyang.Provider.Paper.SimultaneousMoments`, stating the simultaneous first-order optimality moment identities and convergence to `∫ f_i dA_g` at the common penalty maximizers `t n`.

## Open issues



## Review log

- 2026-12-13 | reviewer: ctx_9443b6a176cf | scope: statement | verdict: pass | campaign/reviews/selection-final8-statement-v1.md
- 2026-12-13 | reviewer: ctx_4a8fd70c09f9 | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v4.md
- 2026-12-14 | reviewer: ctx_c4b5bac26284 | scope: acceptance | verdict: pass | campaign/reviews/lead1-moments-acceptance-v1.md
