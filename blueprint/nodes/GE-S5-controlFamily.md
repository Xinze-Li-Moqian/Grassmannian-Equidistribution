---
id: GE-S5-controlFamily
kind: step
status: statement-specified
source: "Internal fixed-arc argument · paper/sections/05-selection.tex:50–56,62–76 · Contreras–Paternain §4 equations (19)–(26), pp. 20–23"
package: geodesics
statement_inputs: [GE-D1-metric, GE-D1-orbit, GE-D1-flow, GE-D1-sphere, GE-D5-conformal]
proof_inputs: [GE-S5-Fermi]
owner: unassigned
interface_version: 1
difficulty: hard
variant: project
ml: []
---

# GE-S5-controlFamily: Realize supported controls by a continuous family of metrics

## Statement

Let g be a smooth metric on a closed connected smooth surface, γ a marked unit orbit, T=γ.period, c(t)=π(φᵍₜ γ.point). Fix 0<a<b<T such that for s∈(a,b), t∈[0,T), c(s)=c(t) implies s=t. For every triple of smooth nonnegative χⱼ:ℝ→ℝ with compact supports in (a,b), there exists h:ℝ³→SmoothMetric with h(0)=g and h continuous at 0 in the smooth metric topology. For every p∈ℝ³ the chart first jets of h(p) and g agree at c(t) for every real t, and for every 0≤t≤T,

K_{h(p)}(c(t)) = K_g(c(t)) − ∑ⱼ pⱼχⱼ(t).

## Conventions

Use the surface assumptions and marked-orbit types of [GE-S5-smoothReturn](GE-S5-smoothReturn.md). For x on the trace the chart first jet means equality of the two chart metric functions and their first Fréchet derivatives evaluated at chartAt(x)(x), as in the frozen `SmoothReturn.lean` statement. Use K=scalarCurvature/2. The χⱼ are compactly supported on the line. Only the first-jet assertion is quantified over all real times.

## Proof

Outline. Apply the signed Fermi construction with the control sign appropriate to the lower-left matrix entry (paper/sections/05-selection.tex:62–76).

### Step 1: Make the inputs periodic

Justification: Define χ̃ⱼ(t)=∑ₙχⱼ(t−nT) over integers n. Each compact time interval meets only finitely many translates. The sum is smooth, nonnegative and T-periodic by reindexing. On [0,T] it equals χⱼ including at both endpoints. Since the translates of the closed support are locally finite and away from the seams, the periodic support in [0,T) is contained in (a,b).

### Step 2: Realize all coefficients at once

Justification: Use [GE-S5-Fermi](GE-S5-Fermi.md) with m=3, I=(a,b), the three periodic functions and the given trace uniqueness. Obtain functions fⱼ before the choice of p and set h(p)=exp(−2∑pⱼ fⱼ)g. Substitute εⱼ=−pⱼ into both the first jet and half scalar curvature clauses, then restrict the latter to [0,T].

### Step 3: Control the smooth topology

Justification: At p=0 the exponent vanishes identically. In each smooth chart all finite derivatives in space of the metric components are jointly continuous in p and position. On each compact chart piece this gives uniform convergence of every fixed derivative to that at p=0 by a finite neighborhood cover. Intersect finitely many parameter neighborhoods for any basic smooth neighborhood of g.

## Lean correspondence

Suggested target `controlFamily`. Quantify p as `Fin 3 → ℝ`. Use exactly the chart metric jet clauses of `fermiControls`, then `ContinuousAt h 0` in the metric topology.

## Open issues

## Review log
