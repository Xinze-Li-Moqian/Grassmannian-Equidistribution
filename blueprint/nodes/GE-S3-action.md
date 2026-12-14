---
id: GE-S3-action
kind: step
status: audited
source: "§3 lem:hyperbolic-cycles (overleaf/sections/03-conjugate-points.tex:102) · paper/sections/02-preliminaries.tex:219-231"
package: cycles
statement_inputs: [GE-D2-jet]
proof_inputs: [GE-S3-iterate]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.zeroMeanDisplacement
lean_module: GrassmannianYangyang.Frozen.Paper.ZeroMeanDisplacement
lean_fingerprint: n1:0000000058beb428
provider_target: GrassmannianYangyang.Provider.zeroMeanDisplacement
provider_module: GrassmannianYangyang.Provider.Paper.ZeroMeanDisplacement
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S3-action: Radial displacement has a periodic primitive

## Statement

The area primitive extends over the disk. Exactness telescopes along all q steps, so the radial displacement on the closing graph has mean zero.

For every sufficiently large q and the resonance graph h, δ(θ)=S(θ,h(θ))−h(θ) has integral zero over one angular period.

## Conventions

Use an irrational elliptic fixed point at zero with nonzero real twist b, rotation α, and area coordinate z=√(2s/q)e^{iθ}. Write J=[π/|b|,5π/|b|]. All O-bounds on compact annuli are uniform in θ and large integers q.

Work on a symplectic transverse disk in cubic normal coordinates. Require every prefix to stay in the chart and nondegeneracy at the closing iterate.

See [GE-D2-jet](GE-D2-jet.md).

## Proof

Outline. Follow paper/sections/02-preliminaries.tex:219–231. Rewrite `GrassmannianEquidistribution.Elliptic.disk_primitive`, `GrassmannianEquidistribution.Elliptic.action_iterate` and `GrassmannianEquidistribution.Elliptic.action_derivative` for the disk containing the prefixes, scaling the squared-radius difference by q/2.

### Step 1: Put every prefix in a single disk

Justification: Choose R>0 with B(0,R)⊆D. Apply [GE-S3-iterate](GE-S3-iterate.md) and restrict to q>0 large enough also that √(12π/(q|b|))<R. Fix any allowed lift G and any m,h satisfying the graph hypothesis. Put p(t)=(t,h(t)) and z(t)=chart q p(t). Since h(t)∈J, every G^[j]p(t) for 0≤j≤q lies in the larger strip. Its chart image has norm at most the displayed bound. By induction using the lift identity at each preceding point this image is F^[j]z(t). In particular every needed iterate is smooth at the starting point by composition, with no global extension of the lift identities required.

### Step 2: Construct the primitive across zero

Justification: On the plane put λ=x dy−y dx. The coefficient functions are smooth at zero and dλ=2 dx∧dy. On the disk β=F*λ−λ is smooth and closed because det DF=1. Explicitly A(x)=∫₀¹ β_{rx}(x) dr has differential β. In direction v the differentiated integrand is r Dβ_{rx}(v)(x)+β_{rx}(v), equal by closedness to the r derivative of rβ_{rx}(v). The segment lies in the disk and nearby segments stay in a compact subdisk, justifying differentiation. Integration gives βₓ(v). Thus this is a single-valued primitive even for loops surrounding zero.

### Step 3: Telescope along the lifted loop

Justification: Set H(t)=(q/2)∑_{j=0}^{q−1}A(F^[j]z(t)). The initial loop is smooth and 2π-periodic by the graph and the exponential, so H is smooth and periodic by Step 1. Differentiating each summand gives λ evaluated on the velocity of the next curve minus λ on the current velocity, by Step 2 and the chain rule. Only the final and initial terms survive. This calculation requires no assumption that F preserves the entire disk.

### Step 4: Evaluate and integrate the derivative

Justification: Write S(t)=(G^[q]p(t)).2. The graph gives final angle t+2πm. The initial and final curves therefore have the form r(t)exp(it) with respective radii √(2h(t)/q) and √(2S(t)/q), both smooth since the lift compositions are smooth and the strip is positive. On such a velocity λ equals r² because the radial derivative cancels. Hence H′(t)=(q/2)(2S(t)/q−2h(t)/q)=S(t)−h(t). The interval integral equals H(2π)−H(0)=0. This holds for every supplied graph at the uniform threshold of Step 1.

## Lean correspondence

Native provider proof in `formalization_Yangyang/GrassmannianYangyang/Provider/Paper/ZeroMeanDisplacement.lean` (`GrassmannianYangyang.Provider.zeroMeanDisplacement`), importing only `GrassmannianYangyang.Frozen.Paper.GenericJets`, `GrassmannianEquidistribution.LinearAlgebra.Planar.Multipliers`, `GrassmannianYangyang.Frozen.Paper.AnnularIteration` (`GE-S3-iterate`), and standard Mathlib calculus/integral modules (no `Paper.Section03.*`, `Analysis.Calculus.AreaPrimitive`, or `Dynamics.Iteration.Action` imports).

- Step 1 (uniform disk containment and smoothness of prefixes): obtains a ball `Metric.ball (0 : ℂ) R ⊆ D`, combines `GrassmannianYangyang.annularIteration` with `12 * Real.pi / (q * |b|) < R ^ 2`, and proves inductively that every prefix `G^[j] (t, h t)` (`j ≤ q`) maps under the polar chart to `F^[j] (chart q (t, h t))` inside `Metric.ball (0 : ℂ) R` with `ContDiffAt ℝ ∞ (G^[j]) (t, h t)`.
- Step 2 (area primitive across zero): proves that a real-linear map scales `Orientation.areaForm'` (for `Complex.orientation`) by `ContinuousLinearMap.det`, establishes symmetry of the Fréchet derivative of the pullback defect via `ContDiffAt.isSymmSndFDerivAt`, and constructs the single-valued disk primitive `A₀` via `Convex.exists_forall_hasFDerivAt_of_fderiv_symmetric`.
- Step 3 (telescoping along the iterate): proves inductively that `y ↦ ∑ j ∈ Finset.range n, A₀ (F^[j] y)` is a primitive of the `n`-fold area defect at every point whose first `n` prefixes stay in `Metric.ball (0 : ℂ) R`.
- Step 4 (derivative evaluation and integration): sets `H t = ((q : ℝ) / 2) * ∑ j ∈ Finset.range q, A₀ (F^[j] (chart q (t, h t)))`, evaluates `HasDerivAt H ((G^[q] (t, h t)).2 - h t) t` by cancelling the radial velocity term in `Orientation.areaForm'`, verifies `H (2 * Real.pi) = H 0` from `Function.Periodic h (2 * Real.pi)` and `Complex.exp_two_pi_mul_I`, and integrates via `intervalIntegral.integral_eq_sub_of_hasDerivAt`.

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_7b1d96c37203 | scope: statement | verdict: pass | campaign/reviews/cycles-bridges-statement-v1.md
- 2026-12-14 | reviewer: ctx_d5871a77c7f7 | scope: expansion | verdict: pass | campaign/reviews/cycles-action-expansion-v1.md
- 2026-12-14 | reviewer: ctx_d2f2b90a5f6e | scope: acceptance | verdict: pass | campaign/reviews/cycles-action-acceptance-v1.md
