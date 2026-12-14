---
id: GE-S1-jet
kind: step
status: audited
source: "§1 cor:smooth-closing (overleaf/sections/01-introduction.tex:49) · audit/CLOSING_LEMMA.md:55-75"
package: closing
statement_inputs: [GE-D1-metric]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.realizeTangentJet
lean_module: GrassmannianYangyang.Frozen.Paper.RealizeTangentJet
lean_fingerprint: n1:000000004eb918db
provider_target: GrassmannianYangyang.Provider.realizeTangentJet
provider_module: GrassmannianYangyang.Provider.Paper.RealizeTangentJet
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S1-jet: Realize nearby marked tangent data

## Statement

Given nonzero (x,v) and nearby tangent vectors converging to it, realize the tail by tangent maps at (x,v) of diffeomorphisms tending smoothly to the identity, supported in a single chart.

For any z_j→z=(x,v), v≠0, one obtains DΦ_j(z)=z_j for all sufficiently large j and Φ_j=id outside a common compact subset of the chart.

## Conventions

These are auxiliary steps for the Overleaf closing corollary. Convergence of metrics and diffeomorphisms is smooth, and marked vectors converge in TM. A marked period is any positive return time.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md).

## Proof

Outline. Use the chart construction of GrassmannianEquidistribution.exists_smooth_tangent_motion, retaining a common support throughout and proving the chart estimates required here (audit/CLOSING_LEMMA.md:55–75).

### Step 1: Use the prescribed chart and fix one compact set

Justification: Put $x=z.proj$ and translate the values of the preferred chart at $x$ so its coordinate map $c$ sends $x$ to zero. Write $U$ for the translated target. The bundle chart induced by $Tc$ sends $z$ to $(0,b)$ with $b≠0$ by invertibility of the chart derivative. Eventually the given sequence is in this bundle chart with coordinates $(a_n,b_n)→(0,b)$. Choose concentric balls about zero whose larger closed ball $L$ lies in $U$. Use a smooth cutoff $ρ$ equal to one on the smaller ball with support in the interior of $L$, extended by zero on the model space. Then $K=c^{-1}(L)$ is compact and contained in the required chart source. Set $λ(y)=⟨y,b⟩/‖b‖²$, so $λ(b)=1$.

### Step 2: Solve the jet equations and obtain global diffeomorphisms

Justification: On the model space set
$$
 u_n(y)=ρ(y)a_n+(ρλ)(y)(b_n-b),\qquad f_n(y)=y+u_n(y).
$$
At zero the value of $f_n$ is $a_n$ and its derivative carries $b$ to $b_n$. For every order $k$ the supremum norm of the derivative of $u_n$ is at most $C_k(‖a_n‖+‖b_n-b‖)$ since the two fixed scalar functions have compact support and bounded derivatives, including order zero. Choose a single tail on which the first derivative bound is below $1/2$. For each target $p$ the map $y↦p-u_n(y)$ is a contraction on the complete model space by the mean value bound. Its unique fixed point gives bijectivity of $f_n$. The derivative is invertible by the Neumann series, so the smooth local inverses agree with the global inverse. Because $f_n$ fixes every point outside $L$, bijectivity forces it to carry $L$ and $U$ onto themselves.

### Step 3: Extend by identity and prove convergence in every chart

Justification: Transfer $f_n$ back by $c$ on its source and use the identity on the complement of $K$. The formulas agree on the open overlap, and the same holds for the inverse. This gives $F_n$ fixing $K^c$ and realizing both components of the tangent equality by the chain rule. Take the identity for every discarded index so the support statement holds for all $n$.

Fix any preferred chart $p$ and compact $A$ in its target. Cover $p^{-1}(A)$ by finitely many neighborhoods with compact closures in the source of $p$, each lying either outside $K$ or in the source of $c$. On the former the formula is the identity. On each latter closure the $c$-coordinates lie in a compact subset of the open transition domain, so choose a compact neighborhood there. Uniform smallness of $u_n$ keeps the images inside that neighborhood eventually, proving the required chart inclusion after taking a finite maximum. In $p$-coordinates the expression is $τ∘f_n∘τ^{-1}$ for $τ=p∘c^{-1}$. The outer transition derivatives are uniformly continuous on the compact neighborhood, and inverse transition derivatives bounded on the compact pieces. Thus for each fixed order the iterated chain rule gives uniform convergence of each finite product of derivatives to the corresponding product for $τ∘\mathrm{id}∘τ^{-1}$. At order zero use uniform continuity directly. Taking the maximum over finitely many pieces proves the stated uniform limits on $A$.

## Lean correspondence

The provider adapts the constructions in `GrassmannianEquidistribution.exists_smooth_motion_of_vector` and `GrassmannianEquidistribution.exists_smooth_tangent_motion`. The spatial cutoff fixes one closed ball in the preferred chart. A parameter cutoff keeps the Lipschitz bound below one for every term and leaves small parameters unchanged. The provider retains the compact image of that same ball under the inverse chart as the common support. Its tangent-map calculation transfers the value and directional derivative identities through the chart extension.

The extended family is jointly smooth in the parameter and the manifold point. In any preferred chart, compactness gives eventual inclusion of each compact test set in the chart source after applying the diffeomorphisms. The derivative of a parameter slice is the joint iterated derivative restricted to directions with zero parameter component. It depends continuously on the parameter and spatial coordinates where the chart composition is defined. Compactness makes that continuity uniform on each test set, and at parameter zero the chart composition agrees locally with the identity.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_f507c956cec4 | scope: statement | verdict: pass | campaign/reviews/closing-helpers-statement-v1.md
- 2026-12-14 | reviewer: ctx_42331684259a | scope: acceptance | verdict: pass | campaign/reviews/lead1-realize-tangent-jet-acceptance-v1.md
