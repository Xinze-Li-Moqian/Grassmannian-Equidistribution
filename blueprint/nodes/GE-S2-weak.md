---
id: GE-S2-weak
kind: step
status: accepted
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · overleaf/sections/02-preliminaries.tex:23-27 · paper/sections/02-preliminaries.tex:14-24"
package: measures
statement_inputs: [GE-D1-flow, GE-D1-reverse, GE-D1-base, GE-D2-radial, GE-D1-metric, GE-D1-sphere]
proof_inputs: [GE-S2-cont]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.weakLimitsInvariant
lean_module: GrassmannianYangyang.Frozen.Paper.WeakLimits
lean_fingerprint: n1:0000000042f8a0f9
provider_target: GrassmannianYangyang.Provider.weakLimitsInvariant
provider_module: GrassmannianYangyang.Provider.Paper.WeakLimits
layer: paper
audited_by: milestone-20261214T0209Z-690435c4
---

# GE-S2-weak: Projection and invariance under weak limits

## Statement

For smooth gⱼ→g, a weak limit of finite measures preserves each of the two invariances when the approximants satisfy it. Footpoint projections converge weakly. Use uniform convergence on the reference bundle at each fixed time.

Explicitly, if ν_j ⇀ ν on Y then π∗ν_j ⇀ π∗ν, and invariance passes separately for ι and the flows at every t∈ℝ.

## Conventions

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D1-reverse](GE-D1-reverse.md), [GE-D1-base](GE-D1-base.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline: Let $a_j \to g$ smoothly and $\mu_j \rightharpoonup \nu$ as finite Borel measures on the compact reference unit tangent bundle $Y = S_r M$. Pushforward by the fixed continuous base projection preserves weak convergence unconditionally. For each fixed time $t \in \mathbb{R}$, joint continuity of the radially conjugated time-$t$ flow on compact $Y$ yields weak convergence of the pushed-forward measures, and uniqueness of limits in the Hausdorff space of finite Borel measures passes flow invariance and reversal invariance separately to $\nu$. The source argument is located at `overleaf/sections/02-preliminaries.tex:23-27` and `paper/sections/02-preliminaries.tex:14-24`.

### Step 1: Footpoint projections converge weakly

The projected finite measures $(\mu_j)_* \pi$ converge weakly to $\nu_* \pi$ on $M$.

Justification: Apply `MeasureTheory.FiniteMeasure.tendsto_map_of_tendsto_of_continuous` to the weak convergence $\mu_j \rightharpoonup \nu$ and continuity of the fixed base projection `baseProjection r`.

### Step 2: Fixed-time radially conjugated flows preserve weak convergence

For each fixed $t \in \mathbb{R}$, the pushed-forward sequence $(\mu_j)_* (R_{a_j, r} \circ \varphi_{a_j}^t \circ R_{r, a_j})$ converges weakly to $\nu_* (R_{g, r} \circ \varphi_g^t \circ R_{r, g})$.

Justification: By `GrassmannianEquidistribution.SmoothMetric.continuous_radial_time`, the map $(b, z) \mapsto r.\mathrm{radialFlow}\, b\, t\, z$ is continuous on $\mathrm{SmoothMetric}(B, M) \times S_r M$. Since $S_r M$ is compact, `GrassmannianEquidistribution.tendsto_finiteMeasure_map` applied to $a_j \to g$ and $\mu_j \rightharpoonup \nu$ yields weak convergence of the pushed-forward measures.

### Step 3: Geodesic-flow invariance passes to the weak limit

If every $\mu_j$ is invariant under the radially conjugated geodesic flow of $a_j$ for all $t \in \mathbb{R}$, then $\nu$ is invariant under the radially conjugated geodesic flow of $g$ for all $t \in \mathbb{R}$.

Justification: Fix $t \in \mathbb{R}$. Substituting the invariance equality $(\mu_j)_* (r.\mathrm{radialFlow}\, (a_j)\, t) = \mu_j$ into Step 2 gives $\mu_j \rightharpoonup \nu_* (r.\mathrm{radialFlow}\, g\, t)$. Since `FiniteMeasure (UnitSphere r)` is Hausdorff, `tendsto_nhds_unique` with $\mu_j \rightharpoonup \nu$ yields $\nu_* (r.\mathrm{radialFlow}\, g\, t) = \nu$.

### Step 4: Reversal invariance passes separately to the weak limit

If every $\mu_j$ is invariant under the reversal map $\iota$ on $S_r M$, then $\nu$ is invariant under $\iota$.

Justification: Apply `MeasureTheory.FiniteMeasure.tendsto_map_of_tendsto_of_continuous` to $\mu_j \rightharpoonup \nu$ and continuity of `reversal r`, substitute the invariance equalities $(\mu_j)_* \iota = \mu_j$, and conclude $\nu_* \iota = \nu$ by `tendsto_nhds_unique` with $\mu_j \rightharpoonup \nu$. This branch does not invoke Step 3.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.weakLimitsInvariant` in `GrassmannianYangyang.Frozen.Paper.WeakLimits`. Strict library implementation, with footpoint projection unconditional and geodesic-flow invariance and reversal invariance separated as independent implications.

- Import `GrassmannianEquidistribution.weak_limits_invariant` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Proof.lean:27` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.weak_limit_varying_metric` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/Reference.lean:106` at `836d63c`.
- Import `GrassmannianEquidistribution.SmoothMetric.continuous_radial_time` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_1/RadialFlow.lean:67` at `836d63c`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
- 2026-12-13 | reviewer: ctx_f634db6d161c | scope: acceptance | verdict: pass | campaign/reviews/measures-acceptance-v1-limits.md
