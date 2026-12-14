---
id: GE-S5-continue
kind: step
status: statement-frozen
source: "§5 prop:selection (overleaf/sections/05-selection.tex:21) · overleaf/sections/05-selection.tex:19-19 · paper/sections/05-selection.tex:97-104"
package: selection
statement_inputs: [GE-D5-class, GE-D2-return, GE-D1-region, GE-D1-metric, GE-D1-orbit, GE-D2-radial, GE-D1-sphere, GE-D1-flow]
proof_inputs: [GE-L5.2]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.orbitContinuation
lean_module: GrassmannianYangyang.Frozen.Paper.OrbitContinuation
lean_fingerprint: n1:0000000083751f06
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

Outline. Radially identify nearby unit tangent bundles with the fixed sphere $S_g M$. Using [GE-L5.2](GE-L5.2.md), the linearized return at the prescribed marked period $T_0 = a.\mathrm{period} > 0$ has no eigenvalue $1$ on a smooth two-dimensional transverse section $\Sigma \subset S_g M$. Applying the parameter-continuous implicit function theorem to the radially conjugated geodesic flow yields an open neighborhood $U_0 \subseteq \mathcal{O}$ of $g$ and continuous marked orbits $b(k)$ with continuous period $T(k)$ and continuous section point $y(k) = \operatorname{radial}(k, g)(b(k).\mathrm{point})$. Monodromy continuity (`HasMonodromy.eventually_of_continuous`) preserves the unoriented free homotopy class $\delta$ on an open subneighborhood $U \subseteq U_0$, and the $C^\infty$ implicit function theorem along finite-dimensional smooth metric families $h : (\operatorname{Fin} d \to \mathbb{R}) \to U$ gives smooth dependence of $t \mapsto (b(h(t))).\mathrm{period}$ and $t \mapsto (b(h(t))).\mathrm{point}.\mathrm{val}$. Source argument: `paper/sections/05-selection.tex:97-104`.

### Step 1: Nondegenerate marked return and smooth local flow-box section on $S_g M$

There exist a smooth local flow-box chart $\Phi : (-\varepsilon, \varepsilon) \times B_r(0) \to S_g M$ centered at $z_0 := a.\mathrm{point} = \Phi(0, 0)$ (with $B_r(0) \subset \mathbb{R}^2$) whose transverse slice $\Sigma := \{\Phi(0, u) : u \in B_r(0)\}$ is transverse to the geodesic flow $\varphi^g$ at $z_0$, such that the linearized return map $DP_g(0) : \mathbb{R}^2 \to \mathbb{R}^2$ at the prescribed marked period $T_0 := a.\mathrm{period} > 0$ does not have eigenvalue $1$.

Justification: Because $g \in \mathcal{O} = \operatorname{interior}\{k \mid \mathrm{NoConjugatePoints}\, k\}$, applying [GE-L5.2](GE-L5.2.md) (`GrassmannianYangyang.uniqueNondegenerate hg`) yields `g.NondegenerateReturn a.point a.period` directly for the given marked orbit $a$ (including arbitrary positive iterates; [GE-L5.2](GE-L5.2.md) requires no separate $\chi(M) < 0$ hypothesis). For every metric $k \in \operatorname{SmoothMetric} B M$, conjugate the geodesic flow to the fixed reference sphere $S_g M$ by $\psi_k(t, y) := \operatorname{radial}(k, g)(\varphi^k_t(\operatorname{radial}(g, k)(y)))$. Since the geodesic vector field of $g$ is smooth and nowhere vanishing on $S_g M$, the smooth flow-box theorem produces the local diffeomorphism $\Phi$ around $z_0 = \Phi(0, 0)$ with $\partial_s \Phi(0, 0)$ equal to the generator of $\psi_g$ at $z_0$, so $\Sigma = \Phi(\{0\} \times B_r(0))$ is a smooth transverse section on which `g.NondegenerateReturn a.point a.period` ensures $\det(DP_g(0) - I) \neq 0$.

### Step 2: Continuous local continuation of period and section point in the smooth topology

There exist an open neighborhood $U_0 \subseteq \mathcal{O}$ of $g$ and continuous maps $T : U_0 \to \mathbb{R}$ and $u : U_0 \to B_r(0)$ such that $T(g) = T_0$, $u(g) = 0$, $T(k) > 0$, and the radially conjugated return equation $\psi_k(T(k), \Phi(0, u(k))) = \Phi(0, u(k))$ holds for every $k \in U_0$, uniquely inside a small ball $B_\rho(T_0, 0) \subset \mathbb{R} \times \mathbb{R}^2$, with invertible Jacobian $D_{(t,u)} F(k, T(k), u(k))$ on $U_0$.

Justification: Define the return residual $F(k, t, u) := \Phi^{-1}(\psi_k(t, \Phi(0, u))) - (0, u) \in \mathbb{R} \times \mathbb{R}^2$ on a neighborhood of $(g, T_0, 0)$. In the $C^\infty$ metric topology (`TauCeti.MetricCInfty`), the geodesic spray and its spatial derivatives depend continuously on $k$, hence $(k, t, u) \mapsto F(k, t, u)$ and its partial derivative $(k, t, u) \mapsto D_{(t,u)} F(k, t, u)$ are jointly continuous near $(g, T_0, 0)$. At $(g, T_0, 0)$, $F(g, T_0, 0) = (0, 0)$ because $\varphi^g_{T_0}(z_0) = z_0$, and the differential $D_{(t,u)} F(g, T_0, 0)$ is block triangular with flow-direction block $1$ (by transversality of $\Sigma$) and transverse block $DP_g(0) - I$ (invertible by Step 1), so $D_{(t,u)} F(g, T_0, 0) \in \mathrm{GL}(\mathbb{R} \times \mathbb{R}^2)$. By the finite-dimensional parameter-continuous implicit function theorem (uniform contraction of $(t, u) \mapsto (t, u) - (D_{(t,u)} F(g, T_0, 0))^{-1} F(k, t, u)$ on a closed ball $\overline{B_\rho(T_0, 0)}$ with $\rho < T_0 / 2$), there is an open neighborhood $U_0 \subseteq \mathcal{O}$ of $g$ supporting a unique continuous solution $(T(k), u(k)) \in \overline{B_\rho(T_0, 0)}$ with $(T(g), u(g)) = (T_0, 0)$, $T(k) > 0$, and $D_{(t,u)} F(k, T(k), u(k))$ invertible for every $k \in U_0$. Setting $y(k) := \Phi(0, u(k)) \in S_g M$ and $z(k) := \operatorname{radial}(g, k)(y(k)) \in S_k M$ gives $\varphi^k_{T(k)}(z(k)) = z(k)$, defining a marked orbit $b(k) : \mathrm{MarkedOrbit}\, k$ with continuous period $T(k)$, continuous radially transported point $\operatorname{radial}(k, g)(b(k).\mathrm{point}) = y(k)$, exact hit equation $\varphi^k_{(b(k)).\mathrm{period}}(b(k).\mathrm{point}) = b(k).\mathrm{point}$, and $(e \triangleright b(k)) = a$ whenever $e : k = g$.

### Step 3: Local constancy of the unoriented free homotopy class

There exists an open neighborhood $U \subseteq U_0$ of $g$ such that `Represents k δ (b k)` holds for every $k \in U$.

Justification: For $k \in U_0$ and $s \in [0, 1]$, the rescaled base traversal $f(s, k) := k.\mathrm{traversal}(b(k))(s) = \mathrm{baseProjection}\, k\, (\varphi^k_{s \cdot T(k)}(z(k))) = \mathrm{baseProjection}\, g\, (\psi_k(s \cdot T(k), y(k)))$ is jointly continuous on $[0, 1] \times U_0$ (using continuity of $T$, $y$, and the conjugated flow $\psi_k$) and satisfies $f(1, k) = f(0, k)$ by Step 2. By hypothesis `Represents g δ a`, we have either `g.represents δ a` or `g.represents δ⁻¹ a`, i.e. `HasMonodromy UniversalCover.proj ε (fun s ↦ f(s, g))` for some $\varepsilon \in \{\delta, \delta^{-1}\}$. Since `UniversalCover.isQuotientCoveringMap` gives a quotient covering map, `HasMonodromy.eventually_of_continuous` produces an open neighborhood $U \subseteq U_0$ of $g$ on which `HasMonodromy UniversalCover.proj ε (fun s ↦ f(s, k))` holds for every $k \in U$, whence `Represents k δ (b k)` holds for all $k \in U$.

### Step 4: Smoothness along finite-dimensional smooth metric families

For every $d : \mathbb{N}$ and every smooth family $h : (\operatorname{Fin} d \to \mathbb{R}) \to U$ (meaning $(t, x) \mapsto (h(t)).\mathrm{val}.\mathrm{inner}\, x$ is $C^\infty$ as a bundle section), the maps $t \mapsto (b(h(t))).\mathrm{period}$ and $t \mapsto (b(h(t))).\mathrm{point}.\mathrm{val}$ are $C^\infty$ on $\operatorname{Fin} d \to \mathbb{R}$.

Justification: Fix any base parameter $t_0 \in \operatorname{Fin} d \to \mathbb{R}$. Because $(t, x) \mapsto (h(t)).\mathrm{val}.\mathrm{inner}\, x$ is $C^\infty$, the parameterized geodesic spray and its flow $(t, s, v) \mapsto \varphi^{(h(t)).\mathrm{val}}_s(v)$, as well as the radial normalizations $(t, y) \mapsto \operatorname{radial}(g, (h(t)).\mathrm{val})(y)$ and $(t, v) \mapsto \operatorname{radial}((h(t)).\mathrm{val}, g)(v)$, are $C^\infty$ near $(t_0, T(h(t_0)), z(h(t_0)))$. Hence $(t, T', u') \mapsto F((h(t)).\mathrm{val}, T', u')$ is $C^\infty$ near $(t_0, T(h(t_0)), u(h(t_0)))$ with invertible partial Jacobian $D_{(T', u')} F((h(t_0)).\mathrm{val}, T(h(t_0)), u(h(t_0)))$ by Step 2. By the $C^\infty$ implicit function theorem on finite-dimensional spaces, the equation $F((h(t)).\mathrm{val}, T', u') = (0, 0)$ has a unique local $C^\infty$ solution near $(t_0, T(h(t_0)), u(h(t_0)))$. Since $t \mapsto (h(t)).\mathrm{val}$ is continuous into the $C^\infty$ metric topology (compactness of $M$ bounds all chart $C^k$-jets locally in $t$), the continuous branch $t \mapsto (T(h(t)), u(h(t)))$ enters this uniqueness ball near $t_0$ and therefore coincides with the $C^\infty$ solution on a neighborhood of $t_0$. Consequently $t \mapsto (b(h(t))).\mathrm{period} = T(h(t))$ is `ContDiff ℝ ∞` at $t_0$, and composing $u \circ h$ with $\Phi(0, \cdot)$ and the smooth radial map $(t, y) \mapsto (\operatorname{radial}(g, (h(t)).\mathrm{val})(y)).\mathrm{val}$ shows $t \mapsto (b(h(t))).\mathrm{point}.\mathrm{val}$ is `ContMDiff 𝓘(ℝ, Fin d → ℝ) (𝓘(ℝ, B)).tangent ∞` at every $t_0$.

## Lean correspondence

Statement candidate `GrassmannianYangyang.orbitContinuation` in `GrassmannianYangyang.Frozen.Paper.OrbitContinuation`. Exposes the open neighborhood `U ⊆ O`, local marked orbit branch `b : ∀ k : U, MarkedOrbit k.val`, preserved unoriented free class `Represents k.val δ (b k)`, initial match `(e ▸ b k) = a`, explicit exact hit equation `geodesicFlow k.val (b k).period (b k).point = (b k).point`, continuous period `k ↦ (b k).period`, continuous radially transported section point `k ↦ radial k.val g (b k).point` (satisfying `GE-S5-move` Step 2 note N-2), and `C^∞` dependence along finite-dimensional smooth metric families.

- Adapt `GrassmannianEquidistribution.EmbeddedFlow.SectionFamily.periodic_continuation` from `formalization/GrassmannianEquidistribution/Dynamics/StableManifold/Periodic.lean:53` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.isOpen_of_smooth_families` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothFamilies.lean:23` at `836d63c`.

## Open issues

No extension beyond the §5 hypothesis is needed for selection.

## Review log
- 2026-12-13 | reviewer: ctx_034e80d71319 | scope: statement | verdict: pass | campaign/reviews/selection-continue-statement-v1.md
- 2026-12-13 | reviewer: ctx_808f85e254ba | scope: expansion | verdict: fail | campaign/reviews/selection-expansion-v3.md
