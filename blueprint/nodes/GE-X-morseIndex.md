---
id: GE-X-morseIndex
kind: theorem
status: audited
source: "PSU Def. 3.7.14 and Thm. 3.7.18 pp. 97–100 · paper/sections/02-preliminaries.tex:50-55 · overleaf/sections/02-preliminaries.tex:90-97"
package: literature
statement_inputs: [GE-D1-metric, GE-D1-jacobi]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: project
ml: []
lean_target: GrassmannianYangyang.morseIndex
lean_module: GrassmannianYangyang.Frozen.Paper.MorseIndex
lean_fingerprint: n1:00000000a981ca77
provider_target: GrassmannianYangyang.Provider.morseIndex
provider_module: GrassmannianYangyang.Provider.Paper.MorseIndex
layer: paper
audited_by: 20261215T0519Z-ddfa5701
---

# GE-X-morseIndex: PSU Def. 3.7.14 and Thm. 3.7.18 pp. 97–100

## Statement

For every closed connected smooth real surface $M$, smooth Riemannian metric $g$, complete unit-speed geodesic $\gamma:\mathbb R\to M$, real $a<b$, smooth parallel orthonormal frame $(P_0,P_1)$ along $\gamma$ on $[a,b]$, and bounded continuous functions $C_{ij}:\mathbb R\to\mathbb R$ satisfying
$$C_{ij}(s)=\langle R(P_i(s),\dot\gamma(s))\dot\gamma(s),P_j(s)\rangle_g\quad(a\le s\le b),$$
there is a time $t\in(a,b)$ conjugate to $a$ along $\gamma|_{[a,t]}$ if and only if there is a two-component Dirichlet variation $V\in H^1_0((a,b);\mathbb R)^2$ with
$$\sum_{i=0}^1\int_a^b |V_i'(s)|^2\,ds-
\sum_{i,j=0}^1\int_a^b C_{ij}(s)V_i(s)V_j(s)\,ds<0.$$

## Conventions

**Normalization.** Use the sign of the first index only. A parallel orthonormal frame converts the Dirichlet H¹ vector fields into two components on a unit-speed segment. A conjugate endpoint alone contributes no negative direction.

Checked PDF SHA-256 `58a266e9668ef2268ff14044c30f1975a029a76c8ca3e7479ef59ebebffd80e6`.

Project substitute. The manuscript uses this standard fact without citing PSU. The author PDF supplies the independent reference.

[Paternain–Salo–Uhlmann, 2022 author edition, Definition 3.7.14 p. 97 and Theorem 3.7.18 pp. 99–100](https://users.jyu.fi/~salomi/lecturenotes/GIP2D_driver.pdf#page=115)

The derivatives are weak derivatives and both endpoint traces vanish. Conjugacy means a nonzero Jacobi field vanishing at the indicated two times. The frame may have any orientation and need not contain the velocity.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-jacobi](GE-D1-jacobi.md).

## Proof

Outline. Fix a closed connected smooth real surface $M$ ($\dim_{\mathbb R} M = 2$), a smooth Riemannian metric $g$, a complete unit-speed geodesic $\gamma:\mathbb R\to M$, reals $a<b$, a smooth parallel orthonormal frame $(P_0,P_1)$ along $\gamma$ on $[a,b]$, and bounded continuous functions $C_{ij}:\mathbb R\to\mathbb R$ agreeing with $\langle R(P_i,\dot\gamma)\dot\gamma,P_j\rangle_g$ on $[a,b]$. In PSU Theorem 3.7.18, the first index equality $\mathrm{Ind}(\gamma)=\sum_{t_j\in(a,b)}\dim J(\gamma|_{[a,t_j]})$ reduces positivity of the strict index to the existence of an interior conjugate point $t\in(a,b)$. On a surface we prove this sign equivalence directly without developing conjugate-point multiplicities or broken-Jacobi spectral flow: rotate $(P_0,P_1)$ by a constant orthogonal matrix to the adapted parallel orthonormal frame $(\dot\gamma, E)$, reducing the two-component Dirichlet form `segmentIndex C V` to the scalar normal Dirichlet form `dirichletIndex K`; solve the normal Jacobi equation $j'' = -Kj$ with $j(a)=0$, $j'(a)=1$; an interior conjugate point corresponds to an interior zero $c\in(a,b)$ of $j$ with $j'(c)\ne 0$, which yields a negative direction by perturbing the truncated solution $j\cdot \mathbf{1}_{[a,c]}\in W^{1,2}_0(a,b)$ with a smooth bump centered at $c$, whereas the absence of interior zeros makes the localized Riccati/Picone square identity hold on every smooth compactly supported test in $(a,b)$, forcing the scalar Dirichlet form to be nonnegative on $W^{1,2}_0(a,b)$.

### Step 1: Rotate the parallel frame to the adapted frame $(\dot\gamma, E)$ and identify $C_{ij}$

Define $c_i := \langle \dot\gamma(a), P_i(a)\rangle_g$ for $i\in\{0,1\}$, set $e := (-c_1, c_0)$, and define the parallel field $E(t) := e_0 P_0(t) + e_1 P_1(t)$. Then for all $t\in[a,b]$, $\langle\dot\gamma(t), P_i(t)\rangle_g = c_i$, $c_0^2+c_1^2=1$, $(\dot\gamma(t), E(t))$ is a smooth parallel orthonormal frame along $\gamma$ on $[a,b]$, $P_i(t) = c_i \dot\gamma(t) + e_i E(t)$, and setting $K := C_{00}+C_{11} \in C_b(\mathbb R,\mathbb R)$ gives $K(t) = \tfrac12\mathrm{Scal}_g(\gamma(t))$ and $C_{ij}(t) = e_i e_j K(t)$ for all $t\in[a,b]$.

Justification: Because $\gamma$ is a geodesic, $\dot\gamma$ is smooth and parallel along $\gamma$, and each $P_i$ is smooth and parallel on $[a,b]$; metric compatibility of the Levi-Civita connection (`IsMetricCompatible.inner_eq_of_alongCurve_eq_zero`) makes $\langle\dot\gamma,P_i\rangle_g$ constant on the connected interval $[a,b]$. Since $\dim_{\mathbb R} T_{\gamma(t)}M = 2$ and $(P_0(t), P_1(t))$ is orthonormal, it is an orthonormal basis, so unit speed $\|\dot\gamma(a)\|=1$ gives $c_0^2+c_1^2=1$ and $\dot\gamma = c_0 P_0 + c_1 P_1$. Orthogonality of the $2\times 2$ matrix $\begin{pmatrix}c_0 & c_1\\ -c_1 & c_0\end{pmatrix}$ gives orthonormality of $(\dot\gamma, E)$ and $P_i = c_i \dot\gamma + e_i E$. Since $\dim_{\mathbb R} M = 2$, the surface curvature formula (`GrassmannianYangyang.Library.Jacobi.normal_curvature_matrix`) evaluates $\langle R(\cdot,\dot\gamma)\dot\gamma,\cdot\rangle_g$ in the orthonormal basis $(\dot\gamma, E)$ as $\mathrm{diag}(0, \tfrac12\mathrm{Scal}_g\circ\gamma)$; expanding $P_i, P_j$ by bilinearity yields $C_{ij}(t) = e_i e_j (\tfrac12\mathrm{Scal}_g(\gamma(t)))$, and summing $i=j\in\{0,1\}$ gives $K(t)=C_{00}(t)+C_{11}(t)=(e_0^2+e_1^2)\tfrac12\mathrm{Scal}_g(\gamma(t))=\tfrac12\mathrm{Scal}_g(\gamma(t))$, hence $C_{ij}(t)=e_i e_j K(t)$ on $[a,b]$.

### Step 2: Reduce the two-component Sobolev form `segmentIndex C` to the scalar Dirichlet form `dirichletIndex K`

For every $V=(V_0,V_1)\in W^{1,2}_0(a,b)^2$, setting $U_0 := c_0 V_0 + c_1 V_1$ and $U_1 := e_0 V_0 + e_1 V_1$ in $W^{1,2}_0(a,b)$ gives
$$\mathrm{segmentIndex}(C, V) = \|\nabla U_0\|_{L^2(a,b)}^2 + \mathrm{dirichletIndex}(K, U_1).$$
Consequently, there exists $V\in W^{1,2}_0(a,b)^2$ with $\mathrm{segmentIndex}(C, V) < 0$ if and only if there exists $u\in W^{1,2}_0(a,b)$ with $\mathrm{dirichletIndex}(K, u) < 0$.

Justification: By linearity of `W1p.gradient` and the Hilbert-space inner product in $L^2(a,b)$, orthogonality of $(c, e)$ gives $\|\nabla U_0\|^2 + \|\nabla U_1\|^2 = \|\nabla V_0\|^2 + \|\nabla V_1\|^2$. On the open interval $(a,b)\subseteq[a,b]$, $C_{ij}(t)=e_i e_j K(t)$, so multiplication by $C_{ij}$ on $L^2(a,b)$ equals $(e_i e_j)$ times multiplication by $K$; expanding the double sum $\sum_{i,j}\langle C_{ij} V_i, V_j\rangle_{L^2}$ yields $\langle K U_1, U_1\rangle_{L^2}$. This proves the identity. If $\mathrm{segmentIndex}(C,V)<0$, dropping $\|\nabla U_0\|^2\ge 0$ gives $\mathrm{dirichletIndex}(K, U_1)<0$; conversely, given $u\in W^{1,2}_0(a,b)$ with $\mathrm{dirichletIndex}(K,u)<0$, taking $V_i := e_i u$ yields $U_0 = (c_0 e_0 + c_1 e_1)u = 0$ and $U_1 = (e_0^2+e_1^2)u = u$, hence $\mathrm{segmentIndex}(C,V) = \mathrm{dirichletIndex}(K,u) < 0$.

### Step 3: Construct the normal Jacobi field $J$ and its scalar equation $j'' = -Kj$

Let $J$ be the global Jacobi field along $\gamma$ on $\mathbb R$ with $J(a) = 0$ and $D_t J(a) = E(a)$, and define $j(t) := \langle J(t), E(t)\rangle_g$ and $j'(t) := \langle D_t J(t), E(t)\rangle_g$. Then for all $t\in[a,b]$, $J(t) = j(t) E(t)$, $D_t J(t) = j'(t) E(t)$, $j(a) = 0$, $j$ is differentiable at $t$ with derivative $j'(t)$, and $j'$ is differentiable at $t$ with derivative $-K(t) j(t)$.

Justification: Global existence of $J$ with prescribed initial data at $a$ is given by `IsGeodesicCurveOn.exists_isJacobiFieldOn` on $\mathbb R$. Since $\langle J(a),\dot\gamma(a)\rangle_g = 0$ and $\langle D_t J(a),\dot\gamma(a)\rangle_g = \langle E(a),\dot\gamma(a)\rangle_g = 0$, the tangential Jacobi laws (`IsJacobiFieldOn.forall_inner_curveVelocityWithin_eq_zero_iff` and `IsJacobiFieldOn.inner_alongCurveWithin_curveVelocityWithin_eq`) imply that $J(t)$ and $D_t J(t)$ are orthogonal to $\dot\gamma(t)$ for all $t\in\mathbb R$, so expanding in the orthonormal basis $(\dot\gamma(t), E(t))$ on $[a,b]$ gives $J = j E$ and $D_t J = j' E$. Differentiating $\langle J, E\rangle_g$ and $\langle D_t J, E\rangle_g$ via metric compatibility (`IsMetricCompatible.hasDerivAt_inner_alongCurve`), using $D_t E = 0$ and the Jacobi equation $D_t^2 J = -R(J,\dot\gamma)\dot\gamma = -j R(E,\dot\gamma)\dot\gamma$, gives $dj/dt = j'$ and $dj'/dt = -j\langle R(E,\dot\gamma)\dot\gamma, E\rangle_g = -K j$ on $[a,b]$.

### Step 4: Forward implication — an interior conjugate point gives a negative direction in $W^{1,2}_0(a,b)$

Suppose $c\in(a,b)$ is conjugate to $a$ along $\gamma|_{[a,c]}$. Then $j(c)=0$ and $j'(c)\ne 0$. Defining $u(t) := j(t)\mathbf{1}_{[a,c]}(t)$ and $u'(t) := j'(t)\mathbf{1}_{[a,c]}(t)$, the pair $(u,u')$ defines an element $U\in W^{1,2}_0(a,b)$ with $\mathrm{dirichletIndex}(K, U) = 0$. Choosing a smooth test function $h\in\mathcal D((a,b),\mathbb R)$ with $h(c) = j'(c)$ and letting $H\in W^{1,2}_0(a,b)$ be its Sobolev image, the bilinear pairing satisfies $B(U, H) = j'(c)^2 > 0$, so for $r := (|\mathrm{dirichletIndex}(K,H)| + 1)/j'(c)^2$ we have $H - r U \in W^{1,2}_0(a,b)$ and $\mathrm{dirichletIndex}(K, H - r U) < 0$.

Justification: Let $V$ be a nonzero Jacobi field on $[a,c]$ with $V(a)=V(c)=0$. Because $\langle V,\dot\gamma\rangle_g$ is affine on $[a,c]$ and vanishes at both $a$ and $c$, its derivative $\langle D_t V(a), \dot\gamma(a)\rangle_g$ vanishes, so $D_t V(a) = \alpha E(a)$ for $\alpha := \langle D_t V(a), E(a)\rangle_g$. If $\alpha = 0$ then Jacobi uniqueness (`IsJacobiFieldOn.eq_zero_of_eq_zero_of_alongCurveWithin_eq_zero`) would force $V\equiv 0$ on $[a,c]$, contradiction. Hence $\alpha \ne 0$, and Jacobi uniqueness gives $V = \alpha J$ on $[a,c]$, forcing $J(c) = 0$ and thus $j(c) = 0$. If also $j'(c)=0$, then $D_t J(c) = j'(c)E(c) = 0$, so Jacobi uniqueness on $\mathbb R$ would force $J\equiv 0$ and hence $E(a) = D_t J(a) = 0$, contradicting $\|E(a)\|=1$. Next, $u$ is continuous on $\mathbb R$ (since $j(a)=j(c)=0$), vanishes on $\partial(a,b)=\{a,b\}$, and satisfies the weak-derivative identity $\int (\partial_v\varphi) u = -\int \varphi (u' v)$ for every $\varphi\in\mathcal D((a,b),\mathbb R)$ by the fundamental theorem of calculus on $(\varphi j)' = \varphi' j + \varphi j'$ over $[a,c]$. By `W1p.mem_w1p0Submodule_of_continuousOn_closure`, $U\in W^{1,2}_0(a,b)$. Integrating $(j j')' = (j')^2 - K j^2$ over $[a,c]$ gives $\mathrm{dirichletIndex}(K, U) = j(c)j'(c) - j(a)j'(a) = 0$. Taking $h(t) := j'(c)\,\beta(t)$ for a `ContDiffBump` $\beta$ centered at $c$ of radius $\min(c-a, b-c)/2$ gives $h\in\mathcal D((a,b),\mathbb R)$ with $h(c)=j'(c)$ and $h(a)=0$. Integrating $(j' h)' = j' h' - K j h$ over $[a,c]$ gives $B(U, H) = j'(c)h(c) - j'(a)h(a) = j'(c)^2 > 0$. Expanding the quadratic form gives $\mathrm{dirichletIndex}(K, H - rU) = \mathrm{dirichletIndex}(K,H) - 2r j'(c)^2 + r^2\cdot 0 = \mathrm{dirichletIndex}(K,H) - 2(|\mathrm{dirichletIndex}(K,H)| + 1) < 0$.

### Step 5: Reverse implication — a negative direction in $W^{1,2}_0(a,b)$ forces an interior conjugate point

Suppose there exists $u\in W^{1,2}_0(a,b)$ with $\mathrm{dirichletIndex}(K, u) < 0$. By density of test functions (`dirichletIndex_neg_iff`), there exists $\varphi\in\mathcal D((a,b),\mathbb R)$ with $\int_{\mathbb R} ((\varphi')^2 - K\varphi^2) < 0$. Assume for contradiction that no $t\in(a,b)$ is conjugate to $a$ along $\gamma|_{[a,t]}$. Then $j(t)\ne 0$ for all $t\in(a,b)$, and the localized Riccati/Picone identity forces $\int_{\mathbb R}((\varphi')^2 - K\varphi^2) \ge 0$, contradiction.

Justification: If $j(t) = 0$ for some $t\in(a,b)$, then $J(t) = j(t)E(t) = 0$ while $J(a) = 0$ and $J|_{[a,t]}$ is a Jacobi field; $J$ cannot vanish identically on $[a,t]$, as otherwise its covariant derivative at $a$ within $[a,t]$ would vanish, contradicting $D_t J(a) = E(a)\ne 0$. Hence $t$ would be conjugate to $a$ along $\gamma|_{[a,t]}$, contradicting the assumption. Thus $j(t)\ne 0$ for all $t\in(a,b)$. Define $F(t) := \varphi(t)^2 j'(t)/j(t)$ and $q(t) := \varphi(t)/j(t)$ for $t\in(a,b)$, extended by $0$ outside $(a,b)$. Because $\mathrm{tsupport}(\varphi)\subset (a,b)$, $\varphi$ vanishes identically in a neighborhood of every point outside $(a,b)$, so $F$ and $q$ are $C^1$ on all of $\mathbb R$ with compact support contained in $\mathrm{tsupport}(\varphi)$, and $\varphi'(t)^2 - K(t)\varphi(t)^2 = F'(t) + j(t)^2 q'(t)^2$ at every $t\in\mathbb R$ (inside $(a,b)$ by the quotient rule and $j''=-Kj$, outside $(a,b)$ because both sides vanish). Since $F$ and $F'$ are continuous with compact support, `integral_eq_zero_of_hasDerivAt_of_integrable` gives $\int_{\mathbb R} F' = 0$, so $\int_{\mathbb R}((\varphi')^2 - K\varphi^2) = \int_{\mathbb R} j^2 (q')^2 \ge 0$, contradicting $\int_{\mathbb R}((\varphi')^2 - K\varphi^2) < 0$.

## Lean correspondence

The frozen theorem `GrassmannianYangyang.morseIndex` in `GrassmannianYangyang.Frozen.Paper.MorseIndex` applies `GrassmannianYangyang.Provider.morseIndex B M` from `GrassmannianYangyang.Provider.Paper.MorseIndex` to prove `GrassmannianEquidistribution.External.MorseIndex B M`. The frozen statement is unchanged.

Key reused declarations:
- `GrassmannianYangyang.Library.Jacobi.normal_curvature_matrix` (surface curvature matrix in an adapted orthonormal frame)
- `GrassmannianEquidistribution.dirichletIndex_neg_iff` (density of `𝓓(Ω, ℝ)` in `W1p0 volume Ω 2`)
- `TauCeti.W1p.mem_w1p0Submodule_of_continuousOn_closure` (weakly differentiable continuous functions vanishing on `frontier Ω` belong to `W^{1,2}_0(Ω)`)
- `TauCeti.Manifold.IsGeodesicCurveOn.exists_isJacobiFieldOn`, `TauCeti.Manifold.IsJacobiFieldOn.eq_of_eq_of_alongCurveWithin_eq`, `TauCeti.Manifold.IsJacobiFieldOn.eq_zero_of_eq_zero_of_alongCurveWithin_eq_zero` (global Jacobi existence and uniqueness)
- `TauCeti.Manifold.IsJacobiFieldOn.forall_inner_curveVelocityWithin_eq_zero_iff`, `TauCeti.Manifold.IsJacobiFieldOn.inner_curveVelocityWithin_eq` (normality of endpoint-zero Jacobi fields)
- `CovariantDerivative.IsMetricCompatible.inner_eq_of_alongCurve_eq_zero`, `CovariantDerivative.IsMetricCompatible.hasDerivAt_inner_alongCurve` (parallel transport and metric compatibility)

## Open issues

- [note] Proved directly via the two-dimensional normal Jacobi reduction, weak-derivative truncation in `W^{1,2}_0(a,b)` (`W1p.mem_w1p0Submodule_of_continuousOn_closure`), and the localized Riccati/Picone square identity; avoids developing higher-dimensional conjugate-point multiplicities or broken-Jacobi spectral flow and requires no new frozen child nodes.
- [note] Math orchestrator draft `campaign/worker-reports/ge-x-morse-index-adoption-draft.md` was reviewed; the frame-rotation and Riccati/Picone reverse direction agree, while the forward direction uses direct membership of the truncated Jacobi field `j · 1_{[a,c]}` in `W^{1,2}_0(a,b)` plus a `ContDiffBump` perturbation instead of `ε`-cutoff estimates.



## Review log
- 2026-12-13 | reviewer: ctx_3014a426f9a7 | scope: statement | verdict: pass | campaign/reviews/GE-X-morseIndex-statement.md
- 2026-12-14 | reviewer: ctx_2cfb03638fc2 | scope: acceptance | verdict: pass | campaign/reviews/GE-X-morseIndex-acceptance.md
