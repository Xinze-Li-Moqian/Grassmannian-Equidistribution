---
id: GE-P5.3
kind: proposition
status: accepted
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:21-28 · paper/sections/05-selection.tex:3-7 · paper/sections/05-selection.tex:118-203"
package: selection
statement_inputs: [GE-D4-chi, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D2-ref, GE-D2-radial, GE-D1-liouville, GE-D1-flow, GE-D1-sphere]
proof_inputs: [GE-S4-hyp, GE-S5-current, GE-S5-diagonal, GE-S5-limit, GE-S5-normalize, GE-D1-admissible, GE-D1-area, GE-D1-base, GE-D1-reverse, GE-D1-sym, GE-D4-L, GE-D4-current, GE-D4-curve, GE-D4-intersection, GE-D4-length, GE-D4-mass, GE-D4-push, GE-S2-liouville, GE-S4-domain, GE-S4-radon]
owner: unassigned
interface_version: 1
difficulty: research
variant: source
ml: []
constitutional: true
lean_target: GrassmannianYangyang.proposition53
lean_module: GrassmannianYangyang.Frozen.Paper.Proposition53
lean_fingerprint: n1:00000000fa227152
provider_target: GrassmannianYangyang.Provider.proposition53
provider_module: GrassmannianYangyang.Provider.Paper.Proposition53
layer: paper
---

# GE-P5.3: Proposition 5.3 · Nearby metric selection

## Statement

Each $g\in\mathcal O$ admits metrics $h_j\in\mathcal O$ and
closed $h_j$-geodesics $\gamma_j$ with
$$
 h_j\longrightarrow g\ \text{smoothly},\qquad
 \eta_{\gamma_j}\rightharpoonup \mathfrak{m}_{g} .
$$

## Conventions

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D4-chi](GE-D4-chi.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D2-ref](GE-D2-ref.md), [GE-D2-radial](GE-D2-radial.md), [GE-D1-liouville](GE-D1-liouville.md), [GE-D1-flow](GE-D1-flow.md).

## Proof

Outline. Fix a reference metric $r$ and a metric $g \in \mathcal{O} = \mathrm{int}\{k : \mathrm{NoConjugatePoints}\, k\}$ on a closed connected surface $M$ with $\chi(M) < 0$. Using [GE-S4-hyp](GE-S4-hyp.md), fix one auxiliary hyperbolic disk model and boundary deck action once and for all. Use [GE-S5-current](GE-S5-current.md) to fix a single sequence of positive weights and closed-curve currents $(w_n, c_n)$ approximating the Liouville current $C_g$ independently of the varying metric. Apply [GE-S5-diagonal](GE-S5-diagonal.md) to select strictly increasing indices $i(m)$, nearby interior metrics $h_m \in \mathcal{O}$ tending smoothly to $g$, and marked $h_m$-geodesics $a_m$ whose weighted symmetrized orbital measures $\nu_m = w_{i(m)} \nu_{a_m}$ satisfy $\pi_* \nu_m \rightharpoonup dA_g$ and $\mathcal{C}_{h_m}(\nu_m) \to C_g$. Apply [GE-S5-limit](GE-S5-limit.md) to identify the weak limit of $(\nu_m)_*(R_{h_m, r})$ on $S_r M$ as $(L_g)_*(R_{g, r})$, and finally apply [GE-S5-normalize](GE-S5-normalize.md) to divide by total mass tending to $A_g > 0$, cancelling the positive weights and concluding $\mathrm{referenceOrbit}(r, h_m, a_m) \rightharpoonup (\mathrm{liouville}\, g)_*(R_{g, r})$. The source argument is located at `paper/sections/05-selection.tex:118-203`.

### Step 1: Fix one auxiliary hyperbolic disk model and ideal boundary action

Choose a basepoint $x_0 \in M$ and fix an auxiliary curvature $-1$ metric, disk homeomorphism $e : \widetilde{M}_{x_0} \simeq_t \mathbb{D}$, and equivariant boundary action of $\Gamma = \pi_1(M, x_0)$ on $\partial_\infty \widetilde{M} \cong S^1$.

Justification: Since `ConnectedSpace M` gives `Nonempty M`, pick $x_0 \in M$. Applying [GE-S4-hyp](GE-S4-hyp.md) (`auxiliaryHyperbolicModel x₀ hχ`, using `hχ : surfaceEuler B M < 0`) provides the single hyperbolic metric, universal-cover disk identification, and free, properly discontinuous, cocompact deck action on the closed disk and ideal boundary circle `unitCircle` used to define the space of geodesic currents $E = ((\partial_\infty \widetilde{M})^2 \setminus \Delta)/\mathrm{swap}$ and Liouville currents $C_h$ for all $h \in \mathcal{N}$ simultaneously (`paper/sections/04-currents.tex:9-13`).

### Step 2: Fix one weighted closed-curve approximation sequence for $C_g$

There exist positive weights $w : \mathbb{N} \to \mathbb{R}$ ($w_n > 0$) and single closed-curve currents $c : \mathbb{N} \to E\text{-currents}$, independent of the varying metric $h$, such that $w_n c_n \to C_g$ vaguely and $F_n(h) := w_n \ell_h(c_n) \to \ell_h(C_g)$ for every $h \in \mathcal{N}$.

Justification: Because $g \in \mathcal{O} \subseteq \mathcal{N}$, apply [GE-S5-current](GE-S5-current.md) (`paper/sections/05-selection.tex:127-141`) in the fixed hyperbolic model of Step 1. Keeping $(w_n, c_n)$ fixed across all metrics ensures that the conformal comparisons and diagonal extraction below always refer to the same sequence of currents.

### Step 3: Select a diagonal sequence of interior metrics and marked orbits

There exist a strictly increasing sequence $i : \mathbb{N} \to \mathbb{N}$, metrics $h : \mathbb{N} \to \mathcal{O}$ with $h_m \to g$ smoothly in $\mathcal{O}$, and marked orbits $a_m : \mathrm{MarkedOrbit}\, h_m.\mathrm{val}$ such that the weighted symmetrized orbital measures
$$
 \nu_m := \bigl(w_{i(m)} \cdot (a_m).\mathrm{period}\bigr) \cdot \mathrm{symmetrizedOrbit}(\iota_{h_m}, a_m) \in \mathrm{FiniteMeasure}(S_{h_m} M)
$$
are flow-invariant and reversal-symmetric, project on the base to $(\nu_m)_*(\pi_{h_m}) \to \mathrm{area}(g.\mathrm{val})$ in $\mathrm{FiniteMeasure}(M)$, and have endpoint currents $\mathcal{C}_{h_m}(\nu_m) = w_{i(m)} c_{i(m)} \to C_g$ vaguely.

Justification: Apply [GE-S5-diagonal](GE-S5-diagonal.md) (`paper/sections/05-selection.tex:179-193`) to $g.\mathrm{val} \in \mathcal{O}$ and the fixed sequence $(w, c)$ from Step 2. Because each selected metric $h_m$ lies in $\mathcal{O}$ and $h_m \to g.\mathrm{val}$ in `SmoothMetric B M`, lifting $h_m$ to the subtype $\mathcal{O} = \mathrm{interior}\{k \mid \mathrm{NoConjugatePoints}\, k\}$ gives `Tendsto h atTop (𝓝 g)` (`tendsto_subtype_rng`). Flow invariance and reversal symmetry of each $\nu_m$ follow immediately from those of `symmetrizedOrbit` (`symmetrizedOrbit_flow`, `symmetrizedOrbit_reversal`).

### Step 4: Identify the weak limit of the radially transported finite measures on $S_r M$

In $\mathrm{FiniteMeasure}(S_r M)$,
$$
 (\nu_m)_*(R_{h_m, r}) \longrightarrow (\mathrm{unnormalizedLiouville}\, g.\mathrm{val})_*(R_{g.\mathrm{val}, r}) \qquad \text{as } m \to \infty.
$$

Justification: Apply [GE-S5-limit](GE-S5-limit.md) (`paper/sections/05-selection.tex:195-200`) to $r$, $g.\mathrm{val} \in \mathcal{O}$, the sequence $h_m \in \mathcal{O}$ with $h_m \to g.\mathrm{val}$, the invariant reversal-symmetric finite measures $\nu_m$ on $S_{h_m} M$, and their endpoint currents $\alpha_m = w_{i(m)} c_{i(m)}$ from Step 3. Since $(\nu_m)_*(\pi_{h_m}) \to \mathrm{area}(g.\mathrm{val})$ and $\alpha_m \to C_g$ vaguely, [GE-S5-limit](GE-S5-limit.md) forces every weak cluster point on the compact reference sphere $S_r M$ to equal $(L_g)_*(R_{g, r})$, hence the full sequence converges to $(\mathrm{unnormalizedLiouville}\, g.\mathrm{val})_*(R_{g.\mathrm{val}, r})$.

### Step 5: Cancel the positive weights to obtain probability convergence on $S_r M$

For the same sequences $h : \mathbb{N} \to \mathcal{O}$ and $a : \forall m,\; \mathrm{MarkedOrbit}(h_m.\mathrm{val})$ from Step 3, we have `Tendsto h atTop (𝓝 g)` and
$$
 \mathrm{referenceOrbit}\, r\, (h_m.\mathrm{val})\, (a_m) \longrightarrow (\mathrm{liouville}\, g.\mathrm{val}).\mathrm{map}(\mathrm{radial}\, g.\mathrm{val}\, r)
$$
in $\mathrm{ProbabilityMeasure}(S_r M)$ as $m \to \infty$.

Justification: For every $m \in \mathbb{N}$, the weight $w_{i(m)} > 0$ from Step 2 is strictly positive. Apply [GE-S5-normalize](GE-S5-normalize.md) (`paper/sections/05-selection.tex:200-202`) to $r$, $g.\mathrm{val}$, $m \mapsto h_m.\mathrm{val}$, $a$, $m \mapsto w_{i(m)}$, and the finite-measure weak limit of Step 4. Dividing by the total mass (which tends to $A_g > 0$) cancels the positive factors $w_{i(m)} (a_m).\mathrm{period}$ and yields the required convergence of $\mathrm{referenceOrbit}\, r\, (h_m.\mathrm{val})\, (a_m)$ to $(\mathrm{liouville}\, g.\mathrm{val}).\mathrm{map}(\mathrm{radial}\, g.\mathrm{val}\, r)$. Pairing this with `Tendsto h atTop (𝓝 g)` from Step 3 witnesses the existential conclusion of `GrassmannianYangyang.proposition53`.

## Lean correspondence

Frozen target `GrassmannianYangyang.proposition53` in `GrassmannianYangyang.Frozen.Paper.Proposition53`; provider sketch `GrassmannianYangyang.Provider.proposition53` in `GrassmannianYangyang.Provider.Paper.Proposition53`. Source specialization of the selection premise to negative Euler characteristic. Radial transport to any fixed reference realizes the varying-bundle convergence. All approximating metrics lie in the interior.

- Adapt the premise of `GrassmannianEquidistribution.theorem14_of_selection` from `formalization/GrassmannianEquidistribution/Paper/Section01/Theorem_1_4/Proof.lean:31` at `836d63c`.

## Open issues

- [note] The χ<0 convention is inherited from §5. The hsel premise in the existing reduction ranges over all surfaces. Use the nonnegative case separately.

## Review log

- 2026-12-13 | reviewer: ctx_9b788ceac6d7 | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-B.md
- 2026-12-13 | reviewer: ctx_848429e196ad | scope: statement | verdict: pass | campaign/reviews/constitutional-statement-A.md
- 2026-12-13 | reviewer: ctx_ae3be21d5d2a | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v2.md
- 2026-12-14 | reviewer: ctx_53231361def9 | scope: acceptance | verdict: pass | campaign/reviews/lead1-proposition53-acceptance-v1.md
