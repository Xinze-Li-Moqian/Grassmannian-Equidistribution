---
id: GE-S5-continue
kind: step
status: accepted
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:97-104"
package: selection
statement_inputs: [GE-D5-class, GE-D2-return, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D2-radial, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-L5.2, GE-D1-reverse]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orbitContinuation
lean_module: GrassmannianYangyang.Frozen.Paper.OrbitContinuation
lean_fingerprint: n1:0000000083751f06
provider_target: GrassmannianYangyang.Provider.orbitContinuation
provider_module: GrassmannianYangyang.Provider.Paper.OrbitContinuation
layer: paper
---

# GE-S5-continue: Continuation at a prescribed period

## Statement

Continue a marked orbit by the section implicit function theorem near its given period, also for powers. Obtain continuity in the smooth topology and smooth dependence on each finite-dimensional smooth family. The class is locally constant.

For each fixed nontrivial class and marked period the orbit and period depend continuously on h∈O and smoothly along smooth finite-dimensional families, locally after choosing a section, up to shift and reversal.

## Conventions

Work under the standing χ(M)<0 hypothesis. Fix one nontrivial class, h₀∈O and a marked representative of period T. Choose one direction and section locally. No assertion about a global phase is required.

In the selection argument fix g∈O=int N and χ(M)<0. Write F_n(h)=w_nℓ_h(c_n) for weights w_n>0 and single classes independent of h. Use g_t=exp(2Σtᵢfᵢ)g with real smooth tests. The measure ν_γ is symmetrized time, η_γ its normalization.

For surface statements take M closed, connected and smooth of real dimension two. Section 5 assumes χ(M)<0. Classes are unoriented, marked periods retain powers. O means smooth interior.

See [GE-D5-class](GE-D5-class.md), [GE-D2-return](GE-D2-return.md), [GE-D1-region](GE-D1-region.md), [GE-D1-metric](GE-D1-metric.md), [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. Radially identify nearby unit tangent bundles with the fixed sphere $S_g M$. Using [GE-L5.2](GE-L5.2.md) and an explicit regular flow-box chart `e : FlowCoordinates g.flow a.point (ℝ × ℝ)` satisfying `g.ReturnChart a.period e`, show that `fderiv ℝ (e.poincare a.period) 0 - id` is invertible via `SmoothMetric.hasMultiplier_iff` and `Planar.multiplier_ofReal`. Prove joint continuity of the spatial derivative of the geodesic spray flow in `chartCkTopology 2` (and hence in `chartCInftyTopology` via `chartCInftyTopology_le_chartC2Topology`) by the variational ODE, and apply the parameter-continuous implicit function theorem to obtain an open neighborhood $U_0 \subseteq \mathcal{O}$ of $g$ and continuous marked orbits $b(k)$ with continuous period $T(k)$, continuous radially transported point $y(k) = \operatorname{radial}(k, g)(b(k).\mathrm{point})$, and exact hit equation. Monodromy continuity (`HasMonodromy.eventually_of_continuous`) using `Library.Measures.continuous_geodesic_from_reference` preserves the unoriented free homotopy class $\delta$ on an open subneighborhood $U \subseteq U_0$, and the $C^\infty$ implicit function theorem along finite-dimensional smooth metric families $h : (\operatorname{Fin} d \to \mathbb{R}) \to U$ gives smooth dependence of $t \mapsto (b(h(t))).\mathrm{period}$ and $t \mapsto (b(h(t))).\mathrm{point}.\mathrm{val}$. Source argument: `paper/sections/05-selection.tex:97-104`.

### Step 1: Regular `FlowCoordinates` return chart and invertibility of `DP_g(0) - I`

There exists a flow-box chart `e : FlowCoordinates g.flow a.point (ℝ × ℝ)` centered at $z_0 := a.\mathrm{point}$ satisfying `g.ReturnChart a.period e`, such that for `DP_g(0) := fderiv ℝ (e.poincare a.period) 0 : (ℝ × ℝ) →L[ℝ] (ℝ × ℝ)`, the linear endomorphism `DP_g(0) - ContinuousLinearMap.id ℝ (ℝ × ℝ)` is invertible.

Justification: Because $g \in \mathcal{O} = \operatorname{interior}\{k \mid \mathrm{NoConjugatePoints}\, k\}$, applying [GE-L5.2](GE-L5.2.md) (`GrassmannianYangyang.uniqueNondegenerate hg`) yields `g.NondegenerateReturn a.point a.period`, which unfolds to `¬ g.HasMultiplier a.point a.period 1` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Dynamics/Multipliers.lean:45`), where `g.HasMultiplier p T z` asserts the existence of `d : FlowCoordinates g.flow p (ℝ × ℝ)` with `g.ReturnChart T d` and `Planar.Multiplier (fderiv ℝ (d.poincare T) 0).toLinearMap z`, and `g.ReturnChart T d` requires `d.Regular (𝓘(ℝ, B)).tangent (fun w ↦ (w.val : TangentBundle 𝓘(ℝ, B) M))` together with `DifferentiableAt ℝ (d.poincare T) 0`.

Since the geodesic spray of $g$ is smooth and nowhere vanishing on the 3-dimensional embedded submanifold $S_g M \subset TM$ (`UnitSphere g`), choose a smooth transverse 2-disk $\Sigma$ through $z_0$ and apply the smooth flow-box theorem to $(s, u) \mapsto g.\mathrm{flow}\, s\, (\Sigma(u))$ near $(0, 0) \in \mathbb{R} \times (\mathbb{R} \times \mathbb{R})$ to obtain a local diffeomorphism $\Phi$ on $(-\varepsilon, \varepsilon) \times B_r(0)$ onto an open neighborhood $W \subseteq S_g M$ of $z_0$ with $\Phi(0, 0) = z_0$ and $\Phi(s, u) = g.\mathrm{flow}\, s\, (\Phi(0, u))$. Package $\Phi^{-1}$ as a `FlowCoordinates g.flow a.point (ℝ × ℝ)` `e` (`OpenPartialHomeomorph (UnitSphere g) (ℝ × (ℝ × ℝ))` with `e.center : e z_0 = (0, 0)` and the straightening property `e.time`), whose transverse slice is `e.slice u = Φ(0, u)` and whose transverse projection is `e.project w = (e w).2`. Then:
- `e.Regular (𝓘(ℝ, B)).tangent (fun w ↦ (w.val : TangentBundle 𝓘(ℝ, B) M))` holds because `w ↦ (e.slice u).val` is a smooth embedding into `TM` and `e` is the restriction of a smooth chart around $z_0 \in TM$;
- `e.poincare a.period u = e.project (g.flow a.period (e.slice u))` is smooth near $0 \in \mathbb{R} \times \mathbb{R}$ since `g.flow a.period z_0 = z_0 ∈ W` and $W$ is open, giving `DifferentiableAt ℝ (e.poincare a.period) 0`.

Thus `g.ReturnChart a.period e` holds. Since `g.flow a.period a.point = a.point` (`a.closes`), `SmoothMetric.hasMultiplier_iff` (`Multipliers.lean:52`) gives
$$
 \neg \mathrm{Planar.Multiplier}\,(\mathrm{fderiv}\,\mathbb{R}\,(e.\mathrm{poincare}\, a.\mathrm{period})\, 0).\mathrm{toLinearMap}\,(1 : \mathbb{C}).
$$
By `Planar.multiplier_ofReal` and `Planar.real_iff` (`LinearAlgebra/Planar/Multipliers.lean:36-48`), `Planar.Multiplier A (1 : ℝ)` is equivalent to `A.HasEigenvalue 1` and to `1^2 - LinearMap.trace ℝ (ℝ × ℝ) A + LinearMap.det A = 0` (i.e., `LinearMap.det (A - 1) = 0`). Hence `DP_g(0) - ContinuousLinearMap.id ℝ (ℝ × ℝ)` has trivial kernel on finite-dimensional $\mathbb{R} \times \mathbb{R}$ and is a continuous linear isomorphism (`ContinuousLinearEquiv`).

### Step 2: Variational-flow $C^2$-continuity and continuous continuation in the $C^\infty$ metric topology

There exist an open neighborhood $U_0 \subseteq \mathcal{O}$ of $g$, a radius $\rho \in (0, T_0 / 2)$ (where $T_0 := a.\mathrm{period}$), and continuous maps $T : U_0 \to \mathbb{R}$ and $u : U_0 \to B_r(0)$ such that $T(g) = T_0$, $u(g) = 0$, $T(k) > 0$, the radially conjugated return residual $F(k, t, u) := e(\psi_k(t, e.\mathrm{slice}\, u)) - (0, u) \in \mathbb{R} \times (\mathbb{R} \times \mathbb{R})$ vanishes uniquely at $(T(k), u(k)) \in \overline{B_\rho(T_0, 0)}$ for every $k \in U_0$, and $D_{(t,u)} F(k, T(k), u(k))$ is invertible for every $k \in U_0$. Here $\psi_k(t, y) := \operatorname{radial}(k, g)(k.\mathrm{flow}\, t\, (\operatorname{radial}(g, k)\, y))$.

Justification: First establish joint continuity of the spatial derivative of the spray flow in `chartCkTopology 2` (and hence in `chartCInftyTopology` via `Bundle.ContMDiffRiemannianMetric.chartCInftyTopology_le_chartC2Topology`, `TauCeti/Geometry/Manifold/VectorBundle/Riemannian/Topology.lean:322`):
1. **Metric-$C^2$ continuity of the linearized spray.** In any fixed base chart at $x \in M$, `christoffelSecondKind` is a smooth (`ContDiffAt ∞`) function of the 1-jet `(g_x, Dg_x)` (`MetricDependence.lean:54`). Taking one spatial derivative expresses `fderiv ℝ (christoffelSecondKind (k.toNondegenerateMetric.chartMetric x))` as a smooth function of the 2-jet `(k_x, Dk_x, D²k_x)`. By `continuousAt_iteratedFDeriv_chartMetric` (`Topology.lean:167`) at `k = 2` for `m = 0, 1, 2`, the coordinate geodesic spray $V(k, x, v) = (v, -\Gamma^k(x)(v, v))$ and its spatial Jacobian $D_{(x,v)} V(k, x, v)$ are jointly continuous in `(k, x, v)` for `chartCkTopology 2`.
2. **Variational ODE along compact orbit segments.** For each metric $k$, the tangent-bundle derivative $W_k(t, z) := \mathrm{mfderiv}\,(\mathrm{metricSprayFlow}\, k\, t)\, z$ solves the linear variational ODE on $T(TM)$ driven by the tangent lift of `metricSpray k` (in charts, $\dot{W} = D_{(x,v)} V(k, \gamma_k(t)) \cdot W$, $W(0) = I$). Since `continuous_metricSprayFlow 2 (by norm_num)` (`MetricDependence.lean:125`) gives joint continuity of $(k, t, z) \mapsto \mathrm{metricSprayFlow}\, k\, t\, z$ and step (1) gives joint continuity of the linear ODE coefficients in `chartCkTopology 2`, covering the compact trajectory $[0, T_0] \times \{z_0\}$ by finitely many tangent-bundle charts and applying Grönwall's inequality (`ODE_solution_unique_of_mem_Icc` / `continuous_flow_parameters` on the tangent lift over compact time intervals) yields joint continuity of $(k, t, z) \mapsto \mathrm{mfderiv}\,(\mathrm{metricSprayFlow}\, k\, t)\, z$ near $(g, T_0, z_0)$ in `chartCkTopology 2`, and therefore in `chartCInftyTopology` by `chartCInftyTopology_le_chartC2Topology`.
3. **Continuity of $F$ and $D_{(t,u)} F$.** In coordinates, $\operatorname{radial}(g, k)(y) = \|y\|_k^{-1} y$ and its spatial derivative depend smoothly on the 1-jet of $k$ (`m = 0, 1`), hence continuously in `chartCkTopology 2` and `chartCInftyTopology`. Composing with the fixed smooth chart $e$, $e.\mathrm{slice}$, and steps (1)–(2) via the chain rule shows that $(k, t, u) \mapsto F(k, t, u)$ and $(k, t, u) \mapsto D_{(t,u)} F(k, t, u)$ are jointly continuous on a product neighborhood $V_0 \times B_{2\rho_0}(T_0, 0)$ of $(g, T_0, 0)$.

At $(g, T_0, 0)$, $F(g, T_0, 0) = e(g.\mathrm{flow}\, T_0\, z_0) - (0, 0) = (0, 0)$. For $u \in B_r(0)$ near $0$, the first component of $F(g, t, u)$ near $t = T_0$ satisfies $e(g.\mathrm{flow}\, t\, (e.\mathrm{slice}\, u)).1 = (t - T_0) + e(g.\mathrm{flow}\, T_0\, (e.\mathrm{slice}\, u)).1$ by the straightening property `e.time`, so $\partial_t F_1(g, T_0, 0) = 1$ and $\partial_t F_2(g, T_0, 0) = 0$. Meanwhile, $F_2(g, T_0, u) = (e(g.\mathrm{flow}\, T_0\, (e.\mathrm{slice}\, u))).2 - u = e.\mathrm{poincare}\, T_0\, u - u$, so $D_u F_2(g, T_0, 0) = \mathrm{fderiv}\,\mathbb{R}\,(e.\mathrm{poincare}\, T_0)\, 0 - \mathrm{id} = DP_g(0) - I$, which is invertible by Step 1. Thus $A_0 := D_{(t,u)} F(g, T_0, 0)$ is block upper triangular with invertible diagonal blocks $(1, DP_g(0) - I)$, hence $A_0 \in \mathrm{GL}(\mathbb{R} \times (\mathbb{R} \times \mathbb{R}))$.

By joint continuity of $D_{(t,u)} F$, pick $\rho \in (0, \min(\rho_0, T_0 / 2))$ and an open neighborhood $U_1 \subseteq V_0 \cap \mathcal{O}$ of $g$ such that $\|I - A_0^{-1} D_{(t,u)} F(k, t, u)\| \le 1/2$ and $D_{(t,u)} F(k, t, u)$ is invertible on $U_1 \times \overline{B_\rho(T_0, 0)}$. By continuity of $k \mapsto F(k, T_0, 0)$ with $F(g, T_0, 0) = 0$, shrink to an open neighborhood $U_0 \subseteq U_1$ of $g$ where $\|A_0^{-1} F(k, T_0, 0)\| \le \rho / 2$. For each $k \in U_0$, the Newton map $G_k(w) := w - A_0^{-1} F(k, w)$ maps the complete closed ball $\overline{B_\rho(T_0, 0)}$ into itself with Lipschitz constant $1/2$ (by the mean value theorem). The Banach fixed-point theorem (`ContractingWith.fixedPoint`) produces a unique solution $(T(k), u(k)) \in \overline{B_\rho(T_0, 0)}$ to $F(k, T(k), u(k)) = 0$ with $T(k) \ge T_0 - \rho > 0$ and $(T(g), u(g)) = (T_0, 0)$; the standard contraction estimate $\|w(k) - w(k_0)\| \le 2 \|A_0^{-1} (F(k, w(k_0)) - F(k_0, w(k_0)))\|$ yields continuity of $k \mapsto (T(k), u(k))$ on $U_0$. Setting $y(k) := e.\mathrm{slice}(u(k)) \in S_g M$ and $z(k) := \operatorname{radial}(g, k)(y(k)) \in S_k M$ gives $k.\mathrm{flow}\, (T(k))\, (z(k)) = z(k)$ and defines a marked orbit $b(k) : \mathrm{MarkedOrbit}\, k$ with continuous period $T(k)$, continuous radially transported point $\operatorname{radial}(k, g)(b(k).\mathrm{point}) = y(k)$, exact hit equation `geodesicFlow k (b k).period (b k).point = (b k).point`, and $(e' \triangleright b(k)) = a$ whenever $e' : k = g$ (using `radial_self`).

### Step 3: Local constancy of the unoriented free homotopy class

There exists an open neighborhood $U \subseteq U_0$ of $g$ such that `Represents k δ (b k)` holds for every $k \in U$.

Justification: For $k \in U_0$ and $s \in [0, 1]$, the rescaled base traversal is
$$
 f(s, k) := k.\mathrm{traversal}(b(k))(s) = \mathrm{baseProjection}\, k\, (k.\mathrm{flow}\, (s \cdot T(k))\, (z(k))) = \mathrm{baseProjection}\, g\, (\psi_k(s \cdot T(k), y(k))),
$$
using `radial_base`. Joint continuity of $(s, k) \mapsto f(s, k)$ on $[0, 1] \times U_0$ follows directly from `GrassmannianYangyang.Library.Measures.continuous_geodesic_from_reference` (`formalization_Yangyang/GrassmannianYangyang/Library/Measures/RadialFlow.lean:75`) composed with the continuous map $(s, k) \mapsto (k, s \cdot T(k), y(k))$ from Step 2, and $f(1, k) = f(0, k)$ by Step 2. By hypothesis `Represents g δ a`, we have `g.represents ε a`, i.e. `HasMonodromy UniversalCover.proj ε (fun s ↦ f(s, g))`, for some $\varepsilon \in \{\delta, \delta^{-1}\}$. Since `UniversalCover.isCoveringMap` gives a quotient covering map, `HasMonodromy.eventually_of_continuous` (`formalization/GrassmannianEquidistribution/Topology/Covering/Loop.lean:68`) produces an open neighborhood $U \subseteq U_0$ of $g$ on which `HasMonodromy UniversalCover.proj ε (fun s ↦ f(s, k))` holds for every $k \in U$, whence `Represents k δ (b k)` holds for all $k \in U$.

### Step 4: Smoothness along finite-dimensional smooth metric families

For every $d : \mathbb{N}$ and every smooth family $h : (\operatorname{Fin} d \to \mathbb{R}) \to U$ (meaning $(t, x) \mapsto (h(t)).\mathrm{val}.\mathrm{inner}\, x$ is $C^\infty$ as a bundle section), the maps $t \mapsto (b(h(t))).\mathrm{period}$ and $t \mapsto (b(h(t))).\mathrm{point}.\mathrm{val}$ are $C^\infty$ on $\operatorname{Fin} d \to \mathbb{R}$.

Justification: Fix any base parameter $t_0 \in \operatorname{Fin} d \to \mathbb{R}$. Because $(t, x) \mapsto (h(t)).\mathrm{val}.\mathrm{inner}\, x$ is $C^\infty$, the parameterized geodesic spray and its flow $(t, s, v) \mapsto (h(t)).\mathrm{val}.\mathrm{flow}\, s\, v$, as well as the radial normalizations $(t, y) \mapsto \operatorname{radial}(g, (h(t)).\mathrm{val})(y)$ and $(t, v) \mapsto \operatorname{radial}((h(t)).\mathrm{val}, g)(v)$, are $C^\infty$ near $(t_0, T(h(t_0)), z(h(t_0)))$. Hence $(t, T', u') \mapsto F((h(t)).\mathrm{val}, T', u')$ is $C^\infty$ near $(t_0, T(h(t_0)), u(h(t_0)))$ with invertible partial Jacobian $D_{(T', u')} F((h(t_0)).\mathrm{val}, T(h(t_0)), u(h(t_0)))$ by Step 2. By the $C^\infty$ implicit function theorem on finite-dimensional spaces, the equation $F((h(t)).\mathrm{val}, T', u') = (0, 0)$ has a unique local $C^\infty$ solution near $(t_0, T(h(t_0)), u(h(t_0)))$. Since $t \mapsto (h(t)).\mathrm{val}$ is continuous into the $C^\infty$ metric topology (`continuous_metric_family`, `Pullback/Parameter.lean`), the continuous branch $t \mapsto (T(h(t)), u(h(t)))$ enters this uniqueness ball near $t_0$ and therefore coincides with the $C^\infty$ solution on a neighborhood of $t_0$. Consequently $t \mapsto (b(h(t))).\mathrm{period} = T(h(t))$ is `ContDiff ℝ ∞` at $t_0$, and composing $u \circ h$ with $e.\mathrm{slice}$ and the smooth radial map $(t, y) \mapsto (\operatorname{radial}(g, (h(t)).\mathrm{val})(y)).\mathrm{val}$ shows $t \mapsto (b(h(t))).\mathrm{point}.\mathrm{val}$ is `ContMDiff 𝓘(ℝ, Fin d → ℝ) (𝓘(ℝ, B)).tangent ∞` at every $t_0$.

## Lean correspondence

Frozen target `GrassmannianYangyang.orbitContinuation` in `GrassmannianYangyang.Frozen.Paper.OrbitContinuation`, proved by `GrassmannianYangyang.Provider.orbitContinuation` in `GrassmannianYangyang.Provider.Paper.OrbitContinuation` (with helper module `GrassmannianYangyang.Provider.Paper.OrbitContinuation.RadialSpray`, using `GE-L5.2` `GrassmannianYangyang.uniqueNondegenerate`). Exposes the open neighborhood `U ⊆ O`, local marked orbit branch `b : ∀ k : U, MarkedOrbit k.val`, preserved unoriented free class `Represents k.val δ (b k)`, initial match `(e ▸ b k) = a`, explicit exact hit equation `geodesicFlow k.val (b k).period (b k).point = (b k).point`, continuous period `k ↦ (b k).period`, continuous radially transported section point `k ↦ radial k.val g (b k).point` (satisfying `GE-S5-move` Step 2 note N-2), and `C^∞` dependence along finite-dimensional smooth metric families.

- `GrassmannianYangyang.Provider.OrbitContinuation.unitSphereChartedSpace`, `unitSphere_isManifold`, `unitSphere_isSmoothEmbedding_val`, `retractToSphere`, `radialSpray`, `contMDiff_radialSpray_family`, `flowOf_radialSpray` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitContinuation/RadialSpray.lean`: equips `UnitSphere g` with its regular-level smooth 3-manifold structure and defines the radially conjugated geodesic spray and its flow.
- `GrassmannianYangyang.Provider.orbitContinuation` in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/OrbitContinuation.lean`: transfers `g.NondegenerateReturn` via `TauCeti.exists_partialDiffeomorph_mfderiv_eq_const` to `TauCeti.returnDerivative`, continues on the open `C²` positive-definite Banach cone via `TauCeti.exists_contMDiffAt_closedOrbit_continuation` (`n = 1`), preserves free homotopy class via `HasMonodromy.eventually_of_continuous` and `GrassmannianYangyang.Library.Measures.continuous_geodesic_from_reference`, and upgrades to `C^∞` along finite-dimensional smooth families via `n = ∞` continuation and local uniqueness.
- References from `../formalization` (adapted/rewritten into our project rather than wrapped): `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.periodic_continuation` (`formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean:53`) and `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` (`formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23`).

## Open issues

- [filled] Step 1 constructs an explicit `FlowCoordinates g.flow a.point (ℝ × ℝ)` satisfying `g.ReturnChart a.period e` and bridges `g.NondegenerateReturn a.point a.period` to invertibility of `fderiv ℝ (e.poincare a.period) 0 - id` via `SmoothMetric.hasMultiplier_iff`, `Planar.multiplier_ofReal`, and `Planar.real_iff`; the paper leaves this chart-independence step implicit.
- [filled] Step 2 supplies the metric-$C^2$ continuity of the linearized/variational geodesic flow (via `continuousAt_iteratedFDeriv_chartMetric` at `k = 2`, the variational ODE on $T(TM)$, and `chartCInftyTopology_le_chartC2Topology`) and the uniform-contraction Banach fixed-point IFT; the paper asserts continuity of the continuation in the $C^\infty$ metric topology without spelling out the variational-flow bound.
- [note] As recorded in statement review finding C-1, `orbitContinuation` drops the unused $\chi(M) < 0$ hypothesis (vacuous via `GE-S6-empty`), matching `GE-L5.2`.

## Review log
- 2026-12-13 | reviewer: ctx_034e80d71319 | scope: statement | verdict: pass | campaign/reviews/selection-continue-statement-v1.md
- 2026-12-13 | reviewer: ctx_808f85e254ba | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v3.md
- 2026-12-13 | reviewer: ctx_7bce2a557c92 | scope: expansion | verdict: pass | campaign/reviews/selection-expansion-v5.md
- 2026-12-14 | reviewer: ctx_c346701b6fa3 | scope: acceptance | verdict: pass | campaign/reviews/lead-3-orbit-continuation-acceptance.md
