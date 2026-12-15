---
id: GE-S4-test
kind: step
status: audited
source: "§4 lem:current-continuity (overleaf/sections/04-currents.tex:44) · paper/sections/04-currents.tex:174-201"
package: currents
statement_inputs: [GE-D4-push, GE-D2-radial, GE-D1-base, GE-D1-flow, GE-D1-metric, GE-D1-region, GE-D1-sphere]
proof_inputs: [GE-S4-track, GE-S4-end, GE-S4-radon, GE-S4-lift, GE-D1-area, GE-D1-liouville, GE-D1-normal, GE-D1-reverse, GE-S2-cont]
owner: unassigned
interface_version: 1
difficulty: hard
variant: source
ml: []
lean_target: GrassmannianYangyang.currentTestRepresentation
lean_module: GrassmannianYangyang.Frozen.Paper.CurrentTestRepresentation
provider_target: GrassmannianYangyang.Provider.currentTestRepresentation
provider_module: GrassmannianYangyang.Provider.Paper.CurrentTestRepresentation
layer: paper
lean_fingerprint: n1:00000000ca4d0b5e
audited_by: 20261215T0519Z-ddfa5701
---

# GE-S4-test: Common cutoff representation

## Statement

For a compact endpoint test ψ choose χ=1 on a common enlarged ball. Integrate χψ/T_h against the local lift with T_h the whole-line integral of χ. The zero extension is continuous and the integrands converge uniformly on a common compact set.

For each (h,ρ) in the sequence and its limit the integral equals ∫ χ(πv)ψ(v_h⁻,v_h⁺)/T_h(v) dρ̃(v), taking zero when T_h=0. The integrands converge uniformly with common compact support.

## Conventions

Let Γ be the deck group and E=((∂∞M̃)² ∖ diagonal)/swap for the fixed auxiliary hyperbolic metric. Current convergence is vague on E. In the endpoint construction the metric belongs to N, the locus without conjugate points.

For surface statements take M closed, connected and smooth of real dimension two. Assume χ(M)<0. Use one boundary circle, unordered endpoint pairs and ordered pairs of lines. L_g has mass A_g.

See [GE-D4-push](GE-D4-push.md), [GE-D2-radial](GE-D2-radial.md).

## Proof

Outline. Choose one cutoff for the entire converging family. Normalize by its time integral on each line, apply the transverse product formula, and extend the continuous integrands to the ambient bundle with a common support. This expands paper/sections/04-currents.tex:174–201.

### Step 1: Fix a common smooth cutoff and visit bounds

Justification: Apply [GE-S4-track](GE-S4-track.md) once to the full sequence and its limit in the fixed auxiliary disk. It gives the same quasigeodesic factor $lambda$ and tracking bound $D$ for each line. The compact support of $psi$ has a positive minimum separation of its endpoint pairs if it is nonempty. The Euclidean midpoint of a Klein chord with ends $a,b$ has squared norm $1-|a-b|^2/4$. The inverse of the radial map $z\mapsto 2z/(1+|z|^2)$ carries these chord midpoints to points of the corresponding Poincaré lines in one compact hyperbolic ball. Use the tracking bound from each auxiliary line to its lifted line. At the resulting point of the lifted line the distance from zero is bounded by the radius of that ball plus $D$. For one time unit on each side, the lifted line remains within the same bound enlarged by $lambda$. Choose a Euclidean subdisk of radius $r<1$ that includes the resulting closed hyperbolic ball. Take a smooth nonnegative $chi$ equal to one on that subdisk and supported in a larger compact subdisk. A smooth bump in $|z|^2$ with a plateau at the smaller radius gives this cutoff. Thus $T=int_{mathbb R}chi(c(t)),dt$ is at least $2$ whenever $psi$ is nonzero on the endpoints. The zero test can use any such compact cutoff and positive lower bound.

Every individual lifted path leaves each compact set at both ends by the lower quasigeodesic estimate. For starting points in a fixed compact subdisk containing the support of $chi$, the upper bound on the allowable times of a visit to that support is uniform. In fact, the auxiliary distance from start to a visit is bounded by the diameter of the subdisk, and the lower quasigeodesic inequality then bounds the absolute time by $lambda$ times that diameter. Each cutoff integral is finite. For starts in the chosen subdisk it agrees with the integral on one fixed bounded time interval.

### Step 2: Form a jointly continuous integrand on the incidence space

Justification: Use the compact parameter space consisting of a convergent sequence of isolated points and its limiting point, and map it continuously to the corresponding metrics. Keep the reference sphere fixed by radial identification. The set of incident pairs $(z,v)$, with $p(z)$ equal to the base point of $v$, is closed in the ambient disk times reference sphere. The lifted paths depend jointly continuously on time and on these initial data and parameters, by the covering homotopy lifting argument of [GE-S4-end](GE-S4-end.md). That theorem also supplies continuous unordered endpoints, using the continuous coefficients of the ordered pair.

Define a continuous auxiliary denominator by integrating the cutoff on the fixed finite interval of Step 1 for every initial pair, including starts outside the cutoff subdisk. Continuity follows from continuity on that compact time interval. For starts in the subdisk it is the true time integral. Replace the auxiliary denominator by its maximum with $delta=1$. This is strictly positive and continuous, and on ${psi
e0}$ inside the cutoff support it equals the true denominator. The numerator is zero when the start is outside the cutoff support or the test is zero. Thus the resulting continuous quotient is exactly the frozen quotient on the whole incidence space, including the convention at zero denominator.

### Step 3: Extend to the ambient product with a common compact support

Justification: The reference sphere is compact metrizable by its local bundle charts and the second-countable Hausdorff base. The product of the compact parameter space, the disk and that sphere is metrizable and hence normal. Extend the jointly continuous quotient from its closed incidence subspace by the real Tietze theorem, using `ContinuousMap.exists_extension`. Multiply the extension by a continuous disk cutoff equal to one on the compact support of $chi$ and supported in a slightly larger compact subdisk. On the incidence subspace this preserves the prescribed quotient. Its sections have support contained in that closed subdisk times the compact sphere, a common compact set $K$. Joint continuity on the product of the parameter space with $K$ gives uniform convergence of the sections at the limiting parameter. Outside $K$ every section vanishes. These sections give the ambient functions and the uniform convergence in the frozen statement.

### Step 4: Evaluate the cutoff against every represented lift

Justification: For each endpoint representative, use the transverse law and the product lift from its graph. By the local-lift uniqueness of [GE-S4-lift](GE-S4-lift.md), this equals any local lift of the same finite measure given to the frozen formula. On each actual oriented line its endpoint pair is fixed under time shifts, and the total cutoff integral is unchanged by translation invariance of Lebesgue measure. The time integral of the normalized cutoff is one when the endpoint test is nonzero. Since the cutoff is nonnegative and the denominator is positive there, the time integral of the absolute phase integrand is the absolute endpoint test. Where the test vanishes both expressions are zero. Tonelli and the product formula therefore identify the two nonnegative absolute integrals. The phase integral is finite because its continuous integrand is bounded on the common compact support, which has finite lifted mass by a finite sheet cover. Hence both signed integrals exist. Applying the same time normalization to the positive and negative parts gives the claimed signed identity. This argument applies to every representative and needs only the covering and transverse data in the frozen statement.

## Lean correspondence

The candidate uses one nonnegative compactly supported cutoff and one compact support for all radially identified tests. Its linewise clause gives integrability of the cutoff, a uniform positive lower bound on the denominator when the endpoint test is nonzero, and the normalized quotient with Lean's division by zero convention. Its integral clause compares the endpoint and local-lift projections of the frozen graph for each metric.

Provider implementation: `GrassmannianYangyang.Provider.currentTestRepresentation` in `GrassmannianYangyang.Provider.Paper.CurrentTestRepresentation` follows Steps 1–4 directly: `GrassmannianYangyang.uniformHyperbolicTracking` (`GE-S4-track`) and `ContDiffBump` supply the common cutoff and uniform linewise time-integral bounds (Step 1); `GrassmannianYangyang.weakContinuityMeasures` (`GE-S2-cont`), covering homotopy lifting, and `GrassmannianYangyang.jointEndpointContinuity` (`GE-S4-end`) construct the jointly continuous integrand on the closed incidence space (Step 2); Tietze extension and a common disk cutoff produce the uniformly convergent ambient family (Step 3); and `GrassmannianYangyang.transverseDisintegration` (`GE-S4-lift`) identifies the endpoint-current and local-lift integrals (Step 4).

## Open issues



## Review log
- 2026-12-13 | reviewer: ctx_1fb1504e6d65 | scope: statement | verdict: pass | campaign/reviews/currents-crossings-and-lifts-statement-v1.md
- 2026-12-13 | reviewer: ctx_2e8edb3cee52 | scope: expansion | verdict: fail | campaign/reviews/currents-tracking-and-comparison-expansion.md
- 2026-12-13 | reviewer: ctx_373ec3301142 | scope: expansion | verdict: pass | campaign/reviews/currents-cutoff-and-crossing-count-expansion.md
- 2026-12-14 | reviewer: ctx_8fbbae43af2f | scope: acceptance | verdict: pass | campaign/reviews/lead2-test-acceptance-v1.md
