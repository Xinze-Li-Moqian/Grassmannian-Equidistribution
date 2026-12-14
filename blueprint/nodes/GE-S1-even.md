---
id: GE-S1-even
kind: step
status: audited
source: "§1 thm:main (overleaf/sections/01-introduction.tex:28) · paper/sections/01-introduction.tex:83-91"
package: main
statement_inputs: [GE-D1-metric, GE-D1-flow, GE-D1-orbit, GE-D1-projected, GE-D1-line, GE-D1-law, GE-D1-sym, GE-D1-liouville, GE-D1-sphere, GE-D1-lines, GE-D1-reverse]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.evenTests
lean_module: GrassmannianYangyang.Frozen.Paper.EvenTests
provider_target: GrassmannianYangyang.Provider.evenTests
provider_module: GrassmannianYangyang.Provider.Paper.EvenTests
layer: paper
lean_fingerprint: n1:00000000878156a0
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S1-even: Equidistribution of both orientations

## Statement

For each metric and sequence in Theorem 1.1 the cumulative symmetrized probabilities tend weakly to Liouville probability. Descend the even part of each test along the line quotient.

For every continuous f on S_gM use f⁺(z)=(f(z)+f(−z))/2. Its line-space descendant has integral ∫f dm_g against Λ_g.

## Conventions

Let T_j>0 be marked unit-speed periods. Cumulative laws divide the sum of time integrals through j=N by ∑_{j≤N}T_j. The line space identifies v and −v. The line law Λ_g is the image of Liouville probability.

For surface statements take M closed, connected and smooth of real dimension two. Allow nonorientability unless explicitly excluded. Use Borel measures, smooth metric topology and weak convergence on continuous tests for finite measures on compact bundles.

See [GE-D1-metric](GE-D1-metric.md), [GE-D1-flow](GE-D1-flow.md), [GE-D1-orbit](GE-D1-orbit.md), [GE-D1-projected](GE-D1-projected.md), [GE-D1-line](GE-D1-line.md), [GE-D1-law](GE-D1-law.md), [GE-D1-sym](GE-D1-sym.md), [GE-D1-liouville](GE-D1-liouville.md).

## Proof

Outline. Work at the given metric with the given line limit. Recover integrals of arbitrary continuous functions against the symmetrized laws by descending their even parts (paper/sections/01-introduction.tex:83–91).

### Step 1: Descend the even part continuously

Justification: Write $q$ for the line projection and $R$ for reversal. For a continuous real test $f$, the continuous average $f^+=(f+f∘R)/2$ is reversal invariant because $R$ is an involution. By the fibre description of GrassmannianEquidistribution.UnitTangent.line_eq_iff and GrassmannianEquidistribution.SmoothMetric.line_eq_iff, two unit representatives of one line agree or are reverses. Thus $f^+$ is constant on each fibre. The map $q$ is onto by normalization and is a quotient map as a continuous surjection from the compact unit bundle to the Hausdorff line bundle. The induced function $F$ is continuous and satisfies $F∘q=f^+$ everywhere.

### Step 2: Identify the limiting integral

Justification: Since $Λ=q_*m_g$, integrating $F$ gives the integral of $f^+$ against $m_g$. On every unit circle the half turn preserves uniform angle, so integrating first on fibres and then over normalized area shows $R_*m_g=m_g$. The last integral is therefore exactly the integral of $f$. This proves the second conjunct without any restriction on $f$.

### Step 3: Test the cumulative probabilities

Justification: On the symmetrized law of one mark, integrating $f$ gives the unsymmetrized time average of $f^+$, hence the line average of $F$. This is the pushforward computation of GrassmannianEquidistribution.symmetrizedOrbit_map using $q∘R=q$. In the stated weighted probability each period cancels its own normalization, leaving the sum of the line integrals divided by the positive total period. The supplied projected convergence at $F$ gives the limit in Step 2. Since every continuous real test on this compact bundle is bounded, the weak convergence criterion gives the first conjunct.

## Lean correspondence

Partial. The cited declarations cover ingredients only.

- Adapt `GrassmannianEquidistribution.symmetrizedOrbit_map` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Measures/Orbital.lean:53` at `836d63c`.
- Adapt `GrassmannianEquidistribution.UnitTangent.line_eq_iff` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/UnitTangent/Lines.lean:58` at `836d63c`.
- Adapt `GrassmannianEquidistribution.SmoothMetric.line_eq_iff` from `formalization/GrassmannianEquidistribution/Paper/Definitions/Geometry/SmoothMetric.lean:82` at `836d63c`.
- Provider implementation: `GrassmannianYangyang.Provider.evenTests` in `GrassmannianYangyang.Provider.Paper.EvenTests`, descending the even part along `lineProjection g`, identifying its integral via `GrassmannianEquidistribution.SmoothMetric.liouville_reverse`, and concluding weak convergence via `ProbabilityMeasure.tendsto_iff_forall_integral_tendsto` and `GrassmannianEquidistribution.integral_weightedProbability`.

## Open issues



## Review log
- 2026-12-14 | reviewer: ctx_7f92fae9ca38 | scope: statement | verdict: pass | campaign/reviews/main-lineapplications-statement-v1.md
- 2026-12-14 | reviewer: ctx_8665554846ba | scope: acceptance | verdict: pass | campaign/reviews/lead2-even-acceptance-v1.md
