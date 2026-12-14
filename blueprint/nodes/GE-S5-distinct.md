---
id: GE-S5-distinct
kind: step
status: audited
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:218-224"
package: selection
statement_inputs: [GE-D1-sym, GE-D1-liouville, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-orbit, GE-D1-reverse, GE-D1-sphere, GE-D1-region, GE-D4-chi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.distinctOrbitImages
lean_module: GrassmannianYangyang.Frozen.Paper.DistinctOrbitImages
lean_fingerprint: n1:00000000078457ea
provider_target: GrassmannianYangyang.Provider.distinctOrbitImages
provider_module: GrassmannianYangyang.Provider.Paper.DistinctOrbitImages
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S5-distinct: Extract distinct geometric images

## Statement

From any sequence converging individually to Liouville, extract one with injective base traces. A trace misses an open set of positive area, so Portmanteau precludes infinitely many repeats.

Every sequence of individual orbit probabilities converging to m_g has a subsequence with pairwise distinct geometric images.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-sym](GE-D1-sym.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-base](GE-D1-base.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Push the weak convergence $\eta_{a_n} \rightharpoonup m_g$ down to the base surface $M$ via the continuous footpoint projection $\pi_g$, obtaining weak convergence to the normalized area probability $dA_g/A_g$. By the rank obstruction (Sard / dimensional comparison for a smooth curve in a 2-manifold), each closed geodesic trace $A_i = \pi_g(\mathcal{O}_g(a_i.\mathrm{point}))$ is compact, closed, and a proper subset of $M$, so its open complement $U_i = A_i^c$ is nonempty and has strictly positive normalized area, while any orbit with trace $A_i$ gives $U_i$ zero base mass. Portmanteau's open-set lower bound therefore forces $A_n \neq A_i$ for all sufficiently large $n$, allowing recursive extraction of a strictly increasing subsequence $k : \mathbb{N} \to \mathbb{N}$ with pairwise distinct base traces. The source argument is located at `paper/sections/05-selection.tex:218-224` (note that `χ : surfaceEuler B M < 0` and `hg : g ∈ O` from the standing §5 context are unused in this step).

### Step 1: Push weak convergence forward to normalized base area

Define the base traces $A_n := \pi_g(\mathcal{O}_g(a_n.\mathrm{point})) \subseteq M$ and the pushed-forward probability measures $\mu_n := (\mathrm{symmetrizedOrbit}(\iota_g, a_n)).\mathrm{map}(\pi_g) \in \mathcal{P}(M)$, where $\pi_g = \mathrm{baseProjection}\, g$ and $\iota_g = \mathrm{reversal}\, g$. Then $\mu_n \to \mathrm{areaProbability}\, g$ in $\mathcal{P}(M)$ as $n \to \infty$.

Justification: Since $\pi_g : S_g M \to M$ is continuous (from [GE-D1-base](GE-D1-base.md)) and $\mathrm{symmetrizedOrbit}(\iota_g, a_n) \to \mathrm{liouville}\, g$ in $\mathcal{P}(S_g M)$ by hypothesis `h`, pushing forward along a continuous map preserves weak convergence (`ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous`), giving $\mu_n \to (\mathrm{liouville}\, g).\mathrm{map}(\pi_g)$. By the base-marginal identity of [GE-D1-liouville](GE-D1-liouville.md) (`SmoothMetric.liouville_base`), $(\mathrm{liouville}\, g).\mathrm{map}(\pi_g) = \mathrm{areaProbability}\, g$ (with `Nonempty M` supplied by `ConnectedSpace M`).

### Step 2: Every base trace is closed and a proper subset of $M$

For every $i \in \mathbb{N}$, the base trace $A_i = \pi_g(\mathcal{O}_g(a_i.\mathrm{point}))$ is closed in $M$ and $A_i \neq M$; equivalently, its complement $U_i := A_i^c$ is a nonempty open subset of $M$.

Justification: Fix $i \in \mathbb{N}$ and write $\gamma = a_i : \mathrm{MarkedOrbit}\, g$. By definition of a periodic trajectory of the geodesic flow ([GE-D1-orbit](GE-D1-orbit.md), [GE-D1-flow](GE-D1-flow.md)), the orbit $\mathcal{O}_g(\gamma.\mathrm{point})$ equals the range of the continuous map $\gamma.\mathrm{circleMap}$ from the compact circle $\mathbb{R}/T\mathbb{Z}$ into $S_g M$ (`PeriodicTrajectory.range_circleMap`, `PeriodicTrajectory.continuous_circleMap`). Its image $A_i$ under the continuous map $\pi_g$ is therefore compact, hence closed in the Hausdorff space $M$. Next, $t \mapsto \pi_g(\varphi_g^t(\gamma.\mathrm{point}))$ is a smooth (in particular $M$-differentiable) map from the $1$-dimensional manifold $\mathbb{R}$ to the $2$-dimensional surface $M$ (`Fact (finrank ℝ B = 2)`). If $A_i = M$, then this smooth map $\mathbb{R} \to M$ would be surjective, contradicting the Sard rank bound (`MDifferentiable.finrank_le_finrank_of_surjective` / `SmoothMetric.trace_ne_univ`), which forces $2 = \dim M \le \dim \mathbb{R} = 1$. Hence $A_i \neq M$, so $U_i = A_i^c$ is open and nonempty.

### Step 3: $U_i$ has strictly positive area probability but zero $\mu_n$-mass whenever $A_n = A_i$

For every $i \in \mathbb{N}$, $(\mathrm{areaProbability}\, g)(U_i) > 0$, whereas for every $n \in \mathbb{N}$ with $A_n = A_i$ we have $\mu_n(U_i) = 0$.

Justification: Since $U_i$ is open and nonempty, full support of normalized Riemannian area (`SmoothMetric.areaProbability_open_pos`, `IsOpen.measure_pos`) yields $(\mathrm{areaProbability}\, g)(U_i) > 0$. Conversely, suppose $A_n = A_i$, so $U_i = A_i^c$ is disjoint from $A_n = \pi_g(\mathcal{O}_g(a_n.\mathrm{point}))$. Because $\pi_g \circ \iota_g = \pi_g$ (`SmoothMetric.base_reverse`), pushing the symmetrized orbit measure $\mathrm{symmetrizedOrbit}(\iota_g, a_n)$ forward by $\pi_g$ coincides with pushing the unsymmetrized orbit probability forward by $\pi_g$ (`symmetrizedOrbit_map`), which is the pushforward of normalized Haar measure on the period circle along $\pi_g \circ (a_n.\mathrm{circleMap})$. Since the range of $\pi_g \circ (a_n.\mathrm{circleMap})$ is $A_n$, which is disjoint from $U_i$, the preimage $(a_n.\mathrm{circleMap})^{-1}(\pi_g^{-1}(U_i))$ is empty, and hence $\mu_n(U_i) = 0$ (`SmoothMetric.base_orbit_zero`).

### Step 4: Each base trace occurs only finitely often

For every $i \in \mathbb{N}$, there exists $N_i \in \mathbb{N}$ such that $A_n \neq A_i$ for all $n \ge N_i$ (i.e. $\forall^\infty n,\; A_n \neq A_i$).

Justification: Fix $i \in \mathbb{N}$. By Step 1 ($\mu_n \to \mathrm{areaProbability}\, g$) and Step 2 ($U_i$ is open), the Portmanteau theorem for open sets (`ProbabilityMeasure.le_liminf_measure_open_of_tendsto`) gives
$$
 0 < (\mathrm{areaProbability}\, g)(U_i) \le \liminf_{n \to \infty} \mu_n(U_i),
$$
using the strict positivity from Step 3. Consequently, $\mu_n(U_i) > 0$ for all sufficiently large $n$ (`eventually_lt_of_lt_liminf`). For every such $n$, the second clause of Step 3 forces $A_n \neq A_i$.

### Step 5: Recursively extract a strictly increasing subsequence with injective base traces

There exists $k : \mathbb{N} \to \mathbb{N}$ such that `StrictMono k` and `Function.Injective (fun n ↦ A (k n))`.

Justification: For each $m \in \mathbb{N}$, the set $\{0, \dots, m\}$ is finite, so intersecting the finitely many eventual bounds $\forall^\infty n,\; A_n \neq A_j$ ($j \le m$) from Step 4 with the eventual condition $n > m$ yields some $s(m) > m$ such that $A_{s(m)} \neq A_j$ for all $j \le m$. Define $k(0) = 0$ and $k(r + 1) = s(k(r))$ by iteration (`s^[r] 0`). Since $k(r + 1) = s(k(r)) > k(r)$ for every $r$, $k$ is strictly monotone (`strictMono_nat_of_lt_succ`). Whenever $r < r'$, write $r' = q + 1$; then $r \le q$, so $k(r) \le k(q)$ by monotonicity, whence $A_{k(r')} = A_{s(k(q))} \neq A_{k(r)}$. By trichotomy, $A_{k(r)} = A_{k(r')}$ forces $r = r'$, proving injectivity (`injective_subsequence_of_escape`).

## Lean correspondence

Frozen declaration `GrassmannianYangyang.distinctOrbitImages` in `GrassmannianYangyang.Frozen.Paper.DistinctOrbitImages` linked to unconditional provider `GrassmannianYangyang.Provider.distinctOrbitImages` in `GrassmannianYangyang.Provider.Paper.DistinctOrbitImages` (`layer: paper`). Reuses `trace_ne_univ`, `base_orbit_zero`, and `injective_subsequence_of_escape` from `GrassmannianEquidistribution.Paper.Section01.Theorem_1_4.Distinct`.

- Import `GrassmannianEquidistribution.SmoothMetric.distinct_subsequence` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:68` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.trace_ne_univ` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:38` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.base_orbit_zero` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Distinct.lean:55` at `836d63c`.

## Open issues

- [note] Taking primitive representatives is optional for the stated conclusion. The paper also mentions singularity, stronger than the open-complement argument.

## Review log
- 2026-12-13 | reviewer: ctx_53f28653138d | scope: statement | verdict: pass | campaign/reviews/selection-statement-v1.md
- 2026-12-13 | reviewer: ctx_390dd4e43afb | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v1.md
- 2026-12-13 | reviewer: ctx_805befdbf969 | scope: acceptance | verdict: pass | campaign/reviews/selection-acceptance-v1.md
