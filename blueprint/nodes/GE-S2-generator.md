---
id: GE-S2-generator
kind: step
status: statement-frozen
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
lean_fingerprint: n1:0000000084125604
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

Outline. The masses converge by testing 1. Bound the generator replacement error by νₙ(Y)‖Xₙφ−Xφ‖∞, then test weak convergence on Xφ. For the reverse implication from stationarity use X(φ∘Φₜ)=(Xφ)∘Φₜ by the group law. Compactness bounds all difference quotients locally uniformly in time.

Differentiate ∫φ∘φ_t^g dν on compact time intervals. The derivative integrates X_g applied to a smooth test, hence vanishes. Smooth density gives equality on continuous tests. Conversely differentiate at zero.

The source argument is located at overleaf/sections/02-preliminaries.tex:141-144.

## Lean correspondence

Frozen candidate `GrassmannianYangyang.generatorInvariance` in `GrassmannianYangyang.Frozen.Paper.GeneratorInvariance`. States both the orientation-free infinitesimal invariance equivalence for finite Borel measures on `UnitSphere g` (testing on restrictions of `C^∞` functions on `TangentBundle`) and the commit `59d0375b9` uniform-limit clause on `UnitSphere r` (with integrability of `X_n φ` against `ν_n` to prevent `integral_undef` vacuity). Partial upstream ingredients only; converse and limit clause will be proved in `GrassmannianYangyang`.

- Adapt `GrassmannianEquidistribution.integral_generator_eq_zero` from `formalization/GrassmannianEquidistribution/Dynamics/Flow/Generator.lean:25` at `836d63c`.
- Adapt `GrassmannianEquidistribution.Surface.integral_flowDerivative_zero` from `formalization/GrassmannianEquidistribution/Paper/Section02/Lemma_2_6/Generator.lean:72` at `836d63c`.
- Adapt `GrassmannianEquidistribution.continuous_metricSpray` from `formalization/GrassmannianEquidistribution/Geometry/Manifold/Riemannian/Geodesic/MetricDependence.lean:91` at `836d63c`.

## Open issues

The finite-time invariance argument in GE-S2-weak, used for the closed graph in GE-S2-graph and GE-L2.1, does not require this equivalence.

## Review log
- 2026-12-13 | reviewer: ctx_96513bc5d4e0 | scope: statement | verdict: pass | campaign/reviews/measures-statement-v1-batch1.md
