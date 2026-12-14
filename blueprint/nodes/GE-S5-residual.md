---
id: GE-S5-residual
kind: step
status: accepted
source: "§5 thm:individual (overleaf/sections/01-introduction.tex:113) · paper/sections/05-selection.tex:205-219"
package: selection
statement_inputs: [GE-D1-region, GE-D2-ref, GE-D1-liouville, GE-D4-chi, GE-D1-metric, GE-D1-orbit, GE-D1-sphere, GE-D2-radial]
proof_inputs: [GE-P5.3, GE-S5-move, GE-S2-cont, GE-D1-area, GE-D1-flow, GE-D1-normal]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.residualApproximation
lean_module: GrassmannianYangyang.Frozen.Paper.ResidualApproximation
lean_fingerprint: n1:00000000f8b0a8de
provider_target: GrassmannianYangyang.Provider.residualApproximation
provider_module: GrassmannianYangyang.Provider.Paper.ResidualApproximation
layer: paper
---

# GE-S5-residual: Open dense weak approximation sets for χ<0

## Statement

For χ<0 the metrics in O admitting a single orbit within 1/k of their own Liouville probability form an open dense set for each k≥1. Intersect and choose witnesses to obtain individual weak convergence.

For every k≥1 the locus E_k admitting a single orbit with d_w(η_γ,m_h)<1/k is relatively open dense in O. Every h in their intersection has a sequence converging individually.

## Conventions

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D1-region](GE-D1-region.md), [GE-D2-ref](GE-D2-ref.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D4-chi](GE-D4-chi.md).

## Proof

Outline. Fix a reference metric $r$, write $Y = S_r M$, $X = \mathcal{P}(Y)$ with the weak topology, $\mathcal{O} = \mathrm{int}\{k : \mathrm{SmoothMetric}\, B\, M \mid \mathrm{NoConjugatePoints}\, k\}$, $m(h) = (\mathrm{liouville}\, h.\mathrm{val}).\mathrm{map}(\mathrm{radial}\, h.\mathrm{val}\, r)$, and $\mu(h, a) = \mathrm{referenceOrbit}\, r\, h.\mathrm{val}\, a$. Using [GE-S2-cont](GE-S2-cont.md) for continuity of $m$, [GE-S5-move](GE-S5-move.md) for local persistence of witnessing orbits, and [GE-P5.3](GE-P5.3.md) for nearby metric selection, each locus $E_n = \{h \in \mathcal{O} : \exists a,\; d(\mu(h, a), m(h)) < \frac{1}{n+1}\}$ is open and dense in $\mathcal{O}$. For any $h \in \bigcap_n E_n$, choosing one witness $a_n$ per $n$ gives $d(\mu(h, a_n), m(h)) \to 0$; compactness of $X = \mathcal{P}(Y)$ together with continuity and definiteness of $d$ upgrades $d$-convergence to weak convergence $\mu(h, a_n) \to m(h)$. The source argument is located at `paper/sections/05-selection.tex:205-219`.

### Step 1: Continuity of the transported Liouville law on $\mathcal{O}$

The map $m : \mathcal{O} \to X$, $m(h) := (\mathrm{liouville}\, h.\mathrm{val}).\mathrm{map}(\mathrm{radial}\, h.\mathrm{val}\, r)$, is continuous with respect to the subspace smooth topology on $\mathcal{O}$ and the weak topology on $X = \mathcal{P}(Y)$.

Justification: The third conjunct of [GE-S2-cont](GE-S2-cont.md) (`weakContinuityMeasures r`, with `Nonempty M` from `ConnectedSpace M`) states that $k \mapsto (\mathrm{liouville}\, k).\mathrm{map}(\mathrm{radial}\, k\, r)$ is continuous on `SmoothMetric B M`. Composing with the continuous subtype inclusion `Subtype.val : ↥O → SmoothMetric B M` gives continuity of $m$.

### Step 2: Each approximation set $E_n$ is open in $\mathcal{O}$

For every $n \in \mathbb{N}$, the set
$$
 E_n = \left\{h \in \mathcal{O} : \exists a : \mathrm{MarkedOrbit}\, h.\mathrm{val},\; d(\mu(h, a), m(h)) < \frac{1}{n+1}\right\}
$$
is open in $\mathcal{O}$.

Justification: Fix $n \in \mathbb{N}$ and $g \in E_n$, and pick a witness $a : \mathrm{MarkedOrbit}\, g.\mathrm{val}$ with $d(\mu(g, a), m(g)) < \frac{1}{n+1}$. Because $\mathrm{Function.uncurry}\, d : X \times X \to \mathbb{R}$ is continuous by `hc` and $(-\infty, \frac{1}{n+1})$ is open in $\mathbb{R}$, the preimage $(\mathrm{uncurry}\, d)^{-1}((-\infty, \frac{1}{n+1}))$ is a neighborhood of $(\mu(g, a), m(g))$ in $X \times X$. By definition of the product neighborhood filter (`mem_nhds_prod_iff`), there exist neighborhoods $V \in \mathcal{N}(\mu(g, a))$ and $W \in \mathcal{N}(m(g))$ in $X$ such that $d(u, v) < \frac{1}{n+1}$ whenever $u \in V$ and $v \in W$. Applying [GE-S5-move](GE-S5-move.md) (`orbitPersistence r g a V hV`) gives an open neighborhood of $g$ in $\mathcal{O}$ on which every $h$ admits $b : \mathrm{MarkedOrbit}\, h.\mathrm{val}$ with $\mu(h, b) \in V$. By Step 1, $m^{-1}(W)$ is also a neighborhood of $g$ in $\mathcal{O}$. On the intersection of these two neighborhoods, every $h$ admits $b$ with $(\mu(h, b), m(h)) \in V \times W$, hence $d(\mu(h, b), m(h)) < \frac{1}{n+1}$ and $h \in E_n$. Since $g \in E_n$ was arbitrary, $E_n$ is open (`isOpen_iff_mem_nhds`).

### Step 3: Each approximation set $E_n$ is dense in $\mathcal{O}$

For every $n \in \mathbb{N}$, $E_n$ is dense in $\mathcal{O}$.

Justification: Fix $n \in \mathbb{N}$ and $g \in \mathcal{O}$. Note that $\varepsilon_n := \frac{1}{n+1} > 0$. Because $\chi : \mathrm{surfaceEuler}\, B\, M < 0$, [GE-P5.3](GE-P5.3.md) (`proposition53 χ r g`) yields sequences $h : \mathbb{N} \to \mathcal{O}$ and $a : \forall j,\; \mathrm{MarkedOrbit}(h_j.\mathrm{val})$ such that $h_j \to g$ in $\mathcal{O}$ and $\mu(h_j, a_j) \to m(g)$ in $X$ as $j \to \infty$. By Step 1, $m(h_j) \to m(g)$ in $X$. Pairing the two limits gives $(\mu(h_j, a_j), m(h_j)) \to (m(g), m(g))$ in $X \times X$. Composing with the continuous map $\mathrm{uncurry}\, d$ (`hc`) yields
$$
 d(\mu(h_j, a_j), m(h_j)) \longrightarrow d(m(g), m(g)) = 0,
$$
where $d(m(g), m(g)) = 0$ by `hz`. Since $\varepsilon_n > 0$, eventually $d(\mu(h_j, a_j), m(h_j)) < \varepsilon_n$, so eventually $h_j \in E_n$. Because $h_j \to g$, we conclude $g \in \overline{E_n}$ (`mem_closure_of_tendsto`). Since $g \in \mathcal{O}$ was arbitrary, $E_n$ is dense in $\mathcal{O}$.

### Step 4: Convergence to zero in $d$ implies weak convergence in $X = \mathcal{P}(Y)$

For any sequence $u : \mathbb{N} \to X$ and point $v \in X$, if $d(u_n, v) \to 0$ as $n \to \infty$, then $u_n \to v$ in the weak topology on $X$.

Justification: Since $M$ is compact Hausdorff and $B$ is finite-dimensional, the unit sphere bundle $Y = \mathrm{UnitSphere}\, r$ is compact Hausdorff (`CompactSpace (UnitSphere r)`), so $X = \mathcal{P}(Y)$ is compact in the weak topology (`instCompactSpaceProbabilityMeasure` in `Mathlib.MeasureTheory.Measure.Prokhorov`). Let $U \subseteq X$ be an open neighborhood of $v$. Its complement $K := U^c$ is closed in the compact space $X$, hence compact (`IsClosed.isCompact`). If $K = \emptyset$, then $u_n \in U$ for all $n$. Otherwise $K$ is nonempty; the map $w \mapsto d(w, v)$ is continuous on $X$ (by `hc` composed with $w \mapsto (w, v)$), so it attains a minimum on the nonempty compact set $K$ at some $w_0 \in K$ (`IsCompact.exists_isMinOn`). Because $v \in U$ and $w_0 \in U^c$, we have $w_0 \neq v$, so `hz` gives $\delta := d(w_0, v) > 0$. Since $d(u_n, v) \to 0$ and $\delta > 0$, eventually $d(u_n, v) < \delta \le \inf_{w \in K} d(w, v)$, forcing $u_n \notin K$ and hence $u_n \in U$. Because $U$ was an arbitrary open neighborhood of $v$, $u_n \to v$ in $X$ (`tendsto_nhds`).

### Step 5: Every metric in $\bigcap_{n \in \mathbb{N}} E_n$ admits an individually approximating orbit sequence

For every $h \in \mathcal{O}$ with $h \in \bigcap_{n \in \mathbb{N}} E_n$, there exists $a : \mathbb{N} \to \mathrm{MarkedOrbit}\, h.\mathrm{val}$ such that $\mathrm{referenceOrbit}\, r\, h.\mathrm{val}\, (a_n) \to (\mathrm{liouville}\, h.\mathrm{val}).\mathrm{map}(\mathrm{radial}\, h.\mathrm{val}\, r)$ as $n \to \infty$.

Justification: Fix $h \in \bigcap_{n \in \mathbb{N}} E_n$. For each $n \in \mathbb{N}$, membership $h \in E_n$ provides (via `Classical.choose`) a marked orbit $a_n : \mathrm{MarkedOrbit}\, h.\mathrm{val}$ satisfying
$$
 0 \le d(\mu(h, a_n), m(h)) < \frac{1}{n+1},
$$
where the lower bound comes from `hz`. Since $\frac{1}{n+1} \to 0$ as $n \to \infty$ (`tendsto_one_div_add_atTop_nhds_zero_nat`), the squeeze theorem (`squeeze_zero`) yields $d(\mu(h, a_n), m(h)) \to 0$. Applying Step 4 with $u_n = \mu(h, a_n)$ and $v = m(h)$ gives $\mu(h, a_n) \to m(h)$ in $X$, which is the required convergence.

(Note: the symmetry `hs` and triangle inequality `ht` hypotheses on `d` are carried by the frozen statement for a metric on $\mathcal{P}(Y)$ and are not needed by Steps 2–5 beyond `hc` and `hz`.)

## Lean correspondence

Frozen declaration `GrassmannianYangyang.residualApproximation` in `GrassmannianYangyang.Frozen.Paper.ResidualApproximation` sketched by provider `GrassmannianYangyang.Provider.residualApproximation` in `GrassmannianYangyang.Provider.Paper.ResidualApproximation` (`layer: paper`), using only the frozen declarations of `GE-S2-cont` (`weakContinuityMeasures`), `GE-S5-move` (`orbitPersistence`), and `GE-P5.3` (`proposition53`). Frozen stub remains `by sorry` until `GE-P5.3` and `GE-S5-move` are formalized.

- Adapt `GrassmannianEquidistribution.residual_individual_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Residual.lean:40` at `836d63c`.
- Adapt `GrassmannianEquidistribution.theorem14_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_53f28653138d | scope: statement | verdict: pass | campaign/reviews/selection-statement-v1.md
- 2026-12-13 | reviewer: ctx_390dd4e43afb | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v1.md
- 2026-12-14 | reviewer: ctx_4909695318c2 | scope: acceptance | verdict: pass | campaign/reviews/lead1-residual-acceptance-v1.md
