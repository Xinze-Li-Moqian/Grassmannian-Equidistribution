---
id: GE-S6-lift
kind: step
status: audited
source: "§6 sec:conclusion (overleaf/sections/06-conclusion.tex:1) · paper/sections/06-conclusion.tex:62-71"
package: special
statement_inputs: [GE-D1-orbit, GE-D1-metric, GE-D1-sphere, GE-D1-flow, GE-D1-base]
proof_inputs: [GE-S6-lower]
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.periodicFibreLift
lean_module: GrassmannianYangyang.Frozen.Paper.PeriodicFibreLift
provider_target: GrassmannianYangyang.Provider.periodicFibreLift
provider_module: GrassmannianYangyang.Provider.Paper.PeriodicFibreLift
layer: paper
lean_fingerprint: n1:00000000c5d5f310
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S6-lift: Lift quotient periods

## Statement

A deck map identifying two vectors in a transverse interval has zero longitudinal shift and a fixed point. Thus the interval projects injectively. The time-T map on a periodic fibre fixes a point, and arbitrarily short periods are impossible.

Every quotient point of period T>0 admits a lift fixed by φ_T. No quotient point is stationary.

## Conventions

Use m_g for Liouville probability. Orbit probabilities divide the time integral by the marked period. Symmetrization averages the original and reversed laws. A quotient flow preserves time when qφ_t=ψ_t q for every real t.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-orbit](GE-D1-orbit.md).

## Proof

Outline. The interval description is supplied for the given quotient. Use the time map on each fibre directly, as in paper/sections/06-conclusion.tex:62–71.

### Step 1: Restrict the return to a nonempty compact interval or singleton

Justification: Fix $y$ and $T>0$ with $ψ_T y=y$. Surjectivity provides a point in the fibre over $y$. For every point $z$ of that fibre the semiconjugacy gives $q(φ_T z)=ψ_T y=y$. Restricting the continuous time map to this subtype thus gives a continuous self-map. On a subsingleton its value equals its argument. Otherwise choose the supplied homeomorphism to $[0,1]$ and conjugate the self-map by it. The continuous real difference between this interval map and the identity is nonnegative at zero and nonpositive at one. The intermediate value theorem gives a zero, whose inverse image is fixed by $φ_T$. In either case, taking the underlying vector gives the requested two equalities at the original time.

### Step 2: Rule out stationary quotient points

Justification: Apply [GE-S6-lower](GE-S6-lower.md) at $g$ to get a common positive lower bound $b$ on marked periods. A stationary point would return at $b/2>0$. Step 1 then gives a unit vector fixed at that time. The vector cannot be stationary since its projected curve has unit initial velocity, as in GrassmannianEquidistribution.SmoothMetric.exists_flow_ne. Bundle the vector, this time, positivity, nonstationarity and the return equality into a marked orbit. Its lower bound $b≤b/2$ contradicts $b>0$. This uses a single return time, so the fixed lift need not be independent of time.

## Lean correspondence

Provider implementation: `GrassmannianYangyang.Provider.periodicFibreLift` in `GrassmannianYangyang.Provider.Paper.PeriodicFibreLift`, proving Step 1 via `intermediate_value_Icc'` on `[0, 1]` and Step 2 via `GrassmannianYangyang.existsUniformPeriodLowerBound` (`GE-S6-lower`) and `GrassmannianEquidistribution.SmoothMetric.exists_flow_ne`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_3995c7dc4255 | scope: statement | verdict: pass | campaign/reviews/special-fibres-statement-v1.md
- 2026-12-14 | reviewer: ctx_6deaaf14ad8e | scope: acceptance | verdict: pass | campaign/reviews/lead2-s6-lift-acceptance-v1.md
