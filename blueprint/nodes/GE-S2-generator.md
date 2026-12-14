---
id: GE-S2-generator
kind: step
status: audited
source: "§2 lem:closed-graph (overleaf/sections/02-preliminaries.tex:23) · paper/sections/02-preliminaries.tex:14-24 · overleaf/sections/02-preliminaries.tex:141-144"
package: measures
statement_inputs: [GE-D1-flow, GE-D2-radial, GE-D1-metric, GE-D1-sphere]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.generatorInvariance
lean_module: GrassmannianYangyang.Frozen.Paper.GeneratorInvariance
provider_target: GrassmannianYangyang.Provider.generatorInvariance
provider_module: GrassmannianYangyang.Provider.Paper.GeneratorInvariance
layer: paper
lean_fingerprint: n1:0000000084125604
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-generator: Infinitesimal invariance criterion

## Statement

For a finite measure on a compact unit bundle, vanishing on Xφ for every smooth φ is equivalent to flow invariance. Uniform convergence of the varying generators on each test passes this identity to weak limits.

For any finite ν on Y, (∀ smooth φ, ∫X_gφ dν=0) iff (φ_t^g)∗ν=ν for every t∈ℝ.

## Conventions

For the limit clause fix Y and take finite positive νₙ ⇀ ν with ∫Xₙφ dνₙ=0 and Xₙφ → Xφ uniformly for each smooth φ. Then ν is invariant under the complete smooth flow of X.

Identify Y=S_{g_*}M with S_gM by R_g(x,v)=(x,v/|v|_g). Write π for projection, ι for reversal, A_g for total area, m_g for Liouville probability and P_g for invariant, reversal-symmetric probabilities projecting to dA_g/A_g.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-flow](GE-D1-flow.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Work without any orientability assumption using restrictions of globally smooth real functions $F \in C^\infty(TM, \mathbb R)$ to the unit tangent bundles $S_g M$ and $S_r M$. Establish smooth ambient flow transport and continuous orbit derivatives for both the native flow and the radially conjugated flow via a globally smooth radial extension, deduce the forward implication from differentiation under the integral, prove the converse via parametric differentiation and Stone–Weierstrass density, and pass uniform generator limits to weak limits of finite measures.

### Step 1: Construct a globally smooth ambient radial extension

Justification: For any two smooth metrics $a, b$ on $M$, define $L_{a,b} : TM \to TM$ by scaling $(x, v)$ by $\bigl(b_x(v,v) + (a_x(v,v) - 1)^2\bigr)^{-1/2}$. The radicand equals $1$ on the zero section and is strictly positive everywhere by positive definiteness of $b$. Smoothness of the metric inner-product diagonal (`ContMDiffWithinAt.clm_bundle_apply₂`), of the square root on $(0, \infty)$, and of total-space scalar multiplication (`ContMDiff.smul_totalSpace`) make $L_{a,b}$ smooth on all of $TM$, while on $S_a M$ the defect $(a_x(v,v)-1)^2$ vanishes so $L_{a,b}$ agrees pointwise with `radial a b`.

### Step 2: Establish ambient smooth flow transport and continuous orbit derivatives

Justification: Because `metricSprayFlow g` is jointly smooth on $\mathbb R \times TM$ (`UnitTangent.smooth_sprayFlow`) and restricts on $S_g M$ to `geodesicFlow g` (`UnitTangent.flow_val`), composing any smooth $F : TM \to \mathbb R$ with $(u, s) \mapsto \mathrm{metricSprayFlow}_g(s, u)$ (or with $(u, s) \mapsto L_{g,r}(\mathrm{metricSprayFlow}_g(s, L_{r,g}(u)))$ for the radially conjugated flow on $S_r M$) yields a jointly smooth function $H : TM \times \mathbb R \to \mathbb R$. Its time-$t$ slice is a globally smooth ambient test representing $F \circ \varphi_t$, and in local tangent-bundle charts `ContDiffAt.fderiv_right` shows that $z \mapsto \left.\frac{d}{ds}\right|_{s=0} F(\varphi_s(z))$ is continuous and gives the exact `HasDerivAt` at $0$ along every orbit.

### Step 3: Prove the forward implication of the infinitesimal invariance equivalence

Justification: If $\nu \in \mathrm{FiniteMeasure}(S_g M)$ satisfies $(\varphi_t^g)_*\nu = \nu$ for all $t \in \mathbb R$, then for every smooth $F : TM \to \mathbb R$, Step 2 supplies continuous $F|_{S_g M}$, continuous orbit derivative $D$, and pointwise `HasDerivAt` at $0$. Applying `GrassmannianEquidistribution.integral_generator_eq_zero` on compact $S_g M$ gives $\int_{S_g M} D\,d\nu = 0$.

### Step 4: Prove density of ambient smooth tests and the converse implication

Justification: Restrictions of $C^\infty(TM, \mathbb R)$ form a subalgebra of $C(S_h M, \mathbb R)$ that separates points via smooth bump functions on $TM$ (`SmoothBumpFunction.nhds_basis_tsupport`). By Stone–Weierstrass (`ContinuousMap.exists_mem_subalgebra_near_continuousMap_of_separatesPoints`) and `FiniteMeasure.ext_of_forall_integral_eq`, two finite Borel measures on compact $S_h M$ agreeing on all ambient smooth tests are equal. For any flow $\varphi$ with Step 2's properties and $\int D_F\,d\nu = 0$ for all smooth $F$, the group law `Flow.map_add` and `hasDerivAt_integral_of_dominated_loc_of_deriv_le` show $\frac{d}{dt}\int F(\varphi_t z)\,d\nu(z) = \int D_{F_t}\,d\nu = 0$ for every $t$, so `is_const_of_deriv_eq_zero` gives $\int F\,d(\varphi_t)_*\nu = \int F\,d\nu$ for all smooth $F$, hence $(\varphi_t)_*\nu = \nu$.

### Step 5: Pass the uniform generator limit to weak limits on the reference bundle

Justification: Fix a smooth test $F : TM \to \mathbb R$ and let $D \in C(S_r M, \mathbb R)$ be its continuous orbit derivative for the conjugated flow $\Phi = R_{g \to r} \circ \varphi^g \circ R_{r \to g}$. Weak convergence $\nu_n \rightharpoonup \nu_0$ implies $\int D\,d\nu_n \to \int D\,d\nu_0$ (`FiniteMeasure.continuous_integral_continuousMap`) and $\nu_n(S_r M) \to \nu_0(S_r M)$, so eventually $\nu_n(S_r M) \le \nu_0(S_r M) + 1$. Using integrability and vanishing of $\int X_n(F|_{S_r M})\,d\nu_n$ together with uniform convergence $X_n(F|_{S_r M}) \to D$, `integral_sub` and `norm_integral_le_of_norm_le_const` show $\int D\,d\nu_n \to 0$. Uniqueness of limits forces $\int D\,d\nu_0 = 0$ for every smooth $F$, and Step 4 applied to $\Phi$ concludes $(\Phi_t)_*\nu_0 = \nu_0$ for all $t \in \mathbb R$.

The source arguments are located at paper/sections/02-preliminaries.tex:14-24 and overleaf/sections/02-preliminaries.tex:141-144.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.generatorInvariance` in `GrassmannianYangyang.Frozen.Paper.GeneratorInvariance`. States both the orientation-free infinitesimal invariance equivalence for finite Borel measures on `UnitSphere g` (testing on restrictions of `C^∞` functions on `TangentBundle`) and the commit `59d0375b9` uniform-limit clause on `UnitSphere r` (with integrability of `X_n φ` against `ν_n` to prevent `integral_undef` vacuity). Partial upstream ingredients only; converse and limit clause will be proved in `GrassmannianYangyang`.

- Adapt `GrassmannianEquidistribution.integral_generator_eq_zero` from `formalization/GrassmannianEquidistribution/Dynamics/Flow/Generator.lean:25` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Surface.integral_flowDerivative_zero` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Generator.lean:72` at `836d63c`.
- Adapt `GrassmannianEquidistribution.continuous_metricSpray` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MetricDependence.lean:91` at `836d63c`.

## Open issues

The finite-time invariance argument in GE-S2-weak, used for the closed graph in GE-S2-graph and GE-L2.1, does not require this equivalence.

## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
- 2026-12-13 | reviewer: ctx_f634db6d161c | scope: acceptance | verdict: pass | campaign/reviews/measures-acceptance-v1-limits.md
