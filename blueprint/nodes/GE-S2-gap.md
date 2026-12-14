---
id: GE-S2-gap
kind: step
status: audited
source: "§2 lem:herglotz (overleaf/sections/02-preliminaries.tex:222) · overleaf/sections/02-preliminaries.tex:233-237 · paper/sections/03-conjugate-points.tex:32-39"
package: fourier
statement_inputs: [GE-D2-mode]
proof_inputs: []
owner: unassigned
interface_version: 1
difficulty: standard
variant: source
ml: []
lean_target: GrassmannianYangyang.gap
lean_module: GrassmannianYangyang.Frozen.Paper.Gap
lean_fingerprint: n1:00000000eb57c747
provider_target: GrassmannianYangyang.Provider.gap
provider_module: GrassmannianYangyang.Provider.Paper.Gap
layer: paper
audited_by: milestone-20261214T2149Z-9883c9e6
---

# GE-S2-gap: Kernel convergence away from the pole

## Statement

For J′ compactly inside J all angular derivatives converge uniformly on J′ times the complement of J by compact separation from the pole.

For every integer m≥0 convergence of the mth angular derivative of the kernel is uniform on J′×(circle∖J), where J′ is any compact subarc of the open gap J.

## Conventions

Write z=r exp(i(θ−φ)), K=(1+z)/(1−z). For each m≥0 the asserted limit is (iz∂_z)^m K evaluated at z=exp(i(θ−φ)).

Write X for the geodesic generator, H=[V,X], η±=(X∓iH)/2. In the measure construction a_k(x)=∫e^(−ikφ)dμ_x(φ) and F=1+2∑_{k≥1}μ_k. The reference edition denotes the positive sum alone by u. Analytic wavefront statements use the negative Fourier phase.

For surface statements take M closed, connected and smooth of real dimension two. For angular calculations fix an orientation and use the negative Fourier phase. In analytic arguments use analytic charts. Scalar measures are expressed relative to Liouville probability.

See [GE-D2-mode](GE-D2-mode.md).

## Proof

Outline. Use the lifted angular derivative to reduce each order to continuity of a rational function on a compact set (overleaf/sections/02-preliminaries.tex:233–237 and paper/sections/03-conjugate-points.tex:32–39). Adapt `uniform_herglotz_on_gap` and `continuousAt_angularHerglotzDerivative` for a fixed arbitrary order.

### Step 1: The denominator has a common lower bound

Justification: If K or Jᶜ is empty the uniform estimate is vacuous. Otherwise K×Jᶜ is compact in the product of circles. For 1/2≤r≤1 and θ∈K, φ∉J, the equation r exp(i(θ−φ))=1 forces r=1 and θ=φ modulo 2π, impossible since K⊆J. Thus |1−r exp(i(θ−φ))| attains a strictly positive minimum on the compact product.

### Step 2: Compute derivatives without choosing an angle branch

Justification: Set Q₀(z)=(1+z)/(1−z) and Qₙ₊₁(z)=iz Qₙ′(z). Each Qₙ is rational with no possible finite pole except 1. For z=r exp(i(θ−φ)), the lifted curve s↦z exp(is) stays away from 1 near zero. By induction its kernel has nth derivative Qₙ(z exp(is)) there, using the chain rule at every nearby s. Evaluation at zero is precisely angularHerglotzDerivative n r (θ−φ), also for n=0 and r=1.

### Step 3: Obtain uniform convergence for each order

Justification: For fixed n the formula in Step 2 is jointly continuous on [1/2,1]×K×Jᶜ by Step 1. Uniform continuity there gives a single δ for any tolerance by comparing (r,θ,φ) with (1,θ,φ). Eventually r lies in [1/2,1) and 1−r<δ in the left neighborhood filter. The resulting estimate holds for all pairs simultaneously. No uniformity in n is required.

## Lean correspondence

The provider adapts the lifted-angle calculation and derives joint continuity on the compact product with radial coordinate in [1/2, 1]. Compact uniform continuity gives the limit for every fixed derivative order.

- Adapt `GrassmannianEquidistribution.uniform_herglotz_on_gap` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean:137` at `836d63c`.
- Adapt `GrassmannianEquidistribution.continuousAt_angularHerglotzDerivative` from `formalization/GrassmannianEquidistribution/Analysis/Fourier/Angular/Boundary.lean:107` at `836d63c`.

## Open issues

None at statement level. The proof obligations above remain.

## Review log
- 2026-12-13 | reviewer: ctx_250e214686f5 | scope: statement | verdict: pass | campaign/reviews/fourier-rules-statement-v1.md
- 2026-12-14 | reviewer: ctx_05b5118bf2fd | scope: acceptance | verdict: pass | campaign/reviews/lead-3-gap-acceptance.md
